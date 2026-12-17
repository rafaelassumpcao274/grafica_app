import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:unilith_app/features/ordemServico/presentation/core/theme.dart';

import '../../data/document_intake_service.dart';
import '../../domain/document_exception.dart';
import '../../domain/entities/client_document.dart';
import '../../domain/entities/document_enums.dart';
import '../../domain/provider/documentos_providers.dart';
import '../../../backup/domain/backup_exception.dart';
import 'document_actions.dart';
import 'document_dialogs.dart';
import 'document_picker_sheet.dart';
import 'document_tile.dart';

/// Seção "Documentos do cliente" da tela de Ordem de Serviço. Não conhece
/// o view model da OS: recebe os dados e devolve as ações por callbacks.
class OsDocumentsSection extends ConsumerStatefulWidget {
  final String? clienteId;
  final String? clienteNome;
  final List<ClientDocument> documentos;
  final void Function(List<ClientDocument> adicionados) onAdded;
  final void Function(int documentId) onRemoved;
  final Future<void> Function() onRefresh;

  /// Quando informado, recebe os avisos (progresso, erros) em vez de usar
  /// SnackBar — útil dentro de um bottom sheet, onde o SnackBar ficaria
  /// escondido atrás dele.
  final void Function(String message)? onMessage;

  const OsDocumentsSection({
    super.key,
    required this.clienteId,
    required this.clienteNome,
    required this.documentos,
    required this.onAdded,
    required this.onRemoved,
    required this.onRefresh,
    this.onMessage,
  });

  @override
  ConsumerState<OsDocumentsSection> createState() => _OsDocumentsSectionState();
}

class _OsDocumentsSectionState extends ConsumerState<OsDocumentsSection> {
  bool _busy = false;
  bool _wasSyncing = false;
  bool _selecting = false;
  final Set<int> _selected = {};

  void _snack(String message) {
    if (!mounted) return;
    final onMessage = widget.onMessage;
    if (onMessage != null) {
      onMessage(message);
      return;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  /// Dispara um ciclo de envio a partir de uma ação do usuário (pode abrir
  /// o login do Google, reaproveitando a conta do backup).
  void _syncNow() {
    unawaited(ref.read(documentSyncControllerProvider).run(interactive: true));
  }

  void _onSyncChanged(DocumentSyncController controller) {
    final finished = _wasSyncing && !controller.isRunning;
    _wasSyncing = controller.isRunning;
    if (!finished) return;

    widget.onRefresh();
    final r = controller.lastResult;
    if (r.message != null) {
      _snack(r.message!);
    } else if (r.needsAuthentication) {
      _snack('Arquivos pendentes: conecte sua conta Google para enviá-los.');
    } else if (r.offline) {
      _snack('Sem conexão. Os arquivos serão enviados quando houver internet.');
    } else if (r.uploaded > 0) {
      _snack(r.uploaded == 1
          ? '1 arquivo enviado ao Google Drive.'
          : '${r.uploaded} arquivos enviados ao Google Drive.');
    }
  }

  Future<void> _pickAndAdd() async {
    final clienteId = widget.clienteId;
    if (clienteId == null || _busy) return;

    final picked = await FilePicker.pickFiles();
    if (picked.isEmpty || !mounted) return;

    setState(() => _busy = true);
    final added = <ClientDocument>[];
    try {
      final intake = await ref.read(documentIntakeServiceProvider.future);

      for (final f in picked) {
        final path = f.path;
        if (path == null) continue;
        if (!mounted) return;

        try {
          final prepared = await intake.prepare(
            clienteId,
            PickedLocalFile(
                path: path, name: f.name, size: await f.length() ?? 0),
          );

          if (prepared.sameContent != null) {
            if (!mounted) return;
            final choice = await showDuplicateContentDialog(
              context,
              existing: prepared.sameContent!,
              newName: f.name,
            );
            if (choice == DuplicateContentChoice.cancel) continue;
            if (choice == DuplicateContentChoice.reuse) {
              added.add(prepared.sameContent!);
              continue;
            }
          }

          String? chosenName;
          final r = prepared.resolution;
          if (r.hadConflict || r.wasTruncated) {
            if (!mounted) return;
            chosenName = await showRenameDialog(
              context,
              originalName: f.name,
              suggestedName: r.name,
              hadConflict: r.hadConflict,
              wasTruncated: r.wasTruncated,
            );
            if (chosenName == null) continue; // usuário cancelou o envio
          }

          added.add(await intake.commit(clienteId, prepared,
              chosenName: chosenName));
        } on DocumentException catch (e) {
          _snack('${f.name}: ${e.userMessage}');
        }
      }
    } catch (e) {
      final message = e is DocumentException
          ? e.userMessage
          : e is BackupException
              ? e.userMessage
              : 'Não foi possível adicionar o arquivo.';
      _snack(message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }

    if (added.isNotEmpty && mounted) {
      widget.onAdded(added);
      if (added.any((d) => d.syncStatus.isPending)) _syncNow();
    }
  }

  Future<void> _searchExisting() async {
    final clienteId = widget.clienteId;
    if (clienteId == null) return;
    final chosen = await showDocumentPickerSheet(
      context,
      clienteId: clienteId,
      alreadyLinked: widget.documentos.map((d) => d.id).toSet(),
    );
    if (chosen != null && chosen.isNotEmpty && mounted) {
      widget.onAdded(chosen);
    }
  }

  void _toggleSelecting() => setState(() {
        _selecting = !_selecting;
        _selected.clear();
      });

  void _toggle(int id) => setState(() {
        if (!_selected.remove(id)) _selected.add(id);
      });

  Future<void> _share() => shareDocuments(context, ref,
      widget.documentos.where((d) => _selected.contains(d.id)).toList());

  Future<void> _retry(ClientDocument doc) async {
    final repo = await ref.read(documentRepositoryProvider.future);
    await repo.retryFailed([doc.id]);
    await widget.onRefresh();
    _syncNow();
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(documentSyncControllerProvider);
    ref.listen<DocumentSyncController>(
      documentSyncControllerProvider,
      (_, next) => _onSyncChanged(next),
    );

    final hasClient = widget.clienteId != null;
    final pendentes = widget.documentos
        .where((d) => d.syncStatus == DocumentSyncStatus.pendingUpload ||
            d.syncStatus == DocumentSyncStatus.retryPending)
        .length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.mediumGray.withValues(alpha: 0.3)),
        boxShadow: AppShadows.of([
          BoxShadow(
            color: AppColors.primaryBlue.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ]),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!hasClient)
            Text(
              'Selecione o cliente para anexar arquivos a esta OS.',
              style: TextStyle(color: AppColors.textGray),
            )
          else ...[
            Text(
              'Cliente: ${widget.clienteNome ?? ''}',
              style: TextStyle(color: AppColors.textGray, fontSize: 13),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _busy ? null : _pickAndAdd,
                    icon: _busy
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.upload_file),
                    label: const Text('Adicionar arquivo'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _busy ? null : _searchExisting,
                    icon: const Icon(Icons.search),
                    label: const Text('Buscar arquivos'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (widget.documentos.isNotEmpty)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: _toggleSelecting,
                  icon: Icon(_selecting ? Icons.close : Icons.share_outlined),
                  label: Text(
                      _selecting ? 'Cancelar' : 'Selecionar e compartilhar'),
                ),
              ),
            if (widget.documentos.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text('Nenhum arquivo anexado.',
                    style: TextStyle(color: AppColors.textGray)),
              )
            else
              for (final doc in widget.documentos) ...[
                const Divider(height: 1),
                DocumentTile(
                  document: doc,
                  onTap: _selecting
                      ? () => _toggle(doc.id)
                      : () => openDocument(context, doc),
                  onRetry: () => _retry(doc),
                  trailing: _selecting
                      ? Checkbox(
                          value: _selected.contains(doc.id),
                          onChanged: (_) => _toggle(doc.id),
                        )
                      : IconButton(
                          tooltip: 'Remover da OS (o arquivo continua no Drive)',
                          icon: const Icon(Icons.close),
                          onPressed: () => widget.onRemoved(doc.id),
                        ),
                ),
              ],
            if (_selecting)
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _selected.isEmpty ? null : _share,
                  icon: const Icon(Icons.share),
                  label: Text(_selected.isEmpty
                      ? 'Selecione arquivos'
                      : 'Compartilhar (${_selected.length})'),
                ),
              ),
            if (pendentes > 0)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: controller.isRunning ? null : _syncNow,
                  icon: const Icon(Icons.cloud_upload_outlined),
                  label: Text(pendentes == 1
                      ? 'Enviar 1 pendente agora'
                      : 'Enviar $pendentes pendentes agora'),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
