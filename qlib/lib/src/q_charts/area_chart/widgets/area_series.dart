import 'package:flutter/material.dart';
import '../../common/base/chart_series.dart';
import '../../models/chart_data.dart';



class AreaSeries<T> extends BaseChartSeries<T> {
  final double strokeWidth;
  final Color? fillColor;
  final double fillOpacity;
  final bool showLine;
  final bool showMarkers;
  final double markerSize;
  final Color? markerColor;
  final Gradient? gradient;

  AreaSeries({
    required String name,
    required List<ChartData<T>> data,
    required Color color,
    this.strokeWidth = 2.0,
    this.fillColor,
    this.fillOpacity = 0.3,
    this.showLine = true,
    this.showMarkers = false,
    this.markerSize = 4.0,
    this.markerColor,
    this.gradient,
    bool enableTooltip = true,
  }) : super(
    name: name,
    data: data,
    color: color,
    enableTooltip: enableTooltip,
  );
}