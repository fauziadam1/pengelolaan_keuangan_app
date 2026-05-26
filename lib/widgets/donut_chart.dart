import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/finance_models.dart';

class DonutChart extends StatelessWidget {
  const DonutChart({super.key, required this.data, required this.total});

  final List<CategoryTotal> data;
  final double total;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: DonutChartPainter(data),
      child: const SizedBox.expand(),
    );
  }
}

class DonutChartPainter extends CustomPainter {
  const DonutChartPainter(this.data);

  final List<CategoryTotal> data;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 14;
    final strokeWidth = radius * 0.28;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final visibleData = data.where((item) => item.amount > 0).toList();
    final total = visibleData.fold<double>(0, (sum, item) => sum + item.amount);
    if (total == 0) return;

    var start = -math.pi / 2;

    final background = Paint()
      ..color = const Color(0xFFE6E8E1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, background);

    for (final item in visibleData) {
      final sweep = (item.amount / total) * math.pi * 2;
      final paint = Paint()
        ..color = item.category.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(rect, start, sweep, false, paint);
      _drawPercentageLabel(canvas, center, radius, start, sweep, item, total);
      start += sweep;
    }
  }

  void _drawPercentageLabel(
    Canvas canvas,
    Offset center,
    double radius,
    double start,
    double sweep,
    CategoryTotal item,
    double total,
  ) {
    final percentage = item.amount / total * 100;

    final angle = start + sweep / 2;
    final labelRadius = radius + 20;
    final labelCenter = Offset(
      center.dx + math.cos(angle) * labelRadius,
      center.dy + math.sin(angle) * labelRadius,
    );
    final textPainter = TextPainter(
      text: TextSpan(
        text: '${percentage.round()}%',
        style: const TextStyle(
          color: Color(0xFF12312E),
          fontSize: 12,
          fontWeight: FontWeight.w900,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    final labelRect = Rect.fromCenter(
      center: labelCenter,
      width: textPainter.width + 14,
      height: textPainter.height + 8,
    );
    final background = RRect.fromRectAndRadius(
      labelRect,
      const Radius.circular(999),
    );
    canvas.drawRRect(background, Paint()..color = Colors.white);
    canvas.drawRRect(
      background,
      Paint()
        ..color = item.category.color.withValues(alpha: 0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    textPainter.paint(
      canvas,
      labelCenter - Offset(textPainter.width / 2, textPainter.height / 2),
    );
  }

  @override
  bool shouldRepaint(covariant DonutChartPainter oldDelegate) {
    return oldDelegate.data != data;
  }
}
