import 'package:intl/intl.dart';

class DateFormatUtil {
  /// Formats a given DateTime based on conditions such as same day, same week, etc.
  static String formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));

    final dateFormat = DateFormat('MMM d');
    final timeFormat = DateFormat('h:mma');
    final dayFormat = DateFormat('EEEE');

    if (isSameDay(dateTime, now)) {
      return timeFormat.format(dateTime);
    }

    if (dateTime.isAfter(startOfWeek.subtract(const Duration(days: 1))) &&
        dateTime.isBefore(endOfWeek.add(const Duration(days: 1)))) {
      return dayFormat.format(dateTime);
    }

    return dateFormat.format(dateTime);
  }

  /// Parses a given date and returns relative or formatted date.
  static String parseDate(DateTime date) {
    final now = DateTime.now();
    date = date.toLocal();

    if (isSameDay(date, now)) {
      int minutesAgo = now.difference(date).inMinutes;
      return '$minutesAgo minutes ago'; // Minutes ago for same day
    }
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));

    if (date.isAfter(startOfWeek) && date.isBefore(endOfWeek.add(const Duration(days: 1)))) {
      int daysAgo = now.difference(date).inDays;
      return '$daysAgo days ago';
    }

    return DateFormat('d MMMM yyyy').format(date);
  }

  /// Helper function to check if two DateTimes are on the same day.
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }
}
