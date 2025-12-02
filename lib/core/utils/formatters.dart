import 'package:flutter/services.dart';

class Formatters {
  static String dateDdMmYyyy(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    final y = date.year.toString();
    return '$d.$m.$y';
  }

  static String confidencePercent(double value) {
    final p = (value * 100).clamp(0, 100).round();
    return '$p%';
  }
}

class TrimTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    final trimmed = newValue.text.trimLeft();
    final diff = newValue.text.length - trimmed.length;

    return newValue.copyWith(
      text: trimmed,
      selection: TextSelection.collapsed(
        offset: newValue.selection.end - diff,
      ),
    );
  }
}

class EmailTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    final cleaned = newValue.text.replaceAll(' ', '').toLowerCase();
    return newValue.copyWith(
      text: cleaned,
      selection: TextSelection.collapsed(offset: cleaned.length),
    );
  }
}
