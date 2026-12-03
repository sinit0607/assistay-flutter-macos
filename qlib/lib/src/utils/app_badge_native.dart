import 'package:app_badge_plus/app_badge_plus.dart';
import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform;
import 'package:permission_handler/permission_handler.dart';

/// Applies [target] (0 clears) with app_badge_plus. Returns null on success or a
/// message describing why it could not be applied.
Future<String?> setBadge(int target) async {
  final platform = defaultTargetPlatform;
  final isMobile =
      platform == TargetPlatform.android || platform == TargetPlatform.iOS;
  if (!isMobile && platform != TargetPlatform.macOS) {
    return 'App badges are only available on Android, iOS and macOS.';
  }

  try {
    if (!await AppBadgePlus.isSupported()) {
      return "This launcher doesn't support app badges.";
    }

    // Both iOS and Android 13+ only show a badge for apps the user allowed to
    // notify, and app_badge_plus does not ask. Clearing needs no permission.
    if (target > 0 && isMobile) {
      final status = await Permission.notification.request();
      if (!status.isGranted && !status.isProvisional) {
        return 'Notification permission is needed to show an app badge.';
      }
    }

    await AppBadgePlus.updateBadge(target);
    return null;
  } catch (e) {
    return 'Could not set the app badge: $e';
  }
}
