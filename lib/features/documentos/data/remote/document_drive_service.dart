import 'dart:io';

import 'package:googleapis/drive/v3.dart' as drive;

import '../../../backup/data/remote/google_drive_service.dart';
import '../../domain/document_exception.dart';

/// Acesso apenas aos arquivos e pastas criados pelo próprio app, nos
/// diretórios visíveis do Drive do usuário. Não alcança o `appDataFolder`
/// do backup (que usa `drive.appdata`) nem o resto do Drive.
const String kDriveFileScope = 'https://www.googleapis.com/auth/drive.file';

const String _kFolderMime = 'application/vnd.google-apps.folder';
const String _kRootFolderName = 'Unilith App';
const String _kClientsFolderName = 'Clientes';

/// Propriedades gravadas em cada arquivo/pasta para localizá-los sem
/// depender de nome.
const String kPropClienteId = 'clienteId';
const String kPropRemoteKey = 'remoteKey';

/// Arquivos acima disto usam upload retomável.
const int _kResumableThreshold = 5 * 1024 * 1024;

class RemoteFile {
  final String id;
  final String name;
  const RemoteFile({required this.id, required this.name});
}

/// Espaço da conta. [freeBytes] nulo significa "ilimitado ou desconhecido".
class StorageQuota {
  final int? limitBytes;
  final int usageBytes;
  const StorageQuota({required this.limitBytes, required this.usageBytes});

  int? get freeBytes =>
      limitBytes == null ? null : (limitBytes! - usageBytes).clamp(0, 1 << 62);
}

/// Comunicação com o Google Drive para o módulo de documentos. Reaproveita
/// a sessão Google do backup ([GoogleDriveService]) com o escopo
/// `drive.file`.
class DocumentDriveService {
  final GoogleDriveService _session;

  /// Cache em memória (por conta) do ID da pasta `Unilith App/Clientes`.
  final Map<String, String> _clientsFolderByAccount = {};

  DocumentDriveService(this._session);

  String? get accountEmail => _session.accountEmail;

  /// Garante sessão + escopo. Com [interactive] false nunca abre UI e lança
  /// `BackupNotAuthenticatedException` se faltar login ou autorização.
  Future<void> ensureAuthorized({required bool interactive}) =>
      _session.ensureAuthorized(kDriveFileScope, interactive: interactive);

  drive.DriveApi get _api => _session.driveApiFor([kDriveFileScope]);

