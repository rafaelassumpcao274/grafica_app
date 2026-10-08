import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:unilith_app/features/ordemServico/data/local/app_database.dart';

import '../../domain/entities/client_document.dart';
import '../../domain/entities/document_enums.dart';
import '../../domain/repositories/document_repository.dart';

const _kQueuePending = 'PENDING';
const _kQueueRunning = 'RUNNING';
const _kQueueError = 'ERROR';
const _kQueueDone = 'DONE';

class DocumentRepositoryImpl implements DocumentRepository {
  final AppDatabase db;

  DocumentRepositoryImpl(this.db);

  // ---------------------------------------------------------------------------
  // Mapeamento
  // ---------------------------------------------------------------------------

  ClientDocument _toEntity(DocumentTableData d, {String? lastError}) {
    return ClientDocument(
      id: d.id,
      remoteKey: d.remoteKey,
      clienteId: d.clienteId,
      folderId: d.folderId,
      driveFileId: d.driveFileId,
      originalName: d.originalName,
      storedName: d.storedName,
      extension: d.extension,
      mimeType: d.mimeType,
      fileSize: d.fileSize,
      sha256: d.sha256,
      source: DocumentSource.fromDb(d.sourceType),
      documentType: d.documentType,
      createdAt: d.createdAt,
      updatedAt: d.updatedAt,
      syncStatus: DocumentSyncStatus.fromDb(d.syncStatus),
      lastSyncedAt: d.lastSyncedAt,
      localPath: d.localPath,
      lastError: lastError,
    );
  }

  Future<List<ClientDocument>> _toEntities(List<DocumentTableData> rows) async {
    if (rows.isEmpty) return [];
    final ids = rows.map((r) => r.id).toList();

    // Último erro registrado na fila para os documentos que falharam.
    final queue = await (db.select(db.documentSyncQueueTable)
          ..where((q) => q.documentId.isIn(ids) & q.lastError.isNotNull())
          ..orderBy([(q) => OrderingTerm.asc(q.updatedAt)]))
        .get();
    final errors = <int, String>{};
    for (final q in queue) {
      errors[q.documentId] = q.lastError!;
    }

    return rows
        .map((r) => _toEntity(
              r,
              lastError: DocumentSyncStatus.fromDb(r.syncStatus) ==
                      DocumentSyncStatus.synced
                  ? null
                  : errors[r.id],
            ))
        .toList();
  }

  // ---------------------------------------------------------------------------
  // Consulta
  // ---------------------------------------------------------------------------

  @override
  Future<List<ClientDocument>> listByCliente(
    String clienteId, {
    String search = '',
    DocumentListFilter filter = DocumentListFilter.all,
  }) async {
    final query = db.select(db.documentTable)
      ..where((d) => d.clienteId.equals(clienteId) & d.deletedAt.isNull());

    final term = search.trim();
    if (term.isNotEmpty) {
      query.where((d) =>
          d.storedName.like('%$term%') | d.originalName.like('%$term%'));
    }

    switch (filter) {
      case DocumentListFilter.all:
        break;
      case DocumentListFilter.clientReceived:
        query.where((d) => d.sourceType.isIn([
              DocumentSource.clientUpload.dbValue,
              DocumentSource.clientRevision.dbValue,
            ]));
      case DocumentListFilter.internal:
        query.where(
            (d) => d.sourceType.equals(DocumentSource.internalCreation.dbValue));
      case DocumentListFilter.pendingSync:
        query.where((d) => d.syncStatus.isNotValue(
            DocumentSyncStatus.synced.dbValue));
    }

    query.orderBy([
      (d) => OrderingTerm.desc(d.createdAt),
      (d) => OrderingTerm.desc(d.id),
    ]);

    return _toEntities(await query.get());
  }

  @override
  Future<List<ClientDocument>> listByOrdem(int ordemServicoId) async {
    final query = db.select(db.documentTable).join([
      innerJoin(
        db.documentOsLinkTable,
        db.documentOsLinkTable.documentId.equalsExp(db.documentTable.id),
      ),
    ])
      ..where(db.documentOsLinkTable.ordemServicoId.equals(ordemServicoId) &
          db.documentTable.deletedAt.isNull())
      ..orderBy([OrderingTerm.asc(db.documentOsLinkTable.linkedAt)]);

    final rows = await query.map((r) => r.readTable(db.documentTable)).get();
    return _toEntities(rows);
  }

