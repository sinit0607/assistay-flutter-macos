import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/services.dart' show PlatformException;
import 'package:sensors_plus/sensors_plus.dart';
import 'package:proximity_sensor/proximity_sensor.dart';
import 'package:light_sensor/light_sensor.dart';
import 'package:geolocator/geolocator.dart';

/// Shares one in-flight Geolocator.requestPermission() among concurrent
/// callers. Invoking requestPermission while another call is running throws a
/// PermissionRequestInProgressException (Android) / "A request for location
/// permissions is already running" (iOS). A page with several sensor reads
/// fires their preflights in parallel, so every caller awaits the SAME dialog
/// outcome instead of the extra callers failing.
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

/// A single sensor reading. Different sensors expose different fields, all
/// carried in [values]:
///   Accelerometer / Gyroscope / Magnetometer -> {x, y, z}
///   Barometer   -> {pressure}   (hPa)
///   Proximity   -> {near}       (bool)
///   Light       -> {lux}        (int, Android only)
///   GPS         -> {latitude, longitude, accuracy}
class SensorReading {
  final Map<String, dynamic> values;
  SensorReading(this.values);

  Map<String, dynamic> toMap() => values;

  // Back-compat convenience getters for the motion sensors.
  double get x => (values['x'] as num?)?.toDouble() ?? 0;
  double get y => (values['y'] as num?)?.toDouble() ?? 0;
  double get z => (values['z'] as num?)?.toDouble() ?? 0;

  @override
  String toString() =>
      values.entries.map((e) => '${e.key}: ${e.value}').join(', ');
}

/// Result of a sensor read. [reading] is the single reading, or the last one
/// seen when a "Continuous" stream ends.
class SensorResult {
  final bool ok;
  final SensorReading? reading;
  final String? error;
  const SensorResult({required this.ok, this.reading, this.error});
}

/// Read Sensor Data (Hardware & Sensors · HW-003). Reads a sensor once
/// ("Single Reading") or as a throttled stream for [durationSec] seconds
/// ("Continuous").
///
///   sensor            "Accelerometer" | "Gyroscope" | "Magnetometer" |
///                     "Barometer" | "Proximity" | "Light" | "GPS"
///   readMode          "Single Reading" | "Continuous"
///   durationSec       seconds a Continuous stream runs before it auto-stops
///   updateIntervalMs  Continuous: min ms between readings (throttle); also the
///                     motion-sensor sampling period
///   onReading(r)      Continuous: per-reading callback
///   onSuccess(r)      the single reading, or the last one when a stream ends
Future<SensorResult> qReadSensorData({
  String sensor = 'Accelerometer',
  String readMode = 'Single Reading',
  int durationSec = 10,
  int updateIntervalMs = 100,
  void Function(SensorReading reading)? onReading,
  void Function(SensorReading reading)? onSuccess,
  void Function(String message)? onError,
}) async {
  final s = sensor.toLowerCase();

  // Preflight: platform gates, hardware availability and (for GPS) permission.
  final preflightError = await _preflight(s);
  if (preflightError != null) {
    onError?.call(preflightError);
    return SensorResult(ok: false, error: preflightError);
  }

  final period =
      Duration(milliseconds: updateIntervalMs > 0 ? updateIntervalMs : 100);
  final stream = _streamFor(s, period);
  if (stream == null) {
    final msg = '$sensor is not supported in this build.';
    onError?.call(msg);
    return SensorResult(ok: false, error: msg);
  }

  final bool single = readMode.toLowerCase().contains('single');
  final int duration = durationSec > 0 ? durationSec : 10;
  final completer = Completer<SensorResult>();
  StreamSubscription<SensorReading>? sub;
  Timer? timer;
  SensorReading? last;
  var lastEmitMs = 0;

  // Single terminal path: cancel the subscription + timer, then complete once.
  // sub.cancel() can throw PlatformException on some plugins (light_sensor
  // throws "No active stream to cancel" when the native side has already
  // disposed the stream). Swallow it — we are tearing down anyway and the
  // exception would surface as an unhandled stream error.
  void complete(SensorResult result) {
    timer?.cancel();
    try {
      sub?.cancel();
    } catch (_) {
      // Best-effort cancellation. The stream is going away regardless.
    }
    if (!completer.isCompleted) completer.complete(result);
  }

  // Fired when a single read times out, a continuous window ends, or the stream
  // ends — so the Future ALWAYS resolves instead of hanging on a stream that
  // never emits (GPS with no fix, proximity on a device without the sensor).
  void finishOrTimeout() {
    if (last != null) {
      onSuccess?.call(last!);
      complete(SensorResult(ok: true, reading: last));
    } else {
      final msg = single
          ? 'No sensor reading within ${duration}s.'
          : 'No sensor reading captured.';
      onError?.call(msg);
      complete(SensorResult(ok: false, error: msg));
    }
  }

  try {
    sub = stream.listen(
      (reading) {
        if (single) {
          onSuccess?.call(reading);
          complete(SensorResult(ok: true, reading: reading));
          return;
        }
        final now = DateTime.now().millisecondsSinceEpoch;
        if (updateIntervalMs <= 0 || now - lastEmitMs >= updateIntervalMs) {
          lastEmitMs = now;
          last = reading;
          onReading?.call(reading);
        }
      },
      onError: (Object e) {
        onError?.call(e.toString());
        complete(SensorResult(ok: false, error: e.toString()));
      },
      onDone: finishOrTimeout,
      cancelOnError: true,
    );

    // Always arm a timer: for continuous it's the read window; for single it's
    // a timeout guard so a never-emitting stream can't hang the Future forever.
    timer = Timer(Duration(seconds: duration), finishOrTimeout);
  } catch (e) {
    onError?.call(e.toString());
    complete(SensorResult(ok: false, error: e.toString()));
  }
  return completer.future;
}

/// Platform / availability / permission checks. Returns an error message when
/// the sensor can't be read, or null when it's good to go.
Future<String?> _preflight(String s) async {
  if (s.contains('light')) {
    // iOS/desktop/web have no public ambient-light API in this plugin.
    if (!Platform.isAndroid) {
      return 'The light sensor is only available on Android.';
    }
    try {
      if (!await LightSensor.hasSensor()) {
        return 'No ambient-light sensor on this device.';
      }
    } catch (_) {
      return 'No ambient-light sensor on this device.';
    }
    return null;
  }
  if (s.contains('prox')) {
    try {
      if (!await ProximitySensor.isProximitySensorAvailable()) {
        return 'No proximity sensor on this device.';
      }
    } catch (_) {
      // Some platforms don't implement the availability check; proceed anyway.
    }
    return null;
  }
  if (s.contains('barometer') || s.contains('pressure')) {
    // The sensors_plus barometer stream has no hasSensor() API. Subscribe
    // briefly to detect availability: the first emission arrives instantly
    // when the sensor is present, and the platform sends
    // PlatformException(UNAVAILABLE) when it is not (e.g. iOS Simulator,
    // devices without a barometer). The probe subscription is always
    // cancelled before returning so we never leak a duplicate stream when
    // the caller then re-subscribes.
    StreamSubscription<BarometerEvent>? probe;
    Timer? timeout;
    try {
      final completer = Completer<String?>();
      probe = barometerEventStream(
        samplingPeriod: const Duration(milliseconds: 100),
      ).listen(
        (event) {
          if (!completer.isCompleted) completer.complete(null);
        },
        onError: (Object e) {
          if (!completer.isCompleted) {
            if (e is PlatformException && e.code == 'UNAVAILABLE') {
              completer.complete('Barometer is not available on this device.');
            } else {
              completer.complete(
                'Barometer error: ${e is PlatformException ? (e.message ?? e.code) : e.toString()}',
              );
            }
          }
        },
        cancelOnError: true,
      );
      timeout = Timer(const Duration(seconds: 2), () {
        if (!completer.isCompleted) {
          completer.complete(
            'Barometer sensor timed out. It may not be available on this device.',
          );
        }
      });
      return await completer.future;
    } finally {
      timeout?.cancel();
      try {
        await probe?.cancel();
      } catch (_) {
        // Some plugins throw on early cancellation (e.g. light_sensor
        // "No active stream to cancel"). The probe is best-effort.
      }
    }
  }
  if (s.contains('gps') || s.contains('location')) {
    // Ask for the app permission FIRST — the permission dialog can be shown
    // even while the device's location toggle is off, so the user is always
    // prompted instead of just seeing a "disabled" error.
    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      // Concurrent preflights all await the same permission dialog — see
      // _requestLocationPermissionOnce.
      try {
        perm = await _requestLocationPermissionOnce();
      } catch (e) {
        // e.g. permissions missing from the manifest, or a device policy —
        // surface as a sensor error instead of an unhandled exception.
        return 'Location permission request failed: $e';
      }
    }
    if (perm == LocationPermission.deniedForever) {
      // The system dialog can no longer be shown — open the app's settings
      // page so the user can enable the permission there.
      await Geolocator.openAppSettings();
      return 'Location permission is permanently denied. Enable it in App '
          'Settings, then try again.';
    }
    if (perm == LocationPermission.denied) {
      return 'Location permission denied.';
    }
    if (!await Geolocator.isLocationServiceEnabled()) {
      // Permission granted but the device-level location toggle is OFF —
      // take the user straight to the system location settings to turn it on.
      await Geolocator.openLocationSettings();
      if (!await Geolocator.isLocationServiceEnabled()) {
        return 'Location is turned off. Enable it in the settings screen that '
            'just opened, then try again.';
      }
    }
    return null;
  }
  return null;
}

/// Map a CMS sensor name to a reading stream. Returns null for unknown sensors.
Stream<SensorReading>? _streamFor(String s, Duration period) {
  if (s.contains('accel')) {
    return accelerometerEventStream(samplingPeriod: period)
        .map((e) => SensorReading({'x': e.x, 'y': e.y, 'z': e.z}));
  }
  if (s.contains('gyro')) {
    return gyroscopeEventStream(samplingPeriod: period)
        .map((e) => SensorReading({'x': e.x, 'y': e.y, 'z': e.z}));
  }
  if (s.contains('magnet')) {
    return magnetometerEventStream(samplingPeriod: period)
        .map((e) => SensorReading({'x': e.x, 'y': e.y, 'z': e.z}));
  }
  if (s.contains('barometer') || s.contains('pressure')) {
    return barometerEventStream(samplingPeriod: period)
        .map((e) => SensorReading({'pressure': e.pressure}));
  }
  if (s.contains('prox')) {
    return ProximitySensor.events.map((e) => SensorReading({'near': e > 0}));
  }
  if (s.contains('light')) {
    return LightSensor.luxStream().map((lux) => SensorReading({'lux': lux}));
  }
  if (s.contains('gps') || s.contains('location')) {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    ).map((p) => SensorReading({
          'latitude': p.latitude,
          'longitude': p.longitude,
          'accuracy': p.accuracy,
        }));
  }
  return null;
}
