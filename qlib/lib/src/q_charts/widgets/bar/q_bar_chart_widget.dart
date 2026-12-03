// lib/src/widgets/bar/q_bar_chart_widget.dart
import 'package:flutter/material.dart';
import '../../utils/chart_utils.dart';
import '../base/base_chart_painter.dart';
import '../base/base_chart_widget.dart';
import 'q_bar_chart_painter.dart';

/// A horizontal bar chart widget that renders data as horizontal bars.
class QChartBar extends BaseChartWidget {
  /// Color palette for gradient generation
  final List<Color>? colorPalette;

  QChartBar({
    super.key,
    required super.config,
    super.onTap,
    super.onDataPointTap,
    super.onDataPointHover,
    super.width,
    super.height,
    super.enableAnimations,
    super.enableTooltips,
    super.enableInteractions,
    this.colorPalette,
  });

  @override
  QBarChartState createState() => QBarChartState();
}

/// State class for QBarChart widget with gradient support.
class QBarChartState extends BaseChartState<QChartBar> {
  late ScrollController _scrollController;

  /// Effective color palette
  List<Color>? _effectiveColorPalette;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _effectiveColorPalette = widget.colorPalette;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(QChartBar oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.colorPalette != widget.colorPalette) {
      _effectiveColorPalette = widget.colorPalette;
    }

    // For new data, keep scroll position at top to show Item 1 at bottom
    if (config.data.length > 10 &&
        widget.config != oldWidget.config &&
        _scrollController.hasClients) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Keep at top to show Item 1 at the bottom of the visible area
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            0.0, // Scroll to top
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    }
  }

  @override
  int getDataPointIndexAt(Offset position) {
    if (config.data.isEmpty) return -1;

    // For scrollable charts (>10 items), we need to account for scroll offset
    if (config.data.length > 10 && _scrollController.hasClients) {
      // Adjust position for scroll offset
      final scrollOffset = _scrollController.offset;
      final adjustedPosition = Offset(position.dx, position.dy + scrollOffset);
      return _getDataPointIndexAtPosition(adjustedPosition);
    } else {
      return _getDataPointIndexAtPosition(position);
    }
  }

  int _getDataPointIndexAtPosition(Offset position) {
    final chartRect = _getChartRect();

    // Check if position is within chart bounds
    if (!chartRect.contains(position)) return -1;

    // Handle single data point case
    if (config.data.length == 1) {
      final dataPoint = config.data[0];
      final dataRange = _getDataRange();
      final normalizedValue = dataRange.max != dataRange.min
          ? (dataPoint.y - dataRange.min) / (dataRange.max - dataRange.min)
          : 0.5;
      final barWidth = normalizedValue * chartRect.width * animationValue;

      // For single data point, use full height with some padding
      final padding = chartRect.height * 0.2; // 20% padding on top/bottom
      final barTop = chartRect.top + padding;
      final barBottom = chartRect.bottom - padding;

      // Check if the tap is within the single bar
      if (position.dx <= chartRect.left + barWidth &&
          position.dy >= barTop &&
          position.dy <= barBottom) {
        return 0;
      }
      return -1;
    }

    // Handle multiple data points
    final double barHeight = _getEffectiveBarHeight();
    final double barSpacing = _getEffectiveBarSpacing();

    final relativeY = chartRect.bottom - position.dy;
    final index = (relativeY / (barHeight + barSpacing)).floor();

    // Validate index and check if position is within the actual bar
    if (index < 0 || index >= config.data.length) return -1;

    final dataPoint = config.data[index];
    final dataRange = _getDataRange();
    final normalizedValue = dataRange.max != dataRange.min
        ? (dataPoint.y - dataRange.min) / (dataRange.max - dataRange.min)
        : 0.5;
    final barWidth = normalizedValue * chartRect.width * animationValue;

    // Check if the tap is within the bar's width
    if (position.dx <= chartRect.left + barWidth) {
      final barTop = chartRect.bottom - (index * (barHeight + barSpacing)) - barHeight;
      if (position.dy >= barTop && position.dy <= barTop + barHeight) {
        return index;
      }
    }

    return -1;
  }

  double _getEffectiveBarHeight() {
    return 21.0;
  }

  double _getEffectiveBarSpacing() {
    return 8.0; // Reduced spacing as requested
  }

  ({double min, double max}) _getDataRange() {
    final configuredMin = config.yAxis?.min;
    final configuredMax = config.yAxis?.max;

    return ChartUtils.calculateNiceRange(
      config.data,
      forceMin: configuredMin,
      forceMax: configuredMax,
    );
  }

  /// Gets the chart rectangle for hit testing.
  Rect _getChartRect() {
    final size = context.size ?? Size.zero;
    return createPainter().getChartRect(size);
  }

  @override
  BaseChartPainter createPainter() {
    return QBarChartPainter(
      config: config,
      animationValue: animationValue,
      hoveredDataPointIndex: hoveredDataPointIndex,
      colorPalette: _effectiveColorPalette,
      barHeight: _getEffectiveBarHeight(),
      barSpacing: _getEffectiveBarSpacing(),
    );
  }

  // Override build method to maintain fixed height for scrollable charts
  @override
  Widget build(BuildContext context) {
    // If more than 10 data points, make it vertically scrollable
    if (config.data.length > 10) {
      return LayoutBuilder(
        builder: (context, constraints) {
          // Use the parent constraints height for the container
          final containerHeight = constraints.maxHeight;

          // Calculate content height for scrolling - much larger than container
          final double barHeight = _getEffectiveBarHeight();
          final double barSpacing = _getEffectiveBarSpacing();
          final scrollContentHeight = (config.data.length * (barHeight + barSpacing)) + 60; // Adjusted padding

          return Container(
            height: containerHeight,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SingleChildScrollView(
                controller: _scrollController,
                scrollDirection: Axis.vertical,
                physics: const BouncingScrollPhysics(),
                reverse: false, // Ensure normal scroll direction
                child: Container(
                  width: double.infinity,
                  height: scrollContentHeight, // This creates the scrollable area
                  padding: const EdgeInsets.all(16),
                  child: CustomPaint(
                    painter: createPainter(),
                    size: Size(
                      constraints.maxWidth - 32, // Account for padding
                      scrollContentHeight - 32, // Account for padding
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      );
    } else {
      // For 10 or fewer data points, use regular chart
      return super.build(context);
    }
  }
}


