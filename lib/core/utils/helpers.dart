import 'package:intl/intl.dart';

class Helpers {
  Helpers._();

  /// Default locale for the application (Indonesian)
  static const String _defaultLocale = 'id_ID';

  static String formatCurrency(double amount) {
    try {
      return NumberFormat.currency(
        locale: _defaultLocale,
        symbol: 'Rp ',
        decimalDigits: 0,
      ).format(amount);
    } catch (_) {
      // fallback kalau locale data belum siap
      return 'Rp ${amount.toStringAsFixed(0)}';
    }
  }

  static String formatDate(DateTime date) {
    try {
      return DateFormat('dd MMM yyyy', _defaultLocale).format(date);
    } catch (_) {
      return '${date.day.toString().padLeft(2, '0')} ${_monthName(date.month)} ${date.year}';
    }
  }

  static String formatShortDate(DateTime date) {
    try {
      return DateFormat('dd/MM', _defaultLocale).format(date);
    } catch (_) {
      return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}';
    }
  }

  static String formatShortMonth(DateTime date) {
    try {
      return DateFormat('MMM', _defaultLocale).format(date);
    } catch (_) {
      return _monthName(date.month);
    }
  }

  static String formatDateTime(DateTime date) {
    try {
      return DateFormat('dd MMM yyyy, HH:mm', _defaultLocale).format(date);
    } catch (_) {
      return '${date.day.toString().padLeft(2, '0')} ${_monthName(date.month)} ${date.year}, ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    }
  }

  static String formatCubicMeters(double value) {
    return '${value.toStringAsFixed(0)} m³';
  }

  static String formatNumber(double value) {
    try {
      return NumberFormat.decimalPattern('id_ID').format(value);
    } catch (_) {
      return value.toStringAsFixed(1);
    }
  }

  static String _monthName(int month) {
    const names = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
      'Jul', 'Agt', 'Sep', 'Okt', 'Nov', 'Des',
    ];
    return names[month];
  }
}
