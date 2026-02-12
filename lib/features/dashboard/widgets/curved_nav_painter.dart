import 'package:flutter/material.dart';

class CurvedNavPainter extends CustomPainter {
  final Color color;
  final double fabSize;
  final double notchMargin;
  final double elevation;

  CurvedNavPainter({
    required this.color,
    this.fabSize = 75.0,
    this.notchMargin = 8.0,
    this.elevation = 8.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final mainPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final centerWidth = size.width / 2;
    final fabRadiusWithMargin = (fabSize / 2) + notchMargin;

    final curveDepth = fabSize * 0.95;

    final shadowPath = Path();
    shadowPath.moveTo(0, 10); // Start top-left
    shadowPath.lineTo(centerWidth - fabRadiusWithMargin - notchMargin, 0);

    shadowPath.quadraticBezierTo(
      centerWidth - fabRadiusWithMargin,
      0,
      centerWidth - fabRadiusWithMargin + (notchMargin / 2),
      curveDepth * 0.35,
    );

    shadowPath.cubicTo(
      centerWidth - (fabRadiusWithMargin * 0.6),
      curveDepth,
      centerWidth + (fabRadiusWithMargin * 0.6),
      curveDepth,
      centerWidth + fabRadiusWithMargin - (notchMargin / 2),
      curveDepth * 0.35,
    );

    shadowPath.quadraticBezierTo(
      centerWidth + fabRadiusWithMargin,
      0,
      centerWidth + fabRadiusWithMargin + notchMargin,
      0,
    );

    shadowPath.lineTo(size.width, 10);

    final fillPath = Path.from(shadowPath);
    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();
    canvas.drawShadow(shadowPath, Colors.black.withValues(alpha: 0.25), elevation, true);
    canvas.drawPath(fillPath, mainPaint);
  }

  @override
  bool shouldRepaint(covariant CurvedNavPainter oldDelegate) =>
      oldDelegate.color != color ||
          oldDelegate.fabSize != fabSize ||
          oldDelegate.notchMargin != notchMargin ||
          oldDelegate.elevation != elevation;
}