  /// Escapa aspas simples para uso em consultas (`q`) do Drive.
  String _q(String value) =>
      value.replaceAll(r'\', r'\\').replaceAll("'", r"\'");

  // ---------------------------------------------------------------------------
  // Pastas
  // ---------------------------------------------------------------------------

  Future<String> _findOrCreateFolder({
    required String name,
    required String parentId,
    Map<String, String>? appProperties,
  }) async {
    final api = _api;
    final propFilter = appProperties == null
        ? ''
        : appProperties.entries
            .map((e) =>
                " and appProperties has { key='${_q(e.key)}' and value='${_q(e.value)}' }")
            .join();
    final nameFilter = appProperties == null ? " and name = '${_q(name)}'" : '';

    final found = await api.files.list(
      q: "'${_q(parentId)}' in parents and mimeType = '$_kFolderMime' "
          "and trashed = false$nameFilter$propFilter",
      spaces: 'drive',
      pageSize: 1,
      $fields: 'files(id,name)',
    );
    final existing = found.files;
    if (existing != null && existing.isNotEmpty) return existing.first.id!;

    final created = await api.files.create(
      drive.File()
        ..name = name
        ..mimeType = _kFolderMime
        ..parents = [parentId]
        ..appProperties = appProperties,
      $fields: 'id',
    );
    return created.id!;
  }

  /// `Unilith App/Clientes`, criada sob demanda.
  Future<String> ensureClientsFolder() async {
    final account = accountEmail ?? '';
    final cached = _clientsFolderByAccount[account];
    if (cached != null && await _folderUsable(cached)) return cached;

    try {
      final root = await _findOrCreateFolder(
          name: _kRootFolderName, parentId: 'root');
      final clients = await _findOrCreateFolder(
          name: _kClientsFolderName, parentId: root);
      _clientsFolderByAccount[account] = clients;
      return clients;
    } catch (e) {
      throw _mapError(e);
    }
  }

  /// Pasta do cliente, localizada pelo `clienteId` gravado nela (renomear o
  /// cliente não cria uma pasta nova).
  Future<String> ensureClientFolder({
    required String clienteId,
    required String folderName,
  }) async {
    try {
      final clients = await ensureClientsFolder();
      return await _findOrCreateFolder(
        name: folderName,
        parentId: clients,
        appProperties: {kPropClienteId: clienteId},
      );
    } catch (e) {
      throw _mapError(e);
    }
  }

  /// A pasta ainda existe e não está na lixeira?
  Future<bool> _folderUsable(String folderId) async {
    try {
      final f = await _api.files.get(folderId, $fields: 'id,trashed')
          as drive.File;
      return f.trashed != true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> folderUsable(String folderId) => _folderUsable(folderId);

  // ---------------------------------------------------------------------------
  // Arquivos
  // ---------------------------------------------------------------------------

  /// Nomes (e IDs) dos arquivos da pasta, para detectar duplicidade antes
  /// do envio.
  Future<List<RemoteFile>> listFiles(String folderId) async {
    try {
      final api = _api;
      final result = <RemoteFile>[];
      String? token;
      do {
        final page = await api.files.list(
          q: "'${_q(folderId)}' in parents and trashed = false "
              "and mimeType != '$_kFolderMime'",
          spaces: 'drive',
          pageSize: 1000,
          pageToken: token,
          $fields: 'nextPageToken,files(id,name)',
        );
        for (final f in page.files ?? const <drive.File>[]) {
          if (f.id != null && f.name != null) {
            result.add(RemoteFile(id: f.id!, name: f.name!));
          }
        }
        token = page.nextPageToken;
      } while (token != null);
      return result;
    } catch (e) {
      throw _mapError(e);
    }
  }

  /// Procura na pasta um arquivo já enviado com esta chave de idempotência
  /// (um envio anterior que o app não chegou a registrar).
  Future<RemoteFile?> findByRemoteKey(String folderId, String remoteKey) async {
    try {
      final page = await _api.files.list(
        q: "'${_q(folderId)}' in parents and trashed = false "
            "and appProperties has { key='$kPropRemoteKey' and value='${_q(remoteKey)}' }",
        spaces: 'drive',
        pageSize: 1,
        $fields: 'files(id,name)',
      );
      final files = page.files;
      if (files == null || files.isEmpty) return null;
      final f = files.first;
      return RemoteFile(id: f.id!, name: f.name ?? '');
    } catch (e) {
      throw _mapError(e);
    }
  }

  Future<RemoteFile> upload({
    required File file,
    required String name,
    required String mimeType,
    required String folderId,
    required String remoteKey,
    required String clienteId,
  }) async {
    try {
      final length = await file.length();
      final created = await _api.files.create(
        drive.File()
          ..name = name
          ..mimeType = mimeType
          ..parents = [folderId]
          ..appProperties = {
            kPropRemoteKey: remoteKey,
            kPropClienteId: clienteId,
          },
        uploadMedia: drive.Media(file.openRead(), length),
        uploadOptions: length > _kResumableThreshold
            ? drive.ResumableUploadOptions()
            : drive.UploadOptions.defaultOptions,
        $fields: 'id,name',
      );
      return RemoteFile(id: created.id!, name: created.name ?? name);
    } catch (e) {
      throw _mapError(e);
    }
  }

  /// Envia o arquivo para a lixeira do Drive (recuperável por 30 dias).
  /// Arquivo já inexistente ou já na lixeira conta como sucesso.
  Future<void> trashFile(String fileId) async {
    try {
      await _api.files.update(
        drive.File()..trashed = true,
        fileId,
        $fields: 'id',
      );
    } catch (e) {
      if (e is drive.DetailedApiRequestError && e.status == 404) return;
      throw _mapError(e);
    }
  }

  /// Baixa o arquivo do Drive para [target].
  Future<void> download(String fileId, File target) async {
    try {
      final media = await _api.files.get(fileId,
          downloadOptions: drive.DownloadOptions.fullMedia) as drive.Media;
      final sink = target.openWrite();
      try {
        await media.stream.pipe(sink);
      } finally {
        await sink.close();
      }
    } catch (e) {
      throw _mapError(e);
    }
  }

  /// Endereço para abrir o arquivo no navegador/app do Drive.
  static Uri viewUri(String fileId) =>
      Uri.parse('https://drive.google.com/file/d/$fileId/view');

  // ---------------------------------------------------------------------------
  // Quota
  // ---------------------------------------------------------------------------

  /// Espaço da conta, ou nulo se não foi possível consultar (escopo sem
  /// permissão, sem rede...). Nulo deve ser tratado como "não confirmado":
  /// o resultado do próprio upload é a confirmação definitiva.
  Future<StorageQuota?> getStorageQuota() async {
    try {
      final about = await _api.about.get($fields: 'storageQuota');
      final q = about.storageQuota;
      if (q == null) return null;
      return StorageQuota(
        limitBytes: q.limit == null ? null : int.tryParse(q.limit!),
        usageBytes: int.tryParse(q.usage ?? '') ?? 0,
      );
    } catch (_) {
      return null;
    }
  }

  // ---------------------------------------------------------------------------
  // Erros
  // ---------------------------------------------------------------------------

  Object _mapError(Object e) {
    if (e is drive.DetailedApiRequestError && e.status == 403) {
      final quota = e.errors.any((d) =>
          d.reason == 'storageQuotaExceeded' ||
          d.reason == 'quotaExceeded' ||
          d.reason == 'driveStorageLimitExceeded');
      if (quota) return DocumentQuotaExceededException(e);
    }
    if (e is DocumentException) return e;
    return _session.mapDriveError(e);
  }
}
