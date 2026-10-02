import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../ordemServico/domain/provider/providers.dart';
import '../../data/local/backup_dirty_tracker.dart';
import '../../data/local/sqlite_backup_service.dart';
import '../../data/remote/google_drive_service.dart';
import '../../data/repositories/google_drive_backup_repository_impl.dart';
import '../../presentation/backup_view_model.dart';
import '../repositories/backup_repository.dart';

/// Client ID OAuth do tipo "Web application" do Google Cloud, usado como
/// `serverClientId`. Necessário no Android para o `google_sign_in`
/// funcionar (ver README do `google_sign_in_android`) — **não** é o Client
/// ID do tipo "Android" (esse não é passado em nenhum parâmetro; é
/// resolvido automaticamente via pacote + SHA-1 registrados no Console).
///
const String kGoogleServerClientId =
    '404261842810-lkpkkvssg81j2m43sdo5j0gif6guoceo.apps.googleusercontent.com';

final sqliteBackupServiceProvider = Provider<SqliteBackupService>((ref) {
  return SqliteBackupService();
});

final googleDriveServiceProvider = Provider<GoogleDriveService>((ref) {
  return GoogleDriveService();
});

final backupRepositoryProvider = Provider<BackupRepository>((ref) {
  return GoogleDriveBackupRepositoryImpl(
    sqliteService: ref.watch(sqliteBackupServiceProvider),
    driveService: ref.watch(googleDriveServiceProvider),
  );
});

/// Ouve todas as escritas no banco (via `AppDatabase.tableUpdates()`) para
/// saber se há mudanças ainda não enviadas ao último backup. Não é
/// autoDispose de propósito: precisa continuar ouvindo durante toda a
/// sessão do app, não só enquanto a tela de Backup está aberta.
final backupDirtyTrackerProvider = FutureProvider<BackupDirtyTracker>((ref) async {
  final db = await ref.watch(dbProvider.future);
  final tracker = BackupDirtyTracker();
  await tracker.load();
  tracker.startWatching(db);
  ref.onDispose(tracker.dispose);
  return tracker;
});

/// Inicializa o Google Sign-In (uma única vez) e tenta restaurar uma sessão
/// anterior sem interação do usuário. A tela de backup deve aguardar este
/// provider antes de oferecer qualquer ação.
final backupInitProvider = FutureProvider<bool>((ref) async {
  final driveService = ref.watch(googleDriveServiceProvider);
  await driveService.initialize(
    serverClientId:
        kGoogleServerClientId.isEmpty ? null : kGoogleServerClientId,
  );
  return driveService.restoreSession();
});

final backupViewModelProvider =
    ChangeNotifierProvider.autoDispose<BackupViewModel>((ref) {
  return BackupViewModel(
    ref.watch(backupRepositoryProvider),
    // Depois de uma restauração, o app inteiro precisa parar de usar a
    // instância antiga (já fechada) do banco e passar a usar a que foi
    // reaberta sobre o arquivo restaurado — sem isso, todo o resto do app
    // (Ordem de Serviço, Clientes, Financeiro...) continuaria consultando
    // uma conexão fechada.
    onDatabaseReplaced: () {
      ref.invalidate(dbProvider);
      // Lido depois do invalidate acima: resolve para um tracker novo, já
      // ouvindo a conexão reaberta sobre o arquivo restaurado. O estado
      // local agora bate exatamente com o backup restaurado, então não há
      // nada "sujo" a enviar de novo.
      ref
          .read(backupDirtyTrackerProvider.future)
          .then((tracker) => tracker.markCleanAfterRestore());
    },
  );
});
