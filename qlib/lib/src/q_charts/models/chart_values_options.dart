// ===== MODEL CLASSES =====
import 'package:flutter/material.dart';

import '../utils/pie_chart_utils.dart';

class DegreeOptions {
  final double totalDegrees;
  final double initialAngle;
  const DegreeOptions({this.totalDegrees = 360, this.initialAngle = 0});
}

class ChartValuesOptions {
  final bool showChartValueBackground;
  final int decimalPlaces;
  final bool showChartValuesInPercentage;
  final bool showChartValues;
  final bool showChartValuesOutside;
  final Color? chartValueBackgroundColor;
  final TextStyle chartValueStyle;

  const ChartValuesOptions({
    this.showChartValueBackground = true,
    this.decimalPlaces = 1,
    this.chartValueBackgroundColor,
    this.showChartValuesInPercentage = false,
    this.chartValueStyle =
        const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
    this.showChartValues = true,
    this.showChartValuesOutside = false,
  });
}

class LegendOptions {
  final bool showLegends;
  final bool showLegendsInRow;
  final TextStyle legendTextStyle;
  final BoxShape legendShape;
  final LegendPosition legendPosition;

  const LegendOptions({
    this.showLegends = true,
    this.showLegendsInRow = false,
    this.legendTextStyle = const TextStyle(fontSize: 12),
    this.legendShape = BoxShape.circle,
    this.legendPosition = LegendPosition.right,
  });

  LegendOptions copyWith({
    bool? showLegends,
    bool? showLegendsInRow,
    TextStyle? legendTextStyle,
    BoxShape? legendShape,
    LegendPosition? legendPosition,
  }) {
    return LegendOptions(
      showLegends: showLegends ?? this.showLegends,
      showLegendsInRow: showLegendsInRow ?? this.showLegendsInRow,
      legendTextStyle: legendTextStyle ?? this.legendTextStyle,
      legendShape: legendShape ?? this.legendShape,
      legendPosition: legendPosition ?? this.legendPosition,
    );
  }
}
