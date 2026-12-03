import 'package:flutter/material.dart';
import 'chart_theme.dart';
import '../models/chart_data.dart';

class ChartTooltip extends StatelessWidget {
  final ChartData data;
  final String seriesName;
  final Offset position;
  final ChartTheme theme;
  final String Function(dynamic, num)? formatter;
  final Size? chartSize;

  const ChartTooltip({
    Key? key,
    required this.data,
    required this.seriesName,
    required this.position,
    required this.theme,
    this.formatter,
    this.chartSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final text = formatter?.call(data.x, data.y) ?? '${data.x}: ${data.y}';

    // Quadrant-based positioning
    double? left;
    double? right;
    double? top;
    double? bottom;
    
    const double margin = 10.0;

    if (chartSize != null) {
      if (position.dx > chartSize!.width / 2) {
         right = chartSize!.width - position.dx + margin;
      } else {
         left = position.dx + margin;
      }
      
      if (position.dy > chartSize!.height / 2) {
        bottom = chartSize!.height - position.dy + margin;
      } else {
        top = position.dy + margin;
      }
    } else {
       left = position.dx + margin;
       top = position.dy + margin;
    }

    return Positioned(
      left: left,
      right: right,
      top: top,
      bottom: bottom,
      child: IgnorePointer(
        child: Container(
          constraints: BoxConstraints(maxWidth: 200),
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
          decoration: BoxDecoration(
            color: theme.tooltipColor,
            borderRadius: BorderRadius.circular(6.0),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 6.0,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                seriesName,
                style: theme.tooltipTextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 2.0),
              Text(
                text,
                style: theme.tooltipTextStyle.copyWith(
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}