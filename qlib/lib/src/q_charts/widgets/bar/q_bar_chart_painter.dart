// lib/src/widgets/bar/q_bar_chart_painter.dart
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../constants/chart_constants.dart';
import '../../models/chart_data.dart';
import '../../utils/chart_utils.dart';
import '../base/base_chart_painter.dart';

/// Custom painter for horizontal bar charts with advanced gradient support.
/// Custom painter for horizontal bar charts with advanced gradient support.
class QBarChartPainter extends BaseChartPainter {
  /// Color palette for gradient generation
  final List<Color>? colorPalette;

  /// Height of each bar
  final double barHeight;

  /// Spacing between bars
  final double barSpacing;

  QBarChartPainter({
    required super.config,
    required super.animationValue,
    super.hoveredDataPointIndex,
    this.colorPalette,
    this.barHeight = 21.0,
    this.barSpacing = 8.0,
    // gradientConfig is now in config.gradient
  });

  @override
  void drawData(Canvas canvas, Size size, Rect chartRect) {
    if (config.data.isEmpty) return;

    final dataRange = super.dataRange;
    if (dataRange.max == dataRange.min) return;

    // Handle single data point
    if (config.data.length == 1) {
      _drawSingleDataPoint(canvas, chartRect, dataRange);
      return;
    }

    // Handle multiple data points - Draw from BOTTOM to TOP
    _drawMultipleDataPointsBottomUp(canvas, chartRect, dataRange);
  }

  void _drawSingleDataPoint(
    Canvas canvas,
    Rect chartRect,
    ({double min, double max}) dataRange,
  ) {
    final dataPoint = config.data[0];
    final normalizedValue = dataRange.max != dataRange.min
        ? (dataPoint.y - dataRange.min) / (dataRange.max - dataRange.min)
        : 0.5;

    final barWidth = normalizedValue * chartRect.width * animationValue;
    final isHovered = hoveredDataPointIndex == 0;

    final barHeight = chartRect.height * 0.6;
    final barTop = chartRect.top + (chartRect.height - barHeight) / 2;

    final barRect = Rect.fromLTWH(chartRect.left, barTop, barWidth, barHeight);
    _drawBarRect(canvas, barRect, 0, dataPoint.y, isHovered, false);

    if (barWidth > 40) {
      _drawValueLabel(canvas, barRect, dataPoint.y, false);
    }
  }

  void _drawMultipleDataPointsBottomUp(
    Canvas canvas,
    Rect chartRect,
    ({double min, double max}) dataRange,
  ) {
    final double barHeight = this.barHeight;
    final double barSpacing = this.barSpacing;

    // Item at index 0 should be at the BOTTOM
    // Item at index n should be at the TOP
    for (int i = 0; i < config.data.length; i++) {
      final dataPoint = config.data[i];

      // Calculate position from BOTTOM UP
      // First bar (i=0) starts at the very bottom
      final barTop = chartRect.bottom - (i * (barHeight + barSpacing)) - barHeight;

      if (dataRange.min < 0) {
        _drawBarWithNegativeSupport(
          canvas,
          chartRect,
          i,
          dataPoint,
          dataRange,
          barHeight,
          barTop,
        );
      } else {
        _drawBar(canvas, chartRect, i, dataPoint, dataRange, barHeight, barTop);
      }
    }
  }

  void _drawBar(
    Canvas canvas,
    Rect chartRect,
    int index,
    ChartDataPoint dataPoint,
    ({double min, double max}) dataRange,
    double barHeight,
    double barTop,
  ) {
    final normalizedValue = normalizeY(dataPoint.y);
    final barWidth = normalizedValue * chartRect.width * animationValue;
    final isHovered = index == hoveredDataPointIndex;

    final finalBarWidth = math.max(barWidth, 2.0);
    final barRect = Rect.fromLTWH(
      chartRect.left,
      barTop,
      finalBarWidth,
      barHeight,
    );

    _drawBarRect(canvas, barRect, index, dataPoint.y, isHovered, false);

    // _drawValueLabel(canvas, barRect, dataPoint.y, false);
  }