  @override
  Future<List<ClientDocument>> getByIds(List<int> ids) async {
    if (ids.isEmpty) return [];
    final rows = await (db.select(db.documentTable)
          ..where((d) => d.id.isIn(ids)))
        .get();
    return _toEntities(rows);
  }

  @override
  Future<ClientDocument?> getById(int id) async {
    final list = await getByIds([id]);
    return list.isEmpty ? null : list.first;
  }

  @override
  Future<List<String>> storedNamesForCliente(String clienteId) async {
    final rows = await (db.select(db.documentTable)
          ..where((d) => d.clienteId.equals(clienteId) & d.deletedAt.isNull()))
        .get();
    return rows.map((r) => r.storedName).toList();
  }

  @override
  Future<ClientDocument?> findBySha256(String clienteId, String sha256) async {
    final row = await (db.select(db.documentTable)
          ..where((d) =>
              d.clienteId.equals(clienteId) &
              d.sha256.equals(sha256) &
              d.deletedAt.isNull())
          ..limit(1))
        .getSingleOrNull();
    return row == null ? null : _toEntity(row);
  }

  @override
  Future<String?> clienteNome(String clienteId) async {
    final row = await (db.select(db.clientesTable)
          ..where((c) => c.id.equals(clienteId)))
        .getSingleOrNull();
    return row?.nomeEmpresa;
  }

  // ---------------------------------------------------------------------------
  // Cadastro e vínculos
  // ---------------------------------------------------------------------------

  @override
  Future<ClientDocument> registerLocalFile(NewLocalDocument input) {
    return db.transaction(() async {
      final id = await db.into(db.documentTable).insert(
            DocumentTableCompanion.insert(
              remoteKey: input.remoteKey,
              clienteId: input.clienteId,
              originalName: input.originalName,
              storedName: input.storedName,
              mimeType: input.mimeType,
              fileSize: input.fileSize,
              extension: Value(input.extension),
              sha256: Value(input.sha256),
              sourceType: Value(input.source.dbValue),
              createdBy: Value(input.createdBy),
              localPath: Value(input.localPath),
            ),
          );

      await db.into(db.documentSyncQueueTable).insert(
            DocumentSyncQueueTableCompanion.insert(
              documentId: id,
              operation: 'UPLOAD',
            ),
          );

      await logEvent(
        documentId: id,
        eventType: 'ADDED',
        details: jsonEncode({'name': input.storedName}),
      );

      final row = await (db.select(db.documentTable)
            ..where((d) => d.id.equals(id)))
          .getSingle();
      return _toEntity(row);
    });
  }

  @override
  Future<void> replaceLinks({
    required int ordemServicoId,
    required List<int> documentIds,
    String? linkedBy,
  }) {
    return db.transaction(() async {
      final existing = await (db.select(db.documentOsLinkTable)
            ..where((l) => l.ordemServicoId.equals(ordemServicoId)))
          .get();
      final existingIds = existing.map((l) => l.documentId).toSet();
      final wanted = documentIds.toSet();

      final toRemove = existingIds.difference(wanted);
      final toAdd = wanted.difference(existingIds);

      if (toRemove.isNotEmpty) {
        await (db.delete(db.documentOsLinkTable)
              ..where((l) =>
                  l.ordemServicoId.equals(ordemServicoId) &
                  l.documentId.isIn(toRemove)))
            .go();
        for (final id in toRemove) {
          await logEvent(
              documentId: id,
              eventType: 'UNLINKED',
              ordemServicoId: ordemServicoId);
        }
      }

      for (final id in toAdd) {
        await db.into(db.documentOsLinkTable).insert(
              DocumentOsLinkTableCompanion.insert(
                documentId: id,
                ordemServicoId: ordemServicoId,
                linkedBy: Value(linkedBy),
              ),
              mode: InsertMode.insertOrIgnore,
            );
        await logEvent(
            documentId: id,
            eventType: 'LINKED',
            ordemServicoId: ordemServicoId);
      }
    });
  }

