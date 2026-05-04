import 'package:intl/intl.dart';

class Formatters {
  Formatters._();

  static String compactCurrency(num value, {String locale = 'en_US'}) {
    final f = NumberFormat.compactCurrency(
      locale: locale,
      symbol: r'$',
      decimalDigits: value < 1000 ? 0 : 1,
    );
    return f.format(value);
  }

  static String monthYear(DateTime date, {String locale = 'en_US'}) =>
      DateFormat.yMMM(locale).format(date);

  static String compactInt(num value, {String locale = 'en_US'}) =>
      NumberFormat.compact(locale: locale).format(value);
}
