import 'package:drift/drift.dart';
import 'package:unilith_app/features/ordemServico/data/local/tables/ordemservico_table.dart';

import 'document_table.dart';

/// Vínculo N:N entre documentos e Ordens de Serviço. Remover o vínculo
/// nunca apaga o documento (nem o arquivo no Drive).
class DocumentOsLinkTable extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get documentId => integer().references(DocumentTable, #id)();

  IntColumn get ordemServicoId =>
      integer().references(OrdemServicoTable, #id)();

  DateTimeColumn get linkedAt =>
      dateTime().withDefault(currentDateAndTime)();

  TextColumn get linkedBy => text().nullable()();

  TextColumn get purpose => text().nullable()();

  /// Reservado para o fluxo de aprovação (etapa posterior).
  TextColumn get approvalStatus =>
      text().withDefault(const Constant('NONE'))();

  TextColumn get notes => text().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {documentId, ordemServicoId}
      ];
}
