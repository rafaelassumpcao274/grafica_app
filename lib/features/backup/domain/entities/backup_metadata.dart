/// Metadados gravados dentro de cada backup (`metadata.json`), usados para
/// validar compatibilidade antes de restaurar.
class BackupMetadata {
  static const int currentFormatVersion = 1;

  final int formatVersion;
  final int databaseVersion;
  final DateTime createdAt;
  final String applicationVersion;

  const BackupMetadata({
    required this.formatVersion,
    required this.databaseVersion,
    required this.createdAt,
    required this.applicationVersion,
  });

  factory BackupMetadata.fromJson(Map<String, dynamic> json) {
    return BackupMetadata(
      formatVersion: json['formatVersion'] as int,
      databaseVersion: json['databaseVersion'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
      applicationVersion: json['applicationVersion'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'formatVersion': formatVersion,
        'databaseVersion': databaseVersion,
        'createdAt': createdAt.toUtc().toIso8601String(),
        'applicationVersion': applicationVersion,
      };
}
