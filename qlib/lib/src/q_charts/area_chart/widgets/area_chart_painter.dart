import 'package:flutter/material.dart';
import '../../common/axis.dart';
import '../../common/base/chart_painter.dart';
import '../../common/chart_point.dart';
import '../../models/series_config.dart';
import '../../utils/math_utils.dart';

class AreaChartPainter extends ChartPainter {
  final Color? backgroundColor;
  AreaChartPainter({
    required List<ChartSeries> series,
    required super.xAxis,
    required super.yAxis,
    required super.theme,
    required super.animationValue,
    required super.padding,
    super.onPointsCalculated,
    this.backgroundColor,
  }) : super(series: series);
 @override
  void paint(Canvas canvas, Size size) {
    // Paint background color first
    if (backgroundColor != null) {
      final backgroundPaint = Paint()
        ..color = backgroundColor!
        ..style = PaintingStyle.fill;
      
      canvas.drawRect(
        Rect.fromLTWH(0, 0, size.width, size.height),
        backgroundPaint,
      );
    }
    
    // Then paint the chart
    super.paint(canvas, size);
  }
  @override
  void drawAxes(Canvas canvas, Size size) {
    if (series.isEmpty) return;

    double minY = double.infinity;
    double maxY = double.negativeInfinity;
    List<dynamic> xValues = [];

    for (final s in series) {
      for (final point in s.data) {
        if (point.y < minY) minY = point.y.toDouble();
        if (point.y > maxY) maxY = point.y.toDouble();
        if (!xValues.contains(point.x)) xValues.add(point.x);
      }
    }

    if (xValues.isEmpty) return;
    xValues.sort();

    if (minY == double.infinity || maxY == double.negativeInfinity) {
      minY = 0;
      maxY = 10;
    }

    if (maxY == minY) maxY = minY + 1.0;

    final niceValues = MathUtils.calculateNiceInterval(minY, maxY, 5);
    minY = niceValues[0];
    maxY = niceValues[1];

    ChartAxis.drawYAxis(canvas, size, yAxis, minY, maxY, padding);
    ChartAxis.drawXAxis(canvas, size, xAxis, xValues, 0, xValues.length - 1, padding);
  }

  @override
  void drawSeries(Canvas canvas, Size size) {
    if (series.isEmpty) return;

    final chartWidth = size.width - padding.left - padding.right;
    final chartHeight = size.height - padding.top - padding.bottom;

    if (chartWidth <= 0 || chartHeight <= 0) return;

    double minY = double.infinity;
    double maxY = double.negativeInfinity;
    List<dynamic> xValues = [];

    for (final s in series) {
      for (final point in s.data) {
        if (point.y < minY) minY = point.y.toDouble();
        if (point.y > maxY) maxY = point.y.toDouble();
        if (!xValues.contains(point.x)) xValues.add(point.x);
      }
    }

    if (xValues.isEmpty) return;
    xValues.sort();

    final niceValues = MathUtils.calculateNiceInterval(minY, maxY, 5);
    minY = niceValues[0];
    maxY = niceValues[1];

    if (maxY == minY) maxY = minY + 1.0;

    List<ChartPoint> allPoints = [];

    for (final s in series) {
      final fillPaint = Paint()
        ..color = s.color.withOpacity(0.4)
        ..style = PaintingStyle.fill;

      final linePaint = Paint()
        ..color = s.color
        ..strokeWidth = s.strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;

      final areaPath = Path();
      final linePath = Path();
      final points = <Offset>[];

      for (int i = 0; i < s.data.length; i++) {
        final xIndex = xValues.indexOf(s.data[i].x);
        final xFactor = xValues.length > 1 ? (xIndex / (xValues.length - 1)) : 0.0;
        final xPos = padding.left + xFactor * chartWidth;
        final yNormalized = MathUtils.normalize(s.data[i].y.toDouble(), minY, maxY);
        final yPos = size.height - padding.bottom - (yNormalized * chartHeight);

        final point = Offset(xPos, yPos);
        points.add(point);

        allPoints.add(ChartPoint(
          x: s.data[i].x is num ? (s.data[i].x as num).toDouble() : xIndex.toDouble(),
          y: s.data[i].y.toDouble(),
          screenPoint: point,
          dataPoint: s.data[i],
        ));
      }

      if (points.isNotEmpty) {
        final animatedPoints = <Offset>[];
        if (animationValue >= 1.0) {
          animatedPoints.addAll(points);
        } else {
          final maxX = points.last.dx;
          final animatedX = padding.left + (maxX - padding.left) * animationValue;

          for (int i = 0; i < points.length; i++) {
            if (points[i].dx <= animatedX) {
              animatedPoints.add(points[i]);
            } else if (i > 0) {
              final prev = points[i - 1];
              final curr = points[i];
              final dx = animatedX;
              final t = (dx - prev.dx) / (curr.dx - prev.dx);
              final dy = prev.dy + (curr.dy - prev.dy) * t;
              animatedPoints.add(Offset(dx, dy));
              break;
            } else {
              break;
            }
          }
        }

        if (animatedPoints.isNotEmpty) {
          areaPath.moveTo(animatedPoints.first.dx, size.height - padding.bottom);
          areaPath.lineTo(animatedPoints.first.dx, animatedPoints.first.dy);
          linePath.moveTo(animatedPoints.first.dx, animatedPoints.first.dy);

          if (animatedPoints.length > 1) {
            for (int i = 1; i < animatedPoints.length; i++) {
              final p0 = animatedPoints[i - 1];
              final p1 = animatedPoints[i];

              final controlPoint1 = Offset(p0.dx + (p1.dx - p0.dx) / 3, p0.dy);
              final controlPoint2 = Offset(p0.dx + 2 * (p1.dx - p0.dx) / 3, p1.dy);

              areaPath.cubicTo(controlPoint1.dx, controlPoint1.dy, controlPoint2.dx, controlPoint2.dy, p1.dx, p1.dy);
              linePath.cubicTo(controlPoint1.dx, controlPoint1.dy, controlPoint2.dx, controlPoint2.dy, p1.dx, p1.dy);
            }
            areaPath.lineTo(animatedPoints.last.dx, size.height - padding.bottom);
          } else {
            // Only one point, draw a vertical line for area
            areaPath.lineTo(animatedPoints.first.dx, size.height - padding.bottom);
          }
          
          areaPath.close();

          canvas.drawPath(areaPath, fillPaint);
          canvas.drawPath(linePath, linePaint);

          if (s.showMarkers) {
            final markerPaint = Paint()
              ..color = s.markerColor ?? s.color
              ..style = PaintingStyle.fill;

            for (final point in animatedPoints) {
              canvas.drawCircle(point, s.markerSize, markerPaint);
            }
          }
        }
      }
    }

    onPointsCalculated?.call(allPoints);
  }
}
