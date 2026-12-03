import 'package:flutter/foundation.dart'
    show ValueNotifier, defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

import 'q_permission_rationale.dart';
import 'notification_permission_stub.dart'
    if (dart.library.js_interop) 'notification_permission_web.dart' as platform;

/// The status of the last notification-permission request, for pages that want
/// to show it without going through page state.
final ValueNotifier<String> notificationPermissionStatus =
    ValueNotifier('undetermined');

final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

/// Request Notification Permission (Permissions · PM-004).
///
/// The specialised notification permission: iOS chooses which alert styles to
/// ask for (and can ask quietly), Android 13+ needs the POST_NOTIFICATIONS
/// runtime permission and a channel to post into, and the web has only the
/// browser's own prompt.
///
///   provisional        iOS: deliver quietly to Notification Centre without
///                      prompting; the user promotes it later
///   critical           iOS: bypass Do Not Disturb — needs an Apple entitlement,
///                      and is refused without one
///   sound/badge/banner iOS: which alert styles to ask for
///   channelId/Name     Android 8+: the channel notifications are posted to
///   importance         Android channel importance: Max/High/Default/Low/Min
///   showRationaleFirst explain why before the OS prompt, which the user can
///                      only answer once; off by default, like the CMS toggle.
///                      The panel has no fields for the rationale's wording, so
///                      the defaults below are what it shows.
///
/// Returns one of: granted · provisional · denied · permanentlyDenied ·
/// restricted · limited · dismissed (rationale declined) · prompt (web, not yet
/// asked) · unsupported.
Future<String> qRequestNotificationPermission({
  bool provisional = false,
  bool critical = false,
  bool sound = true,
  bool badge = true,
  bool banner = true,
  String channelId = 'general',
  String channelName = '',
  String importance = 'High',
  bool showRationaleFirst = false,
  String rationaleTitle = 'Stay Updated',
  String rationaleMessage =
      'Get notified about orders, promotions, and alerts.',
  String rationaleIcon = '🔔',
  void Function(String status)? onStatus,
  void Function(String message)? onError,
}) async {
  try {
    // Already answered favourably: no prompt to show, so no rationale either.
    final existing = await _currentStatus();
    if (existing == 'granted' || existing == 'provisional') {
      return _settle(existing, onStatus);
    }

    if (showRationaleFirst) {
      final proceed = await qShowPermissionRationale(
        title: rationaleTitle,
        message: rationaleMessage,
        icon: rationaleIcon,
      );
      if (!proceed) return _settle('dismissed', onStatus);
    }

    if (kIsWeb) {
      return _settle(await platform.requestWebNotificationPermission(), onStatus);
    }

    if (defaultTargetPlatform == TargetPlatform.android) {
      // The channel has to exist before anything can be posted to it; creating
      // it is harmless on Android 7 and below, where channels are ignored.
      if (channelId.trim().isNotEmpty) {
        await _plugin
            .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin>()
            ?.createNotificationChannel(
              AndroidNotificationChannel(
                channelId.trim(),
                channelName.trim().isEmpty ? channelId.trim() : channelName.trim(),
                importance: _importance(importance),
              ),
            );
      }
      await _plugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      await _plugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(
            alert: banner,
            badge: badge,
            sound: sound,
            provisional: provisional,
            critical: critical,
          );
    } else if (defaultTargetPlatform == TargetPlatform.macOS) {
      await _plugin
          .resolvePlatformSpecificImplementation<
              MacOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(
            alert: banner,
            badge: badge,
            sound: sound,
            provisional: provisional,
            critical: critical,
          );
    } else {
      await Permission.notification.request();
    }

    return _settle(await _currentStatus(), onStatus);
  } catch (e) {
    onError?.call('Could not request notification permission: $e');
    return _settle('denied', onStatus);
  }
}

/// The current status without prompting — the same values the request returns.
Future<String> qNotificationPermissionStatus() async {
  final status = await _currentStatus();
  notificationPermissionStatus.value = status;
  return status;
}

String _settle(String status, void Function(String status)? onStatus) {
  notificationPermissionStatus.value = status;
  onStatus?.call(status);
  return status;
}

Future<String> _currentStatus() async {
  if (kIsWeb) return platform.currentWebNotificationPermission();

  final status = await Permission.notification.status;
  // Ordered so the more specific answers win: provisional and limited are both
  // "granted enough" for iOS to deliver, but the caller may want to tell them
  // apart before deciding what to show.
  if (status.isProvisional) return 'provisional';
  if (status.isLimited) return 'limited';
  if (status.isGranted) return 'granted';
  if (status.isPermanentlyDenied) return 'permanentlyDenied';
  if (status.isRestricted) return 'restricted';
  if (status.isDenied) return 'denied';
  return 'undetermined';
}

Importance _importance(String label) {
  switch (label.trim().toLowerCase()) {
    case 'max':
    case 'urgent':
      return Importance.max;
    case 'high':
      return Importance.high;
    case 'low':
      return Importance.low;
    case 'min':
    case 'none':
      return Importance.min;
    default:
      return Importance.defaultImportance;
  }
}
