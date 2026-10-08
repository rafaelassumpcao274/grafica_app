import 'package:flutter_test/flutter_test.dart';
import 'package:unilith_app/features/ordemServico/domain/vos/documento.dart';

void main() {
  group('Documento.validator', () {
    test('vazio é aceito (documento opcional)', () {
      expect(Documento('').validator(), isNull);
    });

    test('CPF válido, com e sem máscara', () {
      expect(Documento('52998224725').validator(), isNull);
      expect(Documento('529.982.247-25').validator(), isNull);
    });

    test('CNPJ válido de 14 dígitos, com e sem máscara', () {
      expect(Documento('11222333000181').validator(), isNull);
      expect(Documento('11.222.333/0001-81').validator(), isNull);
    });

    test('CPF e CNPJ com dígito verificador errado', () {
      expect(Documento('52998224726').validator(), 'Documento não é válido');
      expect(Documento('11222333000182').validator(), 'Documento não é válido');
    });

    test('tamanho incompleto', () {
      expect(Documento('1234').validator(), 'Documento incompleto');
      expect(Documento('123456789012').validator(), 'Documento incompleto');
    });

    test('toStringOnlyNumbers remove a máscara (CNPJ cabe em 14 caracteres)', () {
      expect(Documento('11.222.333/0001-81').toStringOnlyNumbers(),
          '11222333000181');
      expect(Documento('11.222.333/0001-81').toStringOnlyNumbers().length, 14);
    });
  });
}