  @override
  Future<void> deleteLinksForOrdem(int ordemServicoId) async {
    await (db.delete(db.documentOsLinkTable)
          ..where((l) => l.ordemServicoId.equals(ordemServicoId)))
        .go();
  }

  // ---------------------------------------------------------------------------
  // Sincronização
  // ---------------------------------------------------------------------------

  @override
  Future<void> recoverInterrupted() async {
    // Chamado no início de cada ciclo de sincronização: como só um ciclo
    // roda por vez no processo, qualquer item "em execução" é resto de um
    // envio interrompido (app fechado no meio).
    await db.transaction(() async {
      final stuck = await (db.select(db.documentSyncQueueTable)
            ..where((q) => q.status.equals(_kQueueRunning)))
          .get();
      for (final q in stuck) {
        await (db.update(db.documentSyncQueueTable)
              ..where((t) => t.id.equals(q.id)))
            .write(DocumentSyncQueueTableCompanion(
          status: const Value(_kQueuePending),
          updatedAt: Value(DateTime.now()),
        ));
        await (db.update(db.documentTable)
              ..where((d) =>
                  d.id.equals(q.documentId) &
                  d.syncStatus
                      .equals(DocumentSyncStatus.uploading.dbValue)))
            .write(DocumentTableCompanion(
          syncStatus: Value(DocumentSyncStatus.retryPending.dbValue),
        ));
      }
    });
  }

  @override
  Future<List<DocumentQueueEntry>> dueQueueEntries(DateTime now) async {
    final rows = await (db.select(db.documentSyncQueueTable)
          ..where((q) =>
              q.status.equals(_kQueuePending) &
              (q.nextAttemptAt.isNull() |
                  q.nextAttemptAt.isSmallerOrEqualValue(now)))
          ..orderBy([(q) => OrderingTerm.asc(q.id)]))
        .get();
    return rows
        .map((q) => DocumentQueueEntry(
              id: q.id,
              documentId: q.documentId,
              operation: q.operation,
              attemptCount: q.attemptCount,
              lastError: q.lastError,
            ))
        .toList();
  }

  @override
  Future<DocumentFolder?> getFolder(
      String clienteId, String accountEmail) async {
    final row = await (db.select(db.documentFolderTable)
          ..where((f) =>
              f.clienteId.equals(clienteId) &
              f.accountEmail.equals(accountEmail)))
        .getSingleOrNull();
    return row == null ? null : _folderToEntity(row);
  }

  DocumentFolder _folderToEntity(DocumentFolderTableData f) => DocumentFolder(
        id: f.id,
        clienteId: f.clienteId,
        accountEmail: f.accountEmail,
        driveFolderId: f.driveFolderId,
        folderName: f.folderName,
      );

  @override
  Future<DocumentFolder> saveFolder({
    required String clienteId,
    required String accountEmail,
    required String driveFolderId,
    required String folderName,
  }) {
    return db.transaction(() async {
      final existing = await (db.select(db.documentFolderTable)
            ..where((f) =>
                f.clienteId.equals(clienteId) &
                f.accountEmail.equals(accountEmail)))
          .getSingleOrNull();

      if (existing == null) {
        final id = await db.into(db.documentFolderTable).insert(
              DocumentFolderTableCompanion.insert(
                clienteId: clienteId,
                accountEmail: accountEmail,
                driveFolderId: Value(driveFolderId),
                folderName: folderName,
              ),
            );
        final row = await (db.select(db.documentFolderTable)
              ..where((f) => f.id.equals(id)))
            .getSingle();
        return _folderToEntity(row);
      }

      await (db.update(db.documentFolderTable)
            ..where((f) => f.id.equals(existing.id)))
          .write(DocumentFolderTableCompanion(
        driveFolderId: Value(driveFolderId),
        folderName: Value(folderName),
        updatedAt: Value(DateTime.now()),
      ));
      final row = await (db.select(db.documentFolderTable)
            ..where((f) => f.id.equals(existing.id)))
          .getSingle();
      return _folderToEntity(row);
    });
  }

