import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

/// Builds tile layer URLs using Google Maps Tile API.
/// Sessions are cached per map type and styles, and persisted across app restarts.
class QMapTileUrlBuilder {
  QMapTileUrlBuilder._();

  static String _webApiKey = '';
  static String _androidApiKey = '';
  static String _iosApiKey = '';
  static String _fallbackApiKey = '';

  /// Configures platform-specific Google Maps API keys from project settings.
  /// If a key is provided for only some platforms, the first non-empty key is
  /// assigned as the fallback for all other platforms (including desktop).
  static void configureApiKeys({
    String webKey = '',
    String androidKey = '',
    String iosKey = '',
  }) {
    final w = webKey.trim();
    final a = androidKey.trim();
    final i = iosKey.trim();
    final fallback = w.isNotEmpty ? w : (a.isNotEmpty ? a : i);
    _webApiKey = w.isNotEmpty ? w : fallback;
    _androidApiKey = a.isNotEmpty ? a : fallback;
    _iosApiKey = i.isNotEmpty ? i : fallback;
  }

  /// Active Google API key for the current platform.
  /// Returns [_fallbackApiKey] if explicitly assigned, otherwise selects
  /// `webKey`, `androidKey`, or `iosKey` based on the runtime platform.
  static String get googleApiKey {
    if (_fallbackApiKey.isNotEmpty) return _fallbackApiKey;
    if (kIsWeb) return _webApiKey;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return _androidApiKey;
      case TargetPlatform.iOS:
        return _iosApiKey;
      default:
        if (_webApiKey.isNotEmpty) return _webApiKey;
        if (_androidApiKey.isNotEmpty) return _androidApiKey;
        return _iosApiKey;
    }
  }

  /// Sets a fallback Google API key directly.
  static set googleApiKey(String value) {
    _fallbackApiKey = value.trim();
  }

  /// True when Google API key is configured. When false, use free tiles (e.g. OSM).
  static bool get hasGoogleApiKey {
    final has = (googleApiKey).trim().isNotEmpty;
    if (kDebugMode && !has) {
      debugPrint('QMapTileUrlBuilder.hasGoogleApiKey is FALSE. Key: "$googleApiKey"');
    }
    return has;
  }

  static const _createSessionUrl =
      'https://tile.googleapis.com/v1/createSession';
  static const _tileBaseUrl = 'https://tile.googleapis.com/v1/2dtiles';
  static const _expiryBufferSec = 300; // Refresh 5 min before expiry
  static const _prefsKey = 'q_map_sessions';

  static final Map<String, _CachedSession> _sessionCache = {};
  static final Map<String, Future<String?>> _pendingFetches = {};
  static bool _isLoaded = false;
  static Future<void>? _initFuture;

  /// Initializes the session cache from persistent storage.
  static Future<void> init() async {
    if (_isLoaded) return;
    return _initFuture ??= _doInit();
  }

  static Future<void> _doInit() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonStr = prefs.getString(_prefsKey);
      if (jsonStr != null) {
        final data = jsonDecode(jsonStr) as Map<String, dynamic>;
        data.forEach((key, value) {
          final session = _CachedSession.fromJson(value as Map<String, dynamic>);
          final nowSec = DateTime.now().millisecondsSinceEpoch ~/ 1000;
          if (session.expiresAtSec > nowSec + _expiryBufferSec) {
            _sessionCache[key] = session;
            if (kDebugMode) {
              final remaining = (session.expiresAtSec - nowSec) / 3600;
              print('QMap: Loaded cached session for "$key". Expires in ${remaining.toStringAsFixed(1)} hours.');
            }
          } else if (kDebugMode) {
            print('QMap: Cached session for "$key" has expired.');
          }
        });
      }
    } catch (e) {
      if (kDebugMode) {
        print('QMapTileUrlBuilder: Failed to load sessions: $e');
      }
    }
    _isLoaded = true;
  }


  /// Persists the current valid sessions to storage.
  static Future<void> _persist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = <String, dynamic>{};
      _sessionCache.forEach((key, value) {
        final nowSec = DateTime.now().millisecondsSinceEpoch ~/ 1000;
        if (value.expiresAtSec > nowSec + _expiryBufferSec) {
          data[key] = value.toJson();
        }
      });
      await prefs.setString(_prefsKey, jsonEncode(data));
    } catch (e) {
      debugPrint('QMapTileUrlBuilder: Failed to persist sessions: $e');
    }
  }

  /// Returns cached session synchronously if valid. Null if not cached or expired.
  static String? getSessionSync(String mapType, {List<Map<String, dynamic>>? styles}) {
    if (!hasGoogleApiKey) return null;
    final key = _getCacheKey(mapType, styles);
    final cached = _sessionCache[key];
    if (cached == null) return null;
    final nowSec = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    if (cached.expiresAtSec - _expiryBufferSec <= nowSec) return null;
    return cached.sessionId;
  }

  /// Gets session from cache or creates one. Only calls API when expired.
  static Future<String?> getOrCreateSession(String mapType, {List<Map<String, dynamic>>? styles}) async {
    if (!hasGoogleApiKey) return null;
    await init(); // Ensure loaded
    
    final key = _getCacheKey(mapType, styles);
    final sync = getSessionSync(mapType, styles: styles);
    if (sync != null) return sync;

    final pending = _pendingFetches[key];
    if (pending != null) return pending;

    final future = _createAndCacheSession(mapType, styles: styles);
    _pendingFetches[key] = future;
    try {
      final session = await future;
      return session;
    } finally {
      _pendingFetches.remove(key);
    }
  }

  static Future<String?> _createAndCacheSession(String mapType, {List<Map<String, dynamic>>? styles}) async {
    final result = await _createSessionWithExpiry(mapType, styles: styles);
    if (result == null) return null;
    
    final key = _getCacheKey(mapType, styles);
    final cached = _CachedSession(
      sessionId: result.session,
      expiresAtSec: result.expiresAtSec,
    );
    _sessionCache[key] = cached;
    _persist(); // Save to storage
    return result.session;
  }

  static Future<({String session, int expiresAtSec})?> _createSessionWithExpiry(
      String mapType, {List<Map<String, dynamic>>? styles}) async {
    final apiKey = googleApiKey;
    if (apiKey.isEmpty) return null;

    final uri = Uri.parse('$_createSessionUrl?key=$apiKey');
    final body = _buildSessionBody(mapType, styles: styles);

    try {
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>?;
        final session = json?['session'] as String?;
        if (session == null || session.isEmpty) return null;
        final expiryStr = json?['expiry'];
        final nowSec = DateTime.now().millisecondsSinceEpoch ~/ 1000;
        final expiresAtSec = expiryStr != null
            ? (int.tryParse(expiryStr.toString()) ?? nowSec + 1209600)
            : nowSec + 1209600;
        return (session: session, expiresAtSec: expiresAtSec);
      } else {
        debugPrint('QMap: Session creation failed. Status: ${response.statusCode}, Body: ${response.body}');
      }
    } catch (e) {
      debugPrint('QMap: Exception during session creation: $e');
    }
    return null;
  }

  static Map<String, dynamic> _buildSessionBody(String mapType, {List<Map<String, dynamic>>? styles}) {
    final config = _normalizeMapType(mapType);
    final body = <String, dynamic>{
      'mapType': config.googleMapType,
      'language': 'en-US',
      'region': 'US',
    };
    if (config.layerTypes != null) {
      body['layerTypes'] = config.layerTypes;
    }
    if (config.overlay != null) {
      body['overlay'] = config.overlay;
    }
    if (styles != null && styles.isNotEmpty) {
      body['styles'] = styles;
    }
    return body;
  }

  static String _getCacheKey(String mapType, List<Map<String, dynamic>>? styles) {
    final baseKey = mapType.toLowerCase();
    if (styles == null || styles.isEmpty) return baseKey;
    // Simple way to hash styles: sort and stringify if needed, but for now jsonEncode is enough.
    return '$baseKey:${jsonEncode(styles).hashCode}';
  }

  static _MapTypeConfig _normalizeMapType(String mapType) {
    switch (mapType.toLowerCase()) {
      case 'satellite':
        return _MapTypeConfig(googleMapType: 'satellite');
      case 'terrain':
        return _MapTypeConfig(
          googleMapType: 'terrain',
          layerTypes: ['layerRoadmap'],
        );
      case 'hybrid':
        return _MapTypeConfig(
          googleMapType: 'satellite',
          layerTypes: ['layerRoadmap'],
          overlay: false,
        );
      case 'normal':
      case 'default':
      default:
        return _MapTypeConfig(googleMapType: 'roadmap');
    }
  }

  /// Returns the 2dtiles URL template with session.
  static String? buildTileUrl(String session) {
    final apiKey = googleApiKey;
    return '$_tileBaseUrl/{z}/{x}/{y}?session=$session&key=$apiKey';
  }

  /// Free tile config when Google API key is empty.
  static ({String urlTemplate, List<String>? subdomains}) getFreeTileConfig(
      String mapType) {
    final mt = mapType.toLowerCase();
    switch (mt) {
      case 'satellite':
        return (
          urlTemplate:
              'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
          subdomains: [],
        );
      case 'terrain':
        return (
          urlTemplate: 'https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png',
          subdomains: ['a', 'b', 'c'],
        );
      case 'hybrid':
        return (
          urlTemplate:
              'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
          subdomains: [],
        );
      default:
        return (
          urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
          subdomains: ['a', 'b', 'c'],
        );
    }
  }

  /// Overlay tile config for hybrid only.
  static ({String urlTemplate, List<String>? subdomains})? getFreeTileOverlayConfig(
      String mapType) {
    if (mapType.toLowerCase() != 'hybrid') return null;
    return (
      urlTemplate:
          'https://server.arcgisonline.com/ArcGIS/rest/services/Reference/World_Transportation/MapServer/tile/{z}/{y}/{x}',
      subdomains: null,
    );
  }
}

class _CachedSession {
  final String sessionId;
  final int expiresAtSec;

  _CachedSession({required this.sessionId, required this.expiresAtSec});

  Map<String, dynamic> toJson() => {
    'sessionId': sessionId,
    'expiresAtSec': expiresAtSec,
  };

  factory _CachedSession.fromJson(Map<String, dynamic> json) => _CachedSession(
    sessionId: json['sessionId'] as String,
    expiresAtSec: json['expiresAtSec'] as int,
  );
}

class _MapTypeConfig {
  final String googleMapType;
  final List<String>? layerTypes;
  final bool? overlay;

  _MapTypeConfig({
    required this.googleMapType,
    this.layerTypes,
    this.overlay,
  });
}
