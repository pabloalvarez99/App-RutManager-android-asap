import 'package:intl/intl.dart';

class Formatters {
  Formatters._();

  static final _clpFormat = NumberFormat.currency(
    locale: 'es_CL',
    symbol: r'$',
    decimalDigits: 0,
  );

  static final _dateFormat = DateFormat('dd/MM/yyyy');
  static final _dateTimeFormat = DateFormat('dd/MM/yyyy HH:mm');
  static final _timeFormat = DateFormat('HH:mm');

  /// Format amount as Chilean Pesos: $1.234
  static String clp(num amount) => _clpFormat.format(amount);

  /// Format date: 15/02/2026
  static String date(DateTime dt) => _dateFormat.format(dt);

  /// Format datetime: 15/02/2026 14:30
  static String dateTime(DateTime dt) => _dateTimeFormat.format(dt);

  /// Format time: 14:30
  static String time(DateTime dt) => _timeFormat.format(dt);

  /// Format RUT: 12.345.678-9
  static String rut(String raw) {
    final clean = raw.replaceAll(RegExp(r'[^0-9kK]'), '');
    if (clean.length < 2) return clean;

    final body = clean.substring(0, clean.length - 1);
    final dv = clean.substring(clean.length - 1);

    final buffer = StringBuffer();
    for (int i = 0; i < body.length; i++) {
      if (i > 0 && (body.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(body[i]);
    }
    return '$buffer-$dv';
  }

  /// Format quantity with unit
  static String quantity(int qty, [String unit = 'un.']) => '$qty $unit';
}
