import 'package:intl/intl.dart';

class Money {
  const Money._();

  static final _cop = NumberFormat(r'$#,##0', 'es_CO');

  static String format(double amount) => _cop.format(amount);

  static String signed(double amount) =>
      (amount > 0 ? '+' : '') + _cop.format(amount);

  static String percent(double value, {int decimals = 1}) =>
      '${value.abs().toStringAsFixed(decimals)}%';
}

class Dates {
  const Dates._();

  static DateTime? tryParse(String? iso) => iso == null ? null : DateTime.tryParse(iso);

  static String dayMonth(String iso) =>
      DateFormat('d MMM', 'es').format(DateTime.parse(iso));

  static String monthName(String iso) =>
      DateFormat('MMMM', 'es').format(DateTime.parse(iso));

  static String relativeDay(String iso) {
    final d = DateTime.parse(iso);
    final now = DateTime.now();
    final diff = DateTime(now.year, now.month, now.day)
        .difference(DateTime(d.year, d.month, d.day))
        .inDays;
    if (diff == 0) return 'Hoy';
    if (diff == 1) return 'Ayer';
    return DateFormat('d MMM', 'es').format(d);
  }

  static String longDate(String iso) =>
      DateFormat("d 'de' MMMM 'de' y", 'es').format(DateTime.parse(iso));

  static String longDay(DateTime instant) =>
      DateFormat("d 'de' MMMM", 'es').format(instant.toLocal());

  static String greeting(DateTime now) {
    final h = now.hour;
    if (h < 12) return 'Buenos días';
    if (h < 19) return 'Buenas tardes';
    return 'Buenas noches';
  }
}