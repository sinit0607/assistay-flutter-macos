// lib/src/widgets/column/q_column_chart_painter.dart
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../constants/chart_constants.dart';
import '../../models/chart_data.dart';
import '../../utils/chart_utils.dart';
import '../base/base_chart_painter.dart';

/// Data range manager for efficient range calculations
class DataRangeManager {
  static const int _sampleSize = 1000; // Sample for large datasets

  static ({double min, double max}) calculateDataRange(
      List<ChartDataPoint> data) {
    if (data.isEmpty) return (min: 0.0, max: 0.0);

    // For large datasets, use sampling
    if (data.length > _sampleSize) {
      return _calculateSampledRange(data);
    }

    // For smaller datasets, calculate exact range
    double min = data.first.y;
    double max = data.first.y;

    for (final point in data) {
      if (point.y < min) min = point.y;
      if (point.y > max) max = point.y;
    }

    return (min: min, max: max);
  }

  static ({double min, double max}) _calculateSampledRange(
      List<ChartDataPoint> data) {
    final step = data.length ~/ _sampleSize;
    double min = data.first.y;
    double max = data.first.y;

    for (int i = 0; i < data.length; i += step) {
      final value = data[i].y;
      if (value < min) min = value;
      if (value > max) max = value;
    }

    return (min: min, max: max);
  }
}

/// Lazy data provider for memory-efficient data loading
class LazyDataProvider {
  final List<ChartDataPoint> _fullData;
  // final int _chunkSize; // Unused

  LazyDataProvider(this._fullData, {int chunkSize = 1000})
      /*: _chunkSize = chunkSize*/;

  List<ChartDataPoint> getDataChunk(int startIndex, int count) {
    final endIndex = math.min(startIndex + count, _fullData.length);

    if (startIndex >= _fullData.length) return [];

    return _fullData.sublist(startIndex, endIndex);
  }

  ({double min, double max}) getDataRange() {
    return DataRangeManager.calculateDataRange(_fullData);
  }

  int get totalDataCount => _fullData.length;
}

/// Represents a visible range of data points
class _VisibleRange {
  final int start;
  final int end;

  _VisibleRange(this.start, this.end);

  int get length => end - start;

  bool get isEmpty => start >= end;
}

/// Enhanced column chart painter with unlimited data support
class QColumnChartPainter extends BaseChartPainter {
  final double scrollOffset;
  final int maxVisibleColumns;
  final double minColumnWidth;
  final double maxColumnWidth;
  final double idealColumnWidth;
  final LazyDataProvider? dataProvider;

  QColumnChartPainter({
    required super.config,
    required super.animationValue,
    super.hoveredDataPointIndex,
    this.scrollOffset = 0.0,
    this.maxVisibleColumns = 100,
    this.minColumnWidth = 8.0,
    this.maxColumnWidth = 100.0,
    this.idealColumnWidth = 40.0,
    this.dataProvider,
    // gradientConfig is now in config.gradient
  });

  @override
  void drawData(Canvas canvas, Size size, Rect chartRect) {
    if (config.data.isEmpty) return;

    final dataRange = _getDataRange();
    if (dataRange.max == dataRange.min) return;

    // Calculate visible range based on scroll offset
    final visibleRange = _calculateVisibleRange(chartRect);

    if (visibleRange.isEmpty) return;

    // Get visible data points
    final visibleData = _getVisibleData(visibleRange);
    final columnWidth = _calculateColumnWidth(chartRect, visibleRange.length);
    final columnPadding = columnWidth * ChartConstants.defaultColumnPadding;
    final actualColumnWidth = columnWidth - (columnPadding * 2);

    // Draw only visible columns
    for (int i = 0; i < visibleData.length; i++) {
      final dataPoint = visibleData[i];
      final actualIndex = visibleRange.start + i;

      // Use negative value support if we have negative values
      if (dataRange.min < 0) {
        _drawColumnWithNegativeSupport(
          canvas,
          chartRect,
          i,
          actualIndex,
          dataPoint,
          dataRange,
          actualColumnWidth,
          columnPadding,
          columnWidth,
        );
      } else {
        _drawColumn(
          canvas,
          chartRect,
          i,
          actualIndex,
          dataPoint,
          dataRange,
          actualColumnWidth,
          columnPadding,
          columnWidth,
        );
      }
    }
  }

