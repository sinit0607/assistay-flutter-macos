// ===== lib/src/q_chart/base/chart_painter.dart =====
import 'package:flutter/material.dart';
import '../../models/axis_config.dart';
import '../../models/series_config.dart';
import '../chart_theme.dart';
import '../chart_point.dart';

abstract class ChartPainter extends CustomPainter {
  final List<ChartSeries> series;
  final AxisConfig xAxis;
  final AxisConfig yAxis;
  final ChartTheme theme;
  final double animationValue;
  final EdgeInsets padding;
  final Function(List<ChartPoint>)? onPointsCalculated;

  ChartPainter({
    required this.series,
    required this.xAxis,
    required this.yAxis,
    required this.theme,
    required this.animationValue,
    required this.padding,
    this.onPointsCalculated,
  });

  void drawBackground(Canvas canvas, Size size) {
    final paint = Paint()..color = theme.backgroundColor;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  void drawAxes(Canvas canvas, Size size);
  void drawSeries(Canvas canvas, Size size);

  @override
  void paint(Canvas canvas, Size size) {
    drawBackground(canvas, size);
    drawAxes(canvas, size);
    drawSeries(canvas, size);
  }

  @override
  bool shouldRepaint(covariant ChartPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
           oldDelegate.series != series;
  }
}