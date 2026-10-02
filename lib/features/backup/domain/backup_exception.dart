/// Erros do fluxo de backup/restauração. Cada subtipo carrega uma
/// [userMessage] compreensível para exibir na UI, além da causa técnica
/// original para diagnóstico (log).
sealed class BackupException implements Exception {
  final String userMessage;
  final Object? cause;

  const BackupException(this.userMessage, [this.cause]);

  @override
  String toString() => 'BackupException: $userMessage (cause: $cause)';
}

// ===================== Google / autenticação =====================

class BackupAuthCancelledException extends BackupException {
  const BackupAuthCancelledException([Object? cause])
      : super('Login com o Google cancelado.', cause);
}

class BackupAuthInvalidException extends BackupException {
  const BackupAuthInvalidException([Object? cause])
      : super('Não foi possível autenticar com o Google. Tente novamente.',
            cause);
}

class BackupNotAuthenticatedException extends BackupException {
  const BackupNotAuthenticatedException([Object? cause])
      : super('Conecte sua conta Google para continuar.', cause);
}

class BackupDriveUnavailableException extends BackupException {
  const BackupDriveUnavailableException([Object? cause])
      : super(
            'O Google Drive está indisponível no momento. Tente novamente mais tarde.',
            cause);
}

// ===================== Rede =====================

class BackupNoConnectionException extends BackupException {
  const BackupNoConnectionException([Object? cause])
      : super('Sem conexão com a internet. Tente novamente quando estiver online.',
            cause);
}

class BackupNetworkTimeoutException extends BackupException {
  const BackupNetworkTimeoutException([Object? cause])
      : super('A operação demorou demais e foi cancelada. Tente novamente.',
            cause);
}

// ===================== SQLite =====================

class BackupDatabaseNotFoundException extends BackupException {
  const BackupDatabaseNotFoundException([Object? cause])
      : super('Banco de dados local não encontrado.', cause);
}

class BackupIntegrityCheckFailedException extends BackupException {
  const BackupIntegrityCheckFailedException([Object? cause])
      : super(
            'O banco de dados está corrompido e o backup foi cancelado para sua segurança.',
            cause);
}

// ===================== Arquivo / formato =====================

class BackupFileCorruptedException extends BackupException {
  const BackupFileCorruptedException([Object? cause])
      : super('O arquivo de backup está corrompido ou incompleto.', cause);
}

class BackupIncompatibleVersionException extends BackupException {
  const BackupIncompatibleVersionException([Object? cause])
      : super('Este backup não é compatível com a versão atual do aplicativo.',
            cause);
}

class BackupInsufficientStorageException extends BackupException {
  const BackupInsufficientStorageException([Object? cause])
      : super('Espaço insuficiente no dispositivo para concluir a operação.',
            cause);
}

class BackupUnknownException extends BackupException {
  const BackupUnknownException([Object? cause])
      : super('Ocorreu um erro inesperado. Tente novamente.', cause);
}
