import 'package:flutter/material.dart';

Future<void> pickTime({
  required BuildContext context,
  String? initialTime, // format: "HH:mm"
  required void Function(String selectedTime) onTimePicked, // returning String
  bool use24HourFormat = false,
}) async {
  // Parse initialTime string to TimeOfDay
  var initial = TimeOfDay.now();
  if (initialTime != null && initialTime.isNotEmpty) {
    try {
      final parts = initialTime.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      initial = TimeOfDay(hour: hour, minute: minute);
    } catch (_) {
      initial = TimeOfDay.now();
    }
  }

  final pickedTime = await showTimePicker(
    context: context,
    initialTime: initial,
    builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          timePickerTheme: const TimePickerThemeData(
            dayPeriodTextColor: Colors.white,
            dialTextStyle: TextStyle(color: Colors.white)
          )
        ),
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: use24HourFormat),
          child: child!,
        ),
      ),
  );

  if (pickedTime != null) {
    // Format time as a string
    final now = DateTime.now();
    final dateTime = DateTime(
      now.year,
      now.month,
      now.day,
      pickedTime.hour,
      pickedTime.minute,
    );
    final formattedTime =
        use24HourFormat
            ? '${pickedTime.hour.toString().padLeft(2, '0')}:${pickedTime.minute.toString().padLeft(2, '0')}'
            : TimeOfDay.fromDateTime(
              dateTime,
            ).format(context); // e.g., "2:30 PM"

    onTimePicked(formattedTime);
  }
}
