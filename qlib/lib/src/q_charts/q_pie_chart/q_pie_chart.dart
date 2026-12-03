import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';

import '../common/pie_chart_common/core_chart.dart';
import '../models/chart_values_options.dart';
import '../utils/pie_chart_utils.dart';

import 'package:qlib/src/q_charts/constants/chart_constants.dart';


class QPieChart extends QStatelessWidget {
  final Map<String, double> data;
  final String? centerText;
  final List<Color>? colorList;

  const QPieChart({
    super.key,
    super.pseudoState,
    super.actions,
    required this.data,
    this.centerText,
    this.colorList,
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

      final pieStyle = activeState.qPieChartStyle;
      final graphLineStyle = activeState.qPieChartStyle;

      ChartType chartType = ChartType.disc;
      if (pieStyle?.pieChartType?.toLowerCase() == 'ring') {
        chartType = ChartType.ring;
      }
      LegendPosition legendPosition = LegendPosition.right;
      switch (pieStyle?.legendPosition?.toLowerCase()) {
        case 'left':
          legendPosition = LegendPosition.left;
          break;
        case 'right':
          legendPosition = LegendPosition.right;
          break;
        case 'top':
          legendPosition = LegendPosition.top;
          break;
        case 'bottom':
          legendPosition = LegendPosition.bottom;
          break;
      }

      double ringStrokeWidth = 20.0;
      if (pieStyle?.pieborderType != null) {
        ringStrokeWidth = getDouble(pieStyle?.pieborderType) ?? 20.0;
      }

      // Show Legend
      bool showLegends = true;
      if (graphLineStyle?.showLegend != null) {
        showLegends = getBool(graphLineStyle!.showLegend) ?? true;
      }

      bool enableTooltip = true;
      bool showTooltipShadow = true;
      double tooltipBorderRadius = 4.0;
      
      if (graphLineStyle?.showTooltip != null) {
          enableTooltip = getBool(graphLineStyle!.showTooltip) ?? true;
      }
      
      if (pieStyle?.showTooltipShadow != null) {
          showTooltipShadow = getBool(pieStyle!.showTooltipShadow) ?? true;
      }

      if (pieStyle?.pieTooltipborderRadius != null) {
          tooltipBorderRadius = getDouble(pieStyle?.pieTooltipborderRadius) ?? 4.0;
      }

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
        child: QPieChartWidget(
          dataMap: data,
          chartType: chartType,
          centerText: centerText,
          colorList: colorList ?? defaultColorList,
          legendOptions: LegendOptions(
            showLegends: showLegends,
            legendPosition: legendPosition,
            // Additional legend styles could be mapped here
          ),
          chartValuesOptions: const ChartValuesOptions(
            showChartValues: true,
            showChartValuesInPercentage: true,
          ),
          ringStrokeWidth: ringStrokeWidth,
          enableTooltip: enableTooltip,
          tooltipShowShadow: showTooltipShadow,
          tooltipBorderRadius: tooltipBorderRadius,
        ),
      );
    });
  }
}
