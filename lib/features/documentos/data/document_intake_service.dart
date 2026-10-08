import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../domain/document_exception.dart';
import '../domain/document_naming.dart';
import '../domain/entities/client_document.dart';
import '../domain/entities/document_enums.dart';
import '../domain/repositories/document_repository.dart';

/// Limite de tamanho por arquivo aceito para envio.
const int kDocumentMaxBytes = 100 * 1024 * 1024;

/// Arquivo escolhido pelo usuário (ainda não copiado nem registrado).
class PickedLocalFile {
  final String path;
  final String name;
  final int size;

  const PickedLocalFile({
    required this.path,
    required this.name,
    required this.size,
  });
}

/// Arquivo analisado e pronto para ser confirmado pelo usuário.
class PreparedDocument {
  final PickedLocalFile file;
  final String sha256;
  final String mimeType;

  /// Nome sugerido para a pasta do cliente (já sem conflito).
  final NameResolution resolution;

  /// Documento do cliente com exatamente o mesmo conteúdo, se existir.
  final ClientDocument? sameContent;

  const PreparedDocument({
    required this.file,
    required this.sha256,
    required this.mimeType,
    required this.resolution,
    required this.sameContent,
  });
}

/// Recebe arquivos escolhidos no aparelho: valida, calcula o hash, resolve
/// o nome na pasta do cliente, guarda uma cópia local temporária e registra
/// o documento como pendente de envio ao Drive.
class DocumentIntakeService {
  final DocumentRepository _repository;
  final Future<Directory> Function() _cacheRoot;

  DocumentIntakeService(
    this._repository, {
    Future<Directory> Function()? cacheRoot,
  }) : _cacheRoot = cacheRoot ?? _defaultCacheRoot;

  static Future<Directory> _defaultCacheRoot() async {
    final support = await getApplicationSupportDirectory();
    final dir = Directory(p.join(support.path, 'documentos_cache'));
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  Future<PreparedDocument> prepare(
    String clienteId,
    PickedLocalFile file,
  ) async {
    if (file.size > kDocumentMaxBytes) {
      throw const DocumentTooLargeException(kDocumentMaxBytes);
    }

    final source = File(file.path);
    if (!await source.exists()) throw const DocumentFileMissingException();

    final digest = await sha256.bind(source.openRead()).first;
    final names = await _repository.storedNamesForCliente(clienteId);
    final resolution =
        DocumentNaming.resolveUniqueName(desired: file.name, existing: names);

    return PreparedDocument(
      file: file,
      sha256: digest.toString(),
      mimeType: lookupMimeType(file.name) ?? 'application/octet-stream',
      resolution: resolution,
      sameContent: await _repository.findBySha256(clienteId, digest.toString()),
    );
  }

  /// Confirma o arquivo: copia para o cache e registra. [chosenName] é o
  /// nome escolhido/editado pelo usuário; o nome é resolvido de novo aqui
  /// (contra os nomes atuais) para nunca sobrescrever nem duplicar.
  Future<ClientDocument> commit(
    String clienteId,
    PreparedDocument prepared, {
    String? chosenName,
    DocumentSource source = DocumentSource.externalImport,
    String? createdBy,
  }) async {
    final names = await _repository.storedNamesForCliente(clienteId);
    final resolution = DocumentNaming.resolveUniqueName(
      desired: chosenName ?? prepared.resolution.name,
      existing: names,
    );
    final finalName = resolution.name;

    final remoteKey = const Uuid().v4();
    final cacheDir = await _cacheRoot();
    final ext = DocumentNaming.split(finalName).extension;
    final cached = File(p.join(cacheDir.path, '$remoteKey$ext'));

    try {
      await File(prepared.file.path).copy(cached.path);
    } on FileSystemException catch (e) {
      throw DocumentException(
          'Não foi possível copiar o arquivo no aparelho (espaço insuficiente?).',
          e);
    }

    try {
      return await _repository.registerLocalFile(NewLocalDocument(
        remoteKey: remoteKey,
        clienteId: clienteId,
        originalName: prepared.file.name,
        storedName: finalName,
        extension: DocumentNaming.extensionOf(finalName),
        mimeType: prepared.mimeType,
        fileSize: prepared.file.size,
        sha256: prepared.sha256,
        source: source,
        localPath: cached.path,
        createdBy: createdBy,
      ));
    } catch (_) {
      try {
        if (await cached.exists()) await cached.delete();
      } catch (_) {}
      rethrow;
    }
  }
}
