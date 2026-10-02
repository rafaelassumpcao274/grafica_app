/// Estados possíveis do processo de backup/restauração, para a UI refletir
/// progresso e falhas ao usuário.
enum BackupStatus {
  idle,
  authenticating,
  creating,
  validating,
  uploading,
  success,
  error,
  restoring,
}
