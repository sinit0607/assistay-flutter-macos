// lib/src/widgets/base/base_chart_painter.dart
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../constants/chart_constants.dart';
import '../../models/chart_config.dart';
import '../../utils/chart_utils.dart';

/// Base class for all chart painters.
///
/// Provides common functionality for:
/// - Drawing axes and grids
/// - Rendering labels and titles
/// - Managing chart boundaries
/// - Coordinate system transformations
@immutable
abstract class BaseChartPainter extends CustomPainter {
  /// Chart configuration
  final ChartConfig config;

  /// Current animation progress (0.0 to 1.0)
  final double animationValue;

  /// Index of currently hovered data point (-1 if none)
  final int hoveredDataPointIndex;

  /// Chart boundaries cache
  late  Rect _chartRect;

  /// Data range cache
  late final ({double min, double max}) _dataRange;

  BaseChartPainter({
    required this.config,
    required this.animationValue,
    this.hoveredDataPointIndex = -1,
  }) : super(repaint: null) {
    _calculateDataRange();
  }

  /// Calculates the data range for the chart.
  void _calculateDataRange() {
    if (config.data.isEmpty) {
      _dataRange = (min: 0.0, max: 1.0);
      return;
    }

    final configuredMin = config.yAxis?.min;
    final configuredMax = config.yAxis?.max;

    _dataRange = ChartUtils.calculateNiceRange(
      config.data,
      forceMin: configuredMin,
      forceMax: configuredMax,
    );
  }

  /// Gets the chart drawing area (excluding margins for axes, title, etc.).
  Rect getChartRect(Size size) {
    _chartRect = Rect.fromLTRB(
      _calculateLeftMargin(size),
      _calculateTopMargin(size),
      size.width - _calculateRightMargin(size),
      size.height - _calculateBottomMargin(size),
    );
    return _chartRect;
  }

  /// Calculates the left margin needed for Y-axis labels.
  double _calculateLeftMargin(Size size) {
    double margin = ChartConstants.defaultPadding;

    if (config.yAxis?.showLabels == true) {
      // Find the widest Y-axis label
      final maxValue = _dataRange.max;
      final formattedMax = ChartUtils.formatValue(maxValue);
      final textSize = ChartUtils.calculateTextSize(formattedMax, config.theme.labelStyle);
      margin += textSize.width + ChartConstants.defaultLabelPadding;
    }

    if (config.legend?.show == true && config.legend?.position == LegendPosition.left) {
      margin += _calculateLegendSize(size).width + 24;
    }

    return margin;
  }

  /// Calculates the top margin needed for title.
  double _calculateTopMargin(Size size) {
    double margin = ChartConstants.defaultPadding;

    if (config.title != null) {
      final textSize = ChartUtils.calculateTextSize(config.title!, config.theme.titleStyle);
      margin += textSize.height + ChartConstants.defaultPadding;
    }

    if (config.legend?.show == true && config.legend?.position == LegendPosition.top) {
      margin += _calculateLegendSize(size).height + 40;
    }

    return margin;
  }

  /// Calculates the right margin.
  double _calculateRightMargin(Size size) {
    double margin = ChartConstants.defaultPadding;

    if (config.legend?.show == true && config.legend?.position == LegendPosition.right) {
      margin += _calculateLegendSize(size).width + 24;
    }

    return margin;
  }

  /// Calculates the bottom margin needed for X-axis labels.
  double _calculateBottomMargin(Size size) {
    double margin = ChartConstants.defaultPadding;

    if (config.xAxis?.showLabels == true) {
      final textSize = ChartUtils.calculateTextSize('Sample', config.theme.labelStyle);
      margin += textSize.height + ChartConstants.defaultLabelPadding;
    }

    if (config.legend?.show == true && config.legend?.position == LegendPosition.bottom) {
      margin += _calculateLegendSize(size).height + 40;
    }

    return margin;
  }

  /// Normalizes a Y value to the chart's coordinate system.
  double normalizeY(double value) {
    return ChartUtils.normalizeValue(value, _dataRange.min, _dataRange.max);
  }

