import 'package:flutter/material.dart';
import '../../common/base/chart_series.dart';
import '../../models/chart_data.dart';


class LineSeries<T> extends BaseChartSeries<T> {
  final double strokeWidth;
  final List<double>? dashArray;
  final bool showMarkers;
  final double markerSize;
  final Color? markerColor;
  final bool smooth;

  LineSeries({
    required String name,
    required List<ChartData<T>> data,
    required Color color,
    this.strokeWidth = 2.0,
    this.dashArray,
    this.showMarkers = true,
    this.markerSize = 4.0,
    this.markerColor,
    this.smooth = true,
    bool enableTooltip = true,
  }) : super(
    name: name,
    data: data,
    color: color,
    enableTooltip: enableTooltip,
  );}