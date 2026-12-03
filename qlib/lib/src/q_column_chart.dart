import 'package:flutter/material.dart' hide Decoration;
import 'package:qlib/qlib.dart';
import 'package:qlib/src/q_charts/widgets/column/q_column_chart_widget.dart';
import 'package:qlib/src/q_charts/models/chart_config.dart';
import 'package:qlib/src/q_charts/models/chart_theme.dart';
import 'package:qlib/src/q_charts/models/chart_animation.dart';
import 'package:qlib/src/reusable/q_animations.dart';


import 'package:qlib/src/q_charts/constants/chart_constants.dart';


class QColumnChart extends QStatelessWidget {
  final List<QChartData> data;

  const QColumnChart({
    super.key,
    super.pseudoState,
    super.actions,
    required this.data,
  });

  // Extract configuration from qColumnChartStyle
  ChartConfig _createChartConfig(BuildContext context, QPseudoStateStyle activeState) {
    final style = activeState.qColumnChartStyle;
    
    // Convert List<QChartData> to List<ChartDataPoint>
    final chartData = data.map((item) => item.toChartDataPoint(context)).toList();

    return ChartConfig(
      type: 'column',
      data: chartData,
      theme: ChartTheme.defaultLight().copyWith(
        primaryColor: getColor(style?.columnColor, context) ?? const Color(0xFF2196F3),
        tooltipStyle: const TextStyle(
           color: Colors.white,
           fontSize: 12,
        ),
      ),
      xAxis: ChartAxis(
        showLabels: true, 
        showGrid: getBool(style?.showGrid) ?? true,
        title: style?.xTitle,
        min: getDouble(style?.xMin),
        max: getDouble(style?.xMax),
      ),
      yAxis: ChartAxis(
        showLabels: true,
        showGrid: getBool(style?.showGrid) ?? true,
        title: style?.yTitle,
        min: getDouble(style?.yMin),
        max: getDouble(style?.yMax),
      ),
      legend: ChartLegend(
        show: getBool(style?.showLegend) ?? true,
        position: LegendPosition.fromString(style?.legendPosition ?? 'bottom'),
      ),
      tooltip: ChartTooltip(
        show: getBool(style?.showTooltip) ?? true,
        borderRadius: getDouble(style?.tooltipBorderRadius) ?? 4.0,
      ),
      animation: const ChartAnimationConfig(
        enabled: true,
      ),

    );
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return InkWell(
            onTap: () {}, // Optional: Handle tap if needed
            child: Container(
              width: getChartWidth(activeState.dimension, context: context, parentSize: constraints.maxWidth),
              height: getSizeValue(activeState.dimension?.height, context: context, parentSize: constraints.maxHeight) ?? ChartConstants.defaultChartHeight,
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
              child: QChartColumn(
                config: _createChartConfig(context, activeState),
              ),
            ),
          );
        },
      ),
    );
  }
}
