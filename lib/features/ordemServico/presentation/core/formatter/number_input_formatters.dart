import 'package:flutter/services.dart';

/// Campo decimal: aceita dígitos e um único separador decimal (`.` ou `,`,
/// que vira `.`), com no máximo [decimalDigits] casas e sem zeros à
/// esquerda (`05` → `5`, `.` → `0.`). Preserva a posição do cursor.
class DecimalInputFormatter extends TextInputFormatter {
  final int decimalDigits;

  const DecimalInputFormatter({this.decimalDigits = 2});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final source = newValue.text;
    final extent = newValue.selection.extentOffset;

    final buffer = StringBuffer();
    var seenSeparator = false;
    var decimals = 0;
    var keptBeforeCursor = 0;

    for (var i = 0; i < source.length; i++) {
      final ch = source[i];
      final isDigit = ch.codeUnitAt(0) >= 48 && ch.codeUnitAt(0) <= 57;
      var keep = false;

      if (isDigit) {
        if (!seenSeparator) {
          keep = true;
        } else if (decimals < decimalDigits) {
          decimals++;
          keep = true;
        }
      } else if ((ch == '.' || ch == ',') &&
          !seenSeparator &&
          decimalDigits > 0) {
        seenSeparator = true;
        keep = true;
      }

      if (keep) {
        buffer.write(isDigit ? ch : '.');
        if (extent >= 0 && i < extent) keptBeforeCursor++;
      }
    }

    var text = buffer.toString();
    final dot = text.indexOf('.');
    var intPart = dot < 0 ? text : text.substring(0, dot);
    final rest = dot < 0 ? '' : text.substring(dot);

    var cursor = keptBeforeCursor;
    final stripped = intPart.replaceFirst(RegExp(r'^0+(?=\d)'), '');
    cursor -= intPart.length - stripped.length;
    intPart = stripped;
    if (intPart.isEmpty && rest.isNotEmpty) {
      intPart = '0';
      cursor += 1;
    }

    text = intPart + rest;
    cursor = cursor.clamp(0, text.length);
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: cursor),
    );
  }
}

/// Campo inteiro: só dígitos e sem zeros à esquerda (`05` → `5`; vazio
/// continua vazio). Preserva a posição do cursor.
class IntegerInputFormatter extends TextInputFormatter {
  const IntegerInputFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final source = newValue.text;
    final extent = newValue.selection.extentOffset;

    final buffer = StringBuffer();
    var keptBeforeCursor = 0;
    for (var i = 0; i < source.length; i++) {
      final code = source.codeUnitAt(i);
      if (code >= 48 && code <= 57) {
        buffer.write(source[i]);
        if (extent >= 0 && i < extent) keptBeforeCursor++;
      }
    }

    final digits = buffer.toString();
    final stripped = digits.replaceFirst(RegExp(r'^0+(?=\d)'), '');
    final cursor =
        (keptBeforeCursor - (digits.length - stripped.length)).clamp(0, stripped.length);

    return TextEditingValue(
      text: stripped,
      selection: TextSelection.collapsed(offset: cursor),
    );
  }
}

/// Texto que representa zero (`0`, `0.0`, `0.00`, `0,00`...), para
/// selecionar tudo ao tocar no campo e o primeiro dígito substituir o zero.
bool isZeroText(String text) {
  final t = text.replaceAll(' ', '').replaceAll(' ', '').trim();
  if (t.isEmpty) return false;
  return RegExp(r'^0+([.,]0*)?$').hasMatch(t);
}
