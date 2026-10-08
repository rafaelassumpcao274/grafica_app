import '../entities/client_document.dart';
import '../entities/document_enums.dart';

abstract class DocumentRepository {
  // ---------- Consulta ----------

  /// Documentos ativos (não excluídos) do cliente, do mais recente ao mais
  /// antigo. [search] filtra por nome armazenado ou original.
  Future<List<ClientDocument>> listByCliente(
    String clienteId, {
    String search = '',
    DocumentListFilter filter = DocumentListFilter.all,
  });

  Future<List<ClientDocument>> listByOrdem(int ordemServicoId);

  Future<List<ClientDocument>> getByIds(List<int> ids);

  Future<ClientDocument?> getById(int id);

  /// Nomes (armazenados) dos documentos ativos do cliente, incluindo os
  /// ainda pendentes de envio.
  Future<List<String>> storedNamesForCliente(String clienteId);

  /// Documento ativo do cliente com o mesmo conteúdo (SHA-256), se houver.
  Future<ClientDocument?> findBySha256(String clienteId, String sha256);

  Future<String?> clienteNome(String clienteId);

  // ---------- Cadastro e vínculos ----------

  /// Cria o documento como pendente de envio e enfileira o upload, tudo na
  /// mesma transação.
  Future<ClientDocument> registerLocalFile(NewLocalDocument input);

  /// Substitui os vínculos da OS pelos [documentIds] informados. Documentos
  /// removidos do vínculo continuam existindo.
  Future<void> replaceLinks({
    required int ordemServicoId,
    required List<int> documentIds,
    String? linkedBy,
  });

  Future<void> deleteLinksForOrdem(int ordemServicoId);

  // ---------- Sincronização ----------

  /// Devolve à fila os envios que ficaram "em execução" porque o app foi
  /// encerrado no meio deles. Chamar no início de cada ciclo de sincronização.
  Future<void> recoverInterrupted();

  /// Itens da fila prontos para processar agora (pendentes ou com nova
  /// tentativa vencida), do mais antigo ao mais novo.
  Future<List<DocumentQueueEntry>> dueQueueEntries(DateTime now);

  Future<DocumentFolder?> getFolder(String clienteId, String accountEmail);

  Future<DocumentFolder> saveFolder({
    required String clienteId,
    required String accountEmail,
    required String driveFolderId,
    required String folderName,
  });

  Future<void> markUploading(int queueId, int documentId);

  /// Volta o item para a fila sem contar tentativa (ex.: falta de login).
  Future<void> requeueWithoutAttempt(int queueId, int documentId,
      {String? reason});

  Future<void> markUploaded({
    required int queueId,
    required int documentId,
    required String driveFileId,
    required int folderId,
    required String storedName,
  });

  Future<void> markUploadFailed({
    required int queueId,
    required int documentId,
    required String error,
    required bool permanent,
    DateTime? nextAttemptAt,
  });

  /// Reenvia manualmente documentos em erro (zera tentativas).
  Future<void> retryFailed(List<int> documentIds);

  Future<void> updateStoredName(int documentId, String storedName);

  // ---------- Exclusão ----------

  /// Quantas OS usam o documento.
  Future<int> linkCount(int documentId);

  /// Exclui o documento. Se ainda não foi enviado, remove na hora (e devolve
  /// o caminho da cópia local para apagar); se já está no Drive, marca como
  /// "exclusão pendente" e enfileira o envio para a lixeira.
  Future<String?> requestDelete(int documentId);

  /// Conclui a exclusão remota.
  Future<void> markDeleted({required int queueId, required int documentId});

  Future<void> logEvent({
    required int documentId,
    required String eventType,
    int? ordemServicoId,
    String? details,
  });
}
