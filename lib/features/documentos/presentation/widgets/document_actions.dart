import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../backup/domain/backup_exception.dart';
import '../../data/remote/document_drive_service.dart';
import '../../domain/entities/client_document.dart';
import '../../domain/entities/document_enums.dart';
import '../../../backup/domain/provider/backup_providers.dart';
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

/// Baixa (se preciso) e compartilha os arquivos pelo menu do Android
/// (WhatsApp, e-mail...). Usa a cópia local quando o envio ainda não
/// terminou; do contrário baixa do Drive para uma pasta temporária.
Future<void> shareDocuments(
  BuildContext context,
  WidgetRef ref,
  List<ClientDocument> docs,
) async {
  if (docs.isEmpty) return;
  final messenger = ScaffoldMessenger.maybeOf(context);
  void say(String m) => messenger
    ?..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(m)));

  say(docs.length == 1
      ? 'Preparando arquivo...'
      : 'Preparando ${docs.length} arquivos...');

  final drive = ref.read(documentDriveServiceProvider);
  final tmp = await getTemporaryDirectory();
  final dir = Directory('${tmp.path}/compartilhar');
  if (await dir.exists()) await dir.delete(recursive: true);
  await dir.create(recursive: true);

  final files = <XFile>[];
  try {
    var authorized = false;
    for (final doc in docs) {
      final local = doc.localPath;
      if (local != null && await File(local).exists()) {
        final copy = await File(local).copy('${dir.path}/${doc.storedName}');
        files.add(XFile(copy.path, mimeType: doc.mimeType));
        continue;
      }
      final fileId = doc.driveFileId;
      if (fileId == null) continue;
      if (!authorized) {
        await ref.read(backupInitProvider.future);
        await drive.ensureAuthorized(interactive: true);
        authorized = true;
      }
      final target = File('${dir.path}/${doc.storedName}');
      await drive.download(fileId, target);
      files.add(XFile(target.path, mimeType: doc.mimeType));
    }
  } catch (e) {
    say(e is BackupException
        ? e.userMessage
        : 'Não foi possível baixar o arquivo para compartilhar.');
    return;
  }

  if (files.isEmpty) {
    say('Nenhum arquivo disponível para compartilhar.');
    return;
  }
  messenger?.hideCurrentSnackBar();
  await SharePlus.instance.share(ShareParams(files: files));
}