  @override
  Future<void> markUploading(int queueId, int documentId) {
    return db.transaction(() async {
      await (db.update(db.documentSyncQueueTable)
            ..where((q) => q.id.equals(queueId)))
          .write(DocumentSyncQueueTableCompanion(
        status: const Value(_kQueueRunning),
        updatedAt: Value(DateTime.now()),
      ));
      await (db.update(db.documentTable)..where((d) => d.id.equals(documentId)))
          .write(DocumentTableCompanion(
        syncStatus: Value(DocumentSyncStatus.uploading.dbValue),
        updatedAt: Value(DateTime.now()),
      ));
    });
  }

  @override
  Future<void> requeueWithoutAttempt(int queueId, int documentId,
      {String? reason}) {
    return db.transaction(() async {
      await (db.update(db.documentSyncQueueTable)
            ..where((q) => q.id.equals(queueId)))
          .write(DocumentSyncQueueTableCompanion(
        status: const Value(_kQueuePending),
        lastError: Value(reason),
        updatedAt: Value(DateTime.now()),
      ));
      await (db.update(db.documentTable)..where((d) => d.id.equals(documentId)))
          .write(DocumentTableCompanion(
        syncStatus: Value(DocumentSyncStatus.pendingUpload.dbValue),
        updatedAt: Value(DateTime.now()),
      ));
    });
  }

  @override
  Future<void> markUploaded({
    required int queueId,
    required int documentId,
    required String driveFileId,
    required int folderId,
    required String storedName,
  }) {
    return db.transaction(() async {
      final now = DateTime.now();
      await (db.update(db.documentTable)..where((d) => d.id.equals(documentId)))
          .write(DocumentTableCompanion(
        driveFileId: Value(driveFileId),
        folderId: Value(folderId),
        storedName: Value(storedName),
        syncStatus: Value(DocumentSyncStatus.synced.dbValue),
        localPath: const Value(null),
        lastSyncedAt: Value(now),
        updatedAt: Value(now),
      ));
      await (db.update(db.documentSyncQueueTable)
            ..where((q) => q.id.equals(queueId)))
          .write(DocumentSyncQueueTableCompanion(
        status: const Value(_kQueueDone),
        lastError: const Value(null),
        nextAttemptAt: const Value(null),
        updatedAt: Value(now),
      ));
      await logEvent(documentId: documentId, eventType: 'UPLOADED');
    });
  }

  @override
  Future<void> markUploadFailed({
    required int queueId,
    required int documentId,
    required String error,
    required bool permanent,
    DateTime? nextAttemptAt,
  }) {
    return db.transaction(() async {
      final queue = await (db.select(db.documentSyncQueueTable)
            ..where((q) => q.id.equals(queueId)))
          .getSingle();
      final now = DateTime.now();

      await (db.update(db.documentSyncQueueTable)
            ..where((q) => q.id.equals(queueId)))
          .write(DocumentSyncQueueTableCompanion(
        status: Value(permanent ? _kQueueError : _kQueuePending),
        attemptCount: Value(queue.attemptCount + 1),
        lastError: Value(error),
        nextAttemptAt: Value(permanent ? null : nextAttemptAt),
        updatedAt: Value(now),
      ));
      await (db.update(db.documentTable)..where((d) => d.id.equals(documentId)))
          .write(DocumentTableCompanion(
        syncStatus: Value(permanent
            ? DocumentSyncStatus.syncError.dbValue
            : DocumentSyncStatus.retryPending.dbValue),
        updatedAt: Value(now),
      ));
      await logEvent(
        documentId: documentId,
        eventType: 'SYNC_FAILED',
        details: jsonEncode({'permanent': permanent, 'error': error}),
      );
    });
  }

  @override
  Future<void> retryFailed(List<int> documentIds) {
    return db.transaction(() async {
      for (final id in documentIds) {
        final updated = await (db.update(db.documentSyncQueueTable)
              ..where((q) =>
                  q.documentId.equals(id) & q.status.equals(_kQueueError)))
            .write(DocumentSyncQueueTableCompanion(
          status: const Value(_kQueuePending),
          attemptCount: const Value(0),
          nextAttemptAt: const Value(null),
          updatedAt: Value(DateTime.now()),
        ));
        if (updated == 0) {
          final pending = await (db.select(db.documentSyncQueueTable)
                ..where((q) =>
                    q.documentId.equals(id) &
                    q.status.isIn([_kQueuePending, _kQueueRunning])))
              .get();
          if (pending.isEmpty) {
            await db.into(db.documentSyncQueueTable).insert(
                  DocumentSyncQueueTableCompanion.insert(
                    documentId: id,
                    operation: 'UPLOAD',
                  ),
                );
          }
        }
        await (db.update(db.documentTable)
              ..where((d) =>
                  d.id.equals(id) &
                  d.syncStatus.isIn([
                    DocumentSyncStatus.syncError.dbValue,
                    DocumentSyncStatus.retryPending.dbValue,
                  ])))
            .write(DocumentTableCompanion(
          syncStatus: Value(DocumentSyncStatus.pendingUpload.dbValue),
          updatedAt: Value(DateTime.now()),
        ));
      }
    });
  }

