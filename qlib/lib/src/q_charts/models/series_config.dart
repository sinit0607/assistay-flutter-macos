import 'package:flutter/material.dart';
import 'chart_data.dart';

enum ChartSeriesType { line, area }

class ChartSeries<T> {
  final String name;
  final List<ChartData<T>> data;
  final Color color;
  final double strokeWidth;
  final bool showDataLabels;
  final bool enableTooltip;
  final ChartSeriesType type;
  final List<double>? dashArray;
  final bool showMarkers;
  final double markerSize;
  final Color? markerColor;
  final AnimationController? animationController;

  ChartSeries({
    required this.name,
    required this.data,
    required this.color,
    this.strokeWidth = 2.0,
    this.showDataLabels = false,
    this.enableTooltip = true,
    this.type = ChartSeriesType.line,
    this.dashArray,
    this.showMarkers = true,
    this.markerSize = 4.0,
    this.markerColor,
    this.animationController,
  });

  factory ChartSeries.fromJson(Map<String, dynamic> json) {
    return ChartSeries(
      name: json['name'],
     data: (json['data'] as List)
          .map((d) => ChartData<T>.fromJson(d, ))
          .toList(),
      color: Color(json['color'] ?? 0xFF2196F3),
      strokeWidth: json['strokeWidth']?.toDouble() ?? 2.0,
      showDataLabels: json['showDataLabels'] ?? false,
      enableTooltip: json['enableTooltip'] ?? true,
      showMarkers: json['showMarkers'] ?? true,
      markerSize: json['markerSize']?.toDouble() ?? 4.0,
    );
  }
}
