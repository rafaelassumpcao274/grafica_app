import 'package:drift/drift.dart';

/// Histórico de eventos documentais. Não é apagado junto com vínculos nem
/// com a OS, por isso `documentId`/`ordemServicoId` não têm FK.
class DocumentEventTable extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get documentId => integer()();

  IntColumn get ordemServicoId => integer().nullable()();

  TextColumn get eventType => text()();

  TextColumn get userId => text().nullable()();

  /// JSON com detalhes. Nunca guardar tokens nem dados sensíveis.
  TextColumn get details => text().nullable()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}
