import 'dart:async';

import 'package:flutter/foundation.dart'
    show ValueNotifier, debugPrint, defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

import 'q_get_current_location.dart'
    show locationAccuracyFor, locationToMap, qGetCurrentLocation;

/// The most recent position from background tracking, in the same shape as
/// [currentLocation]: {lat, lng, accuracy, altitude, speed, timestamp}. Held in
/// qlib rather than the AppBloc, which the export regenerates.
final ValueNotifier<Map<String, dynamic>?> backgroundLocation =
    ValueNotifier<Map<String, dynamic>?>(null);

/// True while tracking is running, for pages that show a tracking indicator.
final ValueNotifier<bool> backgroundLocationTracking = ValueNotifier<bool>(false);

StreamSubscription<Position>? _subscription;

/// Background Location Tracking (Device & Platform · DP-014).
///
/// Streams position updates and keeps them coming while the app is in the
/// background: Android runs a foreground service (hence the persistent
/// notification the OS requires), iOS enables background location updates.
///
///   accuracy                   the same labels as Get Current Location —
///                              Low (IP) / Medium (WiFi) / High (GPS) / Best
///   distanceFilterMeters       ignore moves smaller than this
///   intervalMs                 Android: how often to ask for a fix
///   showPersistentNotification Android: without it the OS stops the service
///                              once the app leaves the foreground
///   notificationTitle/Body     what that notification says
///
/// Returns true once tracking has started. The web and desktop have no
/// background location, so there (like the ReactJS util) it reads the position
/// once instead, hands it to [onLocation] and returns true; with
/// [fallbackToCurrentLocation] off it says so and returns false. Every failure
/// goes to [onError] when one is given, and to the console otherwise, so a
/// silent no-op is never the only clue.
Future<bool> qStartBackgroundLocation({
  String accuracy = 'High',
  int distanceFilterMeters = 10,
  int intervalMs = 5000,
  bool showPersistentNotification = true,
  String notificationTitle = '',
  String notificationBody = '',
  bool fallbackToCurrentLocation = true,
  void Function(Map<String, dynamic> location)? onLocation,
  void Function(String message)? onError,
}) async {
  // The CMS action supplies no onError, so anything not surfaced here is lost.
  void report(String message) {
    if (onError != null) {
      onError(message);
      return;
    }
    debugPrint('qStartBackgroundLocation: $message');
  }

  final isAndroid = !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
  final isApple = !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  if (!isAndroid && !isApple) {
    if (!fallbackToCurrentLocation) {
      report('Background location tracking is only available on Android and iOS.');
      return false;
    }
    // One read, in place of a stream a browser could not keep alive anyway.
    final location = await qGetCurrentLocation(
      accuracy: accuracy,
      showLoading: false,
      onError: report,
    );
    if (location == null) return false;
    backgroundLocation.value = location;
    onLocation?.call(location);
    return true;
  }

  try {
    if (!await Geolocator.isLocationServiceEnabled()) {
      report('Location is turned off on this device.');
      return false;
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      report('Location permission was denied.');
      return false;
    }

    // Android grants location to a foreground service under while-in-use, so
    // the persistent notification is what keeps tracking alive — no "Always"
    // needed. Without that notification there is no service, and updates only
    // continue in the background with ACCESS_BACKGROUND_LOCATION, which Android
    // 11+ will only grant from its settings screen.
    if (isAndroid &&
        !showPersistentNotification &&
        permission == LocationPermission.whileInUse) {
      await Permission.locationAlways.request();
    }

    // Android 13+ hides the foreground service's notification unless the app
    // may post notifications. The service still runs without it, but the CMS
    // asked for a visible one — so ask, and carry on either way.
    if (isAndroid && showPersistentNotification) {
      await Permission.notification.request();
    }

    // Restarting replaces the previous stream rather than stacking a second one.
    await _subscription?.cancel();

    _subscription = Geolocator.getPositionStream(
      locationSettings: _settings(
        isAndroid: isAndroid,
        accuracy: accuracy,
        distanceFilterMeters: distanceFilterMeters,
        intervalMs: intervalMs,
        showPersistentNotification: showPersistentNotification,
        notificationTitle: notificationTitle,
        notificationBody: notificationBody,
      ),
    ).listen(
      (position) {
        final map = locationToMap(position);
        backgroundLocation.value = map;
        onLocation?.call(map);
      },
      onError: (Object e) => report('Location tracking stopped: $e'),
    );

    backgroundLocationTracking.value = true;
    return true;
  } catch (e) {
    report('Could not start background location tracking: $e');
    await qStopBackgroundLocation();
    return false;
  }
}

/// Stops tracking and, on Android, takes the persistent notification with it.
Future<void> qStopBackgroundLocation() async {
  await _subscription?.cancel();
  _subscription = null;
  backgroundLocationTracking.value = false;
}

LocationSettings _settings({
  required bool isAndroid,
  required String accuracy,
  required int distanceFilterMeters,
  required int intervalMs,
  required bool showPersistentNotification,
  required String notificationTitle,
  required String notificationBody,
}) {
  final resolved = locationAccuracyFor(accuracy);
  final distance = distanceFilterMeters < 0 ? 0 : distanceFilterMeters;

  if (isAndroid) {
    return AndroidSettings(
      accuracy: resolved,
      distanceFilter: distance,
      intervalDuration: Duration(milliseconds: intervalMs < 0 ? 0 : intervalMs),
      foregroundNotificationConfig: showPersistentNotification
          ? ForegroundNotificationConfig(
              notificationTitle: notificationTitle.trim().isEmpty
                  ? 'Location tracking'
                  : notificationTitle,
              notificationText: notificationBody.trim().isEmpty
                  ? 'Tap to return to the app.'
                  : notificationBody,
              enableWakeLock: true,
            )
          : null,
    );
  }

  return AppleSettings(
    accuracy: resolved,
    distanceFilter: distance,
    allowBackgroundLocationUpdates: true,
    // The blue status-bar pill, so the user can see tracking is running.
    showBackgroundLocationIndicator: true,
    pauseLocationUpdatesAutomatically: false,
  );
}
