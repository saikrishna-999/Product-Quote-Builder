import 'package:intl/intl.dart';

class Formatting {
  // Returns a human-friendly money string with optional locale/symbol override.
  static String currency(double value, {String? locale, String? symbol}) {
    try {
      final fmt = (symbol != null)
          ? NumberFormat.currency(locale: locale, symbol: symbol)
          : NumberFormat.simpleCurrency(locale: locale);
      return fmt.format(value);
    } catch (_) {
      // Fallback to a default format if the locale/symbol is invalid.
      return NumberFormat.currency(locale: 'en_US', symbol: r'$').format(value);
    }
  }
}
