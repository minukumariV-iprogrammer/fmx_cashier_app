import 'package:flutter/material.dart';

class CustomRadioWithTick<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final Color activeColor;
  final Color inactiveColor;
  final double size;

  const CustomRadioWithTick({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.size = 24.0,
    this.activeColor = Colors.green, // Default active color
    this.inactiveColor = Colors.grey,   // Default inactive color
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = value == groupValue;

    return GestureDetector(
      onTap: () {
        // Only trigger onChanged if it's not null
        if (onChanged != null) {
          onChanged!(value);
        }
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: isSelected ? activeColor : Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? activeColor : inactiveColor,
            width: 2.0,
          ),
        ),
        child: isSelected
            ? Icon(
          Icons.check,
          color: Colors.white,
          size: size * 0.7,
        )
            : null,
      ),
    );
  }
}