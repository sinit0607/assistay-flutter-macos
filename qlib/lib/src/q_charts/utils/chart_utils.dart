// lib/src/utils/chart_utils.dart
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/chart_constants.dart';
import '../models/chart_config.dart';
import '../models/chart_data.dart';

/// Utility functions for chart calculations and operations.
class ChartUtils {
  ChartUtils._();

  /// Calculates the optimal bar height for horizontal bar charts.
  static double calculateOptimalBarHeight(int dataCount, double availableHeight) {
    if (dataCount <= 0) return ChartConstants.minBarHeight;

    final calculatedHeight = (availableHeight - (dataCount - 1) * ChartConstants.defaultPadding) / dataCount;
    return math.max(
        ChartConstants.minBarHeight,
        math.min(ChartConstants.maxBarHeight, calculatedHeight)
    );
  }

  /// Calculates the optimal column width for vertical column charts.
  static double calculateOptimalColumnWidth(int dataCount, double availableWidth) {
    if (dataCount <= 0) return ChartConstants.minColumnWidth;

    final calculatedWidth = (availableWidth - (dataCount - 1) * ChartConstants.defaultPadding) / dataCount;
    return math.max(
        ChartConstants.minColumnWidth,
        math.min(ChartConstants.maxColumnWidth, calculatedWidth)
    );
  }

  /// Finds the minimum value in a list of data points.
  static double findMinValue(List<ChartDataPoint> data) {
    if (data.isEmpty) return 0.0;
    return data.map((point) => point.y).reduce(math.min);
  }

  /// Finds the maximum value in a list of data points.
  static double findMaxValue(List<ChartDataPoint> data) {
    if (data.isEmpty) return 0.0;
    return data.map((point) => point.y).reduce(math.max);
  }

  /// Calculates a nice range for chart axes.
  ///
  /// Returns a tuple of (min, max) values that provide good visual spacing.
  static ({double min, double max}) calculateNiceRange(List<ChartDataPoint> data, {double? forceMin, double? forceMax}) {
    if (data.isEmpty) return (min: 0.0, max: 1.0);

    final dataMin = forceMin ?? findMinValue(data);
    final dataMax = forceMax ?? findMaxValue(data);

    final range = dataMax - dataMin;
    final padding = range * 0.05;

    return (
      min: ((dataMin - padding) / 5).floorToDouble() * 5,
      max: ((dataMax + padding) / 5).ceilToDouble() * 5,
    );
  }

  /// Rounds a number to a "nice" value for axis labels.
  static double _roundToNiceNumber(double value, bool roundUp) {
    if (value == 0) return 0;

    final magnitude = math.pow(10, (math.log(value.abs()) / math.ln10).floor());
    final normalizedValue = value / magnitude;

    double niceValue;
    if (roundUp) {
      if (normalizedValue <= 1) niceValue = 1;
      else if (normalizedValue <= 2) niceValue = 2;
      else if (normalizedValue <= 5) niceValue = 5;
      else niceValue = 10;
    } else {
      if (normalizedValue >= 10) niceValue = 10;
      else if (normalizedValue >= 5) niceValue = 5;
      else if (normalizedValue >= 2) niceValue = 2;
      else niceValue = 1;
    }

    return niceValue * magnitude * (value >= 0 ? 1 : -1);
  }

  /// Generates grid values for chart axes.
  static List<double> generateGridValues(double min, double max, int divisions) {
    if (divisions <= 0) return [];
    if (min == max) return [min];

    final step = (max - min) / divisions;
    return List.generate(divisions + 1, (index) => min + (step * index));
  }

  /// Formats a numeric value for display.
  static String formatValue(double value, {int decimals = 0, bool compact = false}) {
    if (!value.isFinite) return '—';

    if (compact) {
      if (value.abs() >= 1000000000) {
        return '${(value / 1000000000).toStringAsFixed(decimals)}B';
      } else if (value.abs() >= 1000000) {
        return '${(value / 1000000).toStringAsFixed(decimals)}M';
      } else if (value.abs() >= 1000) {
        return '${(value / 1000).toStringAsFixed(decimals)}K';
      }
    }

    return value.toStringAsFixed(decimals);
  }

  /// Calculates the size of text when rendered.
  static Size calculateTextSize(String text, TextStyle style) {
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    return textPainter.size;
  }

  /// Determines if a point is within a rectangular area.
  static bool isPointInRect(Offset point, Rect rect) {
    return point.dx >= rect.left &&
        point.dx <= rect.right &&
        point.dy >= rect.top &&
        point.dy <= rect.bottom;
  }

  /// Determines if a point is within a circular area.
  static bool isPointInCircle(Offset point, Offset center, double radius) {
    final dx = point.dx - center.dx;
    final dy = point.dy - center.dy;
    return (dx * dx + dy * dy) <= (radius * radius);
  }

  /// Calculates the distance between two points.
  static double distanceBetweenPoints(Offset point1, Offset point2) {
    final dx = point1.dx - point2.dx;
    final dy = point1.dy - point2.dy;
    return math.sqrt(dx * dx + dy * dy);
  }

  /// Normalizes a value to a 0-1 range based on min and max.
  static double normalizeValue(double value, double min, double max) {
    if (min == max) return 0.5;
    final normalized = (value - min) / (max - min);
    return normalized.clamp(0.0, 1.0);
  }

  /// Scales a normalized value (0-1) to a specific range.
  static double scaleValue(double normalizedValue, double min, double max) {
    return min + (normalizedValue * (max - min));
  }

  /// Clamps a value between min and max.
  static double clamp(double value, double min, double max) {
    return math.max(min, math.min(max, value));
  }

  /// Calculates chart margins based on content requirements.
  static EdgeInsets calculateChartMargins({
    bool hasTitle = false,
    bool hasXAxisLabels = false,
    bool hasYAxisLabels = false,
    bool hasLegend = false,
    LegendPosition legendPosition = LegendPosition.bottom,
    TextStyle? titleStyle,
    TextStyle? labelStyle,
  }) {
    double top = ChartConstants.defaultPadding;
    double bottom = ChartConstants.defaultPadding;
    double left = ChartConstants.defaultPadding;
    double right = ChartConstants.defaultPadding;

    if (hasTitle) {
      final titleHeight = titleStyle != null
          ? calculateTextSize('Sample Title', titleStyle).height
          : ChartConstants.defaultTitleFontSize;
      top += titleHeight + ChartConstants.defaultPadding;
    }

    if (hasXAxisLabels) {
      final labelHeight = labelStyle != null
          ? calculateTextSize('Sample Label', labelStyle).height
          : ChartConstants.defaultLabelFontSize;
      bottom += labelHeight + ChartConstants.defaultLabelPadding;
    }

    if (hasYAxisLabels) {
      final labelWidth = labelStyle != null
          ? calculateTextSize('Sample Label', labelStyle).width
          : ChartConstants.defaultLabelFontSize * 3; // Rough estimate
      left += labelWidth + ChartConstants.defaultLabelPadding;
    }

    if (hasLegend) {
      switch (legendPosition) {
        case LegendPosition.top:
          top += ChartConstants.defaultLegendIconSize + ChartConstants.defaultLegendPadding;
          break;
        case LegendPosition.bottom:
          bottom += ChartConstants.defaultLegendIconSize + ChartConstants.defaultLegendPadding;
          break;
        case LegendPosition.left:
          left += 100 + ChartConstants.defaultLegendPadding; // Rough estimate
          break;
        case LegendPosition.right:
          right += 100 + ChartConstants.defaultLegendPadding; // Rough estimate
          break;
      }
    }

    return EdgeInsets.fromLTRB(left, top, right, bottom);
  }

