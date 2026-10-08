import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../backup/domain/provider/backup_providers.dart';
import '../../../ordemServico/domain/provider/providers.dart';
import '../../data/document_intake_service.dart';
import '../../data/local/document_repository_impl.dart';
import '../../data/remote/document_drive_service.dart';
import '../../data/sync/document_sync_service.dart';
import '../repositories/document_repository.dart';

final documentRepositoryProvider =
    FutureProvider<DocumentRepository>((ref) async {
  final db = await ref.watch(dbProvider.future);
  return DocumentRepositoryImpl(db);
});

/// Usa a mesma sessão Google do backup (`googleDriveServiceProvider`).
final documentDriveServiceProvider = Provider<DocumentDriveService>((ref) {
  return DocumentDriveService(ref.watch(googleDriveServiceProvider));
});

final documentIntakeServiceProvider =
    FutureProvider<DocumentIntakeService>((ref) async {
  final repository = await ref.watch(documentRepositoryProvider.future);
  return DocumentIntakeService(repository);
});

final documentSyncServiceProvider =
    FutureProvider<DocumentSyncService>((ref) async {
  final repository = await ref.watch(documentRepositoryProvider.future);
  return DocumentSyncService(
    repository: repository,
    drive: ref.watch(documentDriveServiceProvider),
  );
});

/// Dispara ciclos de sincronização e avisa a interface quando terminam
/// (para atualizar os selos de "Pendente de envio" / "Sincronizado").
class DocumentSyncController extends ChangeNotifier {
  final Ref _ref;

  DocumentSyncController(this._ref);

  bool isRunning = false;
  DocumentSyncResult lastResult = DocumentSyncResult.idle;

  /// Com [interactive] true pode abrir o login do Google (usar apenas a
  /// partir de uma ação do usuário).
  Future<DocumentSyncResult> run({bool interactive = false}) async {
    if (isRunning) return DocumentSyncResult.idle;
    isRunning = true;
    notifyListeners();
    try {
      final service = await _ref.read(documentSyncServiceProvider.future);
      if (!await service.hasWork()) {
        lastResult = DocumentSyncResult.idle;
        return lastResult;
      }
      // O Google Sign-In precisa estar inicializado (e a sessão restaurada)
      // antes de qualquer chamada; é o mesmo passo do backup.
      await _ref.read(backupInitProvider.future);
      lastResult = await service.processQueue(interactive: interactive);
    } catch (e, stack) {
      debugPrint('DocumentSyncController.run failed: $e\n$stack');
      lastResult = const DocumentSyncResult(
          message: 'Não foi possível sincronizar os arquivos.');
    } finally {
      isRunning = false;
      notifyListeners();
    }
    return lastResult;
  }
}

final documentSyncControllerProvider =
    ChangeNotifierProvider<DocumentSyncController>((ref) {
  return DocumentSyncController(ref);
});
