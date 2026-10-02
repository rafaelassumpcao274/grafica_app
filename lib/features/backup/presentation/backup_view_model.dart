import 'package:flutter/foundation.dart';

import '../domain/backup_exception.dart';
import '../domain/entities/backup_info.dart';
import '../domain/entities/backup_status.dart';
import '../domain/repositories/backup_repository.dart';

class BackupViewModel extends ChangeNotifier {
  final BackupRepository repository;
  final VoidCallback? onDatabaseReplaced;

  BackupViewModel(this.repository, {this.onDatabaseReplaced});

  BackupStatus status = BackupStatus.idle;
  String? errorMessage;
  String? accountEmail;
  List<BackupInfo> backups = [];

  BackupInfo? get lastBackup => backups.isEmpty ? null : backups.first;

  bool get isBusy =>
      status == BackupStatus.authenticating ||
      status == BackupStatus.creating ||
      status == BackupStatus.restoring;

  /// Sempre loga a causa técnica original (visível via `flutter run` /
  /// `adb logcat`), mesmo quando a UI mostra apenas a mensagem amigável —
  /// sem isso, um erro inesperado não deixa nenhum rastro para diagnóstico.
  void _logError(String where, Object e, StackTrace stack) {
    final cause = e is BackupException ? e.cause : null;
    debugPrint(
        'BackupViewModel.$where failed: $e${cause != null ? ' (cause: $cause)' : ''}\n$stack');
  }

  Future<void> loadInitialState() async {
    accountEmail = await repository.authenticatedAccountEmail();
    if (accountEmail != null) {
      await _refreshBackups();
    }
    notifyListeners();
  }

  Future<void> connect() async {
    status = BackupStatus.authenticating;
    errorMessage = null;
    notifyListeners();

    try {
      await repository.authenticate();
      accountEmail = await repository.authenticatedAccountEmail();
      await _refreshBackups();
      status = BackupStatus.idle;
    } on BackupException catch (e, stack) {
      status = BackupStatus.error;
      errorMessage = e.userMessage;
      _logError('connect', e, stack);
    } catch (e, stack) {
      status = BackupStatus.error;
      errorMessage = const BackupUnknownException().userMessage;
      _logError('connect', e, stack);
    }

    notifyListeners();
  }

  Future<void> disconnect() async {
    await repository.logout();
    accountEmail = null;
    backups = [];
    status = BackupStatus.idle;
    notifyListeners();
  }

  Future<void> _refreshBackups() async {
    try {
      backups = await repository.listBackups();
    } on BackupException catch (e, stack) {
      errorMessage = e.userMessage;
      _logError('refreshBackups', e, stack);
    }
  }

  Future<void> refreshBackups() async {
    await _refreshBackups();
    notifyListeners();
  }

  Future<void> createBackup() async {
    status = BackupStatus.creating;
    errorMessage = null;
    notifyListeners();

    try {
      await repository.createBackup();
      await _refreshBackups();
      status = BackupStatus.success;
    } on BackupException catch (e, stack) {
      status = BackupStatus.error;
      errorMessage = e.userMessage;
      _logError('createBackup', e, stack);
    } catch (e, stack) {
      status = BackupStatus.error;
      errorMessage = const BackupUnknownException().userMessage;
      _logError('createBackup', e, stack);
    }

    notifyListeners();
  }

  Future<bool> restoreBackup(String backupId) async {
    status = BackupStatus.restoring;
    errorMessage = null;
    notifyListeners();

    var success = false;
    try {
      await repository.restoreBackup(backupId);
      status = BackupStatus.success;
      success = true;
      onDatabaseReplaced?.call();
    } on BackupException catch (e, stack) {
      status = BackupStatus.error;
      errorMessage = e.userMessage;
      _logError('restoreBackup', e, stack);
    } catch (e, stack) {
      status = BackupStatus.error;
      errorMessage = const BackupUnknownException().userMessage;
      _logError('restoreBackup', e, stack);
    }

    notifyListeners();
    return success;
  }

  Future<void> deleteBackup(String backupId) async {
    try {
      await repository.deleteBackup(backupId);
      await _refreshBackups();
    } on BackupException catch (e, stack) {
      errorMessage = e.userMessage;
      _logError('deleteBackup', e, stack);
    }
    notifyListeners();
  }
}