  /// Calculate visible range based on scroll offset and chart dimensions
  _VisibleRange _calculateVisibleRange(Rect chartRect) {
    final totalDataCount = dataProvider?.totalDataCount ?? config.data.length;

    if (totalDataCount == 0) return _VisibleRange(0, 0);

    // Calculate how many columns can fit in the visible area
    final maxColumns = (chartRect.width / minColumnWidth).floor();
    final actualMaxColumns = math.min(maxColumns, maxVisibleColumns);

    // Calculate start index based on scroll offset
    final columnWidth = _calculateColumnWidth(chartRect, actualMaxColumns);
    final startIndex = (scrollOffset / columnWidth).floor();

    // Ensure we don't exceed data bounds
    final safeStartIndex =
    math.max(0, math.min(startIndex, totalDataCount - 1));
    final endIndex =
    math.min(safeStartIndex + actualMaxColumns, totalDataCount);

    return _VisibleRange(safeStartIndex, endIndex);
  }

  /// Calculate dynamic column width based on visible data count
  double _calculateColumnWidth(Rect chartRect, int visibleDataCount) {
    if (visibleDataCount == 0) return idealColumnWidth;

    final availableWidth = chartRect.width;
    final calculatedWidth = availableWidth / visibleDataCount;

    // Ensure column width is within reasonable bounds
    return calculatedWidth.clamp(minColumnWidth, maxColumnWidth);
  }

  /// Get visible data points for the current range
  List<ChartDataPoint> _getVisibleData(_VisibleRange range) {
    if (dataProvider != null) {
      return dataProvider!.getDataChunk(range.start, range.length);
    }

    // Fallback to config data
    final endIndex = math.min(range.end, config.data.length);
    return config.data.sublist(range.start, endIndex);
  }

  /// Get data range using lazy provider or config data
  ({double min, double max}) _getDataRange() {
    if (dataProvider != null) {
      return dataProvider!.getDataRange();
    }

    return DataRangeManager.calculateDataRange(config.data);
  }

  /// Get gradient for the bar
  Shader? _getBarGradient(ChartDataPoint dataPoint, int index, Rect barRect) {
    if (dataPoint.gradient != null && dataPoint.gradient!.colors.isNotEmpty) {
      return _createGradient(dataPoint, barRect);
    }

    if (config.gradient?.enabled == true) {
      return _createAutoGradient(index, barRect);
    }

    return null;
  }

  Shader _createAutoGradient(int index, Rect barRect) {
    // Default to vertical for columns
    final direction = 'vertical'; 
    
    List<Color> colors;
    if (config.gradient?.colors.isNotEmpty == true) {
       colors = config.gradient!.colors;
    } else {
       // Fallback to simple fade if no colors provided
       colors = _generateFadeColors(index);
    }

    return _createLinearGradient(colors, direction, barRect);
  }

  List<Color> _generateFadeColors(int index) {
    final baseColor = _getDataPointColor(index, config.data[index]);
    return [
      baseColor.withOpacity(0.4),
      baseColor.withOpacity(0.8),
      baseColor,
    ];
  }

  Shader _createLinearGradient(List<Color> colors, String direction, Rect barRect) {
    Alignment begin;
    Alignment end;

    switch (direction.toLowerCase()) {
      case 'bottom-top':
        begin = Alignment.bottomCenter;
        end = Alignment.topCenter;
        break;
      case 'vertical':
      case 'top-bottom':
      default:
        begin = Alignment.topCenter;
        end = Alignment.bottomCenter;
        break;
    }

    return LinearGradient(
      begin: begin,
      end: end,
      colors: colors,
    ).createShader(barRect);
  }

