import '../entities/backup_info.dart';

/// Abstração do fluxo de backup/restauração. A camada de apresentação
/// depende apenas desta interface — nunca do Google Drive diretamente.
abstract class BackupRepository {
  /// Inicia o fluxo de autenticação Google. Lança [BackupAuthCancelledException]
  /// ou [BackupAuthInvalidException] em caso de falha.
  Future<void> authenticate();

  /// Desconecta a conta Google atualmente autenticada.
  Future<void> logout();

  /// E-mail da conta autenticada, ou `null` se não autenticado.
  Future<String?> authenticatedAccountEmail();

  Future<bool> isAuthenticated();

  /// Cria um backup consistente do banco local e envia para o Drive.
  Future<BackupInfo> createBackup();

  /// Lista os backups disponíveis no Drive, do mais recente para o mais antigo.
  Future<List<BackupInfo>> listBackups();

  /// Baixa, valida e restaura o backup indicado, substituindo o banco atual.
  Future<void> restoreBackup(String backupId);

  Future<void> deleteBackup(String backupId);
}
