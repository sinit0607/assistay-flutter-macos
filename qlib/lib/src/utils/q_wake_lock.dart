import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

/// True while the screen is being held awake. Pages can bind to it to show an
/// indicator.
final ValueNotifier<bool> screenAwake = ValueNotifier(false);

/// Add to the generated routes.dart observer list; releases the lock when the
/// page that took it is left ("Release on Page Leave").
final NavigatorObserver qWakeLockRouteObserver = _WakeLockRouteObserver();

Route<dynamic>? _lockedRoute;
bool _releaseOnLeave = true;
Timer? _autoRelease;

/// Screen Wake Lock (Device & Platform · DP-008).
///
/// wakelock_plus covers every target the CMS lists with one call: Android and
/// iOS keep the display on, and the web plugin drives the Screen Wake Lock API
/// (Chrome 84+, Safari 16.4+).
///
///   keepAwake            false releases a lock this page is holding
///   autoReleaseAfterMin  release automatically after N minutes (0 = never)
///   releaseOnPageLeave   release when this page is left
///
/// The web API only grants a lock while the tab is visible and after a user
/// gesture; the browser may drop it on its own, so [onSuccess] reports what
/// the platform actually did rather than what was asked for.
Future<bool> qScreenWakeLock({
  bool keepAwake = true,
  int autoReleaseAfterMin = 0,
  bool releaseOnPageLeave = true,
  void Function(bool awake)? onSuccess,
  void Function(String message)? onError,
}) async {
  try {
    if (!keepAwake) {
      await _release();
      onSuccess?.call(false);
      return true;
    }

    await WakelockPlus.enable();
    _releaseOnLeave = releaseOnPageLeave;
    _lockedRoute = null; // claimed by the observer on the next route change

    _autoRelease?.cancel();
    if (autoReleaseAfterMin > 0) {
      _autoRelease = Timer(Duration(minutes: autoReleaseAfterMin), _release);
    }

    // Report the platform's answer, not the request: the browser can refuse.
    final awake = await WakelockPlus.enabled;
    screenAwake.value = awake;
    onSuccess?.call(awake);
    return awake;
  } catch (e) {
    final msg = 'Could not keep the screen awake: $e';
    onError?.call(msg);
    return false;
  }
}

Future<void> _release() async {
  _autoRelease?.cancel();
  _autoRelease = null;
  _lockedRoute = null;
  try {
    await WakelockPlus.disable();
  } catch (_) {
    // Nothing held the lock, or the platform already dropped it.
  }
  screenAwake.value = false;
}

/// Releases the lock when its page goes away, so a wake lock can never outlive
/// the screen that asked for it.
class _WakeLockRouteObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (screenAwake.value && _lockedRoute == null) _lockedRoute = route;
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _leave(route);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    if (oldRoute != null) _leave(oldRoute);
  }

  void _leave(Route<dynamic> route) {
    if (!_releaseOnLeave || !screenAwake.value) return;
    // Only the page that took the lock may release it.
    if (_lockedRoute != null && !identical(route, _lockedRoute)) return;
    _release();
  }
}
