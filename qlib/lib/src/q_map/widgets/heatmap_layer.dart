import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:qlib/qlib.dart';
import '../models/heatmap_internal_data.dart';

/// A specialized layer for rendering heatmap data on the map.
class HeatmapLayerWidget extends StatelessWidget {
  final QMapConfig? config;
  final HeatmapInternalData data;

  const HeatmapLayerWidget({
    super.key, 
    required this.config, 
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final radius = getDouble(config?.heatmapRadius?.toString() ?? '40.0') ?? 40.0;
    final opacity = getDouble(config?.heatmapOpacity?.toString() ?? '0.6') ?? 0.6;

    return MarkerLayer(
      markers: data.points.map((p) => Marker(
        point: p.point,
        width: radius * 2,
        height: radius * 2,
        child: Opacity(
          opacity: opacity,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: data.colors, 
                stops: data.stops,
              ),
            ),
          ),
        ),
      )).toList(),
    );
  }
}
