import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../ordemServico/presentation/core/theme.dart';
import '../../domain/entities/backup_info.dart';
import '../../domain/provider/backup_providers.dart';
import '../backup_view_model.dart';

class BackupListPage extends ConsumerWidget {
  const BackupListPage({super.key});

  String _formatDateTime(DateTime date) {
    final local = date.toLocal();
    final data =
        '${local.day.toString().padLeft(2, '0')}/${local.month.toString().padLeft(2, '0')}/${local.year}';
    final hora =
        '${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
    return '$data às $hora';
  }

  String _formatSize(int bytes) {
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(0)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(backupViewModelProvider);

    return Scaffold(
      backgroundColor: AppColors.lightGray,
      appBar: AppBar(
        title: const Text('Backups disponíveis'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed:
                viewModel.isBusy ? null : () => viewModel.refreshBackups(),
          ),
        ],
      ),
      body: viewModel.backups.isEmpty
          ? const Center(child: Text('Nenhum backup encontrado'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: viewModel.backups.length,
              itemBuilder: (context, index) {
                final backup = viewModel.backups[index];
                return _buildBackupCard(context, ref, viewModel, backup);
              },
            ),
    );
  }

  Widget _buildBackupCard(
    BuildContext context,
    WidgetRef ref,
    BackupViewModel viewModel,
    BackupInfo backup,
  ) {
    return Card(
      color: AppColors.white,
      margin: const EdgeInsets.only(bottom: 8),
      elevation: AppShadows.elevation(2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _formatDateTime(backup.createdAt),
              style: TextStyle(
                  fontWeight: FontWeight.w700, color: AppColors.textDark),
            ),
            const SizedBox(height: 4),
            Text(
              _formatSize(backup.size),
              style: TextStyle(color: AppColors.textGray, fontSize: 12),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: viewModel.isBusy
                      ? null
                      : () => _confirmarExclusao(context, viewModel, backup),
                  child: Text('Excluir',
                      style: TextStyle(color: AppColors.error)),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: viewModel.isBusy
                      ? null
                      : () => _confirmarRestauracao(context, viewModel, backup),
                  child: const Text('Restaurar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmarRestauracao(
    BuildContext context,
    BackupViewModel viewModel,
    BackupInfo backup,
  ) async {
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Restaurar backup?'),
        content: Text(
          'Os dados atuais do aplicativo serão substituídos pelos dados deste backup.\n\n'
          'Backup: ${_formatDateTime(backup.createdAt)}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Restaurar'),
          ),
        ],
      ),
    );

    if (confirmou != true || !context.mounted) return;

    final sucesso = await viewModel.restoreBackup(backup.id);

    if (!context.mounted) return;

    if (sucesso) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Backup restaurado com sucesso!')),
      );
      Navigator.pop(context);
    } else if (viewModel.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(viewModel.errorMessage!)),
      );
    }
  }

  Future<void> _confirmarExclusao(
    BuildContext context,
    BackupViewModel viewModel,
    BackupInfo backup,
  ) async {
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Excluir backup'),
        content: Text(
          'Tem certeza que deseja excluir o backup de ${_formatDateTime(backup.createdAt)}? '
          'Essa ação não pode ser desfeita.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text('Excluir', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );

    if (confirmou == true) {
      await viewModel.deleteBackup(backup.id);
    }
  }
}
