import 'dart:io';

import '../../../backup/domain/backup_exception.dart';
import '../../domain/document_exception.dart';
import '../../domain/document_naming.dart';
import '../../domain/document_sync_backoff.dart';
import '../../domain/entities/client_document.dart';
import '../../domain/entities/document_enums.dart';
import '../../domain/repositories/document_repository.dart';
import '../remote/document_drive_service.dart';

/// Resultado de um ciclo de sincronização.
class DocumentSyncResult {
  final int uploaded;
  final int failed;

  /// Faltou login/autorização do Google: os itens continuam pendentes.
  final bool needsAuthentication;

  /// Sem rede (ou Drive indisponível): os itens serão tentados de novo.
  final bool offline;

  /// Mensagem pronta para o usuário quando algo exige atenção.
  final String? message;

  const DocumentSyncResult({
    this.uploaded = 0,
    this.failed = 0,
    this.needsAuthentication = false,
    this.offline = false,
    this.message,
  });

  static const idle = DocumentSyncResult();
}

enum _Outcome { done, stopAll }

/// Processa a fila persistente de uploads. Cada envio é idempotente: antes
/// de subir, procura na pasta um arquivo com a mesma `remoteKey`; assim um
/// envio interrompido (ou um item de fila que voltou num restore de backup)
/// nunca gera uma segunda cópia.
class DocumentSyncService {
  final DocumentRepository _repository;
  final DocumentDriveService _drive;
  final DateTime Function() _now;

  bool _running = false;

  DocumentSyncService({
    required DocumentRepository repository,
    required DocumentDriveService drive,
    DateTime Function()? now,
  })  : _repository = repository,
        _drive = drive,
        _now = now ?? DateTime.now;

  bool get isRunning => _running;

  /// Há envios prontos para processar? Barato (só consulta o banco local);
  /// permite não inicializar o Google quando não existe nada pendente.
  Future<bool> hasWork() async {
    await _repository.recoverInterrupted();
    return (await _repository.dueQueueEntries(_now())).isNotEmpty;
  }

  /// Executa um ciclo. Só um ciclo roda por vez no processo; chamadas
  /// concorrentes retornam imediatamente. Com [interactive] false nunca abre
  /// a tela de login do Google.
  Future<DocumentSyncResult> processQueue({bool interactive = false}) async {
    if (_running) return DocumentSyncResult.idle;
    _running = true;
    try {
      await _repository.recoverInterrupted();
      final due = await _repository.dueQueueEntries(_now());
      if (due.isEmpty) return DocumentSyncResult.idle;

      try {
        await _drive.ensureAuthorized(interactive: interactive);
      } on BackupAuthCancelledException {
        return const DocumentSyncResult(
          needsAuthentication: true,
          message: 'Conecte sua conta Google para enviar os arquivos.',
        );
      } on BackupNotAuthenticatedException {
        return const DocumentSyncResult(needsAuthentication: true);
      } on BackupAuthInvalidException catch (e) {
        return DocumentSyncResult(
            needsAuthentication: true, message: e.userMessage);
      } on BackupNoConnectionException {
        return const DocumentSyncResult(offline: true);
      } on BackupNetworkTimeoutException {
        return const DocumentSyncResult(offline: true);
      }

      var uploaded = 0;
      var failed = 0;
      var needsAuth = false;
      var offline = false;
      String? message;
      final folderCache = <String, DocumentFolder>{};

      for (final entry in due) {
        final outcome = await _processEntry(
          entry,
          folderCache,
          onUploaded: () => uploaded++,
          onFailed: (msg) {
            failed++;
            message ??= msg;
          },
          onNeedsAuth: () => needsAuth = true,
          onOffline: () => offline = true,
        );
        if (outcome == _Outcome.stopAll) break;
      }

      return DocumentSyncResult(
        uploaded: uploaded,
        failed: failed,
        needsAuthentication: needsAuth,
        offline: offline,
        message: message,
      );
    } finally {
      _running = false;
    }
  }

