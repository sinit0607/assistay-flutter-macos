import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/chart_values_options.dart';
import '../utils/pie_chart_utils.dart';

class PieChartPainter extends CustomPainter {
  final List<Paint> _paintList = [];
  late List<double> _subParts;
  double _total = 0;
  double _totalAngle = math.pi * 2;
  late double _prevAngle;

  final TextStyle? chartValueStyle;
  final Color? chartValueBackgroundColor;
  final bool? showValuesInPercentage;
  final bool showChartValues;
  final bool showChartValuesOutside;
  final int? decimalPlaces;
  final bool? showChartValueLabel;
  final ChartType? chartType;
  final String? centerText;
  final TextStyle? centerTextStyle;
  final double? strokeWidth;
  final Color? emptyColor;
  final DegreeOptions degreeOptions;
  final Color baseChartColor;
  final int? highlightIndex;
  final double highlightAnimation;

  // Enhanced gradient properties
  final List<Gradient>? gradientList;
  final List<Color> colorList;

  // Uniform highlight properties
  final double? uniformHighlightGap;
  final double? highlightIntensity;

  PieChartPainter(
    double angleFactor,
    this.showChartValues,
    this.showChartValuesOutside,
    this.colorList, {
    this.chartValueStyle,
    this.chartValueBackgroundColor,
    required List<double> values,
    this.showValuesInPercentage,
    this.decimalPlaces,
    this.showChartValueLabel,
    this.chartType,
    this.centerText,
    this.centerTextStyle,
    this.strokeWidth,
    this.emptyColor,
    this.degreeOptions = const DegreeOptions(),
    required this.baseChartColor,
    this.highlightIndex,
    this.highlightAnimation = 0.0,
    this.gradientList,
    this.uniformHighlightGap,
    this.highlightIntensity,
  }) {
    _total = values.fold(0.0, (a, b) => a + (b.isNaN ? 0 : b));
    if (_total <= 0) _total = 1.0;

    // Initialize paint list
    for (int i = 0; i < values.length; i++) {
      final paint = Paint();

      // Always set a fallback color
      paint.color = getChartColorAtIndex(colorList, i);

      if (chartType == ChartType.ring) {
        paint.style = PaintingStyle.stroke;
        paint.strokeWidth = strokeWidth ?? 20.0;
      }
      _paintList.add(paint);
    }

    _totalAngle =
        angleFactor * math.pi * 2 * (degreeOptions.totalDegrees / 360);
    _subParts = values.map((v) => v.isNaN ? 0.0 : v).toList();
    _prevAngle = degreeOptions.initialAngle * math.pi / 180;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final side = math.min(size.width, size.height);
    final center = Offset(side / 2, size.height / 2);
    final Rect boundingSquare = Rect.fromCenter(
      center: center,
      width: side,
      height: size.height,
    );

    final useCenter = chartType == ChartType.disc;

    // Draw base chart only if baseChartColor has opacity and no gradients override
    if (baseChartColor.opacity > 0 &&
        (gradientList == null || gradientList!.isEmpty)) {
      final paintBase = Paint()..color = baseChartColor;
      if (chartType == ChartType.ring) {
        paintBase.style = PaintingStyle.stroke;
        paintBase.strokeWidth = strokeWidth ?? 20.0;
      }
      canvas.drawArc(boundingSquare, 0, math.pi * 2, useCenter, paintBase);
    }

    // Reset angle
    _prevAngle = degreeOptions.initialAngle * math.pi / 180;

    for (int i = 0; i < _subParts.length; i++) {
      if (_subParts[i] <= 0) continue;

      final sweepAngle = (_totalAngle / _total) * _subParts[i];
      final radians = _prevAngle + (sweepAngle / 2);

      final isHighlighted = i == highlightIndex;
      final useGradient = gradientList != null && i < gradientList!.length;

      // FIXED: Use same offset distance for all segments (not proportional)
      final double offsetDistance = isHighlighted
          ? 8.0 * highlightAnimation // FIXED 8px for ALL segments
          : 0.0;

      final dx = offsetDistance * math.cos(radians);
      final dy = offsetDistance * math.sin(radians);
      final Offset sliceOffset = Offset(dx, dy);

      canvas.save();
      canvas.translate(sliceOffset.dx, sliceOffset.dy);

      final originalPaint = _paintList[i];

      // Create main paint with gradient or color
      Paint mainPaint;
      if (useGradient) {
        mainPaint = Paint()
          ..shader = _createGradientShader(
              gradientList![i], boundingSquare, radians, sweepAngle)
          ..style = originalPaint.style
          ..strokeWidth = isHighlighted
              ? (originalPaint.strokeWidth + 4 * highlightAnimation)
              : originalPaint.strokeWidth;
      } else {
        mainPaint = Paint()
          ..color = originalPaint.color
          ..style = originalPaint.style
          ..strokeWidth = isHighlighted
              ? (originalPaint.strokeWidth + 4 * highlightAnimation)
              : originalPaint.strokeWidth;
      }

      // Draw shadow for highlighted slice
      if (isHighlighted) {
        Paint shadowPaint;
        if (useGradient) {
          // For gradient shadow, use a dimmed version of the first gradient color
          final firstColor = gradientList![i].colors.first;
          shadowPaint = Paint()
            ..color = firstColor.withOpacity(0.25)
            ..style = originalPaint.style
            ..strokeWidth = originalPaint.strokeWidth
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
        } else {
          shadowPaint = Paint()
            ..color = originalPaint.color.withOpacity(0.25)
            ..style = originalPaint.style
            ..strokeWidth = originalPaint.strokeWidth
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
        }

        canvas.drawArc(
          boundingSquare,
          _prevAngle,
          sweepAngle,
          useCenter,
          shadowPaint,
        );
      }

      // Draw the main arc - gradients override colors completely
      canvas.drawArc(
        boundingSquare,
        _prevAngle,
        sweepAngle,
        useCenter,
        mainPaint,
      );

      canvas.restore();

      // Value Text
      if (showChartValues) {
        final radius = showChartValuesOutside ? (side / 2) + 16 : side / 3;
        final x = radius * math.cos(radians);
        final y = radius * math.sin(radians);
        final value = showValuesInPercentage == true
            ? '${((_subParts[i] / _total) * 100).toStringAsFixed(decimalPlaces ?? 1)}%'
            : _subParts[i].toStringAsFixed(decimalPlaces ?? 1);
        _drawName(canvas, value, x, y, side);
      }

      _prevAngle += sweepAngle;
    }

    // Center Text
    if (centerText != null && centerText!.isNotEmpty) {
      _drawName(canvas, centerText, 0, 0, side, style: centerTextStyle);
    }
  }

