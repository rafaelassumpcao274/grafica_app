import 'package:cpf_cnpj_validator/cnpj_validator.dart';
import 'package:cpf_cnpj_validator/cpf_validator.dart';
import 'package:unilith_app/features/ordemServico/domain/vos/value_object.dart';

class Documento implements ValueObject {
  final String _value;

  Documento(this._value);

  @override
  String? validator() {
    final digits = toStringOnlyNumbers();

    if (digits.isEmpty) return null;

    if (digits.length == 11) {
      return CPFValidator.isValid(digits) ? null : 'Documento não é válido';
    }

    if (digits.length == 14) {
      return CNPJValidator.isValid(digits) ? null : 'Documento não é válido';
    }

    return 'Documento incompleto';
  }

  @override
  String toString() => _value;

  String toStringOnlyNumbers() => _value.replaceAll(RegExp(r'[^\d]'), '');
}
