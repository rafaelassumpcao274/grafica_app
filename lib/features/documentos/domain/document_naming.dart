import 'package:characters/characters.dart';

/// Resultado da resolução do nome de um arquivo na pasta do cliente.
class NameResolution {
  /// Nome a ser usado na pasta do cliente.
  final String name;

  /// O nome desejado já existia na pasta (comparação sem diferenciar
  /// maiúsculas de minúsculas).
  final bool hadConflict;

  /// O nome-base foi encurtado por exceder o limite.
  final bool wasTruncated;

  const NameResolution({
    required this.name,
    required this.hadConflict,
    required this.wasTruncated,
  });
}

/// Regras de nome de arquivo: separação de extensão, truncamento seguro
/// para Unicode e geração de nomes únicos com contador incremental
/// (`arquivo (1).pdf`). Tudo puro, sem I/O.
class DocumentNaming {
  /// Limite padrão do nome-base (sem extensão). Configurável por chamada.
  static const int defaultMaxBaseLength = 100;

  /// Extensões maiores que isso são tratadas como parte do nome (ex.:
  /// `relatorio.final_revisado_2024` não tem extensão de verdade).
  static const int _maxExtensionLength = 10;

  /// Separa `nome.ext` em base e extensão (a extensão inclui o ponto).
  /// Arquivos como `.gitignore` não têm extensão.
  static ({String base, String extension}) split(String fileName) {
    final dot = fileName.lastIndexOf('.');
    if (dot <= 0 || dot == fileName.length - 1) {
      return (base: fileName, extension: '');
    }
    final ext = fileName.substring(dot);
    if (ext.length > _maxExtensionLength || ext.contains(' ')) {
      return (base: fileName, extension: '');
    }
    return (base: fileName.substring(0, dot), extension: ext);
  }

  /// Extensão em minúsculas, sem o ponto, ou nulo se não houver.
  static String? extensionOf(String fileName) {
    final ext = split(fileName).extension;
    return ext.isEmpty ? null : ext.substring(1).toLowerCase();
  }

  /// Remove espaços nas pontas e caracteres de controle. Nunca devolve
  /// vazio: usa `arquivo` como base de segurança.
  static String clean(String fileName) {
    final noControl = fileName.replaceAll(RegExp(r'[\u0000-\u001F\u007F]'), '');
    final trimmed = noControl.trim();
    if (trimmed.isEmpty) return 'arquivo';
    return trimmed;
  }

  /// Encurta [text] para no máximo [max] grafemas, sem partir caracteres
  /// compostos (acentos combinados, emojis).
  static String truncate(String text, int max) {
    if (max <= 0) return '';
    final chars = text.characters;
    if (chars.length <= max) return text;
    return chars.take(max).toString();
  }

  static String _key(String name) => name.toLowerCase();

  /// Resolve o nome final de [desired] frente aos nomes já existentes na
  /// pasta ([existing]). Nunca sobrescreve: havendo conflito, acrescenta
  /// ` (1)`, ` (2)`... antes da extensão, preservando-a, e reduz o
  /// nome-base se o limite [maxBase] for excedido.
  static NameResolution resolveUniqueName({
    required String desired,
    required Iterable<String> existing,
    int maxBase = defaultMaxBaseLength,
  }) {
    final taken = existing.map(_key).toSet();
    final cleaned = clean(desired);
    final parts = split(cleaned);

    final wasTruncated = parts.base.characters.length > maxBase;
    final base = truncate(parts.base, maxBase);
    final first = '$base${parts.extension}';

    if (!taken.contains(_key(first))) {
      return NameResolution(
        name: first,
        hadConflict: false,
        wasTruncated: wasTruncated,
      );
    }

    var counter = 1;
    while (true) {
      final suffix = ' ($counter)';
      final room = maxBase - suffix.characters.length;
      final candidate =
          '${truncate(parts.base, room < 1 ? 1 : room)}$suffix${parts.extension}';
      if (!taken.contains(_key(candidate))) {
        return NameResolution(
          name: candidate,
          hadConflict: true,
          wasTruncated: wasTruncated,
        );
      }
      counter++;
    }
  }
}
