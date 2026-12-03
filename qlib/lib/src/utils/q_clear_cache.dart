import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'q_web_cache_stub.dart' if (dart.library.html) 'q_web_cache_web.dart';

class QClearCache {
  /// Clears various caches based on the provided flags.
  /// Throws an exception if an error occurs so that it can be caught
  /// by the flow engine to trigger a failure branch.
  static Future<void> clear({
    bool clearAppState = false,
    bool clearImageCache = false,
    bool clearLocalStorage = false,
    bool clearSecureStorage = false,
    bool clearNavigationStack = false,
    bool clearApiResponseCache = false,
    bool clearServiceWorkerCache = false,
    VoidCallback? onClearAppState,
    VoidCallback? onClearNavigationStack,
  }) async {
    try {
      // 1. Image Cache
      if (clearImageCache) {
        PaintingBinding.instance.imageCache.clear();
        PaintingBinding.instance.imageCache.clearLiveImages();
      }

      // 2. Local Storage (SharedPreferences)
      if (clearLocalStorage) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.clear();
      }

      // 3. Secure Storage / Local Storage fallback
      if (clearSecureStorage) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.clear();
      }

      // 4. API Response Cache
      if (clearApiResponseCache) {
        // Placeholder: Add your specific API cache clearing logic here
        // e.g., if using Dio with dio_http_cache or similar
      }

      // 5. Service Worker Cache (Web specific)
      if (clearServiceWorkerCache) {
        await clearServiceWorkerCacheImpl();
      }

      // 6. App State
      if (clearAppState && onClearAppState != null) {
        onClearAppState();
      }

      // 7. Navigation Stack
      if (clearNavigationStack && onClearNavigationStack != null) {
        onClearNavigationStack();
      }
    } catch (e) {
      print('Error during clear cache operation: $e');
      rethrow; // Rethrow to ensure failure branch executes in flow
    }
  }
}
