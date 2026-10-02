import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:unilith_app/features/ordemServico/data/local/app_database.dart';

import '../../domain/backup_exception.dart';
import '../../domain/entities/backup_metadata.dart';

const _kDatabaseEntryName = 'database.sqlite';
const _kMetadataEntryName = 'metadata.json';

/// Par retornado após extrair e validar um backup baixado, pronto para
/// ser usado por [SqliteBackupService.restoreFrom].
class ExtractedBackup {
  final File databaseFile;
  final BackupMetadata metadata;

  const ExtractedBackup({required this.databaseFile, required this.metadata});
}

/// Resultado de [SqliteBackupService.buildBackupZip]: o ZIP pronto para
/// upload e os metadados já extraídos dele, evitando reabrir o arquivo só
/// para ler de volta o que acabou de ser escrito.
class BuiltBackupZip {
  final File zipFile;
  final BackupMetadata metadata;

  const BuiltBackupZip({required this.zipFile, required this.metadata});
}

/// Responsável por toda a manipulação local do SQLite envolvida no backup:
/// localizar o banco, tirar um snapshot consistente, validar integridade,
/// empacotar/desempacotar o ZIP e restaurar o banco com segurança.
///
/// Não conhece o Google Drive — apenas arquivos locais.
class SqliteBackupService {
  Future<Directory> _tempBackupDir() async {
    final tempDir = await getTemporaryDirectory();
    final dir = Directory(p.join(tempDir.path, 'backup'));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  bool _checkIntegrity(String path) {
    final db = sqlite3.open(path, mode: OpenMode.readOnly);
    try {
      final result = db.select('PRAGMA integrity_check;');
      if (result.isEmpty) return false;
      final value = result.first.values.first;
      return value is String && value.toLowerCase() == 'ok';
    } finally {
      db.dispose();
    }
  }

  int _readDatabaseVersion(String path) {
    final db = sqlite3.open(path, mode: OpenMode.readOnly);
    try {
      final result = db.select('PRAGMA user_version;');
      return (result.first['user_version'] as int?) ?? 0;
    } finally {
      db.dispose();
    }
  }

  Future<void> _safeDelete(File file) async {
    try {
      if (await file.exists()) await file.delete();
    } catch (_) {
      // Falha ao limpar temporário não deve comprometer o fluxo principal.
    }
  }

  String _buildBackupFileName(DateTime utcTime) {
    String two(int n) => n.toString().padLeft(2, '0');
    final data =
        '${utcTime.year.toString().padLeft(4, '0')}${two(utcTime.month)}${two(utcTime.day)}';
    final hora = '${two(utcTime.hour)}${two(utcTime.minute)}${two(utcTime.second)}';
    return 'backup-$data-$hora.zip';
  }

  /// Cria uma cópia consistente do banco atual (via `VACUUM INTO`, que
  /// funciona mesmo com o banco em uso pelo Drift em modo WAL) e valida sua
  /// integridade. Nunca toca no arquivo original do banco.
  Future<File> _createValidatedSnapshot() async {
    final dbFile = await AppDatabase.databaseFile();
    if (!await dbFile.exists()) {
      throw const BackupDatabaseNotFoundException();
    }

    final tempDir = await _tempBackupDir();
    final snapshotFile = File(p.join(tempDir.path, _kDatabaseEntryName));
    await _safeDelete(snapshotFile);

    final liveDb = sqlite3.open(dbFile.path, mode: OpenMode.readOnly);
    try {
      liveDb.execute('VACUUM INTO ?', [snapshotFile.path]);
    } catch (e) {
      throw BackupUnknownException(e);
    } finally {
      liveDb.dispose();
    }

    if (!await snapshotFile.exists() || !_checkIntegrity(snapshotFile.path)) {
      await _safeDelete(snapshotFile);
      throw const BackupIntegrityCheckFailedException();
    }

    return snapshotFile;
  }

  /// Executa todo o fluxo de criação de backup local (seção 7 da spec):
  /// snapshot → integrity_check → metadata → ZIP → validação do ZIP.
  /// Retorna o arquivo ZIP pronto para upload junto dos metadados já lidos;
  /// o chamador é responsável por limpar os temporários (ver [cleanupTemp])
  /// após o upload confirmado.
  Future<BuiltBackupZip> buildBackupZip(
      {required String applicationVersion}) async {
    final snapshotFile = await _createValidatedSnapshot();

    final createdAt = DateTime.now().toUtc();
    final metadata = BackupMetadata(
      formatVersion: BackupMetadata.currentFormatVersion,
      databaseVersion: _readDatabaseVersion(snapshotFile.path),
      createdAt: createdAt,
      applicationVersion: applicationVersion,
    );

    final archive = Archive();
    final dbBytes = await snapshotFile.readAsBytes();
    archive.addFile(ArchiveFile(_kDatabaseEntryName, dbBytes.length, dbBytes));

    final metaBytes = utf8.encode(jsonEncode(metadata.toJson()));
    archive.addFile(
        ArchiveFile(_kMetadataEntryName, metaBytes.length, metaBytes));

    final zipBytes = ZipEncoder().encode(archive);

    final tempDir = await _tempBackupDir();
    final zipFile =
        File(p.join(tempDir.path, _buildBackupFileName(createdAt)));
    await zipFile.writeAsBytes(zipBytes, flush: true);

    if (!await _validateZipStructure(zipFile)) {
      await _safeDelete(zipFile);
      throw const BackupFileCorruptedException();
    }

    return BuiltBackupZip(zipFile: zipFile, metadata: metadata);
  }

  Future<bool> _validateZipStructure(File zipFile) async {
    try {
      final bytes = await zipFile.readAsBytes();
      final archive = ZipDecoder().decodeBytes(bytes);
      final hasDb = archive.findFile(_kDatabaseEntryName) != null;
      final hasMeta = archive.findFile(_kMetadataEntryName) != null;
      return hasDb && hasMeta;
    } catch (_) {
      return false;
    }
  }

  /// Baixa (já em memória, via [zipBytes]) → extrai → valida metadata e
  /// integridade do `database.sqlite` contido. Não altera o banco atual.
  Future<ExtractedBackup> extractAndValidate(List<int> zipBytes) async {
    Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(zipBytes);
    } catch (e) {
      throw BackupFileCorruptedException(e);
    }

    final dbEntry = archive.findFile(_kDatabaseEntryName);
    final metaEntry = archive.findFile(_kMetadataEntryName);
    if (dbEntry == null || metaEntry == null) {
      throw const BackupFileCorruptedException();
    }

    late BackupMetadata metadata;
    try {
      final json = jsonDecode(utf8.decode(metaEntry.content as List<int>))
          as Map<String, dynamic>;
      metadata = BackupMetadata.fromJson(json);
    } catch (e) {
      throw BackupFileCorruptedException(e);
    }

    if (metadata.databaseVersion > AppDatabase.currentSchemaVersion) {
      throw const BackupIncompatibleVersionException();
    }

    final tempDir = await _tempBackupDir();
    final extractedFile =
        File(p.join(tempDir.path, 'restored_$_kDatabaseEntryName'));
    await _safeDelete(extractedFile);
    await extractedFile.writeAsBytes(dbEntry.content as List<int>);

    if (!_checkIntegrity(extractedFile.path)) {
      await _safeDelete(extractedFile);
      throw const BackupIntegrityCheckFailedException();
    }

    return ExtractedBackup(databaseFile: extractedFile, metadata: metadata);
  }

  /// Substitui o banco atual pelo backup já validado, seguindo a regra
  /// crítica da spec (seção 14): fecha o Drift, guarda uma cópia de
  /// segurança, substitui, valida de novo e reabre — desfazendo tudo se a
  /// validação pós-substituição falhar, para nunca perder os dados atuais.
  Future<void> restoreFrom(ExtractedBackup backup) async {
    final currentDbFile = await AppDatabase.databaseFile();
    final safetyCopy = File('${currentDbFile.path}.restore-backup');

    await _checkpointAndClose();

    try {
      if (await currentDbFile.exists()) {
        await _safeDelete(safetyCopy);
        await currentDbFile.copy(safetyCopy.path);
      }

      // Remove sidecars do WAL do banco anterior: pertencem ao arquivo que
      // está prestes a ser substituído e não devem ser reaplicados sobre o
      // banco restaurado.
      await _safeDelete(File('${currentDbFile.path}-wal'));
      await _safeDelete(File('${currentDbFile.path}-shm'));

      await backup.databaseFile.copy(currentDbFile.path);

      if (!_checkIntegrity(currentDbFile.path)) {
        throw const BackupIntegrityCheckFailedException();
      }

      await _reopenWithRetry();

      await _safeDelete(safetyCopy);
    } catch (e) {
      await AppDatabase.closeAndReset();
      if (await safetyCopy.exists()) {
        await safetyCopy.copy(currentDbFile.path);
        await _safeDelete(safetyCopy);
      }
      // Garante que o app volte a ter uma instância utilizável do banco
      // anterior, mesmo após a falha na restauração.
      await AppDatabase.getInstance();

      if (e is BackupException) rethrow;
      throw BackupUnknownException(e);
    } finally {
      await cleanupTemp();
    }
  }

