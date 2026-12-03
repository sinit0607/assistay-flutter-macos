import 'package:flutter/material.dart';
import '../../models/series_config.dart';
import '../../models/axis_config.dart';
import '../../models/chart_config.dart' hide LegendPosition;

import '../chart_theme.dart';
import '../legend.dart';

abstract class ChartBase extends StatefulWidget {
  final List<ChartSeries> series;
  final AxisConfig? xAxis;
  final AxisConfig? yAxis;
  final ChartTheme? theme;
  final bool showLegend;
  final LegendPosition legendPosition;
  final String? title;
  final TextStyle? titleStyle;
  final EdgeInsets? margin;
  final bool enableTooltip;
  final Duration animationDuration;
  final Curve animationCurve;
  final String Function(dynamic, num)? tooltipFormatter;
  final ChartLineAreaConfig? chartConfig;

  const ChartBase({
    Key? key,
    required this.series,
    this.xAxis,
    this.yAxis,
    this.theme,
    this.showLegend = true,
    this.legendPosition = LegendPosition.bottom,
    this.title,
    this.titleStyle,
    this.margin,
    this.enableTooltip = true,
    this.animationDuration = const Duration(milliseconds: 2000),
    this.animationCurve = Curves.easeInOutCubic,
    this.tooltipFormatter,
    this.chartConfig,
  }) : super(key: key);
}