  Shader _createGradientShader(
      Gradient gradient, Rect bounds, double radians, double sweepAngle) {
    if (gradient is LinearGradient) {
      // Enhanced linear gradient positioning
      return gradient.createShader(bounds);
    } else if (gradient is RadialGradient) {
      // Enhanced radial gradient from slice center
      final center = bounds.center;
      final sliceRadius = bounds.width / 4;
      final sliceCenter = Offset(
        center.dx + sliceRadius * math.cos(radians),
        center.dy + sliceRadius * math.sin(radians),
      );

      final adjustedBounds = Rect.fromCenter(
        center: sliceCenter,
        width: bounds.width,
        height: bounds.height,
      );

      return RadialGradient(
        center: Alignment.center,
        radius: gradient.radius,
        colors: gradient.colors,
        stops: gradient.stops,
        transform: gradient.transform,
      ).createShader(adjustedBounds);
    } else if (gradient is SweepGradient) {
      // Enhanced sweep gradient aligned with slice
      final adjustedGradient = SweepGradient(
        center: gradient.center,
        startAngle: _prevAngle,
        endAngle: _prevAngle + sweepAngle,
        colors: gradient.colors,
        stops: gradient.stops,
        transform: gradient.transform,
      );
      return adjustedGradient.createShader(bounds);
    }

    // Fallback to linear gradient
    return LinearGradient(
      colors: gradient.colors,
      stops: gradient.stops,
    ).createShader(bounds);
  }

  void _drawName(Canvas canvas, String? name, double x, double y, double side,
      {TextStyle? style}) {
    if (name == null || name.isEmpty) return;

    final span = TextSpan(
      style: style ?? chartValueStyle ?? const TextStyle(fontSize: 12),
      text: name,
    );

    final tp = TextPainter(
      text: span,
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );
    tp.layout();

    if (showChartValueLabel == true) {
      final rect = Rect.fromCenter(
        center: Offset((side / 2 + x), (side / 2 + y)),
        width: tp.width + 6,
        height: tp.height + 4,
      );
      final rRect = RRect.fromRectAndRadius(rect, const Radius.circular(4));
      final paint = Paint()
        ..color = chartValueBackgroundColor ?? Colors.grey[200]!
        ..style = PaintingStyle.fill;
      canvas.drawRRect(rRect, paint);
    }

    tp.paint(
      canvas,
      Offset((side / 2 + x) - (tp.width / 2), (side / 2 + y) - (tp.height / 2)),
    );
  }

  @override
  bool shouldRepaint(PieChartPainter oldDelegate) {
    return oldDelegate._totalAngle != _totalAngle ||
        oldDelegate.highlightIndex != highlightIndex ||
        oldDelegate.gradientList != gradientList ||
        oldDelegate.highlightAnimation != highlightAnimation;
  }
}
