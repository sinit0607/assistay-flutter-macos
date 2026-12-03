import 'package:flutter/material.dart';
import '../common/chart_point.dart';

class TouchUtils {
  static ChartPoint? findNearestPoint(
    Offset touchPoint,
    List<ChartPoint> points,
    double threshold,
  ) {
    ChartPoint? nearest;
    double minDistance = double.infinity;

    for (final point in points) {
      final distance = (point.screenPoint - touchPoint).distance;
      if (distance < minDistance && distance < threshold) {
        minDistance = distance;
        nearest = point;
      }
    }

    return nearest;
  }

  static bool isPointInRect(Offset point, Rect rect) {
    return rect.contains(point);
  }
}
