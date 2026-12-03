import 'package:flutter/material.dart';
import 'package:qlib/src/q_charts/area_chart/widgets/area_chart_widget.dart';
import 'package:qlib/src/q_charts/models/axis_config.dart';
import 'package:qlib/src/q_charts/constants/chart_constants.dart';
import '../../../qlib.dart';


class QAreaChart extends QStatelessWidget {
  final List<ChartSeries> series;
  final String? title;
  final Color? backgroundColor;
  final ChartLineAreaConfig? chartConfig;

  const QAreaChart({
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
      final areaStyle = activeState.qAreaChartStyle;

      // Boolean Flags
      bool showLegend = true;
      bool showTooltip = true;
      bool xAxisGridLines = true;
      bool yAxisGridLines = true;
      bool xAxisLabels = true;
      bool yAxisLabels = true;

      if (areaStyle != null) {
        showLegend = getBool(areaStyle.showLegend) ?? true;
        showTooltip = getBool(areaStyle.showTooltip) ?? true;
        xAxisGridLines = getBool(areaStyle.xAxisGridLines) ?? true;
        yAxisGridLines = getBool(areaStyle.yAxisGridLines) ?? true;
        xAxisLabels = getBool(areaStyle.xAxisLabel) ?? true;
        yAxisLabels = getBool(areaStyle.yAxisLabel) ?? true;
      }
      
      List<ChartSeries> finalSeries = series;
      if (areaStyle != null) {
          bool? globalShowMarker = getBool(areaStyle.showMarker);
          double? globalMarkerSize = getDouble(areaStyle.markerSize);
          
          if (globalShowMarker != null || globalMarkerSize != null) {
              finalSeries = series.map((s) {
                  return ChartSeries(
                      name: s.name,
                      data: s.data,
                      color: s.color,
                      strokeWidth: s.strokeWidth,
                      showDataLabels: s.showDataLabels,
                      enableTooltip: s.enableTooltip,
                      type: ChartSeriesType.area, // Ensure type is area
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
      AxisConfig xAxis = AxisConfig(
          showGridLines: xAxisGridLines,
          showLabels: xAxisLabels,
          gridLineColor: getColor(areaStyle?.xAxisGridLineColor, context),
          gridLineWidth: getDouble(areaStyle?.xAxisGridLineWidth),
          minimum: getDouble(areaStyle?.xMin),
          maximum: getDouble(areaStyle?.xMax),
      );
      
      AxisConfig yAxis = AxisConfig(
          showGridLines: yAxisGridLines,
          showLabels: yAxisLabels,
          gridLineColor: getColor(areaStyle?.yAxisGridLineColor, context),
          gridLineWidth: getDouble(areaStyle?.yAxisGridLineWidth),
          minimum: getDouble(areaStyle?.yMin),
          maximum: getDouble(areaStyle?.yMax),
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
        child: QAreaChartWidget(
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
