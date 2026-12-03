import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:qlib/src/utils/q_widget_utils.dart';
import 'package:qlib/src/q_charts/models/chart_data.dart';

/// A flexible data model for QCharts that accepts various input types
/// and converts them to the strict [ChartDataPoint] format.
class QChartData {
  /// The x-axis value (e.g., "Jan", "Mon", 2023)
  final String x;

  /// The y-axis value. Can be [num] or [String].
  final String y;

  /// Optional label for the data point.
  final String? label;

  /// Optional color. Can be [Color] or [String] (hex code).
  final String? color;

  const QChartData({
    required this.x,
    required this.y,
    this.label,
    this.color,
  });

  /// Converts this flexible model to the strict [ChartDataPoint] used internally.
  ChartDataPoint toChartDataPoint([BuildContext? context]) {
    double yValue = 0.0;
    if (y is String) {
      yValue = double.tryParse(y) ?? 0.0;
    }

    Color? colorValue;
    if (color is String) {
      colorValue = getColor(color, context);
    }

    return ChartDataPoint(
      x: x,
      y: yValue,
      label: label,
      color: colorValue,
    );
  }
}
