import 'package:drift/drift.dart';
import 'package:unilith_app/features/ordemServico/data/local/tables/clientes_table.dart';

/// Pasta do cliente no Google Drive. Uma por cliente e por conta Google:
/// os IDs de pasta de uma conta não existem na outra.
class DocumentFolderTable extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get clienteId => text().references(ClientesTable, #id)();

  /// E-mail da conta Google dona da pasta remota.
  TextColumn get accountEmail => text()();

  TextColumn get driveFolderId => text().nullable().unique()();

  TextColumn get folderName => text()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  TextColumn get syncStatus => text().withDefault(const Constant('SYNCED'))();

  @override
  List<Set<Column>> get uniqueKeys => [
        {clienteId, accountEmail}
      ];
}
