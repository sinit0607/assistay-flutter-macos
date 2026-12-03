import 'package:flutter/foundation.dart' show ValueNotifier, kIsWeb;
import 'package:geolocator/geolocator.dart';

/// Get Current Location (CMS DP-013). One-time GPS fix returning
/// {lat, lng, accuracy, altitude, speed, timestamp} — works on mobile
/// (geolocator native) and web (navigator.geolocation under the hood).

/// The last fetched location (the CMS "Store Location In" value). Held in
/// qlib — not the AppBloc, which the export regenerates from templates — so
/// any widget can bind it with ValueListenableBuilder.
final ValueNotifier<Map<String, dynamic>?> currentLocation =
    ValueNotifier<Map<String, dynamic>?>(null);

/// True while a location fetch is running (the CMS "Show Loading While
/// Fetching" binding target). Only raised when the action's showLoading
/// toggle is on.
final ValueNotifier<bool> locationFetching = ValueNotifier<bool>(false);

/// The CMS "Loading Message" for the current fetch (bind next to
/// [locationFetching]).
final ValueNotifier<String> locationLoadingMessage =
    ValueNotifier<String>('Getting your location...');

/// Shares one in-flight Geolocator.requestPermission() among concurrent
/// callers — overlapping requests throw a PermissionRequestInProgress
/// exception on both platforms.
Future<LocationPermission>? _permissionRequest;

Future<LocationPermission> _requestLocationPermissionOnce() {
  final inFlight = _permissionRequest;
  if (inFlight != null) return inFlight;
  final request = Geolocator.requestPermission().whenComplete(() {
    _permissionRequest = null;
  });
  _permissionRequest = request;
  return request;
}

/// CMS "Accuracy" dropdown to the geolocator enum. The CMS offers exactly:
///   Low (IP)       -> LocationAccuracy.low     (~km, low power / IP-level)
///   Medium (WiFi)  -> LocationAccuracy.medium  (~100 m, balanced / WiFi)
///   High (GPS)     -> LocationAccuracy.high    (GPS)
///   Best           -> LocationAccuracy.best    (highest available)
/// Keyword-matched (incl. the IP/WiFi/GPS hints) so minor label edits in the
/// CMS keep resolving; unknown values fall back to high. Shared with Background
/// Location Tracking, which takes the same accuracy labels.
LocationAccuracy locationAccuracyFor(String accuracy) {
  final a = accuracy.toLowerCase();
  if (a.contains('best')) return LocationAccuracy.best;
  if (a.contains('high') || a.contains('gps')) return LocationAccuracy.high;
  if (a.contains('medium') || a.contains('wifi') || a.contains('balanced')) {
    return LocationAccuracy.medium;
  }
  if (a.contains('low') || a.contains('ip')) return LocationAccuracy.low;
  return LocationAccuracy.high;
}

Map<String, dynamic> locationToMap(Position p) => <String, dynamic>{
      'lat': p.latitude,
      'lng': p.longitude,
      'accuracy': p.accuracy,
      'altitude': p.altitude,
      'speed': p.speed,
      'timestamp': p.timestamp.toIso8601String(),
    };

/// Permission + service preflight. Every failure path leads the user to the
/// screen that fixes it: the permission dialog shows first (it works even
/// while the device's location toggle is off), deniedForever opens the app's
/// settings page, and a disabled location toggle opens the system location
/// settings.
Future<String?> _preflight() async {
  var perm = await Geolocator.checkPermission();
  if (perm == LocationPermission.denied) {
    try {
      perm = await _requestLocationPermissionOnce();
    } catch (e) {
      return 'Location permission request failed: $e';
    }
  }
  if (perm == LocationPermission.deniedForever) {
    await Geolocator.openAppSettings();
    return 'Location permission is permanently denied. Enable it in App '
        'Settings, then try again.';
  }
  if (perm == LocationPermission.denied) {
    return 'Location permission denied.';
  }
  if (!await Geolocator.isLocationServiceEnabled()) {
    if (!kIsWeb) await Geolocator.openLocationSettings();
    return 'Location is turned off. Enable it, then try again.';
  }
  return null;
}

/// Get Current Location (DP-013).
///
///   accuracy            CMS "Accuracy" ("High (GPS)" ...)
///   timeoutSec          CMS "Timeout (sec)" — the fetch fails after this long
///   useLastKnown        CMS "Use Last Known (If Available)" — return a cached
///                       fix if it is younger than [lastKnownMaxAgeSec]
///   lastKnownMaxAgeSec  CMS "Max Age of Last Known (sec)"
///
/// The result map ({lat, lng, accuracy, altitude, speed, timestamp}) is stored
/// in [currentLocation] and passed to [onSuccess]; [locationFetching] is true
/// for the duration (bind it for the CMS "Show Loading While Fetching" UI).
Future<Map<String, dynamic>?> qGetCurrentLocation({
  String accuracy = 'High (GPS)',
  int timeoutSec = 15,
  bool useLastKnown = true,
  int lastKnownMaxAgeSec = 300,
  bool showLoading = true,
  String? loadingMessage,
  void Function(Map<String, dynamic> location)? onSuccess,
  void Function(String message)? onError,
}) async {
  if (loadingMessage != null && loadingMessage.isNotEmpty) {
    locationLoadingMessage.value = loadingMessage;
  }
  if (showLoading) locationFetching.value = true;
  try {
    final error = await _preflight();
    if (error != null) {
      onError?.call(error);
      return null;
    }

    // Cached fix first, when allowed and fresh enough. Not supported on web —
    // the call throws there, so it is guarded and best-effort.
    if (useLastKnown && !kIsWeb) {
      try {
        final last = await Geolocator.getLastKnownPosition();
        if (last != null &&
            DateTime.now().difference(last.timestamp).inSeconds <=
                lastKnownMaxAgeSec) {
          final map = locationToMap(last);
          currentLocation.value = map;
          onSuccess?.call(map);
          return map;
        }
      } catch (_) {
        // Fall through to a fresh fix.
      }
    }

    final position = await Geolocator.getCurrentPosition(
      locationSettings: LocationSettings(
        accuracy: locationAccuracyFor(accuracy),
        timeLimit: Duration(seconds: timeoutSec > 0 ? timeoutSec : 15),
      ),
    );
    final map = locationToMap(position);
    currentLocation.value = map;
    onSuccess?.call(map);
    return map;
  } catch (e) {
    onError?.call('Could not get location: $e');
    return null;
  } finally {
    locationFetching.value = false;
  }
}
