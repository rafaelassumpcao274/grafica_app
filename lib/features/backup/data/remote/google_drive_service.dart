import 'dart:async';
import 'dart:io';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;

import '../../domain/backup_exception.dart';
import '../../domain/entities/backup_info.dart';

/// Escopo mínimo necessário para gravar na pasta oculta `appDataFolder`.
/// Diferente de `drive.file`, este escopo NÃO dá acesso ao restante do
/// Google Drive do usuário — apenas à área de dados privada do próprio
/// aplicativo, que não aparece nem é navegável no Drive visível.
const String kDriveAppDataScope =
    'https://www.googleapis.com/auth/drive.appdata';

const String _kAppPropDatabaseVersion = 'databaseVersion';
const String _kAppPropApplicationVersion = 'applicationVersion';

/// `http.Client` que injeta o header de autorização do usuário autenticado
/// em cada requisição feita pelo `googleapis`. Cada chamada busca um token
/// válido (renovando silenciosamente se necessário) antes de enviar.
class _GoogleAuthorizedClient extends http.BaseClient {
  final GoogleSignInAccount account;
  final http.Client _inner = http.Client();

  _GoogleAuthorizedClient(this.account);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final headers = await account.authorizationClient.authorizationHeaders(
      [kDriveAppDataScope],
      promptIfNecessary: true,
    );
    if (headers != null) {
      request.headers.addAll(headers);
    }
    return _inner.send(request);
  }

  @override
  void close() {
    _inner.close();
    super.close();
  }
}

/// Encapsula toda a comunicação com o Google Drive: autenticação e
/// upload/listagem/download/exclusão de backups na pasta oculta do app
/// (`appDataFolder`). Não sabe nada sobre SQLite ou ZIP.
class GoogleDriveService {
  GoogleSignInAccount? _currentAccount;
  bool _initialized = false;

  /// Deve ser chamado uma única vez, antes de qualquer outro método,
  /// tipicamente na inicialização do app.
  Future<void> initialize({String? clientId, String? serverClientId}) async {
    if (_initialized) return;
    await GoogleSignIn.instance.initialize(
      clientId: clientId,
      serverClientId: serverClientId,
    );
    _initialized = true;
  }

  /// Tenta restaurar uma sessão anterior sem interação do usuário (deve ser
  /// chamado após [initialize], por exemplo ao abrir a tela de backup).
  Future<bool> restoreSession() async {
    try {
      final account =
          await GoogleSignIn.instance.attemptLightweightAuthentication();
      _currentAccount = account;
      return account != null;
    } on GoogleSignInException {
      _currentAccount = null;
      return false;
    }
  }

  bool get isAuthenticated => _currentAccount != null;

  String? get accountEmail => _currentAccount?.email;

  Future<void> signIn() async {
    try {
      final account = await GoogleSignIn.instance.authenticate();
      await account.authorizationClient.authorizeScopes([kDriveAppDataScope]);
      _currentAccount = account;
    } on GoogleSignInException catch (e) {
      _currentAccount = null;
      switch (e.code) {
        case GoogleSignInExceptionCode.canceled:
          throw BackupAuthCancelledException(e);
        default:
          throw BackupAuthInvalidException(e);
      }
    }
  }

  Future<void> signOut() async {
    try {
      await GoogleSignIn.instance.disconnect();
    } finally {
      _currentAccount = null;
    }
  }

  GoogleSignInAccount _requireAccount() {
    final account = _currentAccount;
    if (account == null) {
      throw const BackupNotAuthenticatedException();
    }
    return account;
  }

  drive.DriveApi _driveApi() {
    return drive.DriveApi(_GoogleAuthorizedClient(_requireAccount()));
  }

  BackupException _mapError(Object e) {
    if (e is BackupException) return e;
    if (e is SocketException) return BackupNoConnectionException(e);
    if (e is TimeoutException) return BackupNetworkTimeoutException(e);
    if (e is drive.DetailedApiRequestError) {
      final status = e.status;
      if (status == 401 || status == 403) {
        return BackupAuthInvalidException(e);
      }
      if (status != null && status >= 500) {
        return BackupDriveUnavailableException(e);
      }
    }
    return BackupUnknownException(e);
  }

  BackupInfo _toBackupInfo(drive.File file) {
    final props = file.appProperties ?? const <String, String>{};
    return BackupInfo(
      id: file.id!,
      fileName: file.name ?? 'backup.zip',
      createdAt: file.createdTime?.toUtc() ?? DateTime.now().toUtc(),
      size: int.tryParse(file.size ?? '') ?? 0,
      databaseVersion: int.tryParse(props[_kAppPropDatabaseVersion] ?? '') ?? 0,
      applicationVersion: props[_kAppPropApplicationVersion] ?? '',
    );
  }

  /// Envia [zipFile] para a pasta oculta do app no Drive, anexando
  /// [databaseVersion]/[applicationVersion] como propriedades do arquivo
  /// para que a listagem não precise baixar o ZIP inteiro.
  Future<BackupInfo> upload(
    File zipFile, {
    required int databaseVersion,
    required String applicationVersion,
  }) async {
    try {
      final api = _driveApi();
      final metadata = drive.File()
        ..name = p.basename(zipFile.path)
        ..parents = ['appDataFolder']
        ..appProperties = {
          _kAppPropDatabaseVersion: '$databaseVersion',
          _kAppPropApplicationVersion: applicationVersion,
        };

      final length = await zipFile.length();
      final media = drive.Media(zipFile.openRead(), length);

      final created = await api.files.create(
        metadata,
        uploadMedia: media,
        $fields: 'id,name,size,createdTime,appProperties',
      );

      return _toBackupInfo(created);
    } catch (e) {
      throw _mapError(e);
    }
  }

  /// Lista os backups do app, do mais recente para o mais antigo.
  Future<List<BackupInfo>> list() async {
    try {
      final api = _driveApi();
      final result = await api.files.list(
        spaces: 'appDataFolder',
        q: "name contains 'backup-' and trashed = false",
        orderBy: 'createdTime desc',
        $fields: 'files(id,name,size,createdTime,appProperties)',
      );
      return (result.files ?? const <drive.File>[])
          .map(_toBackupInfo)
          .toList();
    } catch (e) {
      throw _mapError(e);
    }
  }

  /// Baixa o conteúdo do backup [backupId] inteiramente em memória (os
  /// arquivos são pequenos — um `.sqlite` compactado).
  Future<List<int>> download(String backupId) async {
    try {
      final api = _driveApi();
      final media = await api.files.get(
        backupId,
        downloadOptions: drive.DownloadOptions.fullMedia,
      ) as drive.Media;

      final bytes = <int>[];
      await for (final chunk in media.stream) {
        bytes.addAll(chunk);
      }
      return bytes;
    } catch (e) {
      throw _mapError(e);
    }
  }

  Future<void> delete(String backupId) async {
    try {
      final api = _driveApi();
      await api.files.delete(backupId);
    } catch (e) {
      throw _mapError(e);
    }
  }
}
