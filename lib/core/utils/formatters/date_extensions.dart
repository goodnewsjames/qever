import 'package:intl/intl.dart';

/// Very short: 05/02/26 or 05 Feb 26 (depending on locale)
String formatShortDate(
  DateTime dateTime, {
  String? pattern,
}) {
  final format = pattern ?? "dd MMM, y";
  return DateFormat(format).format(dateTime);
}

/// Very short date and time: 05/02/26 05:30 am 

String formatShortDateTime(DateTime dateTime) {
  return DateFormat(
    'dd-MM-yyyy hh:mm a',
  ).format(dateTime).toLowerCase();
}

/// Standard note app style: 5 February 2026, 8:49 AM
String formatLongDate(
  DateTime dateTime, {
  String? pattern,
}) {
  final format = pattern ?? "dd MMMM y, hh:mm a";
  return DateFormat(format).format(dateTime);
}

/// Relative time (today, yesterday, 3 days ago, etc.)
/// Useful for lists like Google Keep / Apple Notes

String formatRelativeDate(DateTime dateTime) {
  final now = DateTime.now();
  // Compare calendar dates, not elapsed 24-hour periods.
  final today = DateTime(now.year, now.month, now.day);
  final date = DateTime(
    dateTime.year,
    dateTime.month,
    dateTime.day,
  );

  final difference = today.difference(date).inDays;

  if (difference == 0) {
    // Today: show the exact modification time.
    return DateFormat(
      'hh:mm a',
    ).format(dateTime).toLowerCase();
  }
  if (difference == 1) {
    return 'Yesterday';
  }
  if (difference < 7) {
    return '$difference days ago';
  }
  if (difference < 30) {
    final weeks = (difference / 7).floor();
    return '$weeks ${weeks == 1 ? 'week' : 'weeks'} ago';
  }
  if (difference < 365) {
    final months = (difference / 30).floor();
    return '$months ${months == 1 ? 'month' : 'months'} ago';
  }
  final years = (difference / 365).floor();
  return '$years ${years == 1 ? 'year' : 'years'} ago';
}


/// Very compact: just time if today, otherwise short date

String formatSmartDate(DateTime dateTime) {
  final now = DateTime.now();

  final today = DateTime(now.year, now.month, now.day);
  final date = DateTime(
    dateTime.year,
    dateTime.month,
    dateTime.day,
  );


  if (date == today) {
    return DateFormat('hh:mm a').format(dateTime).toLowerCase();
  }

  return DateFormat(
    'EEEE, d MMM yyy · hh:mm a',
  ).format(dateTime);
}

