import 'package:flutter/material.dart';

import '../models/axis_config.dart';
import '../utils/math_utils.dart';

class ChartAxis {
  static void drawXAxis(
    Canvas canvas,
    Size size,
    AxisConfig config,
    List<dynamic> values,
    double minValue,
    double maxValue,
    EdgeInsets padding,
  ) {
    final paint = Paint()
      ..color = config.gridLineColor ?? Colors.grey[300]!
      ..strokeWidth = config.gridLineWidth ?? 1.0;

    final axisPaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2.0;

    // Draw axis line
    canvas.drawLine(
      Offset(padding.left, size.height - padding.bottom),
      Offset(size.width - padding.right, size.height - padding.bottom),
      axisPaint,
    );

    if (!config.showLabels) return;

    final chartWidth = size.width - padding.left - padding.right;
    final interval = chartWidth / (values.length - 1);

    for (int i = 0; i < values.length; i++) {
      final x = padding.left + (i * interval);
      
      // Draw grid lines
      if (config.showGridLines && i > 0) {
        canvas.drawLine(
          Offset(x, padding.top),
          Offset(x, size.height - padding.bottom),
          paint,
        );
      }

      // Draw labels
      final label = config.labelFormatter?.call(values[i]) ?? values[i].toString();
      final textPainter = TextPainter(
        text: TextSpan(
          text: label,
          style: config.labelStyle ?? TextStyle(fontSize: 10, color: Colors.black87),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(x - textPainter.width / 2, size.height - padding.bottom + 5),
      );
    }
  }

  static void drawYAxis(
    Canvas canvas,
    Size size,
    AxisConfig config,
    double minValue,
    double maxValue,
    EdgeInsets padding,
  ) {
    final paint = Paint()
      ..color = config.gridLineColor ?? Colors.grey[300]!
      ..strokeWidth = config.gridLineWidth ?? 1.0;

    final axisPaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2.0;

    // Draw axis line
    canvas.drawLine(
      Offset(padding.left, padding.top),
      Offset(padding.left, size.height - padding.bottom),
      axisPaint,
    );

    final niceValues = MathUtils.calculateNiceInterval(
      config.minimum ?? minValue,
      config.maximum ?? maxValue,
      5,
    );

    final niceMin = niceValues[0];
    final niceMax = niceValues[1];
    final interval = config.interval ?? niceValues[2];

    final chartHeight = size.height - padding.top - padding.bottom;

    for (double value = niceMin; value <= niceMax; value += interval) {
      final normalizedValue = MathUtils.normalize(value, niceMin, niceMax);
      final y = size.height - padding.bottom - (normalizedValue * chartHeight);

      // Draw grid lines
      if (config.showGridLines) {
        canvas.drawLine(
          Offset(padding.left, y),
          Offset(size.width - padding.right, y),
          paint,
        );
      }

      // Draw labels
      if (config.showLabels) {
        final label = config.labelFormatter?.call(value) ?? value.toStringAsFixed(1);
        final textPainter = TextPainter(
          text: TextSpan(
            text: label,
            style: config.labelStyle ?? TextStyle(fontSize: 10, color: Colors.black87),
          ),
          textDirection: TextDirection.ltr,
        );
        textPainter.layout();
        textPainter.paint(
          canvas,
          Offset(padding.left - textPainter.width - 5, y - textPainter.height / 2),
        );
      }
    }
  }
}