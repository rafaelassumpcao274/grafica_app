import 'package:drift/drift.dart';

import 'document_table.dart';

/// Fila persistente de operações remotas, recuperável após o app ser
/// encerrado no meio de um envio.
class DocumentSyncQueueTable extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get documentId => integer().references(DocumentTable, #id)();

  /// UPLOAD (demais operações em etapas futuras).
  TextColumn get operation => text()();

  TextColumn get payload => text().withDefault(const Constant('{}'))();

  /// PENDING | RUNNING | ERROR | DONE
  TextColumn get status => text().withDefault(const Constant('PENDING'))();

  IntColumn get attemptCount => integer().withDefault(const Constant(0))();

  TextColumn get lastError => text().nullable()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get nextAttemptAt => dateTime().nullable()();
}
