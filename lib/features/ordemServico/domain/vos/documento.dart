import 'package:cpf_cnpj_validator/cpf_validator.dart';
import 'package:unilith_app/features/ordemServico/domain/vos/value_object.dart';

/// CPF (11 dígitos) ou CNPJ (14 caracteres). O CNPJ pode ser alfanumérico:
/// os 12 primeiros caracteres aceitam letras e números, e os 2 dígitos
/// verificadores finais são sempre numéricos.
class Documento implements ValueObject {
  final String _value;

  Documento(this._value);

  static const int cpfLength = 11;
  static const int cnpjLength = 14;

  static final RegExp _digits = RegExp(r'^\d+$');
  static final RegExp _cnpjFormat = RegExp(r'^[A-Z0-9]{12}\d{2}$');

  /// Remove máscara e espaços e converte para maiúsculas.
  static String normalize(String value) =>
      value.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');

  @override
  String? validator() {
    final value = normalized;

    if (value.isEmpty) return null;

    if (value.length == cpfLength) {
      return _digits.hasMatch(value) && CPFValidator.isValid(value)
          ? null
          : 'Documento não é válido';
    }

    if (value.length == cnpjLength) {
      return isValidCnpj(value) ? null : 'Documento não é válido';
    }

    return 'Documento incompleto';
  }

  /// Valida CNPJ numérico ou alfanumérico (já sem máscara, em maiúsculas).
  static bool isValidCnpj(String cnpj) {
    if (!_cnpjFormat.hasMatch(cnpj)) return false;

    // Sequência de um único caractere repetido não é um CNPJ.
    if (cnpj.split('').toSet().length == 1) return false;

    final dv1 = _checkDigit(cnpj.substring(0, 12));
    final dv2 = _checkDigit(cnpj.substring(0, 12) + dv1);
    return cnpj.substring(12) == '$dv1$dv2';
  }

  /// Dígito verificador (módulo 11). Cada caractere vale o seu código ASCII
  /// menos 48: números mantêm o valor e as letras viram 17 (A) a 42 (Z).
  static String _checkDigit(String base) {
    var weight = 2;
    var sum = 0;
    for (var i = base.length - 1; i >= 0; i--) {
      sum += (base.codeUnitAt(i) - 48) * weight;
      weight = weight == 9 ? 2 : weight + 1;
    }
    final rest = sum % 11;
    return (rest < 2 ? 0 : 11 - rest).toString();
  }

  @override
  String toString() => _value;

  /// Valor para gravar: sem máscara e em maiúsculas (aceita CNPJ com letras).
  String get normalized => normalize(_value);

  /// Só os dígitos do valor (mantido para CPF e CNPJ numérico).
  String toStringOnlyNumbers() => _value.replaceAll(RegExp(r'[^\d]'), '');
}
