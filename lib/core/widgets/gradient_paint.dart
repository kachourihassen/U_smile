import 'package:flutter/material.dart';

class GradientBorderPainter extends CustomPainter {
  final Gradient gradient;
  final double strokeWidth;
  final double radius;

  GradientBorderPainter({
    required this.gradient,
    required this.strokeWidth,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final outerRect = Rect.fromLTWH(0, 0, size.width, size.height);
    final innerRect = Rect.fromLTWH(
      strokeWidth / 2,
      strokeWidth / 2,
      size.width - strokeWidth,
      size.height - strokeWidth,
    );

    final outerPaint = Paint()
      ..shader = gradient.createShader(outerRect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final innerPaint = Paint()..color = Colors.transparent;

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(outerRect, Radius.circular(radius)))
      ..addRRect(RRect.fromRectAndRadius(innerRect, Radius.circular(radius)))
      ..fillType = PathFillType.evenOdd;

    canvas.drawPath(path, outerPaint);
    canvas.drawPath(path, innerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
