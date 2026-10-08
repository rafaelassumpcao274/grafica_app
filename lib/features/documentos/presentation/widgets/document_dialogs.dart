import 'package:flutter/material.dart';
import 'package:unilith_app/features/ordemServico/presentation/core/theme.dart';

import '../../domain/entities/client_document.dart';

enum DuplicateContentChoice { reuse, uploadAnyway, cancel }

/// Já existe, para o cliente, um arquivo com exatamente o mesmo conteúdo.
Future<DuplicateContentChoice> showDuplicateContentDialog(
  BuildContext context, {
  required ClientDocument existing,
  required String newName,
}) async {
  final choice = await showDialog<DuplicateContentChoice>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Arquivo já cadastrado'),
      content: Text(
        'O arquivo "$newName" tem o mesmo conteúdo de "${existing.storedName}", '
        'que já está nos documentos deste cliente.\n\nDeseja reutilizar o existente?',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, DuplicateContentChoice.cancel),
          child: const Text('Cancelar'),
        ),
        TextButton(
          onPressed: () =>
              Navigator.pop(ctx, DuplicateContentChoice.uploadAnyway),
          child: const Text('Enviar mesmo assim'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, DuplicateContentChoice.reuse),
          child: const Text('Reutilizar'),
        ),
      ],
    ),
  );
  return choice ?? DuplicateContentChoice.cancel;
}

/// Pergunta se o usuário aceita o nome sugerido (por conflito ou por nome
/// longo) ou prefere informar outro. Devolve `null` se cancelar.
Future<String?> showRenameDialog(
  BuildContext context, {
  required String originalName,
  required String suggestedName,
  required bool hadConflict,
  required bool wasTruncated,
}) {
  return showDialog<String>(
    context: context,
    builder: (ctx) => _RenameDialog(
      originalName: originalName,
      suggestedName: suggestedName,
      hadConflict: hadConflict,
      wasTruncated: wasTruncated,
    ),
  );
}

class _RenameDialog extends StatefulWidget {
  final String originalName;
  final String suggestedName;
  final bool hadConflict;
  final bool wasTruncated;

  const _RenameDialog({
    required this.originalName,
    required this.suggestedName,
    required this.hadConflict,
    required this.wasTruncated,
  });

  @override
  State<_RenameDialog> createState() => _RenameDialogState();
}

class _RenameDialogState extends State<_RenameDialog> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.suggestedName);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reason = widget.hadConflict
        ? 'Já existe um arquivo com este nome na pasta do cliente.'
        : 'O nome do arquivo é muito longo e foi encurtado.';

    return AlertDialog(
      title: Text(widget.hadConflict
          ? 'Arquivo com nome existente'
          : 'Nome de arquivo longo'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(reason),
          const SizedBox(height: 8),
          Text('Arquivo selecionado:',
              style: TextStyle(color: AppColors.textGray, fontSize: 12)),
          Text(widget.originalName,
              maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Salvar como',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar envio'),
        ),
        FilledButton(
          onPressed: () {
            final value = _controller.text.trim();
            Navigator.pop(context, value.isEmpty ? widget.suggestedName : value);
          },
          child: const Text('Usar este nome'),
        ),
      ],
    );
  }
}
