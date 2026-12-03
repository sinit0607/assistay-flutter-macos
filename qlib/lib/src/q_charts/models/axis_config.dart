import 'package:flutter/material.dart';

class AxisConfig {
  final String? title;
  final TextStyle? titleStyle;
  final bool showLabels;
  final TextStyle? labelStyle;
  final double? interval;
  final double? minimum;
  final double? maximum;
  final bool showGridLines;
  final Color? gridLineColor;
  final double? gridLineWidth;
  final String Function(dynamic)? labelFormatter;

  const AxisConfig({
    this.title,
    this.titleStyle,
    this.showLabels = true,
    this.labelStyle,
    this.interval,
    this.minimum,
    this.maximum,
    this.showGridLines = true,
    this.gridLineColor,
    this.gridLineWidth,
    this.labelFormatter,
  });

  factory AxisConfig.fromJson(Map<String, dynamic> json) {
    return AxisConfig(
      title: json['title'],
      showLabels: json['showLabels'] ?? true,
      interval: json['interval']?.toDouble(),
      minimum: json['minimum']?.toDouble(),
      maximum: json['maximum']?.toDouble(),
      showGridLines: json['showGridLines'] ?? true,
    );
  }
}
