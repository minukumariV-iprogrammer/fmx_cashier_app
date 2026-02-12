import 'package:flutter/material.dart';

enum InfoWidgetType { warning, error }
class InfoWidget extends StatelessWidget {
  final String message;
  final InfoWidgetType type;

  const InfoWidget({
    required this.message, super.key,
    this.type = InfoWidgetType.warning,
  });

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor;
    final Color borderColor;
    final Color iconColor;
    final IconData iconData;

    switch (type) {
      case InfoWidgetType.error:
        backgroundColor = const Color(0xFFFFEBEE); // Light Red
        borderColor = const Color(0xFFEF9A9A); // Red
        iconColor = Colors.red[700]!;
        iconData = Icons.error_rounded;
        break;
      case InfoWidgetType.warning:
      backgroundColor = const Color(0xFFE0F7FA); // Light Blue
        borderColor = const Color(0xFFB2EBF2); // Blue
        iconColor = Colors.cyan[700]!;
        iconData = Icons.info;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: borderColor,
          width: 1.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            iconData,
            color: iconColor,
            size: 22.0,
          ),
          const SizedBox(width: 12.0),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: Colors.black.withOpacity(0.75),
                fontSize: 15.0,
                height: 1.4,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
