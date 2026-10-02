import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../ordemServico/presentation/core/theme.dart';
import '../../../ordemServico/presentation/widgets/components/custom_btn.dart';
import '../../domain/entities/backup_status.dart';
import '../../domain/provider/backup_providers.dart';
import '../backup_view_model.dart';
import 'backup_list_page.dart';

class BackupPage extends ConsumerStatefulWidget {
  const BackupPage({super.key});

  @override
  ConsumerState<BackupPage> createState() => _BackupPageState();
}

class _BackupPageState extends ConsumerState<BackupPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref.read(backupInitProvider.future);
      if (mounted) {
        await ref.read(backupViewModelProvider).loadInitialState();
      }
    });
  }

  String _formatDateTime(DateTime date) {
    final local = date.toLocal();
    final data =
        '${local.day.toString().padLeft(2, '0')}/${local.month.toString().padLeft(2, '0')}/${local.year}';
    final hora =
        '${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
    return '$data às $hora';
  }

  @override
  Widget build(BuildContext context) {
    final init = ref.watch(backupInitProvider);
    final viewModel = ref.watch(backupViewModelProvider);

    return Scaffold(
      backgroundColor: AppColors.lightGray,
      appBar: AppBar(title: const Text('Backup e Restauração')),
      body: init.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Erro ao iniciar o Google Sign-In: $error'),
          ),
        ),
        data: (_) => _buildContent(context, viewModel),
      ),
    );
  }

  Widget _buildContent(BuildContext context, BackupViewModel viewModel) {
    final conectado = viewModel.accountEmail != null;

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _buildSectionTitle('Google Drive'),
        const SizedBox(height: 12),
        _buildConnectionCard(viewModel, conectado),
        if (viewModel.errorMessage != null) ...[
          const SizedBox(height: 16),
          _buildErrorBanner(viewModel.errorMessage!),
        ],
        if (conectado) ...[
          const SizedBox(height: 32),
          _buildSectionTitle('Último backup'),
          const SizedBox(height: 12),
          _buildLastBackupCard(viewModel),
          const SizedBox(height: 24),
          CustomBtn(
            text: viewModel.status == BackupStatus.creating
                ? 'Enviando backup...'
                : 'Fazer backup agora',
            enabled: !viewModel.isBusy,
            onTap: () => viewModel.createBackup(),
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: viewModel.isBusy
                ? null
                : () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const BackupListPage()),
                    ),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(56),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            child: const Text('Ver backups'),
          ),
          const SizedBox(height: 32),
          TextButton(
            onPressed: viewModel.isBusy
                ? null
                : () async {
                    final confirmou = await _confirmarDesconexao(context);
                    if (confirmou == true) {
                      await viewModel.disconnect();
                    }
                  },
            child: Text('Desconectar Google Drive',
                style: TextStyle(color: AppColors.error)),
          ),
        ],
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.textDark,
        letterSpacing: 0.3,
      ),
    );
  }

  Widget _buildConnectionCard(BackupViewModel viewModel, bool conectado) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.mediumGray.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(
            conectado ? Icons.check_circle : Icons.cloud_off,
            color: conectado ? AppColors.success : AppColors.textGray,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              conectado
                  ? 'Conectado como ${viewModel.accountEmail}'
                  : 'Não conectado',
              style: TextStyle(
                  fontWeight: FontWeight.w600, color: AppColors.textDark),
            ),
          ),
          if (!conectado)
            TextButton(
              onPressed: viewModel.status == BackupStatus.authenticating
                  ? null
                  : () => viewModel.connect(),
              child: viewModel.status == BackupStatus.authenticating
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Conectar'),
            ),
        ],
      ),
    );
  }

  Widget _buildLastBackupCard(BackupViewModel viewModel) {
    final ultimo = viewModel.lastBackup;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.mediumGray.withValues(alpha: 0.3)),
      ),
      child: Text(
        ultimo == null
            ? 'Nenhum backup realizado ainda.'
            : _formatDateTime(ultimo.createdAt),
        style: TextStyle(color: AppColors.textGray),
      ),
    );
  }

  Widget _buildErrorBanner(String message) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.error.withValues(alpha: 0.08),
        border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: AppColors.error, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(message, style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  Future<bool?> _confirmarDesconexao(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Desconectar Google Drive'),
        content: const Text(
          'Seus backups continuarão salvos no Drive, mas o aplicativo não terá mais acesso até você conectar novamente.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text('Desconectar', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}
