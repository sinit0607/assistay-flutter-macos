import 'dart:async';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

/// True when [url] answers at all within [timeout]. Uses a `no-cors` fetch like
/// the ReactJS util, so a host that sends no CORS headers (the default
/// generate_204 URL) still counts as reachable; a blocked, refused or timed-out
/// request is false.
Future<bool> pingReachable(String url, Duration timeout) async {
  final controller = web.AbortController();
  final timer = Timer(timeout, () => controller.abort());
  try {
    await web.window
        .fetch(
          url.toJS,
          web.RequestInit(
            method: 'GET',
            mode: 'no-cors',
            cache: 'no-store',
            signal: controller.signal,
          ),
        )
        .toDart;
    return true;
  } catch (_) {
    return false;
  } finally {
    timer.cancel();
  }
}
