import 'package:flutter/material.dart';

class RoundButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed; // Can be null to disable the button
  final bool isOutlined;
  final bool isLoading;
  final Widget? loadingIndicator; // Optional custom loading widget
  final Color? loadingIndicatorColor; // Color for default CircularProgressIndicator
  final ButtonStyle? style; // Optional custom style for the button
  final TextStyle? textStyle; // Optional custom text style

  const RoundButton({
    required this.text, required this.onPressed, super.key,
    this.isOutlined = false,
    this.isLoading = false,
    this.loadingIndicator,
    this.loadingIndicatorColor,
    this.style,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Determine the button style: passed in, or from theme, or default
    var effectiveStyle = style;
    effectiveStyle ??= isOutlined
          ? theme.outlinedButtonTheme.style
          : theme.elevatedButtonTheme.style;

    // Determine the text style
    final effectiveTextStyle = textStyle ??
        (isOutlined
            ? Theme.of(context).textTheme.labelSmall?.copyWith(
          fontSize: 16, // Default, consider matching theme
          fontWeight: FontWeight.w500,
          letterSpacing: 0,
          color: onPressed == null ? Colors.grey : theme.colorScheme.primary, // Adjust for disabled state
        )
            : Theme.of(context).textTheme.labelSmall?.copyWith(
          fontSize: 16, // Default, consider matching theme
          fontWeight: FontWeight.w500,
          letterSpacing: 0,
          color: onPressed == null ? Colors.white : Colors.white, // Adjust for disabled state
        ));

    Widget buttonChild;
    if (isLoading) {
      buttonChild = loadingIndicator ??
          SizedBox(
            height: 24, // Standard size for an inline loader
            width: 24,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(
                loadingIndicatorColor ?? (isOutlined ? theme.colorScheme.primary : theme.colorScheme.onPrimary),
              ),
            ),
          );
    } else {
      buttonChild = Text(text, style: effectiveTextStyle);
    }

    // Disable onPressed if loading
    final actualOnPressed = isLoading ? null : onPressed;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0), // Default padding around the button
      child: SizedBox(
        width: double.infinity,
        child: isOutlined
            ? OutlinedButton(
          style: effectiveStyle,
          onPressed: actualOnPressed,
          child: buttonChild,
        )
            : ElevatedButton(
          style: effectiveStyle,
          onPressed: actualOnPressed,
          child: buttonChild,
        ),
      ),
    );
  }
}
