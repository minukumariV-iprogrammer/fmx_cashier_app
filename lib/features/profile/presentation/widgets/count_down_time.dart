import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CountdownTimer extends StatefulWidget {
  final String? validUntil;
  final TextStyle? textStyle;

  const CountdownTimer({
    super.key,
    required this.validUntil,
    this.textStyle,
  });

  @override
  State<CountdownTimer> createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  Timer? _timer;
  Duration _remainingTime = Duration.zero;

  @override
  void initState() {
    super.initState();
    _initializeTimer();
  }

  @override
  void didUpdateWidget(covariant CountdownTimer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.validUntil != oldWidget.validUntil) {
      _resetTimer();
    }
  }

  void _initializeTimer() {
    final targetDate = _parseDate(widget.validUntil);
    if (targetDate == null) return;

    final now = DateTime.now();
    if (targetDate.isAfter(now)) {
      _updateRemainingTime();
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        _updateRemainingTime();
      });
    }
  }

  void _updateRemainingTime() {
    final targetDate = _parseDate(widget.validUntil);
    if (targetDate == null) {
      _timer?.cancel();
      return;
    }

    final now = DateTime.now();
    final difference = targetDate.difference(now);

    if (difference.isNegative) {
      if (mounted) {
        setState(() => _remainingTime = Duration.zero);
      }
      _timer?.cancel();
    } else {
      if (mounted) {
        setState(() => _remainingTime = difference);
      }
    }
  }

  DateTime? _parseDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return null;
    try {
      return DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateStr);
    } catch (e) {
      return null;
    }
  }

  void _resetTimer() {
    _timer?.cancel();
    _initializeTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // --- MODIFIED PART IS HERE ---
  @override
  Widget build(BuildContext context) {
    if (_remainingTime.inSeconds <= 0) {
      return const SizedBox.shrink();
    }

    // Calculate days, hours, minutes, and seconds from the remaining duration
    final days = _remainingTime.inDays;
    final hours = (_remainingTime.inHours % 24).toString().padLeft(2, '0');
    final minutes = (_remainingTime.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (_remainingTime.inSeconds % 60).toString().padLeft(2, '0');

    String timeString;
    if (days > 0) {
      // If there's at least one day, show "X Day(s) HH:MM:SS"
      final dayText = days == 1 ? 'Day' : 'Days'; // Handles plural "Days"
      timeString = '$days $dayText';
    } else {
      // Otherwise, just show "HH:MM:SS"
      timeString = '$hours:$minutes:$seconds';
    }

    return Text(timeString, style: widget.textStyle);
  }
}