import 'package:flutter/material.dart';

class DashedLine extends StatelessWidget {
  final double length;
  final double strokeWidth;
  final Color color;
  final double dashLength;
  final double dashSpace;
  final Axis direction;

  const DashedLine({
    super.key,
    this.length = 100,
    this.strokeWidth = 1,
    this.color = Colors.black,
    this.dashLength = 3,
    this.dashSpace = 3,
    this.direction = Axis.vertical, // default: vertical
  });

  @override
  Widget build(BuildContext context) => CustomPaint(
      size: direction == Axis.vertical
          ? Size(strokeWidth, length)
          : Size(length, strokeWidth),
      painter: _DashLinePainter(
        color: color,
        strokeWidth: strokeWidth,
        dashLength: dashLength,
        dashSpace: dashSpace,
        direction: direction,
      ),
    );
}

class _DashLinePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashLength;
  final double dashSpace;
  final Axis direction;

  _DashLinePainter({
    required this.color,
    required this.strokeWidth,
    required this.dashLength,
    required this.dashSpace,
    required this.direction,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    double start = 0;
    while (start < (direction == Axis.vertical ? size.height : size.width)) {
      if (direction == Axis.vertical) {
        canvas.drawLine(Offset(0, start), Offset(0, start + dashLength), paint);
      } else {
        canvas.drawLine(Offset(start, 0), Offset(start + dashLength, 0), paint);
      }
      start += dashLength + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
