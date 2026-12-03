// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;

Future<void> clearServiceWorkerCacheImpl() async {
  try {
    if (html.window.caches != null) {
      final keys = await html.window.caches!.keys();
      for (final key in keys) {
        await html.window.caches!.delete(key);
      }
    }
  } catch (e) {
    // Ignore cache clearing errors gracefully
    print('Failed to clear service worker cache: $e');
  }
}
