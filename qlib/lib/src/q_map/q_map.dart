import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:qlib/qlib.dart';
import 'package:qlib/qlib.dart' as q_widget_utils;
import 'package:qlib/src/q_map/services/map_style_service.dart';
import 'dart:async';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform;

// Internal Imports
import 'utils/q_map_utils.dart';
import 'models/heatmap_internal_data.dart';
import 'widgets/async_tile_layers.dart';
import 'widgets/map_controls.dart';
import 'widgets/heatmap_layer.dart';
import 'widgets/async_polylines.dart';

/// A production-ready Map component that renders interactive maps based on [QMapConfig].
class QMap extends QStatefulWidget {
  const QMap({
    super.key,
    this.widgetId,
    this.isFullScreen = false,
    super.actions,
    super.pseudoState,
  });

  final String? widgetId;
  final bool isFullScreen;

  @override
  State<QMap> createState() => _QMapState();
}

class _QMapState extends QState<QMap> with TickerProviderStateMixin implements QMapController {
  static const _defaultZoom = 12.0;
  static const _defaultCenter = LatLng(22.5726, 88.3639);

  final MapController _controller = MapController();
  final OverlayPortalController _overlayController = OverlayPortalController();
  final GlobalKey _mapGlobalKey = GlobalKey(); // Stable key for the map

  final ValueNotifier<bool> _isMapCreated = ValueNotifier(false);
  final ValueNotifier<bool> _isFullScreenInternal = ValueNotifier(false);
  final ValueNotifier<MarkerModel?> _selectedMarker = ValueNotifier(null);
  final ValueNotifier<bool> _showScrollOverlay = ValueNotifier(false);
  final ValueNotifier<bool> _isCommandPressed = ValueNotifier(false);
  Timer? _overlayTimer;

  final Map<String, Marker> _dynamicMarkers = {};
  final Map<String, CircleMarker> _dynamicRadii = {};
  final Map<String, Polyline> _dynamicPaths = {};
  final Map<String, Polyline> _dynamicRoutes = {};
  Marker? _userMarker;
  AnimationController? _animController;
  final List<VoidCallback> _pendingReadyActions = [];

  @override
  void initState() {
    super.initState();
    MapStyleService.load();
    HardwareKeyboard.instance.addHandler(_onKeyEvent);
    if (widget.widgetId != null && widget.widgetId!.isNotEmpty) {
      QMapControllerRegistry.instance.register(widget.widgetId!, this);
    }
  }

  bool _onKeyEvent(KeyEvent event) {
    final isDown = HardwareKeyboard.instance.isMetaPressed || HardwareKeyboard.instance.isControlPressed;
    if (isDown != _isCommandPressed.value) {
      _isCommandPressed.value = isDown;
      if (isDown) {
        _showScrollOverlay.value = false;
        _overlayTimer?.cancel();
      }
    }
    return false;
  }

  @override
  void dispose() {
    if (widget.widgetId != null && widget.widgetId!.isNotEmpty) {
      QMapControllerRegistry.instance.unregister(widget.widgetId!, this);
    }
    _animController?.dispose();
    _isMapCreated.dispose();
    _isFullScreenInternal.dispose();
    _selectedMarker.dispose();
    _showScrollOverlay.dispose();
    _isCommandPressed.dispose();
    _overlayTimer?.cancel();
    HardwareKeyboard.instance.removeHandler(_onKeyEvent);
    _controller.dispose();
    super.dispose();
  }

  QMapConfig? _lastConfig;

