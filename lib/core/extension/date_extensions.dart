import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

extension DateStringExtensions on String {
  /// Converts a date string to a "dd MMM yyyy" format.
  /// Example: "19 Jul 2025"
  String toFormattedDate() {
    try {
      final date = DateTime.parse(this);
      return DateFormat('dd MMM yyyy').format(date);
    } catch (_) {
      return this; // Fallback to original string if parse fails
    }
  }

  /// Converts a date string to a "hh:mm a" format (12-hour clock).
  /// Example: "07:31 PM"
  String toFormattedTime() {
    try {
      final date = DateTime.parse(this);
      return DateFormat('hh:mm a').format(date);
    } catch (_) {
      return this;
    }
  }

  /// Converts a date string to a full date and time format.
  /// Example: "19 Jul 2025, 07:31 PM"
  String toFullDateTime() {
    try {
      final date = DateTime.parse(this);
      return DateFormat('dd MMM yyyy, hh:mm a').format(date);
    } catch (_) {
      return this;
    }
  }

  /// Converts a date string to a relative "time ago" format.
  /// Example: "5 minutes ago", "Yesterday", "2 days ago"
  String toTimeAgo() {
    try {
      final date = DateTime.parse(this);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inSeconds < 5) {
        return 'just now';
      } else if (difference.inMinutes < 1) {
        return '${difference.inSeconds} sec ago';
      } else if (difference.inHours < 1) {
        return '${difference.inMinutes} min ago';
      } else if (difference.inHours < 24) {
        return '${difference.inHours} hours ago';
      } else if (difference.inDays < 2) {
        return 'Yesterday';
      } else if (difference.inDays < 7) {
        return '${difference.inDays} days ago';
      } else {
        return toFormattedDate(); // Fallback to standard date format
      }
    } catch (_) {
      return this;
    }
  }
}

extension DateTimeExtensions on DateTime {
  /// Converts the DateTime object to an ISO 8601 formatted string.
  String toIso8601() => toIso8601String();
}

extension DateFormatting on String {
  /// Formats an ISO 8601 date string into a "day Month" format (e.g., "28 July").
  ///
  /// This method is called directly on a string instance.
  /// Returns the formatted date string. If parsing fails, it returns the original
  /// string and prints an error to the debug console.
  String toFormattedDateToDayMonth() {
    try {
      // 1. Parse the string instance ('this') into a DateTime object.
      // The 'Z' at the end indicates that the time is in UTC.
      final dateTime = DateTime.parse(this);

      // 2. Create a DateFormat object with the desired format.
      //    'd'    - Day of the month (e.g., 28)
      //    'MMMM' - Full name of the month (e.g., July)
      final formatter = DateFormat('d MMMM');

      // 3. Format the DateTime object and return the result.
      final formattedDate = formatter.format(dateTime);

      return formattedDate;
    } catch (e) {
      // If the string is not a valid date format, DateTime.parse will throw an exception.
      // It's good practice to handle this gracefully.
      if (kDebugMode) {
        print('Error parsing date for "$this": $e');
      }
      // Return the original string as a fallback.
      return this;
    }
  }
}