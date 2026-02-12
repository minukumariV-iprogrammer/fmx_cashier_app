import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class Helper{
  static String formatOtpTimerDuration(int totalSeconds) {
    if (totalSeconds < 0) totalSeconds = 0; // Ensure non-negative
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    if (minutes > 0) {
      return '${minutes}m ${seconds.toString().padLeft(2, '0')}s';
    } else {
      return '${seconds}s';
    }
  }
  static Future<DateTime?> pickDateTime(
      BuildContext context, {
        DateTime? initialDate,
        DateTime? firstDate,
      }) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final effectiveFirstDate = firstDate ?? today;
    final effectiveInitialDate =
    (initialDate != null && initialDate.isAfter(effectiveFirstDate))
        ? initialDate
        : effectiveFirstDate;
    return await showDatePicker(
      context: context,
      initialDate: effectiveInitialDate,
      firstDate: effectiveFirstDate,
      lastDate: DateTime(now.year + 100),
      helpText: 'Select Date',
      fieldHintText: 'dd/mm/yyyy',
      errorFormatText: 'Enter a valid date',
      errorInvalidText: 'Enter a date within the valid range',
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      locale: const Locale('en', 'IN'),
    );
  }

  //pick any date eg.DOB or Annivarsay
  static Future<DateTime?> pickAnyDate(
      BuildContext context, {
        DateTime? initialDate,
      }) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime(DateTime.now().year - 100),
      lastDate: DateTime(DateTime.now().year + 100),
      helpText: 'Select Date',
      fieldHintText: 'dd/mm/yyyy',
      errorFormatText: 'Enter a valid date',
      errorInvalidText: 'Enter a date within the valid range',
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      locale: const Locale('en', 'IN'),
    );
    return pickedDate;
  }

  static String formatIndianCurrency(String? budget) {
    if (budget == null || budget.trim().isEmpty) return '--';

    final numericValue = num.tryParse(budget.trim());
    if (numericValue == null) return '--';

    final format = NumberFormat.decimalPattern('en_IN');
    return '₹${format.format(numericValue)}';
  }

  static String formatToMonthlyAmount(num number) {
    if (number >= 10000000) {
      final result = number / 10000000;
      // Removes .0 from the end if it's a whole number
      final formatted = result.toStringAsFixed(1).replaceAll(RegExp(r'\.0$'), '');
      return '₹${formatted}Cr/m';
    } else if (number >= 100000) {
      final result = number / 100000;
      final formatted = result.toStringAsFixed(1).replaceAll(RegExp(r'\.0$'), '');
      return '₹${formatted}L/m';
    } else if (number >= 1000) {
      final result = number / 1000;
      final formatted = result.toStringAsFixed(1).replaceAll(RegExp(r'\.0$'), '');
      return '₹${formatted}k/m';
    } else {
      // For numbers less than 1000
      return '₹${number.toStringAsFixed(0)}/m';
    }
  }
  static String formatToTextWithoutDecimal(num number) {
    return number % 1 == 0
        ? number.toInt().toString()
        : number.toString();
  }
  static String formatToText(num number) {
    // if (number >= 10000000) {
    //   final result = number / 10000000;
    //   // Removes .0 from the end if it's a whole number
    //   final formatted = result.toStringAsFixed(1).replaceAll(RegExp(r'\.0$'), '');
    //   return '${formatted}Cr';
    // } else if (number >= 100000) {
    //   final result = number / 100000;
    //   final formatted = result.toStringAsFixed(1).replaceAll(RegExp(r'\.0$'), '');
    //   return '${formatted}L';
    // } else if (number >= 1000) {
    //   final result = number / 1000;
    //   final formatted = result.toStringAsFixed(1).replaceAll(RegExp(r'\.0$'), '');
    //   return '${formatted}k';
    // } else {
    //   // For numbers less than 1000
    //   return number.toStringAsFixed(0);
    // }
    return number.toString();
  }

  Future<void> launchUri(Uri url,{LaunchMode mode = LaunchMode.platformDefault}) async {
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: mode);
      } else {

      }
    } catch (e) {
      if (kDebugMode) {
        print('Error launching URL: $e');
      }
    }
  }

}