import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:qlib/qlib.dart';
import 'package:qlib/src/q_map/services/map_style_service.dart';

/// A reactive widget that asynchronously resolves map tile sessions based on the provided [QMapConfig].
/// Supports Google Maps API with auto-retention and fallbacks for free tile providers.
class AsyncTileLayers extends StatelessWidget {
  final QMapConfig? config;

  const AsyncTileLayers({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    if (!QMapTileUrlBuilder.hasGoogleApiKey) return _buildFreeLayers();

    final mt = config?.mapType?.toLowerCase();
    final newMapType = (mt == null || mt == 'default' || mt == 'normal' || mt == 'none') ? 'normal' : mt;
    
    String? newMapStyle;
    if (newMapType == 'normal') {
      final ms = config?.mapStyle;
      if (ms != null && ms.isNotEmpty && !['default', 'normal', 'none'].contains(ms.toLowerCase())) {
        newMapStyle = ms;
      }
    }

    final styles = newMapStyle != null ? MapStyleService.getStyles(newMapStyle) : null;
    final syncSession = QMapTileUrlBuilder.getSessionSync(newMapType, styles: styles);

    if (syncSession != null && syncSession.isNotEmpty) return _buildGoogleLayer(syncSession);

    return FutureBuilder<String?>(
      future: QMapTileUrlBuilder.getOrCreateSession(newMapType, styles: styles),
      builder: (context, snapshot) {
        if (snapshot.hasData && snapshot.data != null) return _buildGoogleLayer(snapshot.data!);
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildGoogleLayer(String session) {
    return TileLayer(
      urlTemplate: QMapTileUrlBuilder.buildTileUrl(session),
      userAgentPackageName: 'com.redoq.qlib',
      maxNativeZoom: 22,
      maxZoom: 22,
    );
  }

  Widget _buildFreeLayers() {
    final mt = config?.mapType?.toLowerCase();
    final newMapType = (mt == null || mt == 'default' || mt == 'normal' || mt == 'none') ? 'normal' : mt;
    final freeConfig = QMapTileUrlBuilder.getFreeTileConfig(newMapType);
    final overlayConfig = QMapTileUrlBuilder.getFreeTileOverlayConfig(newMapType);

    return Stack(
      children: [
        TileLayer(
          urlTemplate: freeConfig.urlTemplate,
          subdomains: freeConfig.subdomains ?? const [],
          userAgentPackageName: 'com.redoq.qlib',
          maxNativeZoom: 22,
          maxZoom: 22,
        ),
        if (overlayConfig != null)
          TileLayer(
            urlTemplate: overlayConfig.urlTemplate,
            subdomains: overlayConfig.subdomains ?? const [],
            userAgentPackageName: 'com.redoq.qlib',
            maxNativeZoom: 22,
            maxZoom: 22,
          ),
      ],
    );
  }
}
