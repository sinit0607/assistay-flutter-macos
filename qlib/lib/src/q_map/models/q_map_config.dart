import 'new_marker_model.dart';
import 'marker_path_model.dart';
import 'heat_map_model.dart';

class QMapConfig {
  final List<MarkerModel>? markers;
  final List<MarkerPathModel>? markerPath;
  final List<MarkerModel>? centerMarkers;
  final String? mapZoomSize;
  final String? mapType;
  final String? mapStyle;
  final String? mapKey;
  final String? mapPathType;
  final String? mapPathStrokeColor;
  final String? polylineWidth;
  final String? fullScreenEnabled;
  final String? zoomControlsEnabled;
  final String? compassEnabled;
  final String? cameraControlEnabled;
  final String? movableEnabled;
  final String? mapZoomEnabled;
  final String? heatmapUrl;
  final String? heatmapRadius;
  final String? heatmapOpacity;
  final String? heatmapIntensity;
  final String? heatmapBlurFactor;
  final List<GradientModel>? heatmapColorGradient;
  final String? isHeatmapEnable;
  final String? isPolygonEnable;
  final String? polygonColor;
  final String? boundaryEnabled;
  final String? boundaryPadding;
  final String? boundaryPaddingUnit;
  final String? mapEnabled;
  final List<HeatmapData>? heatmapPoints;

  QMapConfig({
    this.markers,
    this.markerPath,
    this.centerMarkers,
    this.mapZoomSize,
    this.mapType,
    this.mapStyle,
    this.mapKey,
    this.mapPathType,
    this.mapPathStrokeColor,
    this.polylineWidth,
    this.fullScreenEnabled,
    this.zoomControlsEnabled,
    this.compassEnabled,
    this.cameraControlEnabled,
    this.movableEnabled,
    this.mapZoomEnabled,
    this.heatmapUrl,
    this.heatmapRadius,
    this.heatmapOpacity,
    this.heatmapIntensity,
    this.heatmapBlurFactor,
    this.heatmapColorGradient,
    this.isHeatmapEnable,
    this.isPolygonEnable,
    this.polygonColor,
    this.boundaryEnabled,
    this.boundaryPadding,
    this.boundaryPaddingUnit,
    this.mapEnabled,
    this.heatmapPoints,
  });
}
