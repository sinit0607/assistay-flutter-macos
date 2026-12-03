import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

/// Web side of Request Notification Permission. The browser owns the prompt —
/// there is no provisional/critical/channel concept, and a denial cannot be
/// told apart from a permanent one.
bool _supported() => web.window.has('Notification');

/// "granted" | "denied" | "prompt" | "unsupported".
String currentWebNotificationPermission() {
  if (!_supported()) return 'unsupported';
  final permission = web.Notification.permission;
  return permission == 'default' ? 'prompt' : permission;
}

Future<String> requestWebNotificationPermission() async {
  if (!_supported()) return 'unsupported';
  // Browsers only honour this from a user gesture, which is where CMS actions
  // run; outside one the promise resolves straight to the current value.
  final result = await web.Notification.requestPermission().toDart;
  final permission = result.toDart;
  return permission == 'default' ? 'prompt' : permission;
}