  Future<DocumentFolder> _ensureFolder(
    ClientDocument doc,
    Map<String, DocumentFolder> cache,
  ) async {
    final cached = cache[doc.clienteId];
    if (cached != null) return cached;

    final account = _drive.accountEmail ?? '';
    final stored = await _repository.getFolder(doc.clienteId, account);
    if (stored?.driveFolderId != null &&
        await _drive.folderUsable(stored!.driveFolderId!)) {
      cache[doc.clienteId] = stored;
      return stored;
    }

    final nome = await _repository.clienteNome(doc.clienteId) ?? 'Cliente';
    final shortId = doc.clienteId.length >= 8
        ? doc.clienteId.substring(0, 8)
        : doc.clienteId;
    final folderName =
        '${DocumentNaming.truncate(DocumentNaming.clean(nome), 80)} - $shortId';

    final remoteId = await _drive.ensureClientFolder(
      clienteId: doc.clienteId,
      folderName: folderName,
    );
    final saved = await _repository.saveFolder(
      clienteId: doc.clienteId,
      accountEmail: account,
      driveFolderId: remoteId,
      folderName: folderName,
    );
    cache[doc.clienteId] = saved;
    return saved;
  }

  Future<_Outcome> _processEntry(
    DocumentQueueEntry entry,
    Map<String, DocumentFolder> folderCache, {
    required void Function() onUploaded,
    required void Function(String message) onFailed,
    required void Function() onNeedsAuth,
    required void Function() onOffline,
  }) async {
    final doc = await _repository.getById(entry.documentId);
    if (doc == null) return _Outcome.done;
    if (entry.operation == 'DELETE') {
      return _processDelete(entry, doc);
    }
    if (doc.syncStatus == DocumentSyncStatus.deleted ||
        doc.syncStatus == DocumentSyncStatus.pendingDelete) {
      // Excluído antes de terminar o envio: nada a enviar.
      await _repository.markDeleted(queueId: entry.id, documentId: doc.id);
      return _Outcome.done;
    }
    if (doc.syncStatus == DocumentSyncStatus.synced &&
        doc.driveFileId != null &&
        doc.folderId != null) {
      // Já enviado (ex.: item de fila que voltou de um restore).
      await _repository.markUploaded(
        queueId: entry.id,
        documentId: doc.id,
        driveFileId: doc.driveFileId!,
        folderId: doc.folderId!,
        storedName: doc.storedName,
      );
      return _Outcome.done;
    }

    await _repository.markUploading(entry.id, doc.id);

    try {
      final folder = await _ensureFolder(doc, folderCache);
      final remoteFolderId = folder.driveFolderId!;

      // Idempotência: um envio anterior pode ter chegado ao Drive sem o app
      // registrar o resultado.
      final already = await _drive.findByRemoteKey(remoteFolderId, doc.remoteKey);
      late final String driveFileId;
      late final String finalName;

      if (already != null) {
        driveFileId = already.id;
        finalName = already.name.isEmpty ? doc.storedName : already.name;
      } else {
        final path = doc.localPath;
        final file = path == null ? null : File(path);
        if (file == null || !await file.exists()) {
          throw const DocumentFileMissingException();
        }

        final quota = await _drive.getStorageQuota();
        final free = quota?.freeBytes;
        if (free != null && free < doc.fileSize) {
          throw const DocumentQuotaExceededException();
        }

        // Reconfere o nome contra a pasta remota logo antes de criar: outro
        // envio pode ter ocupado o nome desde o registro local.
        final remoteNames =
            (await _drive.listFiles(remoteFolderId)).map((f) => f.name);
        final localNames =
            (await _repository.storedNamesForCliente(doc.clienteId)).toList()
              ..remove(doc.storedName);
        final resolution = DocumentNaming.resolveUniqueName(
          desired: doc.storedName,
          existing: [...remoteNames, ...localNames],
        );
        finalName = resolution.name;
        if (finalName != doc.storedName) {
          await _repository.updateStoredName(doc.id, finalName);
        }

        final remote = await _drive.upload(
          file: file,
          name: finalName,
          mimeType: doc.mimeType,
          folderId: remoteFolderId,
          remoteKey: doc.remoteKey,
          clienteId: doc.clienteId,
        );
        driveFileId = remote.id;
      }

      await _repository.markUploaded(
        queueId: entry.id,
        documentId: doc.id,
        driveFileId: driveFileId,
        folderId: folder.id,
        storedName: finalName,
      );
      await _deleteCache(doc.localPath);
      onUploaded();
      return _Outcome.done;
    } on DocumentQuotaExceededException catch (e) {
      await _fail(entry, doc, e.userMessage, permanent: true);
      onFailed(e.userMessage);
      return _Outcome.done;
    } on DocumentFileMissingException catch (e) {
      await _fail(entry, doc, e.userMessage, permanent: true);
      onFailed(e.userMessage);
      return _Outcome.done;
    } on BackupNotAuthenticatedException {
      await _repository.requeueWithoutAttempt(entry.id, doc.id);
      onNeedsAuth();
      return _Outcome.stopAll;
    } on BackupAuthCancelledException {
      await _repository.requeueWithoutAttempt(entry.id, doc.id);
      onNeedsAuth();
      return _Outcome.stopAll;
    } on BackupAuthInvalidException catch (e) {
      await _repository.requeueWithoutAttempt(entry.id, doc.id,
          reason: e.userMessage);
      onNeedsAuth();
      return _Outcome.stopAll;
    } on BackupNoConnectionException catch (e) {
      await _transientFailure(entry, doc, e.userMessage);
      onOffline();
      return _Outcome.stopAll;
    } on BackupNetworkTimeoutException catch (e) {
      await _transientFailure(entry, doc, e.userMessage);
      onOffline();
      return _Outcome.stopAll;
    } on BackupDriveUnavailableException catch (e) {
      await _transientFailure(entry, doc, e.userMessage);
      onOffline();
      return _Outcome.stopAll;
    } catch (e) {
      final message = e is BackupException
          ? e.userMessage
          : 'Não foi possível enviar o arquivo.';
      await _transientFailure(entry, doc, message);
      onFailed(message);
      return _Outcome.done;
    }
  }

