import 'package:flutter/material.dart';
import 'heat_map_model.dart';

/// Internal data structure for heatmap rendering.
class HeatmapInternalData {
  final List<WeightedLatLng> points;
  final List<Color> colors;
  final List<double> stops;

  const HeatmapInternalData({
    required this.points,
    required this.colors,
    required this.stops,
  });
}
