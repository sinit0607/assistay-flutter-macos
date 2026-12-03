import 'package:latlong2/latlong.dart';

/// Programmatic controller interface for an active QMap on screen.
abstract class QMapController {
  void moveTo({required double latitude, required double longitude});
  void animateTo({required double latitude, required double longitude, double? zoom, int? durationMs});
  void zoomIn();
  void zoomOut();
  void setZoom(double zoom);
  void panBy({required double x, required double y});
  void rotateBy(double degree);
  void setRotation(double degree);
  void resetRotation();
  void resetCamera();
  void fitBounds({dynamic bounds, double padding = 20.0});
  void centerOnUser();
  void addMarkers(List<Map<String, dynamic>> items);
  void clearMarkers();
  void drawPath({
    required String pathId,
    required double fromLatitude,
    required double fromLongitude,
    required double toLatitude,
    required double toLongitude,
    String? color,
    double? strokeWidth,
  });
  void drawRadii(List<Map<String, dynamic>> items);
  void clearRadii();
  void drawGoogleRoute(List<Map<String, dynamic>> items);
  void clearRoutes();
  bool isMoving();
  double getZoom();
  LatLng? getCenter();
  double getHeading();
}

/// Pending map action record when actions fire before map mounts.
class _PendingMapAction {
  final String subtype;
  final Map<String, dynamic> params;
  final List<Map<String, dynamic>> items;

  _PendingMapAction(this.subtype, this.params, this.items);
}

/// Global registry for active QMap controller instances keyed by widgetId.
class QMapControllerRegistry {
  QMapControllerRegistry._();
  static final QMapControllerRegistry instance = QMapControllerRegistry._();

  final Map<String, QMapController> _controllers = {};
  final Map<String, List<_PendingMapAction>> _pendingActions = {};

  void register(String widgetId, QMapController controller) {
    final cleanId = widgetId.trim();
    if (cleanId.isEmpty) return;

    _controllers[cleanId] = controller;

    // Drain queued actions
    if (_pendingActions.containsKey(cleanId)) {
      final list = _pendingActions.remove(cleanId) ?? [];
      for (final a in list) {
        execute(cleanId, a.subtype, a.params, a.items);
      }
    }
  }

  void unregister(String widgetId, QMapController controller) {
    final cleanId = widgetId.trim();
    if (_controllers[cleanId] == controller) {
      _controllers.remove(cleanId);
    }
  }

  QMapController? get(String widgetId) {
    final cleanId = widgetId.trim();
    if (cleanId.isNotEmpty && _controllers.containsKey(cleanId)) {
      return _controllers[cleanId];
    }
    if (cleanId.isEmpty && _controllers.isNotEmpty) {
      return _controllers.values.first;
    }
    if (_controllers.length == 1) {
      return _controllers.values.first;
    }
    return null;
  }

  double _parseDouble(dynamic val, [double defaultVal = 0.0]) {
    if (val == null) return defaultVal;
    if (val is num) return val.toDouble();
    return double.tryParse(val.toString().trim()) ?? defaultVal;
  }

  int _parseInt(dynamic val, [int defaultVal = 0]) {
    if (val == null) return defaultVal;
    if (val is num) return val.toInt();
    return int.tryParse(val.toString().trim()) ?? defaultVal;
  }

  void execute(
    String widgetId,
    String subtype, [
    Map<String, dynamic> params = const {},
    List<Map<String, dynamic>> items = const [],
  ]) {
    final cleanId = widgetId.trim();
    final controller = get(cleanId);

    if (controller == null) {
      if (cleanId.isNotEmpty) {
        _pendingActions.putIfAbsent(cleanId, () => []).add(_PendingMapAction(subtype, params, items));
      }
      return;
    }

    switch (subtype) {
      case "moveTo":
        final lat = _parseDouble(params["latitude"] ?? params["lat"]);
        final lng = _parseDouble(params["longitude"] ?? params["lng"]);
        controller.moveTo(latitude: lat, longitude: lng);
        break;

      case "animateTo":
        final lat = _parseDouble(params["latitude"] ?? params["lat"]);
        final lng = _parseDouble(params["longitude"] ?? params["lng"]);
        final zoom = params["zoom"] != null ? _parseDouble(params["zoom"]) : null;
        final duration = params["duration"] != null ? _parseInt(params["duration"]) : null;
        controller.animateTo(latitude: lat, longitude: lng, zoom: zoom, durationMs: duration);
        break;

      case "zoomIn":
        controller.zoomIn();
        break;

      case "zoomOut":
        controller.zoomOut();
        break;

      case "setZoom":
        final z = _parseDouble(params["zoom"] ?? params["value"]);
        controller.setZoom(z);
        break;

      case "panBy":
        final x = _parseDouble(params["x"]);
        final y = _parseDouble(params["y"]);
        controller.panBy(x: x, y: y);
        break;

      case "rotateBy":
      case "rotate_by":
        final deg = _parseDouble(params["degree"] ?? params["degrees"] ?? params["heading"] ?? params["angle"] ?? params["rotation"] ?? params["value"]);
        controller.rotateBy(deg);
        break;

      case "setRotation":
      case "rotate":
      case "setHeading":
      case "set_heading":
      case "rotateInDegree":
      case "rotate_in_degree":
        final deg = _parseDouble(params["degree"] ?? params["degrees"] ?? params["heading"] ?? params["angle"] ?? params["rotation"] ?? params["value"]);
        controller.setRotation(deg);
        break;

      case "resetRotation":
      case "reset_rotation":
        controller.resetRotation();
        break;

      case "resetCamera":
      case "reset_camera":
        controller.resetCamera();
        break;

      case "fitBounds":
        final boundsData = params["bounds"] ?? params;
        final padding = _parseDouble(params["padding"], 20.0);
        controller.fitBounds(bounds: boundsData, padding: padding);
        break;

      case "centerOnUser":
        controller.centerOnUser();
        break;

      case "addMarkers":
        final markerList = items.isNotEmpty ? items : (params["markers"] is List ? List<Map<String, dynamic>>.from(params["markers"]) : [params]);
        controller.addMarkers(markerList);
        break;

      case "clearMarkers":
      case "clearClusterMarkers":
        controller.clearMarkers();
        break;

      case "drawPath":
        final pathId = (params["pathId"] ?? params["id"] ?? "path_${DateTime.now().millisecondsSinceEpoch}").toString();
        final fromLat = _parseDouble(params["fromLatitude"] ?? params["fromLat"]);
        final fromLng = _parseDouble(params["fromLongitude"] ?? params["fromLng"]);
        final toLat = _parseDouble(params["toLatitude"] ?? params["toLat"]);
        final toLng = _parseDouble(params["toLongitude"] ?? params["toLng"]);
        final color = params["color"]?.toString();
        final strokeWidth = params["strokeWidth"] != null ? _parseDouble(params["strokeWidth"]) : null;
        controller.drawPath(
          pathId: pathId,
          fromLatitude: fromLat,
          fromLongitude: fromLng,
          toLatitude: toLat,
          toLongitude: toLng,
          color: color,
          strokeWidth: strokeWidth,
        );
        break;

      case "drawRadii":
      case "addRadius":
        final radiusList = items.isNotEmpty ? items : [params];
        controller.drawRadii(radiusList);
        break;

      case "clearRadii":
      case "clearRadius":
      case "removeAllRadius":
        controller.clearRadii();
        break;

      case "drawGoogleRoute":
      case "drawRoute":
        final routeList = items.isNotEmpty ? items : [params];
        controller.drawGoogleRoute(routeList);
        break;

      case "clearRoutes":
      case "clearRoute":
      case "removeAllRoutes":
        controller.clearRoutes();
        break;

      default:
        break;
    }
  }
}

/// Facade for triggering map actions.
class MapUtils {
  static void execute(
    String widgetId,
    String subtype, [
    Map<String, dynamic> params = const {},
    List<Map<String, dynamic>> items = const [],
  ]) {
    QMapControllerRegistry.instance.execute(widgetId, subtype, params, items);
  }

  static void moveTo(String widgetId, {required double latitude, required double longitude}) {
    execute(widgetId, "moveTo", {"latitude": latitude, "longitude": longitude});
  }

  static void animateTo(String widgetId, {required double latitude, required double longitude, double? zoom, int? durationMs}) {
    execute(widgetId, "animateTo", {
      "latitude": latitude,
      "longitude": longitude,
      if (zoom != null) "zoom": zoom,
      if (durationMs != null) "duration": durationMs,
    });
  }

  static void zoomIn(String widgetId) => execute(widgetId, "zoomIn");
  static void zoomOut(String widgetId) => execute(widgetId, "zoomOut");
  static void setZoom(String widgetId, double zoom) => execute(widgetId, "setZoom", {"zoom": zoom});
  static void panBy(String widgetId, {required double x, required double y}) => execute(widgetId, "panBy", {"x": x, "y": y});
  static void rotateBy(String widgetId, double degree) => execute(widgetId, "rotateBy", {"degree": degree});
  static void setRotation(String widgetId, double degree) => execute(widgetId, "setRotation", {"degree": degree});
  static void resetRotation(String widgetId) => execute(widgetId, "resetRotation");
  static void resetCamera(String widgetId) => execute(widgetId, "resetCamera");
  static void fitBounds(String widgetId, dynamic bounds, [double padding = 20.0]) => execute(widgetId, "fitBounds", {"bounds": bounds, "padding": padding});
  static void centerOnUser(String widgetId) => execute(widgetId, "centerOnUser");
  static void addMarkers(String widgetId, List<Map<String, dynamic>> items) => execute(widgetId, "addMarkers", const {}, items);
  static void clearMarkers(String widgetId) => execute(widgetId, "clearMarkers");
  static void drawRadii(String widgetId, List<Map<String, dynamic>> items) => execute(widgetId, "drawRadii", const {}, items);
  static void clearRadii(String widgetId) => execute(widgetId, "clearRadii");
  static void drawGoogleRoute(String widgetId, List<Map<String, dynamic>> items) => execute(widgetId, "drawGoogleRoute", const {}, items);
  static void clearRoutes(String widgetId) => execute(widgetId, "clearRoutes");

  static bool isMoving(String widgetId) => QMapControllerRegistry.instance.get(widgetId)?.isMoving() ?? false;
  static double getZoom(String widgetId) => QMapControllerRegistry.instance.get(widgetId)?.getZoom() ?? 12.0;
  static LatLng? getCenter(String widgetId) => QMapControllerRegistry.instance.get(widgetId)?.getCenter();
  static double getHeading(String widgetId) => QMapControllerRegistry.instance.get(widgetId)?.getHeading() ?? 0.0;
}

