import 'package:flutter/foundation.dart' show debugPrint;

import 'app_badge_native.dart'
    if (dart.library.js_interop) 'app_badge_web.dart' as platform;

/// The number the badge ends up showing: [clearBadge] or a count of zero or less
/// clears it (0), anything else is shown as given. Same rule as the ReactJS util.
int qAppBadgeTarget(int count, bool clearBadge) =>
    clearBadge || count <= 0 ? 0 : count;

/// Set App Badge Count (Device & Platform · DP-005).
///
/// Sets or clears the number on the app icon:
///   Android  launcher badge (ShortcutBadger-style launchers, and the notification
///            dot on others); Android 13+ needs notification permission first
///   iOS      the icon badge; iOS needs notification permission first
///   macOS    the dock badge
///   web      the Badging API (`navigator.setAppBadge`) — only in an installed PWA
///            on a browser that supports it
/// Asking for a non-zero badge requests that notification permission when the
/// platform needs it; clearing never does.
///
/// Returns true once the badge was applied, calling [onSuccess] with the value
/// shown. Every failure — unsupported platform or launcher, permission denied —
/// goes to [onError] when one is given and to the console otherwise, and returns
/// false.
Future<bool> qSetAppBadgeCount({
  int count = 0,
  bool clearBadge = false,
  void Function(int shown)? onSuccess,
  void Function(String message)? onError,
}) async {
  final target = qAppBadgeTarget(count, clearBadge);
  final error = await platform.setBadge(target);
  if (error != null) {
    if (onError != null) {
      onError(error);
    } else {
      debugPrint('qSetAppBadgeCount: $error');
    }
    return false;
  }
  onSuccess?.call(target);
  return true;
}
