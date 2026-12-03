// lib/src/widgets/column/q_column_chart_widget.dart
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/chart_utils.dart';
import '../base/base_chart_painter.dart';
import '../base/base_chart_widget.dart';
import 'q_column_chart_painter.dart';

class QChartColumn extends BaseChartWidget {
  QChartColumn({
    super.key,
    required super.config,
    this.colorPalette,
    super.onTap,
    super.onDataPointTap,
    super.onDataPointHover,
    super.width,
    super.height,
    super.enableAnimations,
    super.enableTooltips,
    super.enableInteractions,
  });

  final List<String>? colorPalette;

  @override
  QChartColumnState createState() => QChartColumnState();
}

/// State class for QChartColumn widget.
class QChartColumnState extends BaseChartState<QChartColumn> {
  @override
  int getDataPointIndexAt(Offset position) {
    if (config.data.isEmpty) return -1;

    final chartRect = _getChartRect();

    // Check if position is within chart bounds
    if (!chartRect.contains(position)) return -1;

    // Handle single data point case
    if (config.data.length == 1) {
      final dataPoint = config.data[0];
      final dataRange = _getDataRange();
      final maxValue = dataRange.max;
      final minValue = dataRange.min;

      // Calculate column height for single data point
      final normalizedValue = maxValue != minValue
          ? (dataPoint.y - minValue) / (maxValue - minValue)
          : 0.5; // Center if no range
      final columnHeight = normalizedValue * chartRect.height * animationValue;
      final columnTop = chartRect.bottom - columnHeight;

      // For single data point, use full width with some padding
      final padding = chartRect.width * 0.2; // 20% padding on each side
      final columnLeft = chartRect.left + padding;
      final columnRight = chartRect.right - padding;

      // Check if the tap is within the single column
      if (position.dx >= columnLeft &&
          position.dx <= columnRight &&
          position.dy >= columnTop &&
          position.dy <= chartRect.bottom) {
        return 0;
      }
      return -1;
    }

    // Handle multiple data points - UPDATED FOR SCROLLABLE
    double columnWidth;
    double columnSpacing;

    if (config.data.length > 10) {
      columnWidth = 60.0;
      columnSpacing = 8.0;
    } else {
      columnWidth = chartRect.width / config.data.length;
      columnSpacing = 0;
    }

    final relativeX = position.dx - chartRect.left;
    final index = (relativeX / (columnWidth + columnSpacing)).floor();

    // Validate index
    if (index < 0 || index >= config.data.length) return -1;

    final dataPoint = config.data[index];
    final dataRange = _getDataRange();
    final maxValue = dataRange.max;
    final minValue = dataRange.min;

    // Calculate column height
    final normalizedValue = maxValue != minValue
        ? (dataPoint.y - minValue) / (maxValue - minValue)
        : 0.5; // Center if no range
    final columnHeight = normalizedValue * chartRect.height * animationValue;

    // Handle negative values
    double columnTop, columnBottom;
    if (minValue < 0) {
      // With negative values, calculate zero line position
      final zeroNormalized = maxValue != minValue
          ? (0 - minValue) / (maxValue - minValue)
          : 0.5;
      final zeroY = chartRect.bottom - (zeroNormalized * chartRect.height);

      if (dataPoint.y >= 0) {
        // Positive value - column goes up from zero line
        columnTop = zeroY - (((dataPoint.y - 0) / (maxValue - minValue)) * chartRect.height * animationValue);
        columnBottom = zeroY;
      } else {
        // Negative value - column goes down from zero line
        columnTop = zeroY;
        columnBottom = zeroY + (((0 - dataPoint.y) / (maxValue - minValue)) * chartRect.height * animationValue);
      }
    } else {
      // All positive values
      columnTop = chartRect.bottom - columnHeight;
      columnBottom = chartRect.bottom;
    }

    // Check if the tap is within the column's height
    if (position.dy >= columnTop && position.dy <= columnBottom) {
      return index;
    }

    return -1;
  }

  /// Gets the chart rectangle for hit testing.
  Rect _getChartRect() {
    final size = context.size ?? Size.zero;
    return createPainter().getChartRect(size);
  }

  /// Gets the data range for calculations.
  ({double min, double max}) _getDataRange() {
    if (config.data.isEmpty) return (min: 0.0, max: 1.0);

    final configuredMin = config.yAxis?.min;
    final configuredMax = config.yAxis?.max;

    return ChartUtils.calculateNiceRange(
      config.data,
      forceMin: configuredMin,
      forceMax: configuredMax,
    );
  }

  @override
  BaseChartPainter createPainter() {
    return QColumnChartPainter(
      config: config,
      animationValue: animationValue,
      hoveredDataPointIndex: hoveredDataPointIndex,
    );
  }

  // Override build method to add scrolling for large datasets
  @override
  Widget build(BuildContext context) {
    // If more than 10 data points, make it scrollable
    if (config.data.length > 10) {
      return LayoutBuilder(
        builder: (context, constraints) {
          const double idealColumnWidth = 80.0;
          final totalWidth = math.max(
            config.data.length * idealColumnWidth,
            constraints.maxWidth,
          );

          return Column(
            children: [
              // Data count indicator
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Showing ${config.data.length} data points',
                      style: TextStyle(
                        color: Colors.blue.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.swipe_left, size: 16, color: Colors.blue.shade600),
                        const SizedBox(width: 4),
                        Text(
                          'Scroll to view all',
                          style: TextStyle(
                            color: Colors.blue.shade600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Scrollable chart area
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.blue.shade200),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                    ),
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      width: totalWidth,
                      height: constraints.maxHeight - 50,
                      child: super.build(context), // Use BaseChartState's build method
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      );
    } else {
      // For 10 or fewer data points, use regular chart
      return super.build(context);
    }
  }
}