  /// Validates chart data for common issues.
  static List<String> validateChartData(List<ChartDataPoint> data) {
    final issues = <String>[];

    if (data.isEmpty) {
      issues.add('Chart data is empty');
      return issues;
    }

    for (int i = 0; i < data.length; i++) {
      final point = data[i];

      if (!point.isValid()) {
        issues.add('Data point at index $i has invalid values');
      }

      if (point.y.isInfinite) {
        issues.add('Data point at index $i has infinite Y value');
      }

      if (point.y.isNaN) {
        issues.add('Data point at index $i has NaN Y value');
      }
    }

    // Check for duplicate X values
    final xValues = data.map((point) => point.x).toList();
    final uniqueXValues = xValues.toSet();
    if (xValues.length != uniqueXValues.length) {
      issues.add('Chart data contains duplicate X values');
    }

    return issues;
  }

  /// Sorts chart data by X values.
  static List<ChartDataPoint> sortDataByX(List<ChartDataPoint> data) {
    final sortedData = List<ChartDataPoint>.from(data);
    sortedData.sort((a, b) {
      if (a.x is num && b.x is num) {
        return (a.x as num).compareTo(b.x as num);
      } else if (a.x is String && b.x is String) {
        return (a.x as String).compareTo(b.x as String);
      } else if (a.x is DateTime && b.x is DateTime) {
        return (a.x as DateTime).compareTo(b.x as DateTime);
      }
      return 0; // Keep original order if types don't match
    });
    return sortedData;
  }

  /// Filters data points within a specific Y value range.
  static List<ChartDataPoint> filterDataByYRange(List<ChartDataPoint> data, double minY, double maxY) {
    return data.where((point) => point.y >= minY && point.y <= maxY).toList();
  }

  /// Groups data points by X value.
  static Map<dynamic, List<ChartDataPoint>> groupDataByX(List<ChartDataPoint> data) {
    final groups = <dynamic, List<ChartDataPoint>>{};

    for (final point in data) {
      groups.putIfAbsent(point.x, () => <ChartDataPoint>[]).add(point);
    }

    return groups;
  }

  /// Calculates basic statistics for the data.
  static ChartStatistics calculateStatistics(List<ChartDataPoint> data) {
    if (data.isEmpty) {
      return ChartStatistics(
        count: 0,
        min: 0,
        max: 0,
        mean: 0,
        sum: 0,
        range: 0,
      );
    }

    final values = data.map((point) => point.y).toList();
    final count = values.length;
    final min = values.reduce(math.min);
    final max = values.reduce(math.max);
    final sum = values.reduce((a, b) => a + b);
    final mean = sum / count;
    final range = max - min;

    return ChartStatistics(
      count: count,
      min: min,
      max: max,
      mean: mean,
      sum: sum,
      range: range,
    );
  }

  /// Determines optimal animation duration based on data complexity.
  static int calculateOptimalAnimationDuration(List<ChartDataPoint> data) {
    final count = data.length;

    if (count <= 5) return ChartConstants.defaultAnimationDuration;
    if (count <= 15) return (ChartConstants.defaultAnimationDuration * 0.8).round();
    if (count <= 30) return (ChartConstants.defaultAnimationDuration * 0.6).round();
    return ChartConstants.fastAnimationDuration;
  }

  /// Checks if animations should be enabled based on performance considerations.
  static bool shouldEnableAnimations(List<ChartDataPoint> data) {
    return data.length <= ChartConstants.maxDataPointsForAnimation;
  }

  /// Checks if tooltips should be enabled based on performance considerations.
  static bool shouldEnableTooltips(List<ChartDataPoint> data) {
    return data.length <= ChartConstants.maxDataPointsForTooltip;
  }

  /// Checks if interactions should be enabled based on performance considerations.
  static bool shouldEnableInteractions(List<ChartDataPoint> data) {
    return data.length <= ChartConstants.maxDataPointsForInteraction;
  }

  /// Calculates the aspect ratio for a chart based on data characteristics.
  static double calculateOptimalAspectRatio(List<ChartDataPoint> data, String chartType) {
    final count = data.length;

    switch (chartType.toLowerCase()) {
      case 'bar':
      // More data points = taller chart
        if (count <= 3) return 1.2; // 1.2:1 ratio
        if (count <= 6) return 1.5; // 1.5:1 ratio
        return 2.0; // 2:1 ratio for many items

      case 'column':
      // More data points = wider chart
        if (count <= 3) return 0.8; // 0.8:1 ratio
        if (count <= 6) return 0.6; // 0.6:1 ratio
        return 0.4; // 0.4:1 ratio for many items

      default:
        return 1.0; // Square ratio
    }
  }

