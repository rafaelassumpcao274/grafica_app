import 'package:flutter_riverpod/flutter_riverpod.dart';


import '../../data/local/app_database.dart';
import '../../data/local/repositories/ordemservico_repository_impl.dart';
import '../../domain/entities/ordemservico.dart';
import '../../domain/provider/providers.dart';
import '../../domain/repositories/ordemservico_repository.dart';




final ordemServicoProvider =
AsyncNotifierProvider<OrdemServicoNotifier, List<OrdemServico>>(
    OrdemServicoNotifier.new);


class OrdemServicoNotifier extends AsyncNotifier<List<OrdemServico>> {
  late OrdemServicoRepository repository;

  @override
  Future<List<OrdemServico>> build() async {
    repository = await ref.watch(ordemServicoRepositoryProvider.future);
    return await repository.getOrdensServico();
  }

  Future<void> loadOrdemServicos() async {
     state = AsyncValue.data(await repository.getOrdensServico());
  }


  Future<OrdemServico?> getById(int id) async {
    final ordemServicos = await repository.getOrdensServico();
    try {
      return ordemServicos.firstWhere((ordemservico) => ordemservico.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<int> add(OrdemServico ordemservico) async {
    final id = await repository.add(ordemservico);
    await loadOrdemServicos();
    return id;
  }

  Future<void> updateOS( OrdemServico ordemservico) async {
    await repository.update(ordemservico);
    await loadOrdemServicos();
  }


  Future<void> delete(int id) async {
    await repository.delete(id);
    await loadOrdemServicos();
  }
}


