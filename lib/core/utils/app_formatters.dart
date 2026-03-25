import 'package:intl/intl.dart';

class AppFormatters {
  static String currency(num value) {
    return NumberFormat.currency(symbol: '\$', decimalDigits: 2).format(value);
  }

  static String date(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(dateTime.year, dateTime.month, dateTime.day);
    final dayDiff = today.difference(target).inDays;

    if (dayDiff == 0) {
      return 'Today, ${DateFormat('h:mm a').format(dateTime)}';
    }
    if (dayDiff == 1) {
      return 'Yesterday, ${DateFormat('h:mm a').format(dateTime)}';
    }

    return DateFormat('EEE dd MMM, h:mm a').format(dateTime);
  }

  static String maskedCard(String number, {bool visible = false}) {
    if (visible) return number;

    final parts = number.split(' ');
    if (parts.length != 4) return number;

    return '**** **** **** ${parts.last}';
  }
}