  @override
  Future<void> updateStoredName(int documentId, String storedName) async {
    await (db.update(db.documentTable)..where((d) => d.id.equals(documentId)))
        .write(DocumentTableCompanion(
      storedName: Value(storedName),
      updatedAt: Value(DateTime.now()),
    ));
    await logEvent(
      documentId: documentId,
      eventType: 'RENAMED',
      details: jsonEncode({'name': storedName}),
    );
  }

  @override
  Future<int> linkCount(int documentId) async {
    final rows = await (db.select(db.documentOsLinkTable)
          ..where((l) => l.documentId.equals(documentId)))
        .get();
    return rows.length;
  }

  @override
  Future<String?> requestDelete(int documentId) {
    return db.transaction(() async {
      final doc = await (db.select(db.documentTable)
            ..where((d) => d.id.equals(documentId)))
          .getSingleOrNull();
      if (doc == null || doc.deletedAt != null) return null;

      final now = DateTime.now();
      final onDrive = doc.driveFileId != null;

      // Sai de qualquer OS e cancela envios ainda não concluídos.
      await (db.delete(db.documentOsLinkTable)
            ..where((l) => l.documentId.equals(documentId)))
          .go();
      await (db.update(db.documentSyncQueueTable)
            ..where((q) =>
                q.documentId.equals(documentId) &
                q.status.isIn([_kQueuePending, _kQueueRunning, _kQueueError])))
          .write(DocumentSyncQueueTableCompanion(
        status: const Value(_kQueueDone),
        updatedAt: Value(now),
      ));

      if (onDrive) {
        await (db.update(db.documentTable)
              ..where((d) => d.id.equals(documentId)))
            .write(DocumentTableCompanion(
          syncStatus: Value(DocumentSyncStatus.pendingDelete.dbValue),
          deletedAt: Value(now),
          updatedAt: Value(now),
        ));
        await db.into(db.documentSyncQueueTable).insert(
              DocumentSyncQueueTableCompanion.insert(
                documentId: documentId,
                operation: 'DELETE',
              ),
            );
      } else {
        await (db.update(db.documentTable)
              ..where((d) => d.id.equals(documentId)))
            .write(DocumentTableCompanion(
          syncStatus: Value(DocumentSyncStatus.deleted.dbValue),
          deletedAt: Value(now),
          updatedAt: Value(now),
          localPath: const Value(null),
        ));
      }
      await logEvent(documentId: documentId, eventType: 'DELETED');
      return doc.localPath;
    });
  }

  @override
  Future<void> markDeleted({required int queueId, required int documentId}) {
    return db.transaction(() async {
      final now = DateTime.now();
      await (db.update(db.documentTable)..where((d) => d.id.equals(documentId)))
          .write(DocumentTableCompanion(
        syncStatus: Value(DocumentSyncStatus.deleted.dbValue),
        updatedAt: Value(now),
      ));
      await (db.update(db.documentSyncQueueTable)
            ..where((q) => q.id.equals(queueId)))
          .write(DocumentSyncQueueTableCompanion(
        status: const Value(_kQueueDone),
        lastError: const Value(null),
        nextAttemptAt: const Value(null),
        updatedAt: Value(now),
      ));
    });
  }

  @override
  Future<void> logEvent({
    required int documentId,
    required String eventType,
    int? ordemServicoId,
    String? details,
  }) async {
    await db.into(db.documentEventTable).insert(
          DocumentEventTableCompanion.insert(
            documentId: documentId,
            eventType: eventType,
            ordemServicoId: Value(ordemServicoId),
            details: Value(details),
          ),
        );
  }
}
