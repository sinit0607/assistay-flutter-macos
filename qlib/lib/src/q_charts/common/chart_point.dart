import 'package:flutter/material.dart';

class ChartPoint {
  final double x;
  final double y;
  final Offset screenPoint;
  final dynamic dataPoint;

  ChartPoint({
    required this.x,
    required this.y,
    required this.screenPoint,
    this.dataPoint,
  });
}