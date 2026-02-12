import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_theme.dart';

class DropdownFormField<T> extends StatelessWidget {
  final String? labelText;
  final String? hintText;
  final List<T> items;
  final T? value;
  final Widget Function(T item) itemBuilder; // Function to build the display for each item
  final void Function(T? newValue)? onChanged;
  final String? Function(T?)? validator;
  final bool isExpanded;
  final Widget? iconWidget; // Custom icon widget for the dropdown arrow
  final double iconSize;
  final Color? iconEnabledColor;
  final Color? iconDisabledColor;
  final EdgeInsetsGeometry? contentPadding;
  final InputBorder? border;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final Color? dropdownColor;
  final Color? focusColor;

  const DropdownFormField({
    required this.items, required this.itemBuilder, super.key,
    this.value,
    this.onChanged,
    this.labelText,
    this.hintText,
    this.validator,
    this.isExpanded = true,
    this.iconWidget,
    this.iconSize = 24,
    this.iconEnabledColor,
    this.iconDisabledColor,
    this.contentPadding,
    this.border,
    this.focusedBorder,
    this.enabledBorder,
    this.style,
    this.hintStyle,
    this.labelStyle,
    this.dropdownColor,
    this.focusColor,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBorder = border ?? OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(color: AppTheme.greyText, width: 1.w),
    );

    final effectiveFocusedBorder = focusedBorder ?? effectiveBorder.copyWith(
      borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 1.5.w),
    );
    final effectiveEnabledBorder = enabledBorder ?? effectiveBorder;
    final effectiveContentPadding = contentPadding ?? EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h);
    final effectiveIcon = iconWidget ?? Icon(
      Icons.arrow_drop_down,
      size: iconSize.r,
      color: iconEnabledColor ?? AppTheme.primaryColor,
    );

    return DropdownButtonFormField<T>(
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: labelStyle ?? Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 12.sp),
        hintText: hintText,
        hintStyle: hintStyle,
        border: effectiveBorder,
        enabledBorder: effectiveEnabledBorder,
        focusedBorder: effectiveFocusedBorder,
        contentPadding: effectiveContentPadding,
      ),
      value: value,
      isExpanded: isExpanded,
      icon: effectiveIcon,
      iconEnabledColor: iconEnabledColor,
      iconDisabledColor: iconDisabledColor,
      style: style ?? Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 16.sp),
      dropdownColor: dropdownColor,
      focusColor: focusColor ?? AppTheme.backgroundColor,
      onChanged: onChanged,
      validator: validator,
      items: items.map<DropdownMenuItem<T>>((T item) => DropdownMenuItem<T>(
          value: item,
          child: itemBuilder(item),
        )).toList(),
      selectedItemBuilder: (BuildContext context) => items.map<Widget>((T item) => Align(
              alignment: Alignment.centerLeft,
              child: itemBuilder(item)
          )).toList(),
    );
  }
}