import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unilith_app/features/ordemServico/domain/entities/clientes.dart';
import 'package:unilith_app/features/ordemServico/domain/vos/documento.dart';
import 'package:unilith_app/features/ordemServico/presentation/widgets/components/cpf_cnpj_form_field.dart';

/// Simula uma pessoa digitando o documento no cadastro de cliente:
/// o campo real (com máscara), a validação do formulário e a montagem do
/// cliente que vai para o banco (como em ClientFormViewModel.saveCliente).
void main() {
  late TextEditingController controller;
  late GlobalKey<FormState> formKey;

  Future<void> pumpForm(WidgetTester tester) async {
    controller = TextEditingController();
    formKey = GlobalKey<FormState>();
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Form(
          key: formKey,
          child: CpfCnpjFormField(
            controller: controller,
            validator: (v) => Documento(v ?? '').validator(),
          ),
        ),
      ),
    ));
  }

  /// Digita um caractere por vez, como no teclado do celular.
  Future<void> typeSlowly(WidgetTester tester, String digits) async {
    await tester.tap(find.byType(TextFormField));
    await tester.pump();
    var typed = '';
    for (final ch in digits.split('')) {
      typed += ch;
      await tester.enterText(find.byType(TextFormField), typed);
      await tester.pump();
      // Reaplica o que o campo devolveu (texto já mascarado).
      typed = controller.text;
    }
  }

  /// Mesmo passo de ClientFormViewModel.saveCliente.
  Clientes montarCliente() => Clientes(
        nomeEmpresa: 'Gráfica Teste',
        documento: Documento(controller.text).normalized,
      );

  testWidgets('CNPJ válido digitado: máscara, validação e dado salvo',
      (tester) async {
    await pumpForm(tester);
    await typeSlowly(tester, '11222333000181');

    expect(controller.text, '11.222.333/0001-81');
    expect(formKey.currentState!.validate(), isTrue);

    final cliente = montarCliente();
    expect(cliente.documento, '11222333000181');
    expect(cliente.documento.length, lessThanOrEqualTo(14),
        reason: 'a coluna documento aceita no máximo 14 caracteres');
    expect(cliente.getDocumentFormatted(), '11.222.333/0001-81');
  });

  testWidgets('CPF válido digitado continua funcionando', (tester) async {
    await pumpForm(tester);
    await typeSlowly(tester, '52998224725');

    expect(controller.text, '529.982.247-25');
    expect(formKey.currentState!.validate(), isTrue);
    expect(montarCliente().documento, '52998224725');
  });

  testWidgets('CNPJ com dígito verificador errado é barrado com mensagem',
      (tester) async {
    await pumpForm(tester);
    await typeSlowly(tester, '11222333000182');

    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Documento não é válido'), findsOneWidget);
  });

  testWidgets('CNPJ incompleto (13 dígitos) é barrado como incompleto',
      (tester) async {
    await pumpForm(tester);
    await typeSlowly(tester, '1122233300018');

    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Documento incompleto'), findsOneWidget);
  });

  testWidgets('colar CNPJ já mascarado também é aceito', (tester) async {
    await pumpForm(tester);
    await tester.enterText(find.byType(TextFormField), '11.222.333/0001-81');
    await tester.pump();

    expect(controller.text, '11.222.333/0001-81');
    expect(formKey.currentState!.validate(), isTrue);
  });

  testWidgets('não aceita mais de 14 caracteres', (tester) async {
    await pumpForm(tester);
    await typeSlowly(tester, '112223330001819999');

    expect(Documento(controller.text).normalized.length, 14);
    expect(controller.text, '11.222.333/0001-81');
  });

  group('CNPJ alfanumérico', () {
    testWidgets('digitado em minúsculas vira maiúsculo, com máscara',
        (tester) async {
      await pumpForm(tester);
      await typeSlowly(tester, '12abc34501de35');

      expect(controller.text, '12.ABC.345/01DE-35');
      expect(formKey.currentState!.validate(), isTrue);
      expect(montarCliente().documento, '12ABC34501DE35');
      expect(montarCliente().getDocumentFormatted(), '12.ABC.345/01DE-35');
    });

    testWidgets('colado com máscara é aceito', (tester) async {
      await pumpForm(tester);
      await tester.enterText(find.byType(TextFormField), '12.ABC.345/01DE-35');
      await tester.pump();

      expect(controller.text, '12.ABC.345/01DE-35');
      expect(formKey.currentState!.validate(), isTrue);
    });

    testWidgets('dígito verificador errado é barrado', (tester) async {
      await pumpForm(tester);
      await typeSlowly(tester, '12ABC34501DE36');

      expect(formKey.currentState!.validate(), isFalse);
      await tester.pump();
      expect(find.text('Documento não é válido'), findsOneWidget);
    });

    testWidgets('letra nos dígitos verificadores é barrada', (tester) async {
      await pumpForm(tester);
      await typeSlowly(tester, '12ABC34501DEA5');

      expect(formKey.currentState!.validate(), isFalse);
    });

    testWidgets('símbolos e espaços são ignorados', (tester) async {
      await pumpForm(tester);
      await typeSlowly(tester, '12 ABC*345#01DE 35');

      expect(controller.text, '12.ABC.345/01DE-35');
    });
  });

  testWidgets('documento vazio é aceito (campo opcional)', (tester) async {
    await pumpForm(tester);
    expect(formKey.currentState!.validate(), isTrue);
    expect(montarCliente().documento, '');
  });
}
