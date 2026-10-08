import 'package:drift/drift.dart';
import 'package:unilith_app/features/ordemServico/data/local/tables/clientes_table.dart';

import 'document_folder_table.dart';

/// Metadados de um arquivo do cliente. O conteúdo vive no Google Drive;
/// aqui ficam só os metadados e o estado de sincronização.
class DocumentTable extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Chave de idempotência do upload, estável e única mesmo se o banco for
  /// restaurado de um backup (o `id` inteiro pode se repetir depois disso).
  TextColumn get remoteKey => text().unique()();

  TextColumn get clienteId => text().references(ClientesTable, #id)();

  /// Nulo até a pasta remota do cliente ser criada (criação sob demanda).
  IntColumn get folderId =>
      integer().nullable().references(DocumentFolderTable, #id)();

  TextColumn get driveFileId => text().nullable()();

  TextColumn get originalName => text()();

  TextColumn get storedName => text()();

  TextColumn get extension => text().nullable()();

  TextColumn get mimeType => text()();

  IntColumn get fileSize => integer()();

  TextColumn get sha256 => text().nullable()();

  /// CLIENT_UPLOAD | INTERNAL_CREATION | CLIENT_REVISION | EXTERNAL_IMPORT
  TextColumn get sourceType =>
      text().withDefault(const Constant('EXTERNAL_IMPORT'))();

  TextColumn get documentType => text().nullable()();

  TextColumn get createdBy => text().nullable()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  /// Exclusão lógica.
  DateTimeColumn get deletedAt => dateTime().nullable()();

  /// PENDING_UPLOAD | UPLOADING | SYNCED | SYNC_ERROR | RETRY_PENDING |
  /// PENDING_DELETE | DELETED
  TextColumn get syncStatus =>
      text().withDefault(const Constant('PENDING_UPLOAD'))();

  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  /// Cópia local temporária enquanto o upload não é confirmado; apagada
  /// (e este campo zerado) depois que o Drive aceita o arquivo.
  TextColumn get localPath => text().nullable()();
}
