import 'dart:js_interop';

import 'package:web/web.dart' as web;

/// Web side of the Local Notification conditional-import pair. Per the CMS
/// reference (DP-010), web uses the basic browser Notification API — the
/// iOS/Android config sections do not apply here.
Future<bool> ensureWebNotificationPermission() async {
  if (web.Notification.permission == 'granted') return true;
  if (web.Notification.permission == 'denied') return false;
  final result = await web.Notification.requestPermission().toDart;
  return result.toDart == 'granted';
}

void showWebNotification(String title, String body, String icon) {
  final options = web.NotificationOptions(body: body);
  if (icon.isNotEmpty) options.icon = icon;
  web.Notification(title, options);
}

/// Image download is a native-only concern (Android BigPicture / iOS
/// attachment need a local file). The web Notification icon takes the URL
/// directly, so there is nothing to download here.
Future<String?> downloadImageToTemp(String url) async => null;