  /// Converts a normalized Y value to screen coordinates.
  double getScreenY(double normalizedY, Rect chartRect) {
    return chartRect.bottom - (normalizedY * chartRect.height);
  }

  /// Converts a normalized X value to screen coordinates.
  double getScreenX(double normalizedX, Rect chartRect) {
    return chartRect.left + (normalizedX * chartRect.width);
  }

  /// Gets the data range for Y values.
  ({double min, double max}) get dataRange => _dataRange;

  @override
  void paint(Canvas canvas, Size size) {
    final chartRect = getChartRect(size);

    // Draw in order: background elements first, data elements last
    drawBackground(canvas, size, chartRect);
    drawGrid(canvas, size, chartRect);
    drawAxes(canvas, size, chartRect);
    
    // Clip data drawing to the chart area
    canvas.save();
    canvas.clipRect(chartRect);
    drawData(canvas, size, chartRect);
    canvas.restore();
    
    drawLabels(canvas, size, chartRect);
    drawTitle(canvas, size, chartRect);
    drawLegend(canvas, size, chartRect);
  }

  /// Draws the chart background.
  @protected
  void drawBackground(Canvas canvas, Size size, Rect chartRect) {
    // Background is handled by the widget container
  }

  /// Draws the grid lines.
  @protected
  void drawGrid(Canvas canvas, Size size, Rect chartRect) {
    if (config.xAxis?.showGrid != true && config.yAxis?.showGrid != true) {
      return;
    }

    final gridPaint = Paint()
      ..color = config.theme.gridColor
      ..strokeWidth = ChartConstants.defaultGridLineWidth
      ..style = PaintingStyle.stroke;

    // Draw horizontal grid lines (Y-axis)
    if (config.yAxis?.showGrid == true) {
      drawHorizontalGrid(canvas, chartRect, gridPaint);
    }

    // Draw vertical grid lines (X-axis)
    if (config.xAxis?.showGrid == true) {
      drawVerticalGrid(canvas, chartRect, gridPaint);
    }
  }

  /// Draws horizontal grid lines.
  @protected
  void drawHorizontalGrid(Canvas canvas, Rect chartRect, Paint paint) {
    final gridValues = ChartUtils.generateGridValues(
      _dataRange.min,
      _dataRange.max,
      ChartConstants.defaultGridDivisions,
    );

    for (final value in gridValues) {
      final normalizedY = normalizeY(value);
      final y = getScreenY(normalizedY, chartRect);

      canvas.drawLine(
        Offset(chartRect.left, y),
        Offset(chartRect.right, y),
        paint,
      );
    }
  }

  /// Draws vertical grid lines.
  @protected
  void drawVerticalGrid(Canvas canvas, Rect chartRect, Paint paint) {
    if (config.data.isEmpty) return;

    final stepWidth = chartRect.width / config.data.length;

    for (int i = 0; i <= config.data.length; i++) {
      final x = chartRect.left + (i * stepWidth);

      canvas.drawLine(
        Offset(x, chartRect.top),
        Offset(x, chartRect.bottom),
        paint,
      );
    }
  }

  /// Draws the chart axes.
  @protected
  void drawAxes(Canvas canvas, Size size, Rect chartRect) {
    final axisPaint = Paint()
      ..color = config.theme.borderColor
      ..strokeWidth = ChartConstants.defaultAxisLineWidth
      ..style = PaintingStyle.stroke;

    // Draw X-axis (bottom)
    canvas.drawLine(
      Offset(chartRect.left, chartRect.bottom),
      Offset(chartRect.right, chartRect.bottom),
      axisPaint,
    );

    // Draw Y-axis (left)
    canvas.drawLine(
      Offset(chartRect.left, chartRect.top),
      Offset(chartRect.left, chartRect.bottom),
      axisPaint,
    );
  }

  /// Draws the chart data.
  ///
  /// Must be implemented by subclasses to render chart-specific data.
  @protected
  void drawData(Canvas canvas, Size size, Rect chartRect);

  /// Draws axis labels.
  @protected
  void drawLabels(Canvas canvas, Size size, Rect chartRect) {
    if (config.yAxis?.showLabels == true) {
      drawYAxisLabels(canvas, chartRect);
    }

    if (config.xAxis?.showLabels == true) {
      drawXAxisLabels(canvas, chartRect);
    }
  }

