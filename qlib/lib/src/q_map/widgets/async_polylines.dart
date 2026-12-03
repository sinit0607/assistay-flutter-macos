// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:qlib/qlib.dart';

/// A reactive widget that asynchronously fetches and renders polylines/routes
/// based on path definitions in the provided [QMapConfig].
class AsyncPolylines extends StatelessWidget {
  final QMapConfig? config;
  final List<MarkerModel>? markers;

  const AsyncPolylines({super.key, required this.config, required this.markers});

  @override
  Widget build(BuildContext context) {
    if (config?.markerPath == null || config!.markerPath!.isEmpty) return const SizedBox.shrink();

    return FutureBuilder<List<Polyline>>(
      future: _buildPolylinesAsync(context),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.isEmpty) return const SizedBox.shrink();
        return PolylineLayer(polylines: snapshot.data!);
      },
    );
  }

  Future<List<Polyline>> _buildPolylinesAsync(BuildContext context) async {
    final paths = config?.markerPath;
    if (paths == null) return [];
    final polylines = <Polyline>[];

    for (final path in paths) {
      LatLng? origin, dest;
      // Resolve from Marker IDs if available
      if (path.srcMarkerId?.isNotEmpty ?? false) {
        final m = markers?.where((m) => m.id == path.srcMarkerId).firstOrNull;
        if (m != null) origin = LatLng(getDouble(m.latitude) ?? 0.0, getDouble(m.longitude) ?? 0.0);
      }
      if (path.desMarkerId?.isNotEmpty ?? false) {
        final m = markers?.where((m) => m.id == path.desMarkerId).firstOrNull;
        if (m != null) dest = LatLng(getDouble(m.latitude) ?? 0.0, getDouble(m.longitude) ?? 0.0);
      }
      
      // Fallback to explicit coordinates
      if (origin == null && path.srcLatitude != null) {
        origin = LatLng(getDouble(path.srcLatitude) ?? 0.0, getDouble(path.srcLongitude) ?? 0.0);
      }
      if (dest == null && path.desLatitude != null) {
        dest = LatLng(getDouble(path.desLatitude) ?? 0.0, getDouble(path.desLongitude) ?? 0.0);
      }

      if (origin == null || dest == null || origin == dest) continue;

      final strokeWidth = double.tryParse(path.strokeWidth ?? '') ?? double.tryParse(config?.polylineWidth ?? '') ?? 4.0;
      final strokeColor = getColor(path.strokeColor ?? config?.mapPathStrokeColor, context) ?? Colors.blue;

      if ((path.pathType ?? config?.mapPathType)?.toLowerCase().replaceAll(' ', '') == 'straightline') {
        polylines.add(Polyline(points: [origin, dest], color: strokeColor, strokeWidth: strokeWidth));
      } else {
        final stepPolylines = await QMapPolylineService.fetchRoute(
          originLat: origin.latitude, 
          originLng: origin.longitude, 
          destLat: dest.latitude, 
          destLng: dest.longitude,
        );
        if (stepPolylines.isNotEmpty) {
          for (final step in stepPolylines) {
            if (step.length >= 2) polylines.add(Polyline(points: step, color: strokeColor, strokeWidth: strokeWidth));
          }
        } else {
          // Fallback to straight line
          polylines.add(Polyline(points: [origin, dest], color: strokeColor, strokeWidth: strokeWidth));
        }
      }
    }
    return polylines;
  }
}
