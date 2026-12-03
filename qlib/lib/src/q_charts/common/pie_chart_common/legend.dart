import 'package:flutter/material.dart';

import '../../models/chart_values_options.dart';
import '../../utils/pie_chart_utils.dart';

class Legend extends StatelessWidget {
  const Legend({
    required this.dataMap,
    required this.colorList,
    required this.legendOptions,
    this.gradientList,
    super.key,
  });

  final Map<String, double> dataMap;
  final List<Color> colorList;
  final LegendOptions legendOptions;
  final List<Gradient>? gradientList;

  @override
  Widget build(BuildContext context) {
    if (!legendOptions.showLegends) return const SizedBox();

    final titles = dataMap.keys.toList();
    final values = dataMap.values.toList();

    // Determine axis direction
    final isRow = legendOptions.showLegendsInRow ||
        legendOptions.legendPosition == LegendPosition.top ||
        legendOptions.legendPosition == LegendPosition.bottom;

    return Wrap(
      spacing: 12.0,
      runSpacing: 4.0,
      direction: isRow ? Axis.horizontal : Axis.vertical,
      children: List.generate(titles.length, (i) {
        final color = (gradientList != null && i < gradientList!.length)
            ? gradientList![i].colors.first
            : colorList[i % colorList.length];

        return _LegendItem(
          title: titles[i],
          value: values[i],
          color: color,
          style: legendOptions.legendTextStyle,
          legendShape: legendOptions.legendShape,
        );
      }),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.title,
    required this.value,
    required this.color,
    required this.style,
    required this.legendShape,
  });

  final String title;
  final double value;
  final Color color;
  final TextStyle style;
  final BoxShape legendShape;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 2.0),
          height: 18.0,
          width: 18.0,
          decoration: BoxDecoration(shape: legendShape, color: color),
        ),
        const SizedBox(width: 6.0),
        Flexible(
          fit: FlexFit.loose,
          child: Text(
            "$title: $value",
            style: style,
            softWrap: true,
          ),
        ),
      ],
    );
  }
}