  /// Draws Y-axis labels.
  @protected
  void drawYAxisLabels(Canvas canvas, Rect chartRect) {
    final gridValues = ChartUtils.generateGridValues(
      _dataRange.min,
      _dataRange.max,
      ChartConstants.defaultGridDivisions,
    );

    for (final value in gridValues) {
      final normalizedY = normalizeY(value);
      final y = getScreenY(normalizedY, chartRect);
      final formattedValue = ChartUtils.formatValue(value, compact: true);

      _drawTextAt(
        canvas,
        formattedValue,
        Offset(chartRect.left - ChartConstants.defaultLabelPadding, y),
        config.theme.labelStyle,
        TextAlign.right,
      );
    }
  }

  /// Draws X-axis labels.
  ///
  /// Default implementation draws data point X values.
  /// Subclasses can override for custom behavior.
  @protected
  void drawXAxisLabels(Canvas canvas, Rect chartRect) {
    if (config.data.isEmpty) return;

    final stepWidth = chartRect.width / config.data.length;

    for (int i = 0; i < config.data.length; i++) {
      final dataPoint = config.data[i];
      final x = chartRect.left + (i * stepWidth) + (stepWidth / 2);
      final y = chartRect.bottom + ChartConstants.defaultLabelPadding;

      _drawTextAt(
        canvas,
        dataPoint.x.toString(),
        Offset(x, y),
        config.theme.labelStyle,
        TextAlign.center,
      );
    }
  }

  /// Draws the chart title.
  @protected
  void drawTitle(Canvas canvas, Size size, Rect chartRect) {
    if (config.title == null) return;

    final titleX = _calculateLeftMargin(size);
    final titleY = ChartConstants.defaultPadding;

    _drawTextAt(
      canvas,
      config.title!,
      Offset(titleX, titleY),
      config.theme.titleStyle,
      TextAlign.left,
    );
  }

  /// Helper method to draw text at a specific position.
  void _drawTextAt(
      Canvas canvas,
      String text,
      Offset position,
      TextStyle style,
      TextAlign align,
      ) {
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textAlign: align,
    );

    textPainter.layout();

    Offset drawPosition;
    switch (align) {
      case TextAlign.center:
        drawPosition = Offset(
          position.dx - (textPainter.width / 2),
          position.dy,
        );
        break;
      case TextAlign.right:
        drawPosition = Offset(
          position.dx - textPainter.width,
          position.dy - (textPainter.height / 2),
        );
        break;
      case TextAlign.left:
      default:
        drawPosition = Offset(
          position.dx,
          position.dy - (textPainter.height / 2),
        );
        break;
    }

