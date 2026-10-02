/// Representa um backup listado no Google Drive.
class BackupInfo {
  final String id;
  final String fileName;
  final DateTime createdAt;
  final int size;
  final int databaseVersion;
  final String applicationVersion;

  const BackupInfo({
    required this.id,
    required this.fileName,
    required this.createdAt,
    required this.size,
    required this.databaseVersion,
    required this.applicationVersion,
  });
}