  /// Calculates optimal tick intervals for axes.
  static List<double> calculateTickIntervals(double min, double max, int maxTicks) {
    if (min == max) return [min];

    final range = max - min;
    final roughStep = range / (maxTicks - 1);

    // Find a "nice" step size
    final magnitude = math.pow(10, (math.log(roughStep) / math.ln10).floor());
    final normalizedStep = roughStep / magnitude;

    double niceStep;
    if (normalizedStep <= 1) {
      niceStep = 1;
    } else if (normalizedStep <= 2) {
      niceStep = 2;
    } else if (normalizedStep <= 5) {
      niceStep = 5;
    } else {
      niceStep = 10;
    }

    final step = niceStep * magnitude;

    // Generate ticks
    final ticks = <double>[];
    final start = (min / step).floor() * step;

    for (double tick = start; tick <= max + step * 0.5; tick += step) {
      if (tick >= min - step * 0.5) {
        ticks.add(tick);
      }
    }

    return ticks;
  }

  /// Interpolates between two values with easing.
  static double interpolateWithEasing(double start, double end, double progress, Curve curve) {
    final easedProgress = curve.transform(progress);
    return start + (end - start) * easedProgress;
  }

  /// Calculates the centroid of a set of points.
  static Offset calculateCentroid(List<Offset> points) {
    if (points.isEmpty) return Offset.zero;

    double totalX = 0;
    double totalY = 0;

    for (final point in points) {
      totalX += point.dx;
      totalY += point.dy;
    }

    return Offset(totalX / points.length, totalY / points.length);
  }

  /// Calculates the bounding box of a set of points.
  static Rect calculateBoundingBox(List<Offset> points) {
    if (points.isEmpty) return Rect.zero;

    double minX = points.first.dx;
    double maxX = points.first.dx;
    double minY = points.first.dy;
    double maxY = points.first.dy;

    for (final point in points) {
      minX = math.min(minX, point.dx);
      maxX = math.max(maxX, point.dx);
      minY = math.min(minY, point.dy);
      maxY = math.max(maxY, point.dy);
    }

    return Rect.fromLTRB(minX, minY, maxX, maxY);
  }

  /// Smooths a path using Bezier curves.
  static Path smoothPath(List<Offset> points, {double tension = 0.5}) {
    if (points.length < 2) return Path();

    final path = Path();
    path.moveTo(points.first.dx, points.first.dy);

    if (points.length == 2) {
      path.lineTo(points.last.dx, points.last.dy);
      return path;
    }

    for (int i = 1; i < points.length - 1; i++) {
      final prev = points[i - 1];
      final current = points[i];
      final next = points[i + 1];

      final cp1x = prev.dx + (current.dx - prev.dx) * tension;
      final cp1y = prev.dy + (current.dy - prev.dy) * tension;
      final cp2x = current.dx - (next.dx - current.dx) * tension;
      final cp2y = current.dy - (next.dy - current.dy) * tension;

      if (i == 1) {
        path.quadraticBezierTo(cp1x, cp1y, current.dx, current.dy);
      } else {
        path.cubicTo(cp1x, cp1y, cp2x, cp2y, current.dx, current.dy);
      }
    }

    path.lineTo(points.last.dx, points.last.dy);
    return path;
  }

  /// Calculates the angle between two points.
  static double calculateAngle(Offset start, Offset end) {
    final dx = end.dx - start.dx;
    final dy = end.dy - start.dy;
    return math.atan2(dy, dx);
  }

  /// Rotates a point around a center point.
  static Offset rotatePoint(Offset point, Offset center, double angle) {
    final cos = math.cos(angle);
    final sin = math.sin(angle);

    final translatedX = point.dx - center.dx;
    final translatedY = point.dy - center.dy;

    final rotatedX = translatedX * cos - translatedY * sin;
    final rotatedY = translatedX * sin + translatedY * cos;

    return Offset(rotatedX + center.dx, rotatedY + center.dy);
  }

