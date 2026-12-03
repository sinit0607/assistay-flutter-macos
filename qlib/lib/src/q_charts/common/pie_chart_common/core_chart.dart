
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../models/chart_values_options.dart';
import '../../models/local.dart';
import '../../q_pie_chart/pai_chart_painter.dart';
import '../../utils/pie_chart_utils.dart';
import 'legend.dart';
import 'tooltip.dart';

class QPieChartWidget extends StatefulWidget {
  const QPieChartWidget({
    required this.dataMap,
    this.chartType = ChartType.disc,
    this.chartRadius,
    this.animationDuration,
    this.chartLegendSpacing = 48,
    this.colorList = defaultColorList,
    this.gradientList,
    this.centerText,
    this.centerTextStyle,
    this.ringStrokeWidth = 20.0,
    this.legendOptions = const LegendOptions(),
    this.chartValuesOptions = const ChartValuesOptions(),
    this.emptyColor = Colors.grey,
    this.degreeOptions = const DegreeOptions(),
    this.baseChartColor = Colors.transparent,
    this.enableTooltip = true,
    this.tooltipTextStyle,
    this.tooltipBackgroundColor,
    this.tooltipBorderRadius,
    this.tooltipShowShadow,
    super.key,
  });

  final Map<String, double> dataMap;
  final ChartType chartType;
  final double? chartRadius;
  final Duration? animationDuration;
  final double chartLegendSpacing;
  final List<Color> colorList;
  final List<Gradient>? gradientList;
  final String? centerText;
  final TextStyle? centerTextStyle;
  final double ringStrokeWidth;
  final LegendOptions legendOptions;
  final ChartValuesOptions chartValuesOptions;
  final Color emptyColor;
  final DegreeOptions degreeOptions;
  final Color baseChartColor;
  final bool enableTooltip;
  final TextStyle? tooltipTextStyle;
  final Color? tooltipBackgroundColor;
  final double? tooltipBorderRadius;
  final bool? tooltipShowShadow;

  @override
  State<QPieChartWidget> createState() => _QPieChartWidgetState();
}

class _QPieChartWidgetState extends State<QPieChartWidget> with TickerProviderStateMixin {
  final GlobalKey _chartKey =
      GlobalKey(); // KEY for accurate coordinate conversion

  late Animation<double> animation;
  AnimationController? controller;
  double _animFraction = 0.0;
  int? _highlightIndex;

  late AnimationController _highlightController;
  double _highlightAnimValue = 0.0;

  // Tooltip state
  bool _showTooltip = false;
  ChartSegmentData? _hoveredSegment;
  Offset _tooltipPosition = Offset.zero;
  List<ChartSegmentData> _chartSegments = [];

