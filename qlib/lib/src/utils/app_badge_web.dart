import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

/// Applies [target] (0 clears) with the Badging API, like the ReactJS util.
/// Returns null on success or a message describing why it could not be applied.
Future<String?> setBadge(int target) async {
  const unsupported = "The App Badge API isn't supported (needs an installed PWA).";
  final nav = web.window.navigator as JSObject;
  final method = target <= 0 ? 'clearAppBadge' : 'setAppBadge';
  if (!nav.has(method)) return unsupported;

  try {
    final result = target <= 0
        ? nav.callMethod<JSAny?>(method.toJS)
        : nav.callMethod<JSAny?>(method.toJS, target.toJS);
    // Both calls return a promise; await it so a rejection is reported.
    await (result as JSPromise<JSAny?>).toDart;
    return null;
  } catch (e) {
    return 'Could not set the app badge: $e';
  }
}