  /// Antes de fechar o banco atual para a restauração, força um checkpoint
  /// do WAL e desliga o modo WAL (`journal_mode=DELETE`). Sem isso, o
  /// SQLite no Android pode deixar um lock residual do arquivo de
  /// compartilhamento (`-shm`) por um instante após o `close()`, e a
  /// tentativa de reabrir o banco restaurado logo em seguida falha com
  /// "database is locked". É best-effort: se falhar, ainda assim fecha.
  Future<void> _checkpointAndClose() async {
    try {
      final db = await AppDatabase.getInstance();
      await db.customStatement('PRAGMA wal_checkpoint(TRUNCATE);');
      await db.customStatement('PRAGMA journal_mode=DELETE;');
    } catch (_) {
      // Segue para o close mesmo se o checkpoint falhar.
    }
    await AppDatabase.closeAndReset();
  }

  /// Reabre o banco após a substituição do arquivo, tolerando o lock
  /// residual mencionado acima com algumas tentativas e um pequeno atraso
  /// crescente entre elas.
  ///
  /// Cada tentativa primeiro faz uma sondagem com uma conexão crua e
  /// descartável (nunca passa pelo `NativeDatabase`/Drift): se o `setup`
  /// do `NativeDatabase` (que roda `PRAGMA journal_mode=WAL;`) falhar no
  /// meio da abertura, o Drift pode não considerar a conexão como
  /// "aberta" e portanto nunca chamar o fechamento nativo dela quando
  /// mandamos fechar depois — vazando um handle que trava todas as
  /// tentativas seguintes, inclusive após um hot reload (o processo
  /// continua o mesmo). Sondar fora do Drift evita esse vazamento.
  Future<void> _reopenWithRetry() async {
    const maxAttempts = 8;
    final dbFile = await AppDatabase.databaseFile();

    for (var attempt = 1; attempt <= maxAttempts; attempt++) {
      try {
        final probe = sqlite3.open(dbFile.path);
        try {
          probe.execute('PRAGMA journal_mode=WAL;');
        } finally {
          probe.dispose();
        }

        final db = await AppDatabase.getInstance();
        await db.customStatement('SELECT 1;');
        return;
      } catch (e) {
        final isLocked = e.toString().toLowerCase().contains('locked') ||
            e.toString().toLowerCase().contains('busy');
        if (!isLocked || attempt == maxAttempts) rethrow;
        await AppDatabase.closeAndReset();
        await Future.delayed(Duration(milliseconds: 250 * attempt));
      }
    }
  }

  /// Remove os arquivos temporários usados no processo de backup/restore.
  Future<void> cleanupTemp() async {
    final dir = await _tempBackupDir();
    try {
      if (await dir.exists()) {
        await dir.delete(recursive: true);
      }
    } catch (_) {
      // Não compromete o fluxo principal se a limpeza falhar.
    }
  }
}
