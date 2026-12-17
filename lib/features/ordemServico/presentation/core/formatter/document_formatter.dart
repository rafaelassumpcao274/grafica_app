import '../../../domain/vos/documento.dart';

/// Máscara de CPF (000.000.000-00) e de CNPJ, numérico ou alfanumérico
/// (AA.AAA.AAA/AAAA-00).
class DocumentFormatter {
  static final RegExp _onlyDigits = RegExp(r'^\d+$');

  static String formatter(String value) {
    var v = Documento.normalize(value);
    if (v.length > Documento.cnpjLength) v = v.substring(0, Documento.cnpjLength);

    if (v.length == Documento.cpfLength && _onlyDigits.hasMatch(v)) {
      return '${v.substring(0, 3)}.${v.substring(3, 6)}.'
          '${v.substring(6, 9)}-${v.substring(9)}';
    }
    if (v.length == Documento.cnpjLength) {
      return '${v.substring(0, 2)}.${v.substring(2, 5)}.${v.substring(5, 8)}/'
          '${v.substring(8, 12)}-${v.substring(12)}';
    }
    return v;
  }
}
