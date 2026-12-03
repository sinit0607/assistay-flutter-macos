import 'package:flutter/foundation.dart' show ValueNotifier, kIsWeb;
import 'package:flutter/services.dart' show MethodCall, MethodChannel;
import 'package:flutter/widgets.dart';

import 'prevent_screenshot_stub.dart'
    if (dart.library.js_interop) 'prevent_screenshot_web.dart' as platform;

/// True while screenshot protection is applied. Pages can bind to it to show
/// a "protected" badge.
final ValueNotifier<bool> screenshotProtected = ValueNotifier(false);

/// Set when the OS reports a screenshot or screen recording (iOS only — Android
/// blocks capture outright and reports nothing). Carries the CMS warning
/// message so a page can surface it.
final ValueNotifier<String?> screenshotWarning = ValueNotifier(null);

/// Add to the generated routes.dart observer list; tears protection down when
/// the page that switched it on is left ("Reset on Page Leave").
final NavigatorObserver qScreenshotRouteObserver = _ScreenshotRouteObserver();

Route<dynamic>? _protectedRoute;
bool _resetOnLeave = true;

/// Implemented natively in MainActivity.kt (Android FLAG_SECURE, which blocks
/// screenshots and recording) and AppDelegate.swift (iOS capture detection and
/// cover). A plugin would add nothing these few native lines don't do.
const MethodChannel _channel = MethodChannel('q_screen_protect');
String _warningMessage = 'Screenshots are not allowed.';
bool _warningEnabled = false;

Future<void> _handleNativeCall(MethodCall call) async {
  if (!_warningEnabled) return;
  if (call.method == 'onScreenshot') {
    screenshotWarning.value = _warningMessage;
  } else if (call.method == 'onScreenRecord' && call.arguments == true) {
    screenshotWarning.value = _warningMessage;
  }
}

/// Prevent Screenshot (Device & Platform · DP-007).
///
/// App: Android's FLAG_SECURE blocks both screenshots and screen recording.
/// iOS cannot block either — it reports attempts (raising [screenshotWarning])
/// and covers the content while a recording runs or the app is backgrounded.
///
/// Web: there is no way to stop a capture — per the CMS reference this is a
/// casual deterrent only (context menu and text selection off), trivially
/// bypassed.
///
///   enable                  false tears the protection back down
///   preventScreenshot       block screen captures (app)
///   preventScreenRecording  block (Android) or detect (iOS) recording
///   resetOnPageLeave        drop protection when this page is left
///   showWarning             raise [screenshotWarning] on a capture attempt
///   warningMessage          the text that warning carries
///   disableRightClick       web: suppress the context menu
///   disableTextSelection    web: CSS user-select: none
Future<bool> qPreventScreenshot({
  bool enable = true,
  bool preventScreenshot = true,
  bool preventScreenRecording = true,
  bool resetOnPageLeave = true,
  bool showWarning = false,
  String warningMessage = 'Screenshots are not allowed.',
  bool disableRightClick = true,
  bool disableTextSelection = true,
  void Function(bool protectedNow)? onSuccess,
  void Function(String message)? onError,
}) async {
  try {
    final effectiveEnable = enable &&
        (kIsWeb
            ? (disableRightClick || disableTextSelection || preventScreenshot)
            : (preventScreenshot || preventScreenRecording));

    if (!effectiveEnable) {
      await _disable();
      onSuccess?.call(false);
      return true;
    }

    if (kIsWeb) {
      platform.setWebDeterrent(
        enable: true,
        disableRightClick: disableRightClick,
        disableTextSelection: disableTextSelection,
      );
      screenshotProtected.value = true;
      onSuccess?.call(true);
      return true;
    }

    _warningEnabled = showWarning;
    _warningMessage = warningMessage;
    _channel.setMethodCallHandler(_handleNativeCall);

    await _channel.invokeMethod<bool>('on');

    // A recording already running when the page opens fires no event on iOS.
    if (showWarning && preventScreenRecording) {
      final recording = await _channel.invokeMethod<bool>('isRecording') ?? false;
      if (recording) screenshotWarning.value = warningMessage;
    }

    _resetOnLeave = resetOnPageLeave;
    _protectedRoute = null; // claimed by the observer on the next route change
    screenshotProtected.value = true;
    onSuccess?.call(true);
    return true;
  } catch (e) {
    final msg = 'Could not apply screenshot protection: $e';
    onError?.call(msg);
    return false;
  }
}

Future<void> _disable() async {
  if (kIsWeb) {
    platform.setWebDeterrent(
      enable: false,
      disableRightClick: false,
      disableTextSelection: false,
    );
  } else {
    try {
      await _channel.invokeMethod<bool>('off');
    } catch (_) {}
    _channel.setMethodCallHandler(null);
    _warningEnabled = false;
  }
  _protectedRoute = null;
  screenshotWarning.value = null;
  screenshotProtected.value = false;
}

/// Watches navigation so protection follows the page that asked for it.
class _ScreenshotRouteObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    // The first route pushed after protection went on is the protected one.
    if (screenshotProtected.value && _protectedRoute == null) {
      _protectedRoute = route;
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _leave(route);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    if (oldRoute != null) _leave(oldRoute);
  }

  void _leave(Route<dynamic> route) {
    if (!_resetOnLeave || !screenshotProtected.value) return;
    // Only the page that switched protection on may switch it off.
    if (_protectedRoute != null && !identical(route, _protectedRoute)) return;
    _disable();
  }
}
