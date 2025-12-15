import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Particle Painter for animated background effects
class ParticlePainter extends CustomPainter {
  final double animationValue;

  ParticlePainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.red.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 50; i++) {
      final x = (i * 37.5 + animationValue * 100) % size.width;
      final y = (i * 23.7 + animationValue * 80) % size.height;
      final radius = (math.sin(animationValue * math.pi * 2 + i) + 1) * 2;
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(ParticlePainter oldDelegate) => true;
}
