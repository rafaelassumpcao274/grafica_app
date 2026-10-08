import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/remote/document_drive_service.dart';
import '../../domain/entities/client_document.dart';
import '../../domain/entities/document_enums.dart';
import '../../domain/provider/documentos_providers.dart';

void _say(BuildContext context, String message) {
  ScaffoldMessenger.maybeOf(context)
    ?..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Abre o arquivo no Drive (navegador ou app do Drive). Arquivos ainda não
/// enviados não têm endereço: o usuário é avisado.
Future<void> openDocument(BuildContext context, ClientDocument doc) async {
  final fileId = doc.driveFileId;
  if (fileId == null || doc.syncStatus != DocumentSyncStatus.synced) {
    _say(context, 'O arquivo ainda não foi enviado ao Google Drive.');
    return;
  }
  final opened = await launchUrl(
    DocumentDriveService.viewUri(fileId),
    mode: LaunchMode.externalApplication,
  );
  if (!opened && context.mounted) {
    _say(context, 'Não foi possível abrir o arquivo.');
  }
}

/// Pede confirmação e exclui o documento. Devolve `true` se foi excluído.
/// O arquivo vai para a lixeira do Drive (recuperável por 30 dias).
Future<bool> confirmDeleteDocument(
  BuildContext context,
  WidgetRef ref,
  ClientDocument doc,
) async {
  final repo = await ref.read(documentRepositoryProvider.future);
  final links = await repo.linkCount(doc.id);
  if (!context.mounted) return false;

  final onDrive = doc.driveFileId != null;
  final lines = <String>[
    '"${doc.storedName}" será excluído deste cliente.',
    if (links > 0)
      links == 1
          ? 'Ele está anexado a 1 ordem de serviço e será removido dela.'
          : 'Ele está anexado a $links ordens de serviço e será removido delas.',
    if (onDrive)
      'No Google Drive o arquivo vai para a lixeira (dá para recuperar por 30 dias).',
  ];

  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Excluir arquivo?'),
      content: Text(lines.join('\n\n')),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: const Text('Excluir'),
        ),
      ],
    ),
  );
  if (ok != true) return false;

  final cachePath = await repo.requestDelete(doc.id);
  if (cachePath != null) {
    try {
      final f = File(cachePath);
      if (await f.exists()) await f.delete();
    } catch (_) {}
  }
  if (onDrive) {
    // A remoção no Drive roda em segundo plano; sem rede fica na fila.
    ref.read(documentSyncControllerProvider).run(interactive: true);
  }
  return true;
}
