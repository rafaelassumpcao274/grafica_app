import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:unilith_app/features/ordemServico/presentation/core/theme.dart';

import '../../domain/entities/client_document.dart';
import '../../domain/entities/document_enums.dart';
import '../../domain/provider/documentos_providers.dart';
import 'document_tile.dart';

/// Abre a busca de documentos já cadastrados do cliente. Devolve os
/// documentos escolhidos (os que já estão na OS aparecem marcados e
/// bloqueados), ou `null` se o usuário fechar sem confirmar.
Future<List<ClientDocument>?> showDocumentPickerSheet(
  BuildContext context, {
  required String clienteId,
  required Set<int> alreadyLinked,
}) {
  return showModalBottomSheet<List<ClientDocument>>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => DocumentPickerSheet(
      clienteId: clienteId,
      alreadyLinked: alreadyLinked,
    ),
  );
}

class DocumentPickerSheet extends ConsumerStatefulWidget {
  final String clienteId;
  final Set<int> alreadyLinked;

  const DocumentPickerSheet({
    super.key,
    required this.clienteId,
    required this.alreadyLinked,
  });

  @override
  ConsumerState<DocumentPickerSheet> createState() =>
      _DocumentPickerSheetState();
}

class _DocumentPickerSheetState extends ConsumerState<DocumentPickerSheet> {
  final _searchController = TextEditingController();
  DocumentListFilter _filter = DocumentListFilter.all;
  List<ClientDocument> _documents = [];
  final Map<int, ClientDocument> _selected = {};
  bool _loading = true;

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
    setState(() => _loading = true);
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

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 0.85;

    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SizedBox(
        height: height,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => _load(),
                decoration: InputDecoration(
                  hintText: 'Buscar pelo nome do arquivo',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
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
                            final linked =
                                widget.alreadyLinked.contains(doc.id);
                            final checked =
                                linked || _selected.containsKey(doc.id);
                            return DocumentTile(
                              document: doc,
                              onTap: linked
                                  ? null
                                  : () => setState(() {
                                        if (_selected.containsKey(doc.id)) {
                                          _selected.remove(doc.id);
                                        } else {
                                          _selected[doc.id] = doc;
                                        }
                                      }),
                              trailing: Checkbox(
                                value: checked,
                                onChanged: linked
                                    ? null
                                    : (_) => setState(() {
                                          if (_selected.containsKey(doc.id)) {
                                            _selected.remove(doc.id);
                                          } else {
                                            _selected[doc.id] = doc;
                                          }
                                        }),
                              ),
                            );
                          },
                        ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _selected.isEmpty
                        ? null
                        : () => Navigator.pop(
                            context, _selected.values.toList()),
                    child: Text(_selected.isEmpty
                        ? 'Selecione arquivos'
                        : 'Adicionar à OS (${_selected.length})'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
