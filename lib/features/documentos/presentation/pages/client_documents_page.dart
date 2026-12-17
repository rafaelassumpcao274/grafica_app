import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:unilith_app/features/ordemServico/presentation/core/theme.dart';
import 'package:unilith_app/features/ordemServico/presentation/widgets/components/custom_header_with_btn_back.dart';

import '../../domain/entities/client_document.dart';
import '../../domain/entities/document_enums.dart';
import '../../domain/provider/documentos_providers.dart';
import '../widgets/document_actions.dart';
import '../widgets/document_tile.dart';

/// Todos os arquivos de um cliente: busca, filtro, abrir, reenviar e excluir.
class ClientDocumentsPage extends ConsumerStatefulWidget {
  final String clienteId;
  final String clienteNome;

  const ClientDocumentsPage({
    super.key,
    required this.clienteId,
    required this.clienteNome,
  });

  @override
  ConsumerState<ClientDocumentsPage> createState() =>
      _ClientDocumentsPageState();
}

class _ClientDocumentsPageState extends ConsumerState<ClientDocumentsPage> {
  final _searchController = TextEditingController();
  DocumentListFilter _filter = DocumentListFilter.all;
  List<ClientDocument> _documents = [];
  bool _loading = true;
  bool _wasSyncing = false;
  bool _selecting = false;
  final Set<int> _selected = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final repo = await ref.read(documentRepositoryProvider.future);
    final docs = await repo.listByCliente(
      widget.clienteId,
      search: _searchController.text,
      filter: _filter,
    );
    if (!mounted) return;
    setState(() {
      _documents = docs;
      _loading = false;
    });
  }

  void _onSyncChanged(DocumentSyncController c) {
    final finished = _wasSyncing && !c.isRunning;
    _wasSyncing = c.isRunning;
    if (finished) _load();
  }

  Future<void> _retry(ClientDocument doc) async {
    final repo = await ref.read(documentRepositoryProvider.future);
    await repo.retryFailed([doc.id]);
    await _load();
    ref.read(documentSyncControllerProvider).run(interactive: true);
  }

  Future<void> _delete(ClientDocument doc) async {
    if (await confirmDeleteDocument(context, ref, doc)) await _load();
  }

  void _toggleSelecting() => setState(() {
        _selecting = !_selecting;
        _selected.clear();
      });

  void _toggle(ClientDocument doc) => setState(() {
        if (!_selected.remove(doc.id)) _selected.add(doc.id);
      });

  Future<void> _share() => shareDocuments(
      context, ref, _documents.where((d) => _selected.contains(d.id)).toList());

  @override
  Widget build(BuildContext context) {
    ref.listen<DocumentSyncController>(
      documentSyncControllerProvider,
      (_, next) => _onSyncChanged(next),
    );

    return Scaffold(
      backgroundColor: AppColors.lightGray,
      body: SafeArea(
        child: Column(
          children: [
            CustomHeaderWithBtnBack(text: 'Arquivos de ${widget.clienteNome}'),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => _load(),
                decoration: InputDecoration(
                  hintText: 'Buscar pelo nome do arquivo',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 12, top: 4),
                child: TextButton.icon(
                  onPressed: _documents.isEmpty ? null : _toggleSelecting,
                  icon: Icon(_selecting ? Icons.close : Icons.share_outlined),
                  label: Text(_selecting ? 'Cancelar' : 'Selecionar e compartilhar'),
                ),
              ),
            ),
            SizedBox(
              height: 52,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                children: [
                  for (final f in DocumentListFilter.values)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(f.label),
                        selected: _filter == f,
                        onSelected: (_) {
                          _filter = f;
                          _load();
                        },
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _documents.isEmpty
                      ? Center(
                          child: Text('Nenhum arquivo encontrado',
                              style: TextStyle(color: AppColors.textGray)))
                      : ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: _documents.length,
                          separatorBuilder: (_, __) => const Divider(height: 1),
                          itemBuilder: (context, index) {
                            final doc = _documents[index];
                            return DocumentTile(
                              document: doc,
                              onTap: _selecting
                                  ? () => _toggle(doc)
                                  : () => openDocument(context, doc),
                              onRetry: () => _retry(doc),
                              trailing: _selecting
                                  ? Checkbox(
                                      value: _selected.contains(doc.id),
                                      onChanged: (_) => _toggle(doc),
                                    )
                                  : IconButton(
                                      tooltip: 'Excluir',
                                      icon: const Icon(Icons.delete_outline),
                                      onPressed: () => _delete(doc),
                                    ),
                            );
                          },
                        ),
            ),
            if (_selecting)
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _selected.isEmpty ? null : _share,
                    icon: const Icon(Icons.share),
                    label: Text(_selected.isEmpty
                        ? 'Selecione arquivos'
                        : 'Compartilhar (${_selected.length})'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
