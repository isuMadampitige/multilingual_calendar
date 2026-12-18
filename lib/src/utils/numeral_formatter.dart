/// Converts Western ASCII digits (`0`–`9`) into locale-specific numeral glyphs
/// (for example, Arabic-Indic `٠`–`٩`).
class NumeralFormatter {
  NumeralFormatter._();

  /// Formats an integer [value] using [digits] when [useLocalizedDigits] is
  /// `true` and [digits] has 10 entries.
  static String formatInt(
    int value, {
    List<String>? digits,
    bool useLocalizedDigits = true,
  }) {
    return formatString(
      value.toString(),
      digits: digits,
      useLocalizedDigits: useLocalizedDigits,
    );
  }

  /// Replaces ASCII digits `0`–`9` in [input] with the corresponding entry in
  /// [digits] when [useLocalizedDigits] is `true`.
  static String formatString(
    String input, {
    List<String>? digits,
    bool useLocalizedDigits = true,
  }) {
    if (!useLocalizedDigits || digits == null || digits.length != 10) {
      return input;
    }

    final buffer = StringBuffer();
    for (var i = 0; i < input.length; i++) {
      final codeUnit = input.codeUnitAt(i);
      if (codeUnit >= 48 && codeUnit <= 57) {
        buffer.write(digits[codeUnit - 48]);
      } else {
        buffer.writeCharCode(codeUnit);
      }
    }
    return buffer.toString();
  }
}
