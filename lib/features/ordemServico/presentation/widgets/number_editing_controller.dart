import 'package:flutter/material.dart';

/// Controller de campos numéricos. O texto é sempre "puro": inteiros como
/// `1500` e decimais com ponto (`1500.50`), sem separador de milhar nem
/// espaços — é o formato que os campos de entrada aceitam e que
/// `double.tryParse`/`int.tryParse` entendem.
class NumberEditingController<T extends num> extends TextEditingController {
  final bool isDecimal;

  NumberEditingController({T? value})
      : isDecimal = T == double,
        super(text: value == null ? '' : _plain(value, T == double));

  static String _plain(num value, bool decimal) =>
      decimal ? value.toStringAsFixed(2) : value.toInt().toString();

  /// Converte texto digitado ou carregado em número, tolerando vírgula
  /// decimal (`1,5`), milhar com ponto (`1.234,56`) e espaços (inclusive o
  /// espaço não separável que a formatação pt_BR de moeda insere).
  static double? parseDecimal(String text) {
    var t = text.replaceAll(' ', '').replaceAll(' ', '').trim();
    if (t.isEmpty) return null;
    if (t.contains(',')) {
      t = t.replaceAll('.', '').replaceAll(',', '.');
    }
    return double.tryParse(t);
  }

  static int? parseInteger(String text) {
    final t = text.replaceAll(' ', '').replaceAll(' ', '').trim();
    if (t.isEmpty) return null;
    return int.tryParse(t.replaceAll('.', '').replaceAll(',', ''));
  }

  /// Retorna o valor como `T`, ou `null` se o campo estiver vazio/inválido.
  T? get number {
    if (isDecimal) {
      final parsed = parseDecimal(text);
      return parsed == null ? null : parsed as T;
    }
    final parsed = parseInteger(text);
    return parsed == null ? null : parsed as T;
  }

  /// Define o valor programaticamente
  void setNumber(T value) {
    text = _plain(value, isDecimal);
  }

  /// Valida o valor atual
  String? validate([String? value]) {
    final raw = value ?? text;
    if (isDecimal) {
      return parseDecimal(raw) == null
          ? 'Digite um valor decimal válido'
          : null;
    }
    return parseInteger(raw) == null ? 'Digite um número inteiro válido' : null;
  }
}
