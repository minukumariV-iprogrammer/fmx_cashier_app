// Custom Painter for the Rainbow Border
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

class RainbowBorderPainter extends CustomPainter {
  final double borderWidth;
  final List<Color> rainbowColors = const [
    AppTheme.wheelBorderOne,
    AppTheme.wheelBorderTwo
  ];

  RainbowBorderPainter({required this.borderWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..style = PaintingStyle.stroke // We want a stroke (a line), not a fill
      ..strokeWidth = borderWidth   // The thickness of the border
      ..shader = SweepGradient(
        colors: rainbowColors,
        // Define stops for even distribution of colors
        stops: List.generate(rainbowColors.length, (index) => index / (rainbowColors.length - 1)),
        // Optional: Adjust startAngle and endAngle if needed
        // startAngle: 0.0, (default is 3 o'clock)
        // endAngle: math.pi * 2,
      ).createShader(rect); // Create shader based on the painter's full bounds

    // Calculate the center and radius for the circle
    // The circle is drawn within the bounds of the CustomPaint widget.
    // The radius is adjusted by half the borderWidth so the stroke is centered on the edge.
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) / 2) - (borderWidth / 2);

    if (radius > 0) { // Only draw if radius is positive
      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant RainbowBorderPainter oldDelegate) => oldDelegate.borderWidth != borderWidth;

}