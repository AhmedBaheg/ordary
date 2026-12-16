import 'package:flutter/material.dart';

/// Custom painter drawing a dashed rounded rectangle border around [ReferralCodeBox].
class ReferralDashedBorderPainter extends CustomPainter {
  const ReferralDashedBorderPainter({
    required this.color,
    required this.radius,
  });

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);
    for (final metric in path.computeMetrics()) {
      for (double dist = 0; dist < metric.length; dist += 12) {
        final end = (dist + 6).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(dist, end), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant ReferralDashedBorderPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}