    textPainter.paint(canvas, drawPosition);
  }

  /// Gets the color for a data point, considering hover state.
  @protected
  Color getDataPointColor(int index) {
    final dataPoint = config.data[index];
    final baseColor = dataPoint.color ?? config.theme.primaryColor;

    if (index == hoveredDataPointIndex) {
      return baseColor.withOpacity(ChartConstants.defaultHoverOpacity);
    }

    return baseColor;
  }

  /// Checks if a data point is currently hovered.
  @protected
  bool isDataPointHovered(int index) {
    return index == hoveredDataPointIndex;
  }

  /// Applies animation to a value.
  @protected
  double applyAnimation(double value) {
    return value * animationValue;
  }

  /// Creates a rounded rectangle with the specified radius.
  @protected
  RRect createRoundedRect(Rect rect, double radius) {
    return RRect.fromRectAndRadius(rect, Radius.circular(radius));
  }

  /// Draws a rounded rectangle with optional border.
  @protected
  void drawRoundedRect(
      Canvas canvas,
      Rect rect,
      double radius,
      Paint fillPaint, [
        Paint? borderPaint,
      ]) {
    final rRect = createRoundedRect(rect, radius);
    canvas.drawRRect(rRect, fillPaint);

    if (borderPaint != null) {
      canvas.drawRRect(rRect, borderPaint);
    }
  }

  /// Gets the hit test area for a data point.
  ///
  /// Must be implemented by subclasses for interaction support.
  @protected
  Rect getDataPointHitArea(int index, Rect chartRect);

  /// Determines if a position hits a specific data point.
  bool hitTestDataPoint(int index, Offset position, Rect chartRect) {
    final hitArea = getDataPointHitArea(index, chartRect);
    return ChartUtils.isPointInRect(position, hitArea);
  }

  /// Draws a shadow for a rectangle.
  @protected
  void drawShadow(Canvas canvas, Rect rect, {
    Color shadowColor = Colors.black26,
    double blurRadius = 4.0,
    Offset offset = const Offset(0, 2),
  }) {
    final shadowPaint = Paint()
      ..color = shadowColor
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurRadius);

    final shadowRect = rect.shift(offset);
    canvas.drawRect(shadowRect, shadowPaint);
  }

  /// Draws a glow effect around a rectangle.
  @protected
  void drawGlow(Canvas canvas, Rect rect, {
    Color glowColor = Colors.white,
    double glowRadius = 8.0,
  }) {
    final glowPaint = Paint()
      ..color = glowColor.withOpacity(0.3)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, glowRadius);

    canvas.drawRect(rect.inflate(glowRadius / 2), glowPaint);
  }

  /// Clips the canvas to the chart area.
  @protected
  void clipToChartArea(Canvas canvas, Rect chartRect) {
    canvas.clipRect(chartRect);
  }

  /// Draws a loading indicator if data is empty.
  @protected
  void drawLoadingIndicator(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = config.theme.primaryColor.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;

    // Draw spinning circle
    canvas.drawCircle(center, 20, paint);

    // Draw text
    final textPainter = TextPainter(
      text: TextSpan(
        text: 'Loading...',
        style: config.theme.labelStyle.copyWith(
          color: config.theme.textColor.withOpacity(0.6),
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        center.dx - (textPainter.width / 2),
        center.dy + 40,
      ),
    );
  }

  /// Draws an empty state indicator.
  @protected
  void drawEmptyState(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // Draw empty state icon
    final iconPaint = Paint()
      ..color = config.theme.textColor.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawCircle(center, 30, iconPaint);
    canvas.drawLine(
      Offset(center.dx - 15, center.dy),
      Offset(center.dx + 15, center.dy),
      iconPaint,
    );

    // Draw text
    final textPainter = TextPainter(
      text: TextSpan(
        text: 'No data available',
        style: config.theme.labelStyle.copyWith(
          color: config.theme.textColor.withOpacity(0.6),
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        center.dx - (textPainter.width / 2),
        center.dy + 50,
      ),
    );
  }

  /// Validates chart configuration and data.
  @protected
  bool validateChart() {
    if (config.data.isEmpty) return false;

    for (final point in config.data) {
      if (!point.isValid()) return false;
    }

    return true;
  }

  /// Gets the chart's drawing bounds with proper margins.
  @protected
  Rect getChartBounds(Size size) {
    return Rect.fromLTRB(
      _calculateLeftMargin(size),
      _calculateTopMargin(size),
      size.width - _calculateRightMargin(size),
      size.height - _calculateBottomMargin(size),
    );
  }

  /// Calculates adaptive text size based on available space.
  @protected
  double calculateAdaptiveTextSize(String text, double availableWidth, TextStyle baseStyle) {
    var fontSize = baseStyle.fontSize ?? 12.0;

    while (fontSize > 8.0) {
      final testStyle = baseStyle.copyWith(fontSize: fontSize);
      final textSize = ChartUtils.calculateTextSize(text, testStyle);

      if (textSize.width <= availableWidth) {
        return fontSize;
      }

      fontSize -= 0.5;
    }

    return 8.0; // Minimum readable size
  }

  /// Calculates the size of the legend.
  Size _calculateLegendSize(Size size) {
    if (config.legend?.show != true) return Size.zero;

    final legendItems = config.data
        .map(
          (point) => {
        'label': point.x.toString(),
        'color': point.color ?? config.theme.primaryColor,
      },
    )
        .toList();

    if (legendItems.isEmpty) return Size.zero;

    const double iconSize = 14;
    const double iconLabelSpacing = 10;
    const double itemSpacing = 24;
    const double rowSpacing = 14;
    const double horizontalPadding = 16;
    const double verticalPadding = 10;

    final legendStyle = config.theme.labelStyle.copyWith(fontSize: 11);

    final isVertical = config.legend!.position == LegendPosition.left ||
        config.legend!.position == LegendPosition.right;

    double maxItemHeight = 0;
    final itemWidths = <double>[];

    for (final item in legendItems) {
      final label = item['label'] as String;
      final textSize = ChartUtils.calculateTextSize(label, legendStyle);
      final itemWidth = iconSize + iconLabelSpacing + textSize.width;
      final itemHeight = math.max(iconSize, textSize.height);
      maxItemHeight = math.max(maxItemHeight, itemHeight);
      itemWidths.add(itemWidth);
    }

    int rowsCount = 0;
    double maxContentWidth = 0;

    if (isVertical) {
      rowsCount = legendItems.length;
      for (final w in itemWidths) {
        maxContentWidth = math.max(maxContentWidth, w);
      }
    } else {
      final maxRowWidth = size.width * 0.8;
      double currentRowWidth = 0;
      rowsCount = 1;

      for (int i = 0; i < itemWidths.length; i++) {
        final w = itemWidths[i];
        final nextWidth = currentRowWidth == 0 ? w : currentRowWidth + itemSpacing + w;

        if (nextWidth > maxRowWidth && currentRowWidth > 0) {
          rowsCount++;
          currentRowWidth = w;
        } else {
          currentRowWidth = nextWidth;
        }
        maxContentWidth = math.max(maxContentWidth, currentRowWidth);
      }
    }

    final contentHeight = (rowsCount * maxItemHeight) + ((rowsCount - 1) * rowSpacing);
    
    return Size(
      maxContentWidth + (horizontalPadding * 2),
      contentHeight + (verticalPadding * 2),
    );
  }

  /// Draws a legend if configured.
  @protected
  void drawLegend(Canvas canvas, Size size, Rect chartRect) {
    if (config.legend?.show != true) return;

    final legendItems = config.data
        .map(
          (point) => {
        'label': point.x.toString(),
        'color': point.color ?? config.theme.primaryColor,
      },
    )
        .toList();

    if (legendItems.isEmpty) return;

    const double iconSize = 14;
    const double iconLabelSpacing = 10;
    const double itemSpacing = 24;
    const double rowSpacing = 14;

    const double horizontalPadding = 16;
    const double verticalPadding = 10;
    const double borderRadius = 8;

    final legendStyle = config.theme.labelStyle.copyWith(
      fontSize: 11,
      color: const Color(0xFF2F2F2F),
    );

    final isVertical = config.legend!.position == LegendPosition.left ||
        config.legend!.position == LegendPosition.right;

    final itemData = <Map<String, dynamic>>[];

    double maxItemHeight = 0;

    for (final item in legendItems) {
      final label = item['label'] as String;
      final textSize = ChartUtils.calculateTextSize(label, legendStyle);

      final itemWidth = iconSize + iconLabelSpacing + textSize.width;
      final itemHeight = math.max(iconSize, textSize.height);

      maxItemHeight = math.max(maxItemHeight, itemHeight);

      itemData.add({
        'label': label,
        'color': item['color'] as Color,
        'width': itemWidth,
        'height': itemHeight,
      });
    }

    final List<List<Map<String, dynamic>>> rows = [];

    if (isVertical) {
      for (final item in itemData) {
        rows.add([item]);
      }
    } else {
      final maxRowWidth = math.min(size.width * 0.82, chartRect.width * 0.95);

      List<Map<String, dynamic>> currentRow = [];
      double currentRowWidth = 0;

      for (final item in itemData) {
        final itemWidth = item['width'] as double;
        final nextWidth =
        currentRow.isEmpty ? itemWidth : currentRowWidth + itemSpacing + itemWidth;

        if (nextWidth > maxRowWidth && currentRow.isNotEmpty) {
          rows.add(currentRow);
          currentRow = [item];
          currentRowWidth = itemWidth;
        } else {
          currentRow.add(item);
          currentRowWidth = nextWidth;
        }
      }

      if (currentRow.isNotEmpty) {
        rows.add(currentRow);
      }
    }

    double contentWidth = 0;
    for (final row in rows) {
      double rowWidth = 0;
      for (int i = 0; i < row.length; i++) {
        rowWidth += row[i]['width'] as double;
        if (i != row.length - 1) rowWidth += itemSpacing;
      }
      contentWidth = math.max(contentWidth, rowWidth);
    }

    final contentHeight = rows.isEmpty
        ? 0
        : (rows.length * maxItemHeight) + ((rows.length - 1) * rowSpacing);

    final containerWidth = contentWidth + (horizontalPadding * 2);
    final containerHeight = contentHeight + (verticalPadding * 2);

    Offset containerStart;

    switch (config.legend!.position) {
      case LegendPosition.bottom:
        containerStart = Offset(
          _calculateLeftMargin(size),
          chartRect.bottom + 32,
        );
        break;

      case LegendPosition.top:
        containerStart = Offset(
          _calculateLeftMargin(size),
          chartRect.top - containerHeight - 32,
        );
        break;

      case LegendPosition.left:
        containerStart = Offset(
          12,
          (size.height - containerHeight) / 2,
        );
        break;

      case LegendPosition.right:
        containerStart = Offset(
          size.width - containerWidth - 12,
          (size.height - containerHeight) / 2,
        );
        break;
    }

    final containerRect = Rect.fromLTWH(
      containerStart.dx,
      containerStart.dy,
      containerWidth,
      containerHeight,
    );

    final containerRRect = RRect.fromRectAndRadius(
      containerRect,
      const Radius.circular(borderRadius),
    );

    // Shadow
    final shadowPath = Path()..addRRect(containerRRect);
    canvas.drawShadow(
      shadowPath,
      const Color(0x33000000),
      8,
      false,
    );

    // Background
    final backgroundPaint = Paint()
      ..color = const Color(0xFFF7F7F7)
      ..style = PaintingStyle.fill;

    canvas.drawRRect(containerRRect, backgroundPaint);

    // Border
    final borderPaint = Paint()
      ..color = const Color(0xFFD9D9D9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawRRect(containerRRect, borderPaint);

    double currentY = containerStart.dy + verticalPadding;

    for (final row in rows) {
      double rowWidth = 0;
      for (int i = 0; i < row.length; i++) {
        rowWidth += row[i]['width'] as double;
        if (i != row.length - 1) rowWidth += itemSpacing;
      }

      double currentX = containerStart.dx + horizontalPadding;

      for (final item in row) {
        final label = item['label'] as String;
        final color = item['color'] as Color;

        final textPainter = TextPainter(
          text: TextSpan(
            text: label,
            style: legendStyle,
          ),
          textDirection: TextDirection.ltr,
        )..layout();

        final iconTop = currentY + (maxItemHeight - iconSize) / 2;

        // Icon background
        final iconPaint = Paint()
          ..color = color
          ..style = PaintingStyle.fill;

        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(currentX, iconTop, iconSize, iconSize),
            const Radius.circular(4),
          ),
          iconPaint,
        );

        // Icon border
        final iconBorderPaint = Paint()
          ..color = color.withOpacity(0.8)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1;

        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(currentX, iconTop, iconSize, iconSize),
            const Radius.circular(4),
          ),
          iconBorderPaint,
        );

        // Label
        textPainter.paint(
          canvas,
          Offset(
            currentX + iconSize + iconLabelSpacing,
            currentY + (maxItemHeight - textPainter.height) / 2,
          ),
        );

        currentX += (item['width'] as double) + itemSpacing;
      }

      currentY += maxItemHeight + rowSpacing;
    }
  }

  @override
  bool shouldRepaint(covariant BaseChartPainter oldDelegate) {
    return oldDelegate.config != config ||
        oldDelegate.animationValue != animationValue ||
        oldDelegate.hoveredDataPointIndex != hoveredDataPointIndex;
  }

  @override
  bool hitTest(Offset position) => true;
}
