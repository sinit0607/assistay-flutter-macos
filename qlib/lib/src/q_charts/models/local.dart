import 'package:flutter/material.dart';

class ChartSegmentData {
  final String title;
  final double value;
  final double percentage;
  final Color color;
  final double startAngle;
  final double sweepAngle;
  final double highlightGap;
  final int index;

  const ChartSegmentData({
    required this.title,
    required this.value,
    required this.percentage,
    required this.color,
    required this.startAngle,
    required this.sweepAngle,
    required this.index,
    required this.highlightGap,
  });
}
