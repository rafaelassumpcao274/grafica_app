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

  group('CNPJ alfanumérico', () {
    test('exemplo oficial da Receita (12.ABC.345/01DE-35) é válido', () {
      expect(Documento('12ABC34501DE35').validator(), isNull);
      expect(Documento('12.ABC.345/01DE-35').validator(), isNull);
      expect(Documento('12abc34501de35').validator(), isNull);
    });

    test('dígito verificador errado ou não numérico é inválido', () {
      expect(Documento('12ABC34501DE36').validator(), 'Documento não é válido');
      expect(Documento('12ABC34501DE3A').validator(), 'Documento não é válido');
    });

    test('letras no lugar de um CPF não são válidas', () {
      expect(Documento('1234567890A').validator(), 'Documento não é válido');
    });

    test('caractere repetido não é CNPJ', () {
      expect(Documento('00000000000000').validator(), 'Documento não é válido');
      expect(Documento('AAAAAAAAAAAA00').validator(), 'Documento não é válido');
    });

    test('normalized remove máscara e põe em maiúsculas', () {
      expect(Documento('12.abc.345/01de-35').normalized, '12ABC34501DE35');
    });
  });
}
