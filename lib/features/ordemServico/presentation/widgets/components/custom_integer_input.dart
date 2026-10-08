import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../core/formatter/number_input_formatters.dart';
import '../../core/theme.dart';

class CustomIntegerInput extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData? icon;
  final String? Function(String?)? validator;
  final bool enabled;
  final bool useThousandsSeparator; // nova opção para formatação de milhares

  const CustomIntegerInput({
    super.key,
    required this.controller,
    required this.hintText,
    this.icon,
    this.validator,
    this.enabled = true,
    this.useThousandsSeparator = false,
  });

  @override
  State<CustomIntegerInput> createState() => _CustomIntegerInputState();
}

class _CustomIntegerInputState extends State<CustomIntegerInput> {
  @override
  void initState() {
    super.initState();
    // O texto vindo de fora (ex.: valor carregado de uma OS) ainda não passou
    // pelos formatadores. Normaliza uma única vez, depois do primeiro frame:
    // mexer no controller durante o build notificaria o Form pai no meio da
    // construção da árvore.
    WidgetsBinding.instance.addPostFrameCallback((_) => _normalize());
  }

  void _normalize() {
    if (!mounted) return;
    final controller = widget.controller;
    final digits = controller.text.replaceAll(RegExp(r'[^\d]'), '');
    if (digits.isEmpty) return;

    var text = int.parse(digits).toString();
    if (widget.useThousandsSeparator) {
      text = ThousandsFormatter().ThousandsFormatNumber(text);
    }
    if (text != controller.text) controller.text = text;
  }

  void _selectAllIfZero() {
    final controller = widget.controller;
    if (isZeroText(controller.text)) {
      controller.selection =
          TextSelection(baseOffset: 0, extentOffset: controller.text.length);
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<TextInputFormatter> inputFormatters = [
      const IntegerInputFormatter(),
      if (widget.useThousandsSeparator) ThousandsFormatter(),
    ];

    return Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border:
              Border.all(color: AppColors.mediumGray.withValues(alpha: 0.3)),
          boxShadow: AppShadows.of([
            BoxShadow(
              color: AppColors.primaryBlue.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ]),
        ),
        child: TextFormField(
          controller: widget.controller,
          validator: widget.validator ??
              (value) {
                if (value == null || value.isEmpty) {
                  return 'Informe um valor';
                }
                final number = int.tryParse(value.replaceAll('.', ''));
                if (number == null) return 'Valor inválido';
                return null;
              },
          enabled: widget.enabled,
          keyboardType: TextInputType.number,
          inputFormatters: inputFormatters,
          onTap: _selectAllIfZero,
          style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.textDark),
          decoration: InputDecoration(
              prefixIcon: widget.icon != null ? Icon(widget.icon) : null,
              prefixStyle: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 15,
                  fontWeight: FontWeight.w600),
              labelText: widget.hintText,
              filled: true,
              fillColor: Colors.white,
              border: InputBorder.none,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 16, vertical: 16)),
        ));
  }
}

// Formatter simples de milhares
class ThousandsFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {

    String digitsOnly = newValue.text.replaceAll(RegExp(r'[^\d]'), '');

    if (digitsOnly.isEmpty) return const TextEditingValue(text: '');

    String newText = ThousandsFormatNumber(digitsOnly);

    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }

  String ThousandsFormatNumber(String digitsOnly) {
    final number = int.parse(digitsOnly);
    final newText = NumberFormat('#,###', 'pt_BR').format(number);
    return newText;
  }
}
