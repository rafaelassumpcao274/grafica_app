import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unilith_app/features/ordemServico/presentation/core/formatter/number_input_formatters.dart';
import 'package:unilith_app/features/ordemServico/presentation/widgets/number_editing_controller.dart';

TextEditingValue _typed(String text, [int? cursor]) => TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: cursor ?? text.length),
    );

void main() {
  const decimal = DecimalInputFormatter();
  const integer = IntegerInputFormatter();

  String fmtDec(String text, [int? cursor]) =>
      decimal.formatEditUpdate(TextEditingValue.empty, _typed(text, cursor)).text;

  String fmtInt(String text) =>
      integer.formatEditUpdate(TextEditingValue.empty, _typed(text)).text;

  group('DecimalInputFormatter', () {
    test('aceita dígitos simples', () {
      expect(fmtDec('5'), '5');
      expect(fmtDec('150'), '150');
    });

    test('vírgula vira ponto (teclado pt-BR)', () {
      expect(fmtDec('1,5'), '1.5');
      expect(fmtDec(','), '0.');
    });

    test('limita a duas casas decimais', () {
      expect(fmtDec('1.234'), '1.23');
      expect(fmtDec('0.005'), '0.00');
    });

    test('só um separador decimal', () {
      expect(fmtDec('1.2.3'), '1.23');
      expect(fmtDec('1,2,3'), '1.23');
    });

    test('remove zeros à esquerda mas mantém "0.x"', () {
      expect(fmtDec('05'), '5');
      expect(fmtDec('0005.5'), '5.5');
      expect(fmtDec('0.5'), '0.5');
      expect(fmtDec('00'), '0');
    });

    test('descarta letras, símbolos e espaços invisíveis', () {
      expect(fmtDec('R\$ 1a2'), '12');
      expect(fmtDec(' 5'), '5');
      expect(fmtDec('abc'), '');
    });

    test('substituir o zero selecionado pelo primeiro dígito', () {
      // Campo "0.00" com tudo selecionado e o usuário digita "1".
      expect(fmtDec('1'), '1');
    });

    test('mantém o cursor na posição editada', () {
      final r = decimal.formatEditUpdate(
          TextEditingValue.empty, _typed('1239', 2)); // digitou no meio
      expect(r.text, '1239');
      expect(r.selection.extentOffset, 2);
    });
  });

  group('IntegerInputFormatter', () {
    test('só dígitos e sem zeros à esquerda', () {
      expect(fmtInt('05'), '5');
      expect(fmtInt('0'), '0');
      expect(fmtInt('000'), '0');
      expect(fmtInt('a1b2'), '12');
      expect(fmtInt(''), '');
      expect(fmtInt(' 0'), '0');
    });
  });

  group('isZeroText', () {
    test('reconhece zero em várias formas', () {
      for (final t in ['0', '0.0', '0.00', '0,00', ' 0,00', '00']) {
        expect(isZeroText(t), isTrue, reason: t);
      }
    });

    test('não confunde com valores ou vazio', () {
      for (final t in ['', '5', '0.5', '10', '0,01']) {
        expect(isZeroText(t), isFalse, reason: t);
      }
    });
  });

  group('NumberEditingController', () {
    test('texto inicial puro, sem espaço invisível', () {
      expect(NumberEditingController<int>(value: 0).text, '0');
      expect(NumberEditingController<double>(value: 0.0).text, '0.00');
      expect(NumberEditingController<double>(value: 1500.5).text, '1500.50');
      expect(NumberEditingController<int>().text, '');
    });

    test('lê inteiros', () {
      final c = NumberEditingController<int>();
      c.text = '1.234';
      expect(c.number, 1234);
      c.text = '5';
      expect(c.number, 5);
      c.text = '';
      expect(c.number, isNull);
    });

    test('lê decimais com ponto, vírgula e milhar', () {
      final c = NumberEditingController<double>();
      c.text = '1234.5';
      expect(c.number, 1234.5);
      c.text = '1,5';
      expect(c.number, 1.5);
      c.text = '1.234,56';
      expect(c.number, 1234.56);
      c.text = ' 0,00';
      expect(c.number, 0.0);
      c.text = '';
      expect(c.number, isNull);
    });
  });
}