  /// Envia o arquivo excluído para a lixeira do Drive.
  Future<_Outcome> _processDelete(
    DocumentQueueEntry entry,
    ClientDocument doc,
  ) async {
    final fileId = doc.driveFileId;
    try {
      if (fileId != null) await _drive.trashFile(fileId);
      await _repository.markDeleted(queueId: entry.id, documentId: doc.id);
      return _Outcome.done;
    } on BackupNotAuthenticatedException {
      return _Outcome.stopAll;
    } on BackupAuthCancelledException {
      return _Outcome.stopAll;
    } on BackupAuthInvalidException {
      return _Outcome.stopAll;
    } catch (e) {
      final message = e is BackupException
          ? e.userMessage
          : 'Não foi possível excluir o arquivo no Drive.';
      await _transientFailure(entry, doc, message);
      return e is BackupException ? _Outcome.stopAll : _Outcome.done;
    }
  }

  Future<void> _transientFailure(
    DocumentQueueEntry entry,
    ClientDocument doc,
    String message,
  ) {
    final attempt = entry.attemptCount + 1;
    if (DocumentSyncBackoff.shouldGiveUp(attempt)) {
      return _fail(entry, doc, message, permanent: true);
    }
    return _repository.markUploadFailed(
      queueId: entry.id,
      documentId: doc.id,
      error: message,
      permanent: false,
      nextAttemptAt: _now().add(DocumentSyncBackoff.delayFor(attempt)),
    );
  }

  Future<void> _fail(
    DocumentQueueEntry entry,
    ClientDocument doc,
    String message, {
    required bool permanent,
  }) {
    return _repository.markUploadFailed(
      queueId: entry.id,
      documentId: doc.id,
      error: message,
      permanent: permanent,
    );
  }

  /// Apaga a cópia local depois do upload confirmado. Falha ao apagar não
  /// compromete o envio (o arquivo já está no Drive).
  Future<void> _deleteCache(String? path) async {
    if (path == null) return;
    try {
      final f = File(path);
      if (await f.exists()) await f.delete();
    } catch (_) {}
  }
}
