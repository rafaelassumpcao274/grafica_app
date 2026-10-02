import 'dart:async';

import 'package:drift/drift.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:unilith_app/features/ordemServico/data/local/app_database.dart';

const _kDirtyKey = 'backup_is_dirty';
const _kLastBackupAtKey = 'backup_last_backup_at_millis';

/// Rastreia se o banco local tem alterações ainda não enviadas para o
/// último backup no Google Drive. Ouve `AppDatabase.tableUpdates()` (todas
/// as tabelas, sem filtro) em vez de exigir que cada repository marque a
/// mudança manualmente — nenhuma escrita passa despercebida.
class BackupDirtyTracker {
  bool _isDirty = false;
  StreamSubscription<Set<TableUpdate>>? _subscription;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _isDirty = prefs.getBool(_kDirtyKey) ?? false;
  }

  bool get isDirty => _isDirty;

  Future<DateTime?> lastBackupAt() async {
    final prefs = await SharedPreferences.getInstance();
    final millis = prefs.getInt(_kLastBackupAtKey);
    return millis == null ? null : DateTime.fromMillisecondsSinceEpoch(millis);
  }

  /// Começa a ouvir escritas em [db]. Chamar de novo (ex.: depois de uma
  /// restauração, quando o `AppDatabase` é substituído) cancela a
  /// assinatura anterior e passa a ouvir a conexão nova.
  void startWatching(AppDatabase db) {
    _subscription?.cancel();
    _subscription = db.tableUpdates().listen((_) => _markDirty());
  }

  Future<void> _markDirty() async {
    if (_isDirty) return; // já sabíamos; evita gravação redundante em disco
    _isDirty = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kDirtyKey, true);
  }

  /// Chamar depois de um backup automático bem-sucedido.
  Future<void> markBackedUp() async {
    _isDirty = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kDirtyKey, false);
    await prefs.setInt(
        _kLastBackupAtKey, DateTime.now().millisecondsSinceEpoch);
  }

  /// Chamar depois de restaurar um backup: o estado local passa a bater
  /// exatamente com o que já está no Drive, então não há nada "sujo" — mas
  /// não altera [lastBackupAt], que continua refletindo quando aquele
  /// backup específico foi de fato criado.
  Future<void> markCleanAfterRestore() async {
    _isDirty = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kDirtyKey, false);
  }

  void dispose() {
    _subscription?.cancel();
  }
}