  @override
  void didUpdateWidget(covariant QMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.widgetId != widget.widgetId) {
      if (oldWidget.widgetId != null && oldWidget.widgetId!.isNotEmpty) {
        QMapControllerRegistry.instance.unregister(oldWidget.widgetId!, this);
      }
      if (widget.widgetId != null && widget.widgetId!.isNotEmpty) {
        QMapControllerRegistry.instance.register(widget.widgetId!, this);
      }
    }
  }

  void _applyConfigChanges(QMapConfig? config) {
    final zoomStr = config?.mapZoomSize;
    final mapZoomSize = double.tryParse(zoomStr ?? '') ?? _defaultZoom;
    final center = _getInitialCenter(config);
    _controller.move(center, mapZoomSize);

    if (getBool(config?.boundaryEnabled) ?? false) {
      final markers = _buildMarkers(config);
      if (markers.isNotEmpty) _fitMarkersToMap(markers);
    }
  }

  LatLng _getInitialCenter(QMapConfig? config) {
    final markers = config?.centerMarkers;
    if (markers == null || markers.isEmpty) return _defaultCenter;
    final m = markers.first;
    return LatLng(getDouble(m.latitude) ?? 0.0, getDouble(m.longitude) ?? 0.0);
  }

  void _fitMarkersToMap(List<Marker> markers) {
    if (markers.isEmpty || !_isMapCreated.value) return;
    final bounds = LatLngBounds.fromPoints(markers.map((m) => m.point).toList());
    _controller.fitCamera(CameraFit.bounds(bounds: bounds, padding: const EdgeInsets.all(20)));
  }

  void _toggleFullScreen() {
    // Toggling state in post-frame callback helps avoid synchronization issues with FlutterMap's initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final newValue = !_isFullScreenInternal.value;
      _isFullScreenInternal.value = newValue;
      if (newValue) {
        _overlayController.show();
      } else {
        _overlayController.hide();
      }
    });
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    final currentConfig = activeState.qMapConfig;
    
    if (_lastConfig != currentConfig) {
      if (_isMapCreated.value && _lastConfig != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _applyConfigChanges(currentConfig);
        });
      }
      _lastConfig = currentConfig;
    }

    if (!(getBool(currentConfig?.mapEnabled) ?? true)) {
      return const SizedBox.shrink();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = q_widget_utils.getSizeValue(
          activeState.dimension?.width,
          context: context,
          parentSize: constraints.maxWidth,
        );
        double? height = q_widget_utils.getSizeValue(
          activeState.dimension?.height,
          context: context,
          parentSize: constraints.maxHeight,
        );

        // Fallback for unbounded height (e.g. inside SingleChildScrollView)
        if (height == null && (activeState.dimension?.height?.contains('%') ?? false)) {
          final screenHeight = MediaQuery.of(context).size.height;
          height = screenHeight > 800 ? 600 : 400;
        }

        return Container(
          width: width,
          height: height,
          constraints: q_widget_utils.getConstraints(
            minHeight: activeState.dimension?.minHeight,
            maxHeight: activeState.dimension?.maxHeight,
            minWidth: activeState.dimension?.minWidth,
            maxWidth: activeState.dimension?.maxWidth,
            context: context,
            constraints: constraints,
          ),
          decoration: q_widget_utils.getDecoration(
            dimension: activeState.dimension,
            background: activeState.background,
            decoration: activeState.decoration,
            context: context,
          ),
          child: OverlayPortal(
            controller: _overlayController,
            overlayChildBuilder: (context) => _buildView(isFullScreen: true, config: currentConfig),
            child: ValueListenableBuilder<bool>(
              valueListenable: _isFullScreenInternal,
              builder: (context, isFull, _) {
                return isFull ? const SizedBox.shrink() : _buildView(isFullScreen: false, config: currentConfig);
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildView({required bool isFullScreen, required QMapConfig? config}) {
    return Material(
      color: isFullScreen ? Colors.black : Colors.transparent,
      child: _buildMapStack(isFullScreen: isFullScreen, config: config),
    );
  }

  Widget _buildMapStack({required bool isFullScreen, required QMapConfig? config}) {
    final markers = _buildMarkers(config);
    final circles = _buildMarkerCircles(config);
    final polygons = _buildPolygons(config, markers);
    final heatmapData = _getHeatmapData(config);

    return MouseRegion(
      cursor: SystemMouseCursors.grab,
      child: Listener(
        onPointerSignal: (event) {
        if (event is PointerScrollEvent) {
          final bool isCommandDown = HardwareKeyboard.instance.isMetaPressed || HardwareKeyboard.instance.isControlPressed;
          if (!isCommandDown) {
            _showScrollOverlay.value = true;
            _overlayTimer?.cancel();
            _overlayTimer = Timer(const Duration(seconds: 2), () {
              _showScrollOverlay.value = false;
            });
          }
        }
      },
      child: Stack(
        children: [
          // Using a KeyedSubtree for stable grafting
          KeyedSubtree(
            key: _mapGlobalKey,
            child: ValueListenableBuilder<bool>(
              valueListenable: _isCommandPressed,
              builder: (context, isCommandDown, _) {
                int flags = _getInteractiveFlags(config);
                // Disable scroll zoom if command key is not down
                if (!isCommandDown) {
                  flags &= ~InteractiveFlag.scrollWheelZoom;
                }

                return FlutterMap(
                  mapController: _controller,
                  options: MapOptions(
                    minZoom: 3,
                    maxZoom: 100,
                    initialCenter: _getInitialCenter(config),
                    initialZoom: double.tryParse(config?.mapZoomSize ?? '') ?? _defaultZoom,
                    onMapReady: () {
                      _isMapCreated.value = true;
                      if ((getBool(config?.boundaryEnabled) ?? false) && markers.isNotEmpty) {
                        _fitMarkersToMap(markers);
                      }
                      for (final action in _pendingReadyActions) {
                        action();
                      }
                      _pendingReadyActions.clear();
                    },
                    interactionOptions: InteractionOptions(flags: flags),
                    onTap: (tapPosition, point) {
                      _selectedMarker.value = null; // Deselect on map tap
                    },
                  ),
                  children: [
                    AsyncTileLayers(config: config),
                    if (circles.isNotEmpty || _dynamicRadii.isNotEmpty)
                      CircleLayer(circles: [...circles, ..._dynamicRadii.values]),
                    if (heatmapData.points.isNotEmpty && (getBool(config?.isHeatmapEnable) ?? false))
                      HeatmapLayerWidget(config: config, data: heatmapData),
                    if (polygons.isNotEmpty) PolygonLayer(polygons: polygons),
                    AsyncPolylines(config: config, markers: config?.markers),
                    if (_dynamicPaths.isNotEmpty || _dynamicRoutes.isNotEmpty)
                      PolylineLayer(polylines: [..._dynamicPaths.values, ..._dynamicRoutes.values]),
                    if (markers.isNotEmpty || _dynamicMarkers.isNotEmpty || _userMarker != null)
                      MarkerLayer(markers: [
                        ...markers,
                        ..._dynamicMarkers.values,
                        if (_userMarker != null) _userMarker!,
                      ]),
                    _buildSelectedMarkerPopup(),
                  ],
                );
              },
            ),
          ),
          // Cooperative Gesture Overlay
          ValueListenableBuilder<bool>(
            valueListenable: _showScrollOverlay,
            builder: (context, show, _) {
              if (!show) return const SizedBox.shrink();
              return Positioned.fill(
                child: Container(
                  color: Colors.black.withValues(alpha: 0.5),
                  child: Center(
                    child: Text(
                      (defaultTargetPlatform == TargetPlatform.macOS || defaultTargetPlatform == TargetPlatform.iOS)
                          ? "Use ⌘ + scroll to zoom the map"
                          : "Use Ctrl + scroll to zoom the map",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          if (getBool(config?.fullScreenEnabled) ?? false)
            MapFullScreenControl(
              isFullScreen: isFullScreen,
              onPressed: _toggleFullScreen,
            ),
          if (getBool(config?.zoomControlsEnabled) ?? false)
            MapZoomControls(controller: _controller),
          if (getBool(config?.compassEnabled) ?? false)
            ValueListenableBuilder<bool>(
              valueListenable: _isMapCreated,
              builder: (context, created, _) => MapCompass(
                controller: _controller,
                isMapCreated: created,
              ),
            ),
          if (getBool(config?.cameraControlEnabled) ?? false)
            MapCameraControls(
              controller: _controller,
              shiftDown: getBool(config?.fullScreenEnabled) ?? false,
            ),
        ],
      ),
    ),
  );
}

  int _getInteractiveFlags(QMapConfig? config) {
    int flags = InteractiveFlag.all;
    if (!(getBool(config?.movableEnabled) ?? true)) {
      flags &= ~(InteractiveFlag.drag | InteractiveFlag.flingAnimation | InteractiveFlag.pinchMove | InteractiveFlag.rotate);
    }
    if (!(getBool(config?.mapZoomEnabled) ?? true)) {
      flags &= ~(InteractiveFlag.pinchZoom | InteractiveFlag.scrollWheelZoom | InteractiveFlag.doubleTapZoom | InteractiveFlag.doubleTapDragZoom);
    }
    return flags;
  }

  List<Marker> _buildMarkers(QMapConfig? config) {
    final models = config?.markers;
    if (models == null || models.isEmpty) return [];

    return models.map((m) {
      final size = getDouble(m.markerIconSize ?? '40') ?? 40;
      final position = LatLng(
        getDouble(m.latitude) ?? 0.0,
        getDouble(m.longitude) ?? 0.0,
      );
      final bool isPin = (m.markerIconType ?? 'default').toLowerCase() == 'default';

      return Marker(
        point: position,
        width: size.toDouble(),
        height: size.toDouble(),
        // Use topCenter alignment as requested by user to align the top of the marker with the coordinate.
        alignment: isPin ? Alignment.topCenter : Alignment.center,
        child: GestureDetector(
          onTap: () {
            _selectedMarker.value = m;
          },
          child: QMapUtils.buildMarkerIcon(m, size.toInt(), context),
        ),
      );
    }).toList();
  }

  Widget _buildSelectedMarkerPopup() {
    return ValueListenableBuilder<MarkerModel?>(
      valueListenable: _selectedMarker,
      builder: (context, selected, _) {
        if (selected == null) return const SizedBox.shrink();

        final position = LatLng(
          getDouble(selected.latitude) ?? 0.0,
          getDouble(selected.longitude) ?? 0.0,
        );

        
        return StreamBuilder<MapEvent>(
          stream: _controller.mapEventStream,
          builder: (context, snapshot) {
            if (!_isMapCreated.value) return const SizedBox.shrink();

            // Calculate current screen offset using camera projection
            final offset = _controller.camera.latLngToScreenOffset(position);

            return Positioned(
              left: offset.dx,
              top: offset.dy -20,
              child: FractionalTranslation(
                translation: const Offset(-0.5, -1.0),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 4), // Tiny gap above icon
                  child: MarkerInfoWidget(
                    name: (selected.title != null && selected.title!.isNotEmpty) ? selected.title! : 'Marker',
                    tooltip: selected.tooltip ?? '',
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  List<CircleMarker> _buildMarkerCircles(QMapConfig? config) {
    final models = config?.markers;
    if (models == null || models.isEmpty) return [];

    final circles = <CircleMarker>[];
    for (final m in models) {
      double radius = 0;
      final rType = m.markerRadiusType;
      final rVal = m.markerRadiusValue;
      if (rVal != null && rVal.isNotEmpty && rType != null && rType.isNotEmpty) {
        final val = double.tryParse(rVal) ?? 0;
        radius = rType == 'Mi' ? val * 1609.344 : val * 1000;
      }

      if (radius > 0) {
        final pos = LatLng(
          getDouble(m.latitude) ?? 0.0,
          getDouble(m.longitude) ?? 0.0,
        );
        final color = getColor(m.radiusColor, context) ?? Colors.blue;
        circles.add(CircleMarker(
          point: pos,
          radius: radius,
          useRadiusInMeter: true,
          color: color.withValues(alpha: 0.5),
          borderColor: color,
          borderStrokeWidth: 1,
        ));
      }
    }
    return circles;
  }

  List<Polygon> _buildPolygons(QMapConfig? config, List<Marker> markers) {
    if (!(getBool(config?.isPolygonEnable) ?? false) || markers.length < 3) return [];

    final color = getColor(config?.polygonColor, context) ?? Colors.blue;
    return [
      Polygon(
        points: markers.map((m) => m.point).toList(),
        color: color,
        borderColor: color,
        borderStrokeWidth: 1,
      ),
    ];
  }

  HeatmapInternalData _getHeatmapData(QMapConfig? config) {
    final configPoints = config?.heatmapPoints;
    final List<HeatmapData> dataList = (configPoints != null && configPoints.isNotEmpty)
        ? configPoints
        : [HeatmapData(latitude: 23.0615, longitude: 72.5946, weight: 1)];

    final intensityScale = (double.tryParse(config?.heatmapIntensity ?? '') ?? 1.0).clamp(0.0, 10.0);
    final points = dataList.map((d) => WeightedLatLng(
      LatLng(d.latitude, d.longitude),
      d.weight * intensityScale,
    )).toList();

    final gradient = config?.heatmapColorGradient;
    if (gradient == null || gradient.isEmpty) {
      return HeatmapInternalData(
        points: points,
        colors: [
          Colors.red.withValues(alpha: 0.8),
          Colors.orange.withValues(alpha: 0.5),
          Colors.yellow.withValues(alpha: 0.2),
          Colors.transparent,
        ],
        stops: [0.0, 0.4, 0.7, 1.0],
      );
    }

    final sorted = List<GradientModel>.from(gradient)
      ..sort((a, b) => (double.tryParse(a.offset ?? '0') ?? 0.0)
          .compareTo(double.tryParse(b.offset ?? '0') ?? 0.0));

    final colors = <Color>[];
    final stops = <double>[];

    for (final g in sorted) {
      colors.add(getColor(g.color, context) ?? Colors.blue);
      stops.add(double.tryParse(g.offset ?? '0') ?? 0.0);
    }

    if (stops.isNotEmpty && stops.first > 0.0) {
      stops.insert(0, 0.0);
      colors.insert(0, colors.first);
    }

    if (stops.isNotEmpty) {
      if (stops.last < 1.0) {
        stops.add(1.0);
        colors.add(Colors.transparent);
      } else {
        stops[stops.length - 1] = stops.last * 0.9;
        stops.add(1.0);
        colors.add(Colors.transparent);
      }
    }

    return HeatmapInternalData(points: points, colors: colors, stops: stops);
  }

  // ---------------------------------------------------------------------------
  // QMapController Implementation
  // ---------------------------------------------------------------------------

  void _whenReady(VoidCallback callback) {
    if (_isMapCreated.value) {
      callback();
    } else {
      _pendingReadyActions.add(callback);
    }
  }

  double _parseDouble(dynamic val, [double defaultVal = 0.0]) {
    if (val == null) return defaultVal;
    if (val is num) return val.toDouble();
    return double.tryParse(val.toString().trim()) ?? defaultVal;
  }

  Color _parseColor(String colorHex) {
    String hex = colorHex.replaceAll('#', '').trim();
    if (hex.length == 6) {
      hex = 'FF$hex';
    } else if (hex.length == 3) {
      hex = 'FF${hex[0]}${hex[0]}${hex[1]}${hex[1]}${hex[2]}${hex[2]}';
    }
    final intVal = int.tryParse(hex, radix: 16) ?? 0xFF4285F4;
    return Color(intVal);
  }

  @override
  void moveTo({required double latitude, required double longitude}) {
    _whenReady(() {
      _controller.move(LatLng(latitude, longitude), _controller.camera.zoom);
    });
  }

  @override
  void animateTo({required double latitude, required double longitude, double? zoom, int? durationMs}) {
    _whenReady(() {
      final dest = LatLng(latitude, longitude);
      final targetZoom = zoom ?? _controller.camera.zoom;
      final duration = Duration(milliseconds: durationMs ?? 500);

      _animController?.dispose();
      _animController = AnimationController(vsync: this, duration: duration);

      final startCenter = _controller.camera.center;
      final startZoom = _controller.camera.zoom;

      final latTween = Tween<double>(begin: startCenter.latitude, end: dest.latitude);
      final lngTween = Tween<double>(begin: startCenter.longitude, end: dest.longitude);
      final zoomTween = Tween<double>(begin: startZoom, end: targetZoom);

      final anim = CurvedAnimation(parent: _animController!, curve: Curves.easeInOut);

      anim.addListener(() {
        _controller.move(
          LatLng(latTween.evaluate(anim), lngTween.evaluate(anim)),
          zoomTween.evaluate(anim),
        );
      });

      _animController!.forward();
    });
  }

  @override
  void zoomIn() {
    _whenReady(() {
      _controller.move(_controller.camera.center, (_controller.camera.zoom + 1).clamp(3.0, 100.0));
    });
  }

  @override
  void zoomOut() {
    _whenReady(() {
      _controller.move(_controller.camera.center, (_controller.camera.zoom - 1).clamp(3.0, 100.0));
    });
  }

  @override
  void setZoom(double zoom) {
    _whenReady(() {
      _controller.move(_controller.camera.center, zoom.clamp(3.0, 100.0));
    });
  }

  @override
  void panBy({required double x, required double y}) {
    _whenReady(() {
      final center = _controller.camera.center;
      final centerOffset = _controller.camera.latLngToScreenOffset(center);
      final newOffset = Offset(centerOffset.dx + x, centerOffset.dy + y);
      final newCenter = _controller.camera.screenOffsetToLatLng(newOffset);
      _controller.move(newCenter, _controller.camera.zoom);
    });
  }

  @override
  void rotateBy(double degree) {
    _whenReady(() {
      final current = _controller.camera.rotation;
      final next = ((current + degree) % 360 + 360) % 360;
      _controller.rotate(next);
    });
  }

  @override
  void setRotation(double degree) {
    _whenReady(() {
      _controller.rotate(degree);
    });
  }

  @override
  void resetRotation() {
    _whenReady(() {
      _controller.rotate(0);
    });
  }

  @override
  void resetCamera() {
    _whenReady(() {
      final center = _getInitialCenter(_lastConfig);
      final zoom = double.tryParse(_lastConfig?.mapZoomSize ?? '') ?? _defaultZoom;
      _controller.move(center, zoom);
      _controller.rotate(0);
    });
  }

  @override
  void fitBounds({dynamic bounds, double padding = 20.0}) {
    _whenReady(() {
      List<LatLng> points = [];

      if (bounds is List) {
        for (final pt in bounds) {
          if (pt is LatLng) {
            points.add(pt);
          } else if (pt is List && pt.length >= 2) {
            final lat = double.tryParse(pt[0].toString()) ?? 0.0;
            final lng = double.tryParse(pt[1].toString()) ?? 0.0;
            points.add(LatLng(lat, lng));
          } else if (pt is Map) {
            final lat = double.tryParse((pt['lat'] ?? pt['latitude'] ?? '0').toString()) ?? 0.0;
            final lng = double.tryParse((pt['lng'] ?? pt['longitude'] ?? '0').toString()) ?? 0.0;
            points.add(LatLng(lat, lng));
          }
        }
      } else if (bounds is Map && bounds['bounds'] is List) {
        fitBounds(bounds: bounds['bounds'], padding: padding);
        return;
      }

      if (points.isEmpty) {
        final baseMarkers = _buildMarkers(_lastConfig);
        points.addAll(baseMarkers.map((m) => m.point));
        points.addAll(_dynamicMarkers.values.map((m) => m.point));
        if (_userMarker != null) {
          points.add(_userMarker!.point);
        }
      }

      if (points.isNotEmpty) {
        final latLngBounds = LatLngBounds.fromPoints(points);
        _controller.fitCamera(CameraFit.bounds(
          bounds: latLngBounds,
          padding: EdgeInsets.all(padding),
        ));
      }
    });
  }

  @override
  void centerOnUser() async {
    try {
      final loc = await qGetCurrentLocation(showLoading: false);
      if (loc != null && loc['lat'] != null && loc['lng'] != null) {
        final userPos = LatLng(
          (loc['lat'] as num).toDouble(),
          (loc['lng'] as num).toDouble(),
        );
        _whenReady(() {
          _controller.move(userPos, _controller.camera.zoom);
        });
        if (mounted) {
          setState(() {
            _userMarker = Marker(
              point: userPos,
              width: 24,
              height: 24,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF4285F4),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    )
                  ],
                ),
              ),
            );
          });
        }
      }
    } catch (e) {
      debugPrint('[QMap] centerOnUser error: $e');
    }
  }

  @override
  void addMarkers(List<Map<String, dynamic>> items) {
    if (items.isEmpty) return;
    setState(() {
      for (int i = 0; i < items.length; i++) {
        final item = items[i];
        final lat = _parseDouble(item['latitude'] ?? item['lat']);
        final lng = _parseDouble(item['longitude'] ?? item['lng']);
        final markerId = (item['markerId'] ?? item['id'] ?? 'marker_${i}_${DateTime.now().millisecondsSinceEpoch}').toString();
        final colorHex = item['color']?.toString() ?? '#A280FF';
        final color = _parseColor(colorHex);
        final imageUrl = item['imageUrl']?.toString();

        _dynamicMarkers[markerId] = Marker(
          point: LatLng(lat, lng),
          width: 36,
          height: 36,
          child: imageUrl != null && imageUrl.isNotEmpty
              ? Image.network(imageUrl, width: 36, height: 36, errorBuilder: (_, __, ___) => Icon(Icons.location_on, color: color, size: 36))
              : Icon(Icons.location_on, color: color, size: 36),
        );
      }
    });
  }

  @override
  void clearMarkers() {
    setState(() {
      _dynamicMarkers.clear();
      _userMarker = null;
    });
  }

  @override
  void drawPath({
    required String pathId,
    required double fromLatitude,
    required double fromLongitude,
    required double toLatitude,
    required double toLongitude,
    String? color,
    double? strokeWidth,
  }) {
    setState(() {
      final polyColor = _parseColor(color ?? '#FF0000');
      _dynamicPaths[pathId] = Polyline(
        points: [
          LatLng(fromLatitude, fromLongitude),
          LatLng(toLatitude, toLongitude),
        ],
        color: polyColor,
        strokeWidth: strokeWidth ?? 5.0,
      );
    });
  }

  @override
  void drawRadii(List<Map<String, dynamic>> items) {
    if (items.isEmpty) return;
    setState(() {
      for (int i = 0; i < items.length; i++) {
        final item = items[i];
        final lat = _parseDouble(item['latitude'] ?? item['lat']);
        final lng = _parseDouble(item['longitude'] ?? item['lng']);
        final radius = _parseDouble(item['radius'], 150.0);
        final radiusId = (item['radiusId'] ?? item['id'] ?? 'radius_${i}_${DateTime.now().millisecondsSinceEpoch}').toString();
        final colorHex = item['color']?.toString() ?? '#4169E1';
        final color = _parseColor(colorHex);

        _dynamicRadii[radiusId] = CircleMarker(
          point: LatLng(lat, lng),
          radius: radius,
          useRadiusInMeter: true,
          color: color.withValues(alpha: 0.35),
          borderColor: color,
          borderStrokeWidth: 2.0,
        );
      }
    });
  }

  @override
  void clearRadii() {
    setState(() {
      _dynamicRadii.clear();
    });
  }

  @override
  void drawGoogleRoute(List<Map<String, dynamic>> items) async {
    if (items.isEmpty) return;
    for (int i = 0; i < items.length; i++) {
      final item = items[i];
      final origLat = _parseDouble(item['originLat'] ?? item['fromLatitude']);
      final origLng = _parseDouble(item['originLng'] ?? item['fromLongitude']);
      final destLat = _parseDouble(item['destLat'] ?? item['toLatitude']);
      final destLng = _parseDouble(item['destLng'] ?? item['toLongitude']);
      final routeId = (item['routeId'] ?? item['id'] ?? 'route_${i}_${DateTime.now().millisecondsSinceEpoch}').toString();
      final colorHex = item['color']?.toString() ?? '#4285F4';
      final strokeColor = _parseColor(colorHex);
      final strokeWidth = _parseDouble(item['strokeWidth'], 4.0);

      try {
        final routeSteps = await QMapPolylineService.fetchRoute(
          originLat: origLat,
          originLng: origLng,
          destLat: destLat,
          destLng: destLng,
        );
        List<LatLng> flatPoints = [];
        for (final step in routeSteps) {
          flatPoints.addAll(step);
        }
        if (flatPoints.isEmpty) {
          flatPoints = [LatLng(origLat, origLng), LatLng(destLat, destLng)];
        }
        if (mounted) {
          setState(() {
            _dynamicRoutes[routeId] = Polyline(
              points: flatPoints,
              color: strokeColor,
              strokeWidth: strokeWidth,
            );
          });
        }
      } catch (e) {
        if (mounted) {
          setState(() {
            _dynamicRoutes[routeId] = Polyline(
              points: [LatLng(origLat, origLng), LatLng(destLat, destLng)],
              color: strokeColor,
              strokeWidth: strokeWidth,
            );
          });
        }
      }
    }
  }

  @override
  void clearRoutes() {
    setState(() {
      _dynamicRoutes.clear();
      _dynamicPaths.clear();
    });
  }

  @override
  bool isMoving() {
    return false;
  }

  @override
  double getZoom() {
    return _isMapCreated.value ? _controller.camera.zoom : _defaultZoom;
  }

  @override
  LatLng? getCenter() {
    return _isMapCreated.value ? _controller.camera.center : _getInitialCenter(_lastConfig);
  }

  @override
  double getHeading() {
    return _isMapCreated.value ? _controller.camera.rotation : 0.0;
  }
}

