import 'package:flutter/material.dart';
import 'package:qlib/src/q_charts/line_chart/widgets/line_chart_widget.dart';
import 'package:qlib/src/q_charts/models/axis_config.dart';
import 'package:qlib/src/q_charts/constants/chart_constants.dart';
import '../../../qlib.dart';

class QLineChart extends QStatelessWidget {
  final List<ChartSeries> series;
  final String? title;
  final Color? backgroundColor;
  final ChartLineAreaConfig? chartConfig;

  const QLineChart({
    super.key,
    super.pseudoState,
    super.actions,
    required this.series,
    this.title,
    this.backgroundColor,
    this.chartConfig,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return LayoutBuilder(builder: (context, constraints) {
      final width = getChartWidth(
        activeState.dimension,
        context: context,
        parentSize: constraints.maxWidth,
      );
      final height = getSizeValue(
        activeState.dimension?.height,
        context: context,
        parentSize: constraints.maxHeight,
      ) ?? ChartConstants.defaultChartHeight;

      // --- Style Parsing ---
      final lineStyle = activeState.qLineChartStyle; // or specialStyle?.graphLine if we used that initially, but user requested QLineChartStyle

      // Boolean Flags
      bool showLegend = true;
      bool showTooltip = true;
      bool xAxisGridLines = true;
      bool yAxisGridLines = true;
      bool xAxisLabels = true;
      bool yAxisLabels = true;

      if (lineStyle != null) {
        showLegend = getBool(lineStyle.showLegend) ?? true;
        showTooltip = getBool(lineStyle.showTooltip) ?? true;
        xAxisGridLines = getBool(lineStyle.xAxisGridLines) ?? true;
        yAxisGridLines = getBool(lineStyle.yAxisGridLines) ?? true;
        xAxisLabels = getBool(lineStyle.xAxisLabel) ?? true;
        yAxisLabels = getBool(lineStyle.yAxisLabel) ?? true;
      }
      
      List<ChartSeries> finalSeries = series;
      if (lineStyle != null) {
          bool? globalShowMarker = getBool(lineStyle.showMarker);
          double? globalMarkerSize = getDouble(lineStyle.markerSize);
          
          if (globalShowMarker != null || globalMarkerSize != null) {
              finalSeries = series.map((s) {
                  return ChartSeries(
                      name: s.name,
                      data: s.data,
                      color: s.color,
                      strokeWidth: s.strokeWidth,
                      showDataLabels: s.showDataLabels,
                      enableTooltip: s.enableTooltip,
                      type: s.type,
                      dashArray: s.dashArray,
                      showMarkers: globalShowMarker ?? s.showMarkers,
                      markerSize: globalMarkerSize ?? s.markerSize,
                      markerColor: s.markerColor,
                      animationController: s.animationController,
                  );
              }).toList();
          }
      }

      // X and Y Axis Configuration
      // X and Y Axis Configuration
      AxisConfig xAxis = AxisConfig(
          showGridLines: xAxisGridLines,
          showLabels: xAxisLabels,
          gridLineColor: getColor(lineStyle?.xAxisGridLineColor, context),
          gridLineWidth: getDouble(lineStyle?.xAxisGridLineWidth),
          minimum: getDouble(lineStyle?.xMin),
          maximum: getDouble(lineStyle?.xMax),
      );
      
      AxisConfig yAxis = AxisConfig(
          showGridLines: yAxisGridLines,
          showLabels: yAxisLabels,
          gridLineColor: getColor(lineStyle?.yAxisGridLineColor, context),
          gridLineWidth: getDouble(lineStyle?.yAxisGridLineWidth),
          minimum: getDouble(lineStyle?.yMin),
          maximum: getDouble(lineStyle?.yMax),
      );


      return Container(
        width: width,
        height: height,
        constraints: getConstraints(
          minHeight: activeState.dimension?.minHeight,
          maxHeight: activeState.dimension?.maxHeight,
          minWidth: activeState.dimension?.minWidth,
          maxWidth: activeState.dimension?.maxWidth,
          context: context,
          constraints: constraints,
        ),
        padding: getPadding(
          paddingLeft: activeState.spacing?.paddingLeft,
          paddingRight: activeState.spacing?.paddingRight,
          paddingTop: activeState.spacing?.paddingTop,
          paddingBottom: activeState.spacing?.paddingBottom,
          context: context,
        ),
        margin: getMargin(
          marginLeft: activeState.spacing?.marginLeft,
          marginRight: activeState.spacing?.marginRight,
          marginTop: activeState.spacing?.marginTop,
          marginBottom: activeState.spacing?.marginBottom,
          context: context,
        ),
        decoration: getDecoration(
          dimension: activeState.dimension,
          background: activeState.background,
          decoration: activeState.decoration,
          context: context,
        ),
        child: QLineChartWidget(
          series: finalSeries,
          xAxis: xAxis,
          yAxis: yAxis,
          showLegend: showLegend,
          enableTooltip: showTooltip,
          title: title,
          backgroundColor: backgroundColor,
          chartConfig: chartConfig,
        ),
      );
    });
  }
}
