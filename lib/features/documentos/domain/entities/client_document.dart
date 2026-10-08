import 'document_enums.dart';

/// Metadados de um arquivo de cliente (o conteúdo vive no Google Drive).
class ClientDocument {
  final int id;
  final String remoteKey;
  final String clienteId;
  final int? folderId;
  final String? driveFileId;
  final String originalName;
  final String storedName;
  final String? extension;
  final String mimeType;
  final int fileSize;
  final String? sha256;
  final DocumentSource source;
  final String? documentType;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DocumentSyncStatus syncStatus;
  final DateTime? lastSyncedAt;
  final String? localPath;

  /// Último erro de envio (da fila), quando houver.
  final String? lastError;

  const ClientDocument({
    required this.id,
    required this.remoteKey,
    required this.clienteId,
    required this.folderId,
    required this.driveFileId,
    required this.originalName,
    required this.storedName,
    required this.extension,
    required this.mimeType,
    required this.fileSize,
    required this.sha256,
    required this.source,
    required this.documentType,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    required this.lastSyncedAt,
    required this.localPath,
    this.lastError,
  });

  bool get wasRenamed => originalName != storedName;
}

/// Dados para registrar um arquivo local novo (ainda sem envio ao Drive).
class NewLocalDocument {
  final String remoteKey;
  final String clienteId;
  final String originalName;
  final String storedName;
  final String? extension;
  final String mimeType;
  final int fileSize;
  final String? sha256;
  final DocumentSource source;
  final String localPath;
  final String? createdBy;

  const NewLocalDocument({
    required this.remoteKey,
    required this.clienteId,
    required this.originalName,
    required this.storedName,
    required this.extension,
    required this.mimeType,
    required this.fileSize,
    required this.sha256,
    required this.source,
    required this.localPath,
    this.createdBy,
  });
}

/// Pasta do cliente no Drive (referência local).
class DocumentFolder {
  final int id;
  final String clienteId;
  final String accountEmail;
  final String? driveFolderId;
  final String folderName;

  const DocumentFolder({
    required this.id,
    required this.clienteId,
    required this.accountEmail,
    required this.driveFolderId,
    required this.folderName,
  });
}

/// Item da fila de sincronização.
class DocumentQueueEntry {
  final int id;
  final int documentId;
  final String operation;
  final int attemptCount;
  final String? lastError;

  const DocumentQueueEntry({
    required this.id,
    required this.documentId,
    required this.operation,
    required this.attemptCount,
    required this.lastError,
  });
}
