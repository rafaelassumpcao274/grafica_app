import '../entities/ordemservico.dart';

abstract class OrdemServicoRepository {
  Future<List<OrdemServico>> getOrdensServico();
  /// Cria a OS e devolve o ID gerado.
  Future<int> add(OrdemServico ordemServico);
  Future<void> update(OrdemServico ordemServico);
  Future<void> delete(int id);
}
