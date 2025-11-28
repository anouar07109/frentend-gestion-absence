import 'dart:math';
import 'package:flutter/material.dart';

class BackgroundPainter extends CustomPainter {
  final double value;
  const BackgroundPainter(this.value);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    paint.shader = LinearGradient(
      colors: [
        const Color.fromARGB(255, 94, 93, 93)
            .withOpacity(0.5 + sin(value * 2) * 0.15),
        Colors.black.withOpacity(0.9),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    final circle = Paint()
      ..color = Colors.white.withOpacity(0.04)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 50);

    double cx = size.width * (0.5 + sin(value * 2 * pi) * 0.25);
    double cy = size.height * (0.5 + cos(value * 2 * pi) * 0.25);

    canvas.drawCircle(Offset(cx, cy), 180, circle);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