  void _drawBarWithNegativeSupport(
    Canvas canvas,
    Rect chartRect,
    int index,
    ChartDataPoint dataPoint,
    ({double min, double max}) dataRange,
    double barHeight,
    double barTop,
  ) {
    final normalizedValue = normalizeY(dataPoint.y);
    final normalizedZero = normalizeY(0);

    final zeroX = getScreenX(normalizedZero, chartRect);
    final valueX = getScreenX(normalizedValue, chartRect);

    final isNegative = dataPoint.y < 0;
    final barWidth = (valueX - zeroX).abs() * animationValue;
    final barLeft = isNegative ? valueX : zeroX;

    final finalBarWidth = math.max(barWidth, 2.0);
    final barRect = Rect.fromLTWH(barLeft, barTop, finalBarWidth, barHeight);
    final isHovered = index == hoveredDataPointIndex;

    _drawBarRect(canvas, barRect, index, dataPoint.y, isHovered, isNegative);

    // _drawValueLabel(canvas, barRect, dataPoint.y, isNegative);
  }

  void _drawBarRect(
    Canvas canvas,
    Rect barRect,
    int index,
    double value,
    bool isHovered,
    bool isNegative,
  ) {
    final dataPoint = config.data[index];

    // Create paint for the bar
    final fillPaint = Paint()..style = PaintingStyle.fill;

    // Enhanced gradient support - check multiple sources for gradient
    final gradient = _getBarGradient(
      dataPoint,
      index,
      barRect,
      value,
      isNegative,
    );

    if (gradient != null) {
      // Apply gradient
      fillPaint.shader = gradient;

      // Apply hover effect for gradient bars
      if (isHovered) {
        fillPaint.colorFilter = const ColorFilter.mode(
          Colors.white,
          BlendMode.overlay,
        );
      }
    } else {
      // Use solid color (existing logic)
      Color barColor = dataPoint.color ?? config.theme.primaryColor;
      if (isNegative && dataPoint.color == null) {
        barColor = barColor.withOpacity(0.7);
      }
      if (isHovered) {
        barColor = barColor.withOpacity(0.8);
      }
      fillPaint.color = barColor;
    }

    final cornerRadius = math.min(barRect.height * 0.1, 8.0);
    final rRect = RRect.fromRectAndRadius(
      barRect,
      Radius.circular(cornerRadius),
    );
    canvas.drawRRect(rRect, fillPaint);
  }

  /// Enhanced gradient generation for individual bars
  Shader? _getBarGradient(
    ChartDataPoint dataPoint,
    int index,
    Rect barRect,
    double value,
    bool isNegative,
  ) {
    // Priority 1: Use dataPoint's own gradient if defined
    if (dataPoint.gradient != null && dataPoint.gradient!.colors.isNotEmpty) {
      return _createGradient(dataPoint, barRect);
    }

    // Priority 2: Use config.gradient to generate automatic gradients
    if (config.gradient?.enabled == true) {
      return _createAutoGradient(index, barRect, value, isNegative);
    }

    return null;
  }

  /// Creates automatic gradients based on configuration and color palette
  Shader _createAutoGradient(
    int index,
    Rect barRect,
    double value,
    bool isNegative,
  ) {
    // We are simplifying this for now as ChartGradientConfig doesn't have 'style' yet
    // Defaulting to value-based if enabled
    final direction = 'horizontal';

    List<Color> colors = _generateValueBasedColors(index, value, isNegative);

    // If specific colors are provided in gradient config, use them
    if (config.gradient?.colors.isNotEmpty == true) {
      colors = config.gradient!.colors;
    }

    return _createLinearGradient(colors, direction, barRect);
  }

  /// Generate value-based gradient colors
  List<Color> _generateValueBasedColors(
    int index,
    double value,
    bool isNegative,
  ) {
    final palette = _getEffectiveColorPalette();
    final baseColor = palette[index % palette.length];

    if (isNegative) {
      return [
        baseColor.withOpacity(0.3),
        baseColor.withOpacity(0.6),
        baseColor.withOpacity(0.8),
      ];
    }

    // Calculate intensity based on value
    final dataRange = super.dataRange;
    final intensity = dataRange.max != dataRange.min
        ? ((value - dataRange.min) / (dataRange.max - dataRange.min)).clamp(
            0.3,
            1.0,
          )
        : 0.7;

    return [
      baseColor.withOpacity(0.5),
      baseColor.withOpacity(intensity),
      baseColor,
    ];
  }