  /// Creates a gradient shader from data point config
  Shader _createGradient(ChartDataPoint dataPoint, Rect barRect) {
    final gradient = dataPoint.gradient!;
    // Simple vertical gradient for now
    return LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: gradient.colors,
      stops: gradient.stops,
    ).createShader(barRect);
  }

  /// Draws a single vertical column (positive values only).
  void _drawColumn(
      Canvas canvas,
      Rect chartRect,
      int visualIndex,
      int actualIndex,
      ChartDataPoint dataPoint,
      ({double min, double max}) dataRange,
      double columnWidth,
      double columnPadding,
      double totalColumnWidth,
      ) {
    final normalizedValue = _normalizeValue(dataPoint.y, dataRange);
    final columnHeight = applyAnimation(normalizedValue * chartRect.height);

    final columnRect = Rect.fromLTWH(
      chartRect.left + (visualIndex * totalColumnWidth) + columnPadding,
      chartRect.bottom - columnHeight,
      columnWidth,
      columnHeight,
    );

    // Create fill paint
    final fillPaint = Paint()..style = PaintingStyle.fill;
    
    final gradient = _getBarGradient(dataPoint, actualIndex, columnRect);
    if (gradient != null) {
      fillPaint.shader = gradient;
    } else {
      fillPaint.color = _getDataPointColor(actualIndex, dataPoint);
    }

    // Hover border removed
    Paint? borderPaint;

    // Calculate corner radius
    final cornerRadius = math.min(
      columnWidth * 0.1,
      ChartConstants.defaultColumnCornerRadius,
    );

    // Draw the column
    drawRoundedRect(canvas, columnRect, cornerRadius, fillPaint, borderPaint);

    // _drawValueLabel(canvas, columnRect, dataPoint.y, false);
  }

  /// Draws a column with support for negative values.
  void _drawColumnWithNegativeSupport(
      Canvas canvas,
      Rect chartRect,
      int visualIndex,
      int actualIndex,
      ChartDataPoint dataPoint,
      ({double min, double max}) dataRange,
      double columnWidth,
      double columnPadding,
      double totalColumnWidth,
      ) {
    final normalizedValue = _normalizeValue(dataPoint.y, dataRange);
    final normalizedZero = _normalizeValue(0, dataRange);

    final zeroY = _getScreenY(normalizedZero, chartRect);
    final valueY = _getScreenY(normalizedValue, chartRect);

    final isNegative = dataPoint.y < 0;
    final columnHeight = applyAnimation((zeroY - valueY).abs());
    final columnTop = isNegative ? zeroY : valueY;

    final columnRect = Rect.fromLTWH(
      chartRect.left + (visualIndex * totalColumnWidth) + columnPadding,
      columnTop,
      columnWidth,
      columnHeight,
    );

    // Create fill paint with different styling for negative values
    Color barColor = _getDataPointColor(actualIndex, dataPoint);
    if (isNegative && dataPoint.color == null) {
      barColor =
          barColor.withOpacity(0.7); // Slightly transparent for negative values
    }

    final fillPaint = Paint()..style = PaintingStyle.fill;

    final gradient = _getBarGradient(dataPoint, actualIndex, columnRect);
    if (gradient != null) {
      fillPaint.shader = gradient;
    } else {
      fillPaint.color = barColor;
    }

    // Hover border removed
    Paint? borderPaint;

    // Calculate corner radius
    final cornerRadius = math.min(
      columnWidth * 0.1,
      ChartConstants.defaultColumnCornerRadius,
    );

    // Draw the column
    drawRoundedRect(canvas, columnRect, cornerRadius, fillPaint, borderPaint);

    // _drawValueLabel(canvas, columnRect, dataPoint.y, isNegative);
  }

  /// Normalizes a value to 0-1 range based on data range
  double _normalizeValue(double value, ({double min, double max}) dataRange) {
    if (dataRange.max == dataRange.min) return 0.0;
    final normalized = (value - dataRange.min) / (dataRange.max - dataRange.min);
    return normalized.clamp(0.0, 1.0);
  }

  /// Converts normalized value to screen Y coordinate
  double _getScreenY(double normalizedValue, Rect chartRect) {
    return chartRect.bottom - (normalizedValue * chartRect.height);
  }

  /// Gets color for a data point with fallback to theme colors
  Color _getDataPointColor(int index, ChartDataPoint dataPoint) {
    if (dataPoint.color != null) {
      return dataPoint.color!;
    }
    return config.theme.primaryColor;
  }

  /// Draws a value label on the column.
  void _drawValueLabel(
      Canvas canvas, Rect columnRect, double value, bool isNegative) {
    final formattedValue = ChartUtils.formatValue(value, compact: true);
    final labelStyle = config.theme.labelStyle.copyWith(
      fontSize: math.min(10, columnRect.width * 0.3),
      fontWeight: FontWeight.w500,
    );

    final textPainter = TextPainter(
      text: TextSpan(text: formattedValue, style: labelStyle),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );

    textPainter.layout();

    // Only draw if text fits within the column width
    if (textPainter.width < columnRect.width) {
      final labelY = isNegative
          ? columnRect.bottom + 4 // Below the bar for negative values
          : columnRect.top -
          textPainter.height -
          4; // Above the bar for positive values

      final labelPosition = Offset(
        columnRect.center.dx - (textPainter.width / 2),
        labelY,
      );

      // Only draw if the label position is within reasonable bounds
      if (labelY >= -20 && labelY <= columnRect.bottom + 40) {
        textPainter.paint(canvas, labelPosition);
      }
    }
  }

  @override
  void drawXAxisLabels(Canvas canvas, Rect chartRect) {
    if (config.data.isEmpty || config.xAxis?.showLabels != true) return;

    final visibleRange = _calculateVisibleRange(chartRect);
    if (visibleRange.isEmpty) return;

    final visibleData = _getVisibleData(visibleRange);
    final columnWidth = _calculateColumnWidth(chartRect, visibleRange.length);

    // Calculate label density - skip labels if too crowded
    final labelDensity =
    _calculateLabelDensity(columnWidth, visibleData.length);

    for (int i = 0; i < visibleData.length; i += labelDensity) {
      final dataPoint = visibleData[i];
      final labelX = chartRect.left + (i * columnWidth) + (columnWidth / 2);

      final textPainter = TextPainter(
        text: TextSpan(
          text: dataPoint.x.toString(),
          style: config.theme.labelStyle,
        ),
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      );

      textPainter.layout();

      // Only draw if label fits
      if (textPainter.width < columnWidth * labelDensity) {
        final labelPosition = Offset(
          labelX - (textPainter.width / 2),
          chartRect.bottom + ChartConstants.defaultLabelPadding,
        );

        textPainter.paint(canvas, labelPosition);
      }
    }
  }

  /// Calculate label density to avoid overcrowding
  int _calculateLabelDensity(double columnWidth, int dataCount) {
    if (columnWidth > 60) return 1; // Show all labels
    if (columnWidth > 30) return 2; // Show every 2nd label
    if (columnWidth > 15) return 4; // Show every 4th label
    return math.max(1, (dataCount / 10).ceil()); // Show max 10 labels
  }

  @override
  void drawVerticalGrid(Canvas canvas, Rect chartRect, Paint paint) {
    final visibleRange = _calculateVisibleRange(chartRect);
    if (visibleRange.isEmpty) return;

    final columnWidth = _calculateColumnWidth(chartRect, visibleRange.length);
    final gridDensity = _calculateGridDensity(columnWidth, visibleRange.length);

    // Draw grid lines between columns
    for (int i = 0; i <= visibleRange.length; i += gridDensity) {
      final x = chartRect.left + (i * columnWidth);

      canvas.drawLine(
        Offset(x, chartRect.top),
        Offset(x, chartRect.bottom),
        paint,
      );
    }
  }

  @override
  void drawHorizontalGrid(Canvas canvas, Rect chartRect, Paint paint) {
    final visibleRange = _calculateVisibleRange(chartRect);
    if (visibleRange.isEmpty) return;

    final columnWidth = _calculateColumnWidth(chartRect, visibleRange.length);
    final totalWidth = visibleRange.length * columnWidth;
    final gridRight = math.min(chartRect.right, chartRect.left + totalWidth);

    final dataRange = _getDataRange();
    final gridValues = ChartUtils.generateGridValues(
      dataRange.min,
      dataRange.max,
      ChartConstants.defaultGridDivisions,
    );

    for (final value in gridValues) {
      final normalizedValue = _normalizeValue(value, dataRange);
      final y = _getScreenY(normalizedValue, chartRect);

      canvas.drawLine(
        Offset(chartRect.left, y),
        Offset(gridRight, y),
        paint,
      );
    }
  }

  /// Calculate grid density to avoid overcrowding
  int _calculateGridDensity(double columnWidth, int dataCount) {
    if (columnWidth > 40) return 1; // Show all grid lines
    if (columnWidth > 20) return 2; // Show every 2nd grid line
    if (columnWidth > 10) return 4; // Show every 4th grid line
    return math.max(1, (dataCount / 20).ceil()); // Show max 20 grid lines
  }

  @override
  Rect getDataPointHitArea(int index, Rect chartRect) {
    final visibleRange = _calculateVisibleRange(chartRect);

    // Check if the requested index is in the visible range
    if (index < visibleRange.start || index >= visibleRange.end) {
      return Rect.zero;
    }

    final visualIndex = index - visibleRange.start;
    final visibleData = _getVisibleData(visibleRange);

    if (visualIndex >= visibleData.length) return Rect.zero;

    final dataPoint = visibleData[visualIndex];
    final dataRange = _getDataRange();
    final columnWidth = _calculateColumnWidth(chartRect, visibleRange.length);

    // Handle negative values
    if (dataRange.min < 0) {
      final normalizedValue = _normalizeValue(dataPoint.y, dataRange);
      final normalizedZero = _normalizeValue(0, dataRange);

      final zeroY = _getScreenY(normalizedZero, chartRect);
      final valueY = _getScreenY(normalizedValue, chartRect);

      final isNegative = dataPoint.y < 0;
      final columnHeight = (zeroY - valueY).abs();
      final columnTop = isNegative ? zeroY : valueY;

      return Rect.fromLTWH(
        chartRect.left + (visualIndex * columnWidth),
        columnTop,
        columnWidth,
        columnHeight,
      );
    } else {
      // Positive values only
      final normalizedValue = _normalizeValue(dataPoint.y, dataRange);
      final columnHeight = normalizedValue * chartRect.height;

      return Rect.fromLTWH(
        chartRect.left + (visualIndex * columnWidth),
        chartRect.bottom - columnHeight,
        columnWidth,
        columnHeight,
      );
    }
  }

  /// Draws a baseline for negative values if needed.
  void _drawBaseline(Canvas canvas, Rect chartRect) {
    final dataRange = _getDataRange();

    // Only draw baseline if we have negative values
    if (dataRange.min < 0) {
      final normalizedZero = _normalizeValue(0, dataRange);
      final zeroY = _getScreenY(normalizedZero, chartRect);

      final baselinePaint = Paint()
        ..color = config.theme.borderColor
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke;

      canvas.drawLine(
        Offset(chartRect.left, zeroY),
        Offset(chartRect.right, zeroY),
        baselinePaint,
      );
    }
  }

  @override
  void drawAxes(Canvas canvas, Size size, Rect chartRect) {
    super.drawAxes(canvas, size, chartRect);

    // Draw baseline for negative values
    _drawBaseline(canvas, chartRect);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is! QColumnChartPainter) return true;

    return config != oldDelegate.config ||
        animationValue != oldDelegate.animationValue ||
        hoveredDataPointIndex != oldDelegate.hoveredDataPointIndex ||
        scrollOffset != oldDelegate.scrollOffset ||
        maxVisibleColumns != oldDelegate.maxVisibleColumns;
  }
}