  /// Calculates the optimal number of decimal places for a value.
  static int calculateOptimalDecimalPlaces(double value) {
    if (value == 0) return 0;

    final absValue = value.abs();

    if (absValue >= 1000) return 0;
    if (absValue >= 100) return 1;
    if (absValue >= 10) return 1;
    if (absValue >= 1) return 2;
    if (absValue >= 0.1) return 2;
    if (absValue >= 0.01) return 3;

    return 4;
  }

  /// Converts a value to a human-readable string with appropriate units.
  static String formatValueWithUnits(double value, String unit) {
    final formattedValue = formatValue(value, compact: true);
    return unit.isEmpty ? formattedValue : '$formattedValue $unit';
  }

  /// Calculates the optimal font size for a given text and available space.
  static double calculateOptimalFontSize(
      String text,
      Size availableSpace,
      TextStyle baseStyle, {
        double minSize = 8.0,
        double maxSize = 24.0,
      }) {
    double fontSize = baseStyle.fontSize ?? 14.0;
    fontSize = clamp(fontSize, minSize, maxSize);

    while (fontSize > minSize) {
      final testStyle = baseStyle.copyWith(fontSize: fontSize);
      final textSize = calculateTextSize(text, testStyle);

      if (textSize.width <= availableSpace.width &&
          textSize.height <= availableSpace.height) {
        return fontSize;
      }

      fontSize -= 0.5;
    }

    return minSize;
  }

  /// Sanitizes data by removing invalid points.
  static List<ChartDataPoint> sanitizeData(List<ChartDataPoint> data) {
    return data.where((point) => point.isValid()).toList();
  }

  /// Calculates the data density (points per unit area).
  static double calculateDataDensity(List<ChartDataPoint> data, Size chartSize) {
    if (data.isEmpty || chartSize.width == 0 || chartSize.height == 0) {
      return 0;
    }

    final area = chartSize.width * chartSize.height;
    return data.length / area;
  }

  /// Determines if data should be sampled for performance.
  static bool shouldSampleData(List<ChartDataPoint> data, Size chartSize) {
    final density = calculateDataDensity(data, chartSize);
    return density > 0.1; // Arbitrary threshold
  }

  /// Samples data points to reduce density while maintaining shape.
  static List<ChartDataPoint> sampleData(List<ChartDataPoint> data, int targetCount) {
    if (data.length <= targetCount) return data;

    final step = data.length / targetCount;
    final sampledData = <ChartDataPoint>[];

    for (int i = 0; i < targetCount; i++) {
      final index = (i * step).round();
      if (index < data.length) {
        sampledData.add(data[index]);
      }
    }

    return sampledData;
  }
}

/// Statistics calculated from chart data.
class ChartStatistics {
  final int count;
  final double min;
  final double max;
  final double mean;
  final double sum;
  final double range;

  const ChartStatistics({
    required this.count,
    required this.min,
    required this.max,
    required this.mean,
    required this.sum,
    required this.range,
  });

  /// Calculates additional statistics.
  double get variance {
    // Note: This would need access to the original data points
    // This is a placeholder implementation
    return range / 4; // Rough estimate
  }

  double get standardDeviation => math.sqrt(variance);

  double get median {
    // Note: This would need access to the original data points
    // This is a placeholder implementation
    return mean;
  }

  /// Checks if the data has outliers.
  bool get hasOutliers {
    return range > mean * 3; // Simple heuristic
  }

  /// Returns a formatted summary string.
  String get summary {
    return 'Count: $count, Min: ${min.toStringAsFixed(2)}, '
        'Max: ${max.toStringAsFixed(2)}, Mean: ${mean.toStringAsFixed(2)}';
  }

  @override
  String toString() {
    return 'ChartStatistics(count: $count, min: $min, max: $max, mean: ${mean.toStringAsFixed(2)})';
  }
}