  /// Get effective color palette (from config or default)
  List<Color> _getEffectiveColorPalette() {
    if (colorPalette != null && colorPalette!.isNotEmpty) {
      return colorPalette!;
    }

    // Default palette
    return [
      const Color(0xFF6366F1), // Indigo
      const Color(0xFF8B5CF6), // Purple
      const Color(0xFF06B6D4), // Cyan
      const Color(0xFF10B981), // Emerald
      const Color(0xFFF59E0B), // Amber
      const Color(0xFFEF4444), // Red
    ];
  }

  /// Create linear gradient with specified direction
  Shader _createLinearGradient(
    List<Color> colors,
    String direction,
    Rect barRect,
  ) {
    Alignment begin;
    Alignment end;

    switch (direction.toLowerCase()) {
      case 'vertical':
      case 'top-bottom':
        begin = Alignment.topCenter;
        end = Alignment.bottomCenter;
        break;
      case 'horizontal':
      case 'left-right':
        begin = Alignment.centerLeft;
        end = Alignment.centerRight;
        break;
      case 'diagonal':
      case 'top-left-bottom-right':
        begin = Alignment.topLeft;
        end = Alignment.bottomRight;
        break;
      case 'diagonal-reverse':
      case 'top-right-bottom-left':
        begin = Alignment.topRight;
        end = Alignment.bottomLeft;
        break;
      case 'right-left':
        begin = Alignment.centerRight;
        end = Alignment.centerLeft;
        break;
      case 'bottom-top':
        begin = Alignment.bottomCenter;
        end = Alignment.topCenter;
        break;
      default:
        begin = Alignment.centerLeft;
        end = Alignment.centerRight;
    }

    return LinearGradient(
      begin: begin,
      end: end,
      colors: colors,
      stops: _generateStops(colors.length),
    ).createShader(barRect);
  }

  /// Generate even stops for gradient colors
  List<double> _generateStops(int colorCount) {
    if (colorCount <= 1) return [0.0];
    return List.generate(colorCount, (index) => index / (colorCount - 1));
  }

  /// Creates a gradient shader for the bar (existing method enhanced)
  Shader _createGradient(ChartDataPoint dataPoint, Rect barRect) {
    final gradient = dataPoint.gradient!;

    // Determine gradient direction
    Alignment begin;
    Alignment end;

    switch (gradient.direction.toLowerCase()) {
      case 'vertical':
      case 'top-bottom':
        begin = Alignment.topCenter;
        end = Alignment.bottomCenter;
        break;
      case 'horizontal':
      case 'left-right':
        begin = Alignment.centerLeft;
        end = Alignment.centerRight;
        break;
      case 'diagonal':
      case 'top-left-bottom-right':
        begin = Alignment.topLeft;
        end = Alignment.bottomRight;
        break;
      case 'diagonal-reverse':
      case 'top-right-bottom-left':
        begin = Alignment.topRight;
        end = Alignment.bottomLeft;
        break;
      case 'right-left':
        begin = Alignment.centerRight;
        end = Alignment.centerLeft;
        break;
      case 'bottom-top':
        begin = Alignment.bottomCenter;
        end = Alignment.topCenter;
        break;
      default:
        begin = Alignment.centerLeft;
        end = Alignment.centerRight;
    }

    // Create linear gradient
    return LinearGradient(
      begin: begin,
      end: end,
      colors: gradient.colors,
      stops: gradient.stops,
    ).createShader(barRect);
  }

  /// Draw subtle shadow for bar depth
  void _drawBarShadow(Canvas canvas, RRect rRect) {
    final shadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.1)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.0);

    final shadowRect = RRect.fromRectAndRadius(
      rRect.outerRect.translate(2, 2),
      rRect.tlRadius,
    );

    canvas.drawRRect(shadowRect, shadowPaint);
  }

  void _drawValueLabel(
    Canvas canvas,
    Rect barRect,
    double value,
    bool isNegative,
  ) {
    final formattedValue = ChartUtils.formatValue(value, compact: true);
    final labelStyle = config.theme.labelStyle.copyWith(
      color: Colors.white,
      fontSize: math.min(10, barRect.height * 0.5),
      fontWeight: FontWeight.w500,
    );

    final textPainter = TextPainter(
      text: TextSpan(text: formattedValue, style: labelStyle),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();

    if (textPainter.width < barRect.width - 8 &&
        textPainter.height < barRect.height) {
      final labelX = isNegative
          ? barRect.left + 4
          : barRect.right - textPainter.width - 4;

      final labelPosition = Offset(
        labelX,
        barRect.center.dy - (textPainter.height / 2),
      );

      textPainter.paint(canvas, labelPosition);
    }
  }

  @override
  void drawXAxisLabels(Canvas canvas, Rect chartRect) {
    if (config.data.isEmpty || config.xAxis?.showLabels != true) return;

    if (config.data.length == 1) {
      final dataPoint = config.data[0];
      // final labelY = chartRect.center.dy; // Unused

      final textPainter = TextPainter(
        text: TextSpan(
          text: dataPoint.x.toString(),
          style: config.theme.labelStyle,
        ),
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.right,
      );

      textPainter.layout();

      final labelPosition = Offset(
        chartRect.left - 16 - textPainter.width,
        chartRect.center.dy - (textPainter.height / 2),
      );

      textPainter.paint(canvas, labelPosition);
      return;
    }

    final double barHeight = this.barHeight;
    final double barSpacing = this.barSpacing;

    // Show ALL labels - removed stepping logic
    // int labelStep = 1; // Unused

    // Calculate smart font size based on data count to prevent overlap
    TextStyle labelStyle = config.theme.labelStyle;
    if (config.data.length > 30) {
      final baseFontSize = config.theme.labelStyle.fontSize ?? 12.0;
      final scaleFactor = math.min(1.0, 30.0 / config.data.length);
      final newFontSize = math.max(6.0, baseFontSize * scaleFactor);
      labelStyle = labelStyle.copyWith(fontSize: newFontSize);
    }

    // Draw ALL labels
    for (int i = 0; i < config.data.length; i++) {
      final dataPoint = config.data[i];

      // Label position matches bar position (bottom up)
      final barTop = chartRect.bottom - (i * (barHeight + barSpacing)) - barHeight;
      final labelY = barTop + (barHeight / 2);

      final textPainter = TextPainter(
        text: TextSpan(text: dataPoint.x.toString(), style: labelStyle),
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.right,
      );

      textPainter.layout();

      // Only draw if label is within visible area
      if (labelY >= chartRect.top && labelY <= chartRect.bottom) {
        final labelPosition = Offset(
          chartRect.left - 16 - textPainter.width,
          labelY - (textPainter.height / 2),
        );

        textPainter.paint(canvas, labelPosition);
      }
    }
  }

  @override
  void drawYAxisLabels(Canvas canvas, Rect chartRect) {
    if (config.yAxis?.showLabels != true) return;

    final dataRange = super.dataRange;
    final gridValues = ChartUtils.generateGridValues(
      dataRange.min,
      dataRange.max,
      5,
    );

    for (final value in gridValues) {
      final normalizedValue = normalizeY(value);
      final x = chartRect.left + normalizedValue * chartRect.width;
      final formattedValue = ChartUtils.formatValue(value, compact: true);

      final textPainter = TextPainter(
        text: TextSpan(text: formattedValue, style: config.theme.labelStyle),
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      );

      textPainter.layout();

      final labelPosition = Offset(
        x - (textPainter.width / 2),
        chartRect.bottom + 16,
      );

      textPainter.paint(canvas, labelPosition);
    }
  }

  @override
  void drawVerticalGrid(Canvas canvas, Rect chartRect, Paint paint) {
    if (config.data.isEmpty) return;

    final dataRange = super.dataRange;
    final gridValues = ChartUtils.generateGridValues(
      dataRange.min,
      dataRange.max,
      5,
    );

    // Calculate the top of the uppermost bar to limit grid height
    final double totalBarsHeight =
        config.data.length * (barHeight + barSpacing);
    final double gridTop = math.max(
      chartRect.top,
      chartRect.bottom - totalBarsHeight,
    );

    for (final value in gridValues) {
      final normalizedValue = normalizeY(value);
      final x = chartRect.left + normalizedValue * chartRect.width;

      canvas.drawLine(Offset(x, gridTop), Offset(x, chartRect.bottom), paint);
    }
  }

  @override
  void drawHorizontalGrid(Canvas canvas, Rect chartRect, Paint paint) {
    if (config.data.isEmpty) return;

    if (config.data.length == 1) {
      canvas.drawLine(
        Offset(chartRect.left, chartRect.top),
        Offset(chartRect.right, chartRect.top),
        paint,
      );
      canvas.drawLine(
        Offset(chartRect.left, chartRect.bottom),
        Offset(chartRect.right, chartRect.bottom),
        paint,
      );
      return;
    }

    final double barHeight = this.barHeight;
    final double barSpacing = this.barSpacing;

    // Show grid lines for all bars
    int gridStep = 1;

    // Draw grid lines to match bottom-up bar positions
    for (int i = 0; i <= config.data.length; i++) {
      final y = chartRect.bottom - (i * (barHeight + barSpacing));

      if (y >= chartRect.top && y <= chartRect.bottom) {
        canvas.drawLine(
          Offset(chartRect.left, y),
          Offset(chartRect.right, y),
          paint,
        );
      }
    }
  }

  @override
  Rect getDataPointHitArea(int index, Rect chartRect) {
    if (index < 0 || index >= config.data.length) return Rect.zero;

    final dataPoint = config.data[index];
    final dataRange = super.dataRange;

    if (config.data.length == 1) {
      final normalizedValue = dataRange.max != dataRange.min
          ? (dataPoint.y - dataRange.min) / (dataRange.max - dataRange.min)
          : 0.5;
      final barWidth = normalizedValue * chartRect.width;
      final barHeight = chartRect.height * 0.6;
      final barTop = chartRect.top + (chartRect.height - barHeight) / 2;

      return Rect.fromLTWH(chartRect.left, barTop, barWidth, barHeight);
    }

    final double barHeight = this.barHeight;
    final double barSpacing = this.barSpacing;

    // Hit area position matches bar position (bottom up)
    final barTop = chartRect.bottom - (index * (barHeight + barSpacing)) - barHeight;

    if (dataRange.min < 0) {
      final normalizedValue = normalizeY(dataPoint.y);
      final normalizedZero = normalizeY(0);
      final zeroX = getScreenX(normalizedZero, chartRect);
      final valueX = getScreenX(normalizedValue, chartRect);
      final isNegative = dataPoint.y < 0;
      final barWidth = (valueX - zeroX).abs();
      final barLeft = isNegative ? valueX : zeroX;

      return Rect.fromLTWH(barLeft, barTop, barWidth, barHeight);
    } else {
      final normalizedValue = normalizeY(dataPoint.y);
      final barWidth = normalizedValue * chartRect.width;
      return Rect.fromLTWH(chartRect.left, barTop, barWidth, barHeight);
    }
  }

  void _drawBaseline(Canvas canvas, Rect chartRect) {
    final dataRange = super.dataRange;

    if (dataRange.min < 0) {
      final normalizedZero = normalizeY(0);
      final zeroX = getScreenX(normalizedZero, chartRect);

      final baselinePaint = Paint()
        ..color = config.theme.borderColor
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke;

      canvas.drawLine(
        Offset(zeroX, chartRect.top),
        Offset(zeroX, chartRect.bottom),
        baselinePaint,
      );
    }
  }

  @override
  void drawAxes(Canvas canvas, Size size, Rect chartRect) {
    super.drawAxes(canvas, size, chartRect);
    _drawBaseline(canvas, chartRect);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is! QBarChartPainter) return true;

    return config != oldDelegate.config ||
        animationValue != oldDelegate.animationValue ||
        hoveredDataPointIndex != oldDelegate.hoveredDataPointIndex ||
        colorPalette != oldDelegate.colorPalette;
  }
}
