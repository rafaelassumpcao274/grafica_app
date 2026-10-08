import 'package:flutter_test/flutter_test.dart';
import 'package:unilith_app/features/documentos/domain/document_naming.dart';
import 'package:unilith_app/features/documentos/domain/document_sync_backoff.dart';

void main() {
  group('DocumentNaming.split', () {
    test('separa base e extensão', () {
      final r = DocumentNaming.split('orcamento.pdf');
      expect(r.base, 'orcamento');
      expect(r.extension, '.pdf');
    });

    test('usa apenas a última extensão', () {
      final r = DocumentNaming.split('backup.tar.gz');
      expect(r.base, 'backup.tar');
      expect(r.extension, '.gz');
    });

    test('arquivo oculto e nome sem extensão não têm extensão', () {
      expect(DocumentNaming.split('.gitignore').extension, '');
      expect(DocumentNaming.split('LEIAME').extension, '');
      expect(DocumentNaming.split('termina.').extension, '');
    });

    test('"extensão" gigante é parte do nome', () {
      expect(
          DocumentNaming.split('relatorio.final_revisado_2024').extension, '');
    });

    test('extensionOf devolve minúscula sem ponto', () {
      expect(DocumentNaming.extensionOf('Foto.JPG'), 'jpg');
      expect(DocumentNaming.extensionOf('semext'), isNull);
    });
  });

  group('DocumentNaming.resolveUniqueName', () {
    test('nome livre fica como está', () {
      final r = DocumentNaming.resolveUniqueName(
          desired: 'orcamento.pdf', existing: ['outro.pdf']);
      expect(r.name, 'orcamento.pdf');
      expect(r.hadConflict, isFalse);
      expect(r.wasTruncated, isFalse);
    });

    test('conflito gera contador antes da extensão', () {
      final r = DocumentNaming.resolveUniqueName(
          desired: 'orcamento.pdf', existing: ['orcamento.pdf']);
      expect(r.name, 'orcamento (1).pdf');
      expect(r.hadConflict, isTrue);
    });

    test('contador incrementa até achar nome livre', () {
      final r = DocumentNaming.resolveUniqueName(
        desired: 'orcamento.pdf',
        existing: ['orcamento.pdf', 'orcamento (1).pdf', 'orcamento (2).pdf'],
      );
      expect(r.name, 'orcamento (3).pdf');
    });

    test('comparação ignora maiúsculas e minúsculas', () {
      final r = DocumentNaming.resolveUniqueName(
          desired: 'Orcamento.PDF', existing: ['orcamento.pdf']);
      expect(r.name, 'Orcamento (1).PDF');
      expect(r.hadConflict, isTrue);
    });

    test('trunca o nome-base e preserva a extensão', () {
      final long = '${'a' * 150}.pdf';
      final r = DocumentNaming.resolveUniqueName(
          desired: long, existing: const [], maxBase: 100);
      expect(r.name, '${'a' * 100}.pdf');
      expect(r.wasTruncated, isTrue);
      expect(r.hadConflict, isFalse);
    });

    test('nome truncado em conflito mantém contador e extensão dentro do limite',
        () {
      final long = '${'a' * 150}.pdf';
      final truncated = '${'a' * 100}.pdf';
      final r = DocumentNaming.resolveUniqueName(
          desired: long, existing: [truncated], maxBase: 100);
      expect(r.name, '${'a' * 96} (1).pdf');
      expect(r.name.endsWith(' (1).pdf'), isTrue);
      expect(DocumentNaming.split(r.name).base.length, 100);
      expect(r.hadConflict, isTrue);
      expect(r.wasTruncated, isTrue);
    });

    test('truncamento não parte emojis nem acentos combinados', () {
      // "é" decomposto (e + U+0301) e um emoji composto com ZWJ.
      final base = 'café👨‍👩‍👧'; // 5 grafemas
      final r = DocumentNaming.resolveUniqueName(
          desired: '$base.pdf', existing: const [], maxBase: 4);
      expect(r.name, 'café.pdf');
      expect(r.wasTruncated, isTrue);
    });

    test('nome vazio ou só espaços vira "arquivo"', () {
      final r = DocumentNaming.resolveUniqueName(
          desired: '   ', existing: const []);
      expect(r.name, 'arquivo');
    });

    test('remove caracteres de controle', () {
      final r = DocumentNaming.resolveUniqueName(
          desired: 'a\u0000b\n.pdf', existing: const []);
      expect(r.name, 'ab.pdf');
    });
  });

  group('DocumentSyncBackoff', () {
    test('atraso dobra a cada tentativa', () {
      expect(DocumentSyncBackoff.delayFor(1), const Duration(seconds: 30));
      expect(DocumentSyncBackoff.delayFor(2), const Duration(seconds: 60));
      expect(DocumentSyncBackoff.delayFor(3), const Duration(seconds: 120));
    });

    test('respeita o teto de 1 hora', () {
      expect(DocumentSyncBackoff.delayFor(12), const Duration(hours: 1));
      expect(DocumentSyncBackoff.delayFor(100), const Duration(hours: 1));
    });

    test('desiste após o máximo de tentativas', () {
      expect(DocumentSyncBackoff.shouldGiveUp(5), isFalse);
      expect(DocumentSyncBackoff.shouldGiveUp(6), isTrue);
    });
  });
}