  @override
  void initState() {
    super.initState();
    _setupAnimation();
    _calculateSegments();
    _highlightController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    )..addListener(() {
        setState(() {
          _highlightAnimValue = _highlightController.value;
        });
      });
  }

  @override
  void didUpdateWidget(covariant QPieChartWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Recalculate segments when data / angles / chart type change
    if (!mapEquals(oldWidget.dataMap, widget.dataMap) ||
        oldWidget.degreeOptions != widget.degreeOptions ||
        oldWidget.chartType != widget.chartType) {
      controller?.reset();
      controller?.forward();
      _calculateSegments();
    }
  }

  void _setupAnimation() {
    controller = AnimationController(
      duration: widget.animationDuration ?? const Duration(milliseconds: 800),
      vsync: this,
    );

    final curve =
        CurvedAnimation(parent: controller!, curve: Curves.decelerate);
    animation = Tween<double>(begin: 0, end: 1).animate(curve)
      ..addListener(() {
        if (mounted) {
          setState(() {
            _animFraction = animation.value;
          });
        }
      });

    controller!.forward();
  }

  void _calculateSegments() {
    _chartSegments.clear();

    final titles = widget.dataMap.keys.toList();
    final values = widget.dataMap.values.map((v) => v.isNaN ? 0.0 : v).toList();
    final total = values.fold(0.0, (a, b) => a + b);

    if (total <= 0) return;

    double currentAngle = widget.degreeOptions.initialAngle;

    for (int i = 0; i < titles.length; i++) {
      if (values[i] <= 0) continue;

      final percentage = (values[i] / total) * 100;
      final sweepAngle =
          (values[i] / total) * widget.degreeOptions.totalDegrees;

      // Get color for this segment
      Color segmentColor;
      if (widget.gradientList != null && i < widget.gradientList!.length) {
        segmentColor = widget.gradientList![i].colors.first;
      } else {
        segmentColor = getChartColorAtIndex(widget.colorList, i);
      }

      _chartSegments.add(ChartSegmentData(
        title: titles[i],
        value: values[i],
        percentage: percentage,
        color: segmentColor,
        startAngle: currentAngle,
        sweepAngle: sweepAngle,
        index: i, // keep original index
        // Add uniform highlight gap (in degrees) for consistent spacing
        highlightGap: 2.0, // Fixed gap of 2 degrees for all segments
      ));

      currentAngle += sweepAngle;
    }
  }

  // Use the chart-local offset and the chart's size for hit testing
  ChartSegmentData? _getSegmentAtPosition(Offset localPosition, Size size) {
    if (_chartSegments.isEmpty) return null;

    final center = Offset(size.width / 2, size.height / 2);

    // Calculate padding to match the painter's calculations
    double padding = 20.0;
    double extraPadding = 0.0;

    if (widget.chartType == ChartType.ring) {
      extraPadding = widget.ringStrokeWidth * 0.5;
    }

    if (widget.chartValuesOptions.showChartValuesOutside) {
      extraPadding += 30.0;
    }

    final totalPadding = padding + extraPadding;
    final radius = (math.min(size.width, size.height) - (totalPadding * 2)) / 2;
    final innerRadius = widget.chartType == ChartType.ring
        ? radius - widget.ringStrokeWidth
        : 0.0;

    final dx = localPosition.dx - center.dx;
    final dy = localPosition.dy - center.dy;
    final distance = math.sqrt(dx * dx + dy * dy);

    // Outside chart or inside hole
    if (distance > radius || distance < innerRadius) return null;

    // Convert to degrees 0..360, where 0 is +x axis
    double angle = math.atan2(dy, dx) * 180 / math.pi;
    angle = (angle + 360) % 360;

    // Adjust relative to initial angle
    double adjustedAngle =
        (angle - widget.degreeOptions.initialAngle + 360) % 360;

    for (final segment in _chartSegments) {
      double segStart =
          (segment.startAngle - widget.degreeOptions.initialAngle + 360) % 360;
      double segEnd = (segStart + segment.sweepAngle) % 360;

      bool inSegment = segEnd > segStart
          ? (adjustedAngle >= segStart && adjustedAngle <= segEnd)
          : (adjustedAngle >= segStart || adjustedAngle <= segEnd);

      if (inSegment) {
        return segment;
      }
    }

    return null;
  }

  // Compute tooltip position relative to the chart box (bounds)
  Offset _calculateTooltipPositionLocal(Offset pointerPos, Size bounds) {
    const tooltipWidth = 200.0;
    const tooltipHeight = 80.0;

    double tooltipX = pointerPos.dx + 12;
    double tooltipY = pointerPos.dy - tooltipHeight - 8;

    if (tooltipX + tooltipWidth > bounds.width) {
      tooltipX = pointerPos.dx - tooltipWidth - 12;
    }
    if (tooltipY < 0) {
      tooltipY = pointerPos.dy + 12;
    }
    if (tooltipY + tooltipHeight > bounds.height) {
      tooltipY = bounds.height - tooltipHeight - 8;
    }

    tooltipX = math.max(4, math.min(tooltipX, bounds.width - tooltipWidth - 4));
    tooltipY =
        math.max(4, math.min(tooltipY, bounds.height - tooltipHeight - 4));

    return Offset(tooltipX, tooltipY);
  }

  // Single method to handle hover / tap / long press by converting global -> local
  void _updateHoverFromGlobal(Offset globalPosition) {
    if (!widget.enableTooltip) return;
    final ctx = _chartKey.currentContext;
    if (ctx == null) return;
    final box = ctx.findRenderObject() as RenderBox;
    final local = box.globalToLocal(globalPosition);
    final segment = _getSegmentAtPosition(local, box.size);

    if (segment != null) {
      final pos = _calculateTooltipPositionLocal(local, box.size);
      setState(() {
        _showTooltip = true;
        _hoveredSegment = segment;
        _tooltipPosition = pos;
        if (_highlightIndex != segment.index) {
          _highlightIndex = segment.index;
          _highlightController.forward(from: 0);
        }
      });
    } else {
      _clearHighlightAndTooltip();
    }
  }

  void _clearHighlightAndTooltip() {
    if (_highlightIndex != null || _showTooltip) {
      setState(() {
        _highlightIndex = null;
        _highlightController.reverse();
        _showTooltip = false;
        _hoveredSegment = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final titles = widget.dataMap.keys.toList();
    final values = widget.dataMap.values.map((v) => v.isNaN ? 0.0 : v).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        return _buildPieChart(titles, values, constraints);
      },
    );
  }

  Widget _buildPieChart(
      List<String> titles, List<double> values, BoxConstraints constraints) {
    final isHorizontal =
        widget.legendOptions.legendPosition == LegendPosition.left ||
            widget.legendOptions.legendPosition == LegendPosition.right;

    double chartSize;
    double legendSize;
    Widget legendWidget;

    if (!widget.legendOptions.showLegends) {
      // Chart takes all available space if legend is hidden
      chartSize = math.min(constraints.maxWidth, constraints.maxHeight);
      return Center(
        child: _buildChartWidget(Size(chartSize, chartSize), values),
      );
    }

    if (isHorizontal) {
      // Legend width is 20% of available width (scales with container)
      legendSize = constraints.maxWidth * 0.2;
      final availableChartWidth =
          constraints.maxWidth - legendSize - widget.chartLegendSpacing;

      // Chart size based on smaller dimension (80% for padding)
      chartSize = math.min(availableChartWidth, constraints.maxHeight) * 0.8;

      legendWidget = SizedBox(
        width: legendSize,
        child: _buildLegendWidget(),
      );
    } else {
      // Legend height is 15% of available height (scales with container)
      legendSize = constraints.maxHeight * 0.15;
      final availableChartHeight =
          constraints.maxHeight - legendSize - widget.chartLegendSpacing;

      // Chart size based on smaller dimension (80% for padding)
      chartSize = math.min(constraints.maxWidth, availableChartHeight) * 0.8;

      legendWidget = SizedBox(
        height: legendSize,
        child: _buildLegendWidget(),
      );
    }

    final chartWidget = _buildChartWidget(Size(chartSize, chartSize), values);

    switch (widget.legendOptions.legendPosition) {
      case LegendPosition.right:
        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            chartWidget,
            legendWidget,
          ],
        );
      case LegendPosition.left:
        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            legendWidget,
            chartWidget,
          ],
        );
      case LegendPosition.bottom:
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            chartWidget,
            legendWidget,
          ],
        );
      case LegendPosition.top:
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            legendWidget,
            chartWidget,
          ],
        );
    }
  }

  Widget _buildChartWidget(Size chartSize, List<double> values) {
    List<Gradient>? gradients = widget.gradientList;

    // Calculate actual paint size considering stroke width and padding
    double padding = 20.0; // Base padding
    double extraPadding = 0.0;

    // Add extra padding for ring charts to account for stroke width
    if (widget.chartType == ChartType.ring) {
      extraPadding = widget.ringStrokeWidth * 0.5;
    }

    // Add extra padding for outside chart values
    if (widget.chartValuesOptions.showChartValuesOutside) {
      extraPadding += 30.0; // Space for outside text
    }

    final totalPadding = padding + extraPadding;
    final paintSize = Size(math.max(50.0, chartSize.width - (totalPadding * 2)),
        math.max(50.0, chartSize.height - (totalPadding * 2)));

    return SizedBox(
      key: _chartKey,
      width: chartSize.width,
      height: chartSize.height,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onHover: _isDesktopOrWeb()
            ? (event) => _updateHoverFromGlobal(event.position)
            : null,
        onExit: (_) => _clearHighlightAndTooltip(),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (details) =>
              _updateHoverFromGlobal(details.globalPosition),
          onLongPressStart: !_isDesktopOrWeb()
              ? (details) => _updateHoverFromGlobal(details.globalPosition)
              : null,
          onLongPressEnd: (_) => _clearHighlightAndTooltip(),
          child: Stack(
            children: [
              Center(
                // Center the chart within the container
                child: CustomPaint(
                  size: paintSize, // Use calculated paint size
                  painter: PieChartPainter(
                    _animFraction,
                    widget.chartValuesOptions.showChartValues,
                    widget.chartValuesOptions.showChartValuesOutside,
                    widget.colorList,
                    chartValueStyle: widget.chartValuesOptions.chartValueStyle,
                    gradientList: gradients,
                    chartValueBackgroundColor:
                        widget.chartValuesOptions.chartValueBackgroundColor,
                    values: values,
                    showValuesInPercentage:
                        widget.chartValuesOptions.showChartValuesInPercentage,
                    decimalPlaces: widget.chartValuesOptions.decimalPlaces,
                    showChartValueLabel:
                        widget.chartValuesOptions.showChartValueBackground,
                    chartType: widget.chartType,
                    centerText: widget.centerText,
                    centerTextStyle: widget.centerTextStyle,
                    strokeWidth: widget.ringStrokeWidth,
                    emptyColor: widget.emptyColor,
                    degreeOptions: widget.degreeOptions,
                    baseChartColor: widget.baseChartColor,
                    highlightIndex: _highlightIndex,
                    highlightAnimation: _highlightAnimValue,
                  ),
                ),
              ),
              if (_showTooltip && _hoveredSegment != null)
                Positioned(
                  left: _tooltipPosition.dx,
                  top: _tooltipPosition.dy,
                  child: QPieTooltip(
                    title: _hoveredSegment!.title,
                    value: _hoveredSegment!.value,
                    percentage: _hoveredSegment!.percentage,
                    color: _hoveredSegment!.color,
                    position: _tooltipPosition,
                    showTooltip: _showTooltip,
                    tooltipTextStyle: widget.tooltipTextStyle,
                    tooltipBackgroundColor: widget.tooltipBackgroundColor,
                    tooltipBorderRadius: widget.tooltipBorderRadius,
                    showShadow: widget.tooltipShowShadow,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLegendWidget() {
    return SingleChildScrollView(
      child: Legend(
        dataMap: widget.dataMap,
        colorList: widget.colorList,
        legendOptions: widget.legendOptions,
        gradientList: widget.gradientList,
      ),
    );
  }

  bool _isDesktopOrWeb() {
    return kIsWeb ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.linux;
  }

  @override
  void dispose() {
    controller?.dispose();
    _highlightController.dispose();
    super.dispose();
  }
}
