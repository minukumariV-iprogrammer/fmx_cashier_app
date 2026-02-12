import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_theme.dart';

class WeekDayCheckboxSelector extends StatefulWidget {
  final Map<String, bool> selectedDays;
  final void Function(String day, bool isSelected) onDayToggle;
  final bool isEnabled;

  const WeekDayCheckboxSelector({
    required this.selectedDays, required this.onDayToggle, super.key,
    this.isEnabled = true
  });

  @override
  State<WeekDayCheckboxSelector> createState() =>
      _WeekDayCheckboxSelectorState();
}

class _WeekDayCheckboxSelectorState extends State<WeekDayCheckboxSelector> {

  @override
  Widget build(BuildContext context) {
    final daysList = widget.selectedDays.entries.toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth) / 4;

        return Wrap(
          runSpacing: 12.h,
          children: [
            ...List.generate(4, (index) => SizedBox(
                width: itemWidth,
                child: _buildCheckboxTile(daysList[index]),
              )),
            ...List.generate(3, (index) => SizedBox(
                width: itemWidth,
                child: _buildCheckboxTile(daysList[index + 4]),
              )),
            SizedBox(width: itemWidth),
          ],
        );
      },
    );
  }

  Widget _buildCheckboxTile(MapEntry<String, bool> entry) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Transform.scale(
          scale: 1.2.h,
          child: IgnorePointer(
            ignoring: !widget.isEnabled,
            child: Checkbox(
              side: const BorderSide(color: AppTheme.color637381),
              activeColor: AppTheme.color00A76F,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.r),
              ),
              value: entry.value,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              onChanged: (bool? newValue) {
                widget.onDayToggle(entry.key, newValue ?? false);
              },
            ),
          ),
        ),
        SizedBox(width: 6.w),
        Flexible(
          child: Text(
            entry.key.substring(0, 3), // Mon, Tue, etc.
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: AppTheme.color1C252E,
            ),
          ),
        ),
      ],
    );
}