import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart' show ValueNotifier, debugPrint;

import 'connectivity_ping_native.dart'
    if (dart.library.js_interop) 'connectivity_ping_web.dart' as platform;

/// Reachability probe used when the CMS gives no Ping URL. Answers 204 with an
/// empty body, so it is cheap and unambiguous.
const String qConnectivityDefaultPingUrl =
    'https://clients3.google.com/generate_204';

/// The most recent status from [qCheckConnectivity], `{type, isOnline}`. Held in
/// qlib rather than the AppBloc, which the export regenerates (same convention as
/// `currentLocation`).
final ValueNotifier<Map<String, dynamic>?> connectivityStatus =
    ValueNotifier<Map<String, dynamic>?>(null);

/// The network type the device reports, as a plain label: wifi, cellular,
/// ethernet, vpn, bluetooth, other, or none when there is no connection.
/// connectivity_plus can report several at once (e.g. wifi + vpn); the first
/// real one wins. Written as an if-chain rather than a switch so a type a newer
/// connectivity_plus adds (e.g. satellite) maps to `other` instead of breaking
/// the build.
String qConnectivityType(List<ConnectivityResult> results) {
  for (final r in results) {
    if (r == ConnectivityResult.none) continue;
    if (r == ConnectivityResult.wifi) return 'wifi';
    if (r == ConnectivityResult.mobile) return 'cellular';
    if (r == ConnectivityResult.ethernet) return 'ethernet';
    if (r == ConnectivityResult.vpn) return 'vpn';
    if (r == ConnectivityResult.bluetooth) return 'bluetooth';
    return 'other';
  }
  return 'none';
}

/// A bare host gets https:// (the probe needs a scheme); blank falls back to the
/// default URL.
String qNormalizePingUrl(String raw) {
  final url = raw.trim();
  if (url.isEmpty) return qConnectivityDefaultPingUrl;
  return RegExp(r'^https?://', caseSensitive: false).hasMatch(url)
      ? url
      : 'https://$url';
}

/// The final `{type, isOnline}`: offline reports `none`, and an online device
/// whose type could not be told reports `unknown`.
Map<String, dynamic> qConnectivityResult(String rawType, bool isOnline) {
  final type = isOnline ? (rawType == 'none' ? 'unknown' : rawType) : 'none';
  return {'type': type, 'isOnline': isOnline};
}

/// Check Connectivity (Device & Platform · DP-011).
///
/// Mirrors the ReactJS util: read the network type, and — only when the device
/// says it is connected — ping [pingUrl] so "wifi with no internet" correctly
/// reports `isOnline: false`. Any answer from the server counts as reachable; a
/// refusal, DNS failure or [timeoutMs] expiry counts as offline. With
/// [verifyReachable] false (the CMS "Verify Internet Reachable" switched off) no
/// ping is made and `isOnline` simply means the device reports a network.
///
/// Returns `{type, isOnline}` (also published on [connectivityStatus]), or null
/// when the check itself failed, after calling [onError].
Future<Map<String, dynamic>?> qCheckConnectivity({
  String pingUrl = '',
  int timeoutMs = 5000,
  bool verifyReachable = true,
  void Function(Map<String, dynamic> status)? onSuccess,
  void Function(String message)? onError,
}) async {
  try {
    final results = await Connectivity().checkConnectivity();
    final rawType = qConnectivityType(results);

    var isOnline = rawType != 'none';
    if (isOnline && verifyReachable) {
      isOnline = await platform.pingReachable(
        qNormalizePingUrl(pingUrl),
        Duration(milliseconds: timeoutMs > 0 ? timeoutMs : 5000),
      );
    }

    final status = qConnectivityResult(rawType, isOnline);
    connectivityStatus.value = status;
    onSuccess?.call(status);
    return status;
  } catch (e) {
    final message = 'Could not check connectivity: $e';
    if (onError != null) {
      onError(message);
    } else {
      debugPrint('qCheckConnectivity: $message');
    }
    return null;
  }
}
