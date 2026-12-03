import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:permission_handler/permission_handler.dart';

/// A utility class to handle opening app settings and waiting for the user to return.
class AppSettingsHelper {
  // Private constructor to prevent instantiation
  AppSettingsHelper._();

  static Completer<bool>? _completer;
  static AppLifecycleListener? _lifecycleListener;

  /// Opens the app settings and returns a Future that completes ONLY when
  /// the user navigates back to the app (app resumes).
  static Future<bool> openAndWaitForReturn() async {
    // 1. Prevent concurrent executions: If already waiting, return the existing Future.
    if (_completer != null && !_completer!.isCompleted) {
      return _completer!.future;
    }

    _completer = Completer<bool>();

    // 2. Set up the lifecycle listener BEFORE opening settings.
    _lifecycleListener = AppLifecycleListener(
      onResume: () {
        if (_completer != null && !_completer!.isCompleted) {
          _completer!.complete(true); // completed successfully
        }
        _disposeListener();
      },
    );

    // 3. Trigger the intent to open OS app settings.
    final bool openedSuccessfully = await openAppSettings();

    // 4. Fallback: If the OS fails to open the settings, complete immediately
    if (!openedSuccessfully) {
      if (_completer != null && !_completer!.isCompleted) {
        _completer!.complete(false);
      }
      _disposeListener();
    }

    return _completer!.future;
  }

  /// Cleans up the lifecycle listener and resets state.
  static void _disposeListener() {
    _lifecycleListener?.dispose();
    _lifecycleListener = null;
    _completer = null;
  }
}
