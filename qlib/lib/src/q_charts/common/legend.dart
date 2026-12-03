import 'package:flutter/material.dart';
import '../models/series_config.dart';


enum LegendPosition { top, bottom, left, right }

class ChartLegend extends StatelessWidget {
  final List<ChartSeries> series;
  final LegendPosition position;
  final TextStyle? textStyle;
  final double itemSpacing;
  final double iconSize;

  const ChartLegend({
    Key? key,
    required this.series,
    this.position = LegendPosition.bottom,
    this.textStyle,
    this.itemSpacing = 16.0,
    this.iconSize = 12.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isHorizontal = position == LegendPosition.top || position == LegendPosition.bottom;

    return Wrap(
      direction: isHorizontal ? Axis.horizontal : Axis.vertical,
      spacing: itemSpacing,
      runSpacing: 8.0,
      children: series.map((s) => _buildLegendItem(s)).toList(),
    );
  }

  Widget _buildLegendItem(ChartSeries series) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: iconSize,
          height: iconSize,
          decoration: BoxDecoration(
            color: series.color,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(2.0),
          ),
        ),
        SizedBox(width: 4.0),
        Text(
          series.name,
          style: textStyle ?? TextStyle(fontSize: 12.0),
        ),
      ],
    );
  }
}