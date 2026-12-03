import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_map/flutter_map.dart';

/// [TileProvider] that uses [CachedNetworkImageProvider] for long-term persistent caching.
///
/// This provider is configured with a custom [CacheManager] that keeps tiles
/// for up to 365 days, effectively providing a "load once, keep forever" behavior.
class CachedTileProvider extends TileProvider {
  /// The duration for which the image should be cached before being considered stale.
  /// Defaults to 365 days.
  final Duration stalePeriod;

  /// The headers to include in the HTTP request.
  final Map<String, String>? imageHeaders;

  /// Custom [CacheManager] for persistent tile storage.
  static final CacheManager _customCacheManager = CacheManager(
    Config(
      'flutter_map_cached_tiles',
      stalePeriod: const Duration(days: 365),
      maxNrOfCacheObjects: 100000, // Adjust based on expected map size
    ),
  );

  /// A stable key identifying the tileset (e.g. 'google-satellite' or 'osm').
  /// This prevents cache misses when the URL contains volatile session tokens.
  final String? tilesetKey;

  /// Creates a new [CachedTileProvider].
  CachedTileProvider({
    this.stalePeriod = const Duration(days: 365),
    this.imageHeaders,
    this.tilesetKey,
  });

  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) {
    final url = getTileUrl(coordinates, options);
    
    // Generate a stable cache key. If tilesetKey is provided, use it.
    // Otherwise, fallback to the URL without query parameters.
    final String cacheKey;
    if (tilesetKey != null) {
      cacheKey = '$tilesetKey/${coordinates.z}/${coordinates.x}/${coordinates.y}';
    } else {
      cacheKey = url.split('?').first;
    }

    return CachedNetworkImageProvider(
      url,
      headers: imageHeaders ?? headers,
      cacheManager: _customCacheManager,
      cacheKey: cacheKey,
    );
  }
}
