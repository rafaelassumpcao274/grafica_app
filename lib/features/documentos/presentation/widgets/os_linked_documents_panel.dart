import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/client_document.dart';
import '../../domain/provider/documentos_providers.dart';
import 'os_documents_section.dart';

/// Aba "Arquivos" da tela da OS: lista os arquivos vinculados e permite
/// anexar, buscar, abrir e desvincular. Cada alteração é gravada na hora
/// (a OS já existe), sem depender do botão "Salvar".
class OsLinkedDocumentsPanel extends ConsumerStatefulWidget {
  final int ordemId;
  final String? clienteId;
  final String? clienteNome;

  const OsLinkedDocumentsPanel({
    super.key,
    required this.ordemId,
    required this.clienteId,
    required this.clienteNome,
  });

  @override
  ConsumerState<OsLinkedDocumentsPanel> createState() =>
      _OsLinkedDocumentsPanelState();
}

class _OsLinkedDocumentsPanelState
    extends ConsumerState<OsLinkedDocumentsPanel> {
  List<ClientDocument> _documentos = [];
  bool _loading = true;
  String? _message;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = await ref.read(documentRepositoryProvider.future);
    final docs = await repo.listByOrdem(widget.ordemId);
    if (!mounted) return;
    setState(() {
      _documentos = docs;
      _loading = false;
    });
  }

  Future<void> _persist(List<ClientDocument> docs) async {
    final repo = await ref.read(documentRepositoryProvider.future);
    await repo.replaceLinks(
      ordemServicoId: widget.ordemId,
      documentIds: docs.map((d) => d.id).toList(),
    );
  }

  Future<void> _onAdded(List<ClientDocument> added) async {
    final ids = _documentos.map((d) => d.id).toSet();
    final merged = [..._documentos, ...added.where((d) => ids.add(d.id))];
    await _persist(merged);
    if (mounted) setState(() => _documentos = merged);
  }

  Future<void> _onRemoved(int documentId) async {
    final remaining = _documentos.where((d) => d.id != documentId).toList();
    await _persist(remaining);
    if (mounted) setState(() => _documentos = remaining);
  }

  Future<void> _refresh() async {
    if (_documentos.isEmpty) return;
    final repo = await ref.read(documentRepositoryProvider.future);
    final fresh = {
      for (final d in await repo.getByIds(_documentos.map((d) => d.id).toList()))
        d.id: d
    };
    if (!mounted) return;
    setState(() {
      _documentos = [
        for (final d in _documentos)
          if (fresh[d.id] != null) fresh[d.id]!
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        if (_message != null) ...[
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(_message!),
          ),
          const SizedBox(height: 12),
        ],
        OsDocumentsSection(
          clienteId: widget.clienteId,
          clienteNome: widget.clienteNome,
          documentos: _documentos,
          onAdded: _onAdded,
          onRemoved: _onRemoved,
          onRefresh: _refresh,
          onMessage: (m) {
            if (mounted) setState(() => _message = m);
          },
        ),
      ],
    );
  }
}
