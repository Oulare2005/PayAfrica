import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class AmountThousandsFormatter extends TextInputFormatter {
  final NumberFormat _fmt = NumberFormat.decimalPattern(); // ex: 12 345
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    // garde seulement les chiffres
    final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) {
      return const TextEditingValue(text: '', selection: TextSelection.collapsed(offset: 0));
    }
    final value = int.parse(digits);
    final newText = _fmt.format(value);
    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }

  static int parseToInt(String formatted) =>
      int.tryParse(formatted.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
}
