/// Erros do módulo de documentos que não são de rede/autenticação (esses
/// continuam sendo `BackupException`, vindos do `GoogleDriveService`
/// compartilhado). Cada um traz uma mensagem pronta para o usuário.
class DocumentException implements Exception {
  final String userMessage;
  final Object? cause;

  const DocumentException(this.userMessage, [this.cause]);

  @override
  String toString() => 'DocumentException: $userMessage (cause: $cause)';
}

class DocumentQuotaExceededException extends DocumentException {
  const DocumentQuotaExceededException([Object? cause])
      : super(
            'Não há espaço suficiente no Google Drive. O arquivo foi mantido no aparelho.',
            cause);
}

class DocumentTooLargeException extends DocumentException {
  const DocumentTooLargeException(int maxBytes)
      : super(
            'O arquivo excede o limite de ${maxBytes ~/ (1024 * 1024)} MB para envio.');
}

class DocumentFileMissingException extends DocumentException {
  const DocumentFileMissingException([Object? cause])
      : super('O arquivo local não foi encontrado no aparelho.', cause);
}
