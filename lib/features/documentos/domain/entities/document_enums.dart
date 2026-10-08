/// Estado de sincronização de um documento com o Google Drive.
enum DocumentSyncStatus {
  pendingUpload('PENDING_UPLOAD'),
  uploading('UPLOADING'),
  synced('SYNCED'),
  syncError('SYNC_ERROR'),
  retryPending('RETRY_PENDING'),
  pendingDelete('PENDING_DELETE'),
  deleted('DELETED');

  final String dbValue;
  const DocumentSyncStatus(this.dbValue);

  static DocumentSyncStatus fromDb(String value) =>
      DocumentSyncStatus.values.firstWhere(
        (s) => s.dbValue == value,
        orElse: () => DocumentSyncStatus.pendingUpload,
      );

  String get label => switch (this) {
        pendingUpload => 'Pendente de envio',
        uploading => 'Enviando...',
        synced => 'Sincronizado',
        syncError => 'Erro no envio',
        retryPending => 'Nova tentativa pendente',
        pendingDelete => 'Exclusão pendente',
        deleted => 'Excluído',
      };

  /// O arquivo ainda não está confirmado no Drive.
  bool get isPending =>
      this == pendingUpload || this == uploading || this == retryPending;
}

/// Origem do arquivo.
enum DocumentSource {
  clientUpload('CLIENT_UPLOAD', 'Recebido do cliente'),
  internalCreation('INTERNAL_CREATION', 'Criado internamente'),
  clientRevision('CLIENT_REVISION', 'Revisão do cliente'),
  externalImport('EXTERNAL_IMPORT', 'Importado');

  final String dbValue;
  final String label;
  const DocumentSource(this.dbValue, this.label);

  static DocumentSource fromDb(String value) =>
      DocumentSource.values.firstWhere(
        (s) => s.dbValue == value,
        orElse: () => DocumentSource.externalImport,
      );
}

/// Filtros da busca de documentos do cliente.
enum DocumentListFilter {
  all('Todos'),
  clientReceived('Recebidos do cliente'),
  internal('Criados internamente'),
  pendingSync('Pendentes de sincronização');

  final String label;
  const DocumentListFilter(this.label);
}
