import 'package:flutter/material.dart';

import '../../models/chart_data.dart';


abstract class BaseChartSeries<T> {
  final String name;
  final List<ChartData<T>> data;
  final Color color;
  final bool enableTooltip;

  BaseChartSeries({
    required this.name,
    required this.data,
    required this.color,
    this.enableTooltip = true,
  });
}