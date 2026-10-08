import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:unilith_app/features/ordemServico/presentation/core/theme.dart';

import '../../domain/entities/client_document.dart';
import '../../domain/provider/documentos_providers.dart';
import 'os_documents_section.dart';

/// Etapa "depois de salvar": pergunta se o usuário quer anexar arquivos à
/// OS que acabou de ser salva. Os envios só começam aqui, com a OS já
/// gravada — nada é enviado ao Drive enquanto ela ainda está sendo
/// preenchida.
Future<void> showDocumentsStepSheet(
  BuildContext context, {
  required int ordemId,
  required String clienteId,
  required String clienteNome,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => DocumentsStepSheet(
      ordemId: ordemId,
      clienteId: clienteId,
      clienteNome: clienteNome,
    ),
  );
}

class DocumentsStepSheet extends ConsumerStatefulWidget {
  final int ordemId;
  final String clienteId;
  final String clienteNome;

  const DocumentsStepSheet({
    super.key,
    required this.ordemId,
    required this.clienteId,
    required this.clienteNome,
  });

  @override
  ConsumerState<DocumentsStepSheet> createState() => _DocumentsStepSheetState();
}

class _DocumentsStepSheetState extends ConsumerState<DocumentsStepSheet> {
  List<ClientDocument> _documentos = [];
  bool _loading = true;
  bool _expanded = false;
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
      // OS que já tem arquivos abre direto na lista; as novas perguntam antes.
      _expanded = docs.isNotEmpty;
      _loading = false;
    });
  }

  /// Grava os vínculos na hora: a OS já existe, então cada alteração vale
  /// imediatamente (fechar o sheet não perde nada).
  Future<void> _persistLinks(List<ClientDocument> docs) async {
    final repo = await ref.read(documentRepositoryProvider.future);
    await repo.replaceLinks(
      ordemServicoId: widget.ordemId,
      documentIds: docs.map((d) => d.id).toList(),
    );
  }

  Future<void> _onAdded(List<ClientDocument> added) async {
    final ids = _documentos.map((d) => d.id).toSet();
    final merged = [..._documentos, ...added.where((d) => ids.add(d.id))];
    await _persistLinks(merged);
    if (mounted) setState(() => _documentos = merged);
  }

  Future<void> _onRemoved(int documentId) async {
    final remaining = _documentos.where((d) => d.id != documentId).toList();
    await _persistLinks(remaining);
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
    final maxHeight = MediaQuery.of(context).size.height * 0.9;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: SafeArea(
        child: _loading
            ? const SizedBox(
                height: 160, child: Center(child: CircularProgressIndicator()))
            : SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  20,
                  4,
                  20,
                  20 + MediaQuery.of(context).viewInsets.bottom,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.check_circle, color: AppColors.success),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Ordem de serviço #${widget.ordemId} salva',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (!_expanded) ...[
                      Text(
                        'Deseja anexar arquivos a esta ordem de serviço?\n'
                        'Eles ficam guardados na pasta de ${widget.clienteNome} '
                        'no Google Drive.',
                        style: TextStyle(color: AppColors.textGray),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Agora não'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton(
                              onPressed: () =>
                                  setState(() => _expanded = true),
                              child: const Text('Anexar arquivos'),
                            ),
                          ),
                        ],
                      ),
                    ] else ...[
                      if (_message != null) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.primaryBlue.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(_message!,
                              style: TextStyle(color: AppColors.textDark)),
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
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Concluir'),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
      ),
    );
  }
}
