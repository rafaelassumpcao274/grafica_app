import 'package:package_info_plus/package_info_plus.dart';

import '../../domain/entities/backup_info.dart';
import '../../domain/repositories/backup_repository.dart';
import '../local/sqlite_backup_service.dart';
import '../remote/google_drive_service.dart';

/// Implementação concreta de [BackupRepository]. Coordena o serviço local
/// de SQLite com o serviço remoto do Google Drive — a apresentação não
/// conhece nenhum dos dois diretamente.
class GoogleDriveBackupRepositoryImpl implements BackupRepository {
  final SqliteBackupService _sqliteService;
  final GoogleDriveService _driveService;

  GoogleDriveBackupRepositoryImpl({
    required SqliteBackupService sqliteService,
    required GoogleDriveService driveService,
  })  : _sqliteService = sqliteService,
        _driveService = driveService;

  @override
  Future<void> authenticate() => _driveService.signIn();

  @override
  Future<void> logout() => _driveService.signOut();

  @override
  Future<String?> authenticatedAccountEmail() async {
    if (!_driveService.isAuthenticated) {
      await _driveService.restoreSession();
    }
    return _driveService.accountEmail;
  }

  @override
  Future<bool> isAuthenticated() async {
    if (_driveService.isAuthenticated) return true;
    return _driveService.restoreSession();
  }

  @override
  Future<BackupInfo> createBackup() async {
    final built = await _sqliteService.buildBackupZip(
      applicationVersion: await _resolveApplicationVersion(),
    );

    try {
      return await _driveService.upload(
        built.zipFile,
        databaseVersion: built.metadata.databaseVersion,
        applicationVersion: built.metadata.applicationVersion,
      );
    } finally {
      await _sqliteService.cleanupTemp();
    }
  }

  @override
  Future<List<BackupInfo>> listBackups() => _driveService.list();

  @override
  Future<void> restoreBackup(String backupId) async {
    final bytes = await _driveService.download(backupId);
    final extracted = await _sqliteService.extractAndValidate(bytes);
    await _sqliteService.restoreFrom(extracted);
  }

  @override
  Future<void> deleteBackup(String backupId) => _driveService.delete(backupId);

  Future<String> _resolveApplicationVersion() async {
    final info = await PackageInfo.fromPlatform();
    return '${info.version}+${info.buildNumber}';
  }
}
