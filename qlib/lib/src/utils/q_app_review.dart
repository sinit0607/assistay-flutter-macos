import 'package:flutter/foundation.dart'
    show ValueNotifier, kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// ISO timestamp of the last time the review prompt was requested, or null if
/// it has never been asked for. Feeds the CMS "Store Shown Status In" field.
final ValueNotifier<String?> lastReviewPrompt = ValueNotifier(null);

const _kSessions = 'q_review_sessions';
const _kInstalled = 'q_review_installed_at';
const _kLastAsk = 'q_review_last_ask';

/// Count this app launch towards "Min Sessions Before Ask", and record the
/// install date on first run. Called once at startup from app_main.
Future<void> initAppReviewSession() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kSessions, (prefs.getInt(_kSessions) ?? 0) + 1);
    if (!prefs.containsKey(_kInstalled)) {
      await prefs.setString(_kInstalled, DateTime.now().toIso8601String());
    }
    lastReviewPrompt.value = prefs.getString(_kLastAsk);
  } catch (_) {
    // Never let review bookkeeping break app startup.
  }
}

/// Request App Review (Device & Platform · DP-006).
///
/// Asks the OS to show its in-app review sheet. The OS decides whether it
/// actually appears — Apple caps it at three times a year and Google Play does
/// its own throttling — so a `true` result means "we asked", never "the user
/// saw it". There is no in-app review on web or desktop; [onUnsupported] fires
/// there instead.
///
/// The trigger conditions are enforced here, before asking, so the app does not
/// burn one of its few allowed prompts too early:
///
///   minSessions            app launches required before asking
///   minDaysSinceInstall    days the app must have been installed
///   minDaysSinceLastAsk    days since the previous prompt
///   onlyAfterPositiveAction  advisory only: whichever trigger the CMS flow
///                            attaches this action to IS the positive moment,
///                            so it is recorded for parity, not enforced
Future<bool> qRequestAppReview({
  int minSessions = 0,
  int minDaysSinceInstall = 0,
  int minDaysSinceLastAsk = 0,
  // ignore: avoid_unused_constructor_parameters
  bool onlyAfterPositiveAction = true,
  void Function(bool requested)? onSuccess,
  void Function(String message)? onUnsupported,
  void Function(String message)? onError,
}) async {
  try {
    if (kIsWeb) {
      const msg = 'In-app review is not available on web.';
      onUnsupported?.call(msg);
      return false;
    }

    if (defaultTargetPlatform != TargetPlatform.android &&
        defaultTargetPlatform != TargetPlatform.iOS &&
        defaultTargetPlatform != TargetPlatform.macOS) {
      const msg = 'In-app review is not available on this platform.';
      onUnsupported?.call(msg);
      return false;
    }

    final review = InAppReview.instance;
    if (!await review.isAvailable()) {
      const msg = 'In-app review is not available on this platform.';
      onUnsupported?.call(msg);
      return false;
    }

    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey(_kInstalled)) {
      await prefs.setString(_kInstalled, DateTime.now().toIso8601String());
    }
    if (!prefs.containsKey(_kSessions)) {
      await prefs.setInt(_kSessions, 1);
    }
    final blocked = _blockedReason(
      prefs,
      minSessions: minSessions,
      minDaysSinceInstall: minDaysSinceInstall,
      minDaysSinceLastAsk: minDaysSinceLastAsk,
    );
    if (blocked != null) {
      onSuccess?.call(false);
      return false;
    }

    await review.requestReview();

    final now = DateTime.now().toIso8601String();
    await prefs.setString(_kLastAsk, now);
    lastReviewPrompt.value = now;
    onSuccess?.call(true);
    return true;
  } catch (e) {
    final msg = 'Could not request an app review: $e';
    onError?.call(msg);
    return false;
  }
}

/// Returns why the prompt should be held back, or null when it may be shown.
String? _blockedReason(
  SharedPreferences prefs, {
  required int minSessions,
  required int minDaysSinceInstall,
  required int minDaysSinceLastAsk,
}) {
  if (minSessions > 0) {
    // initAppReviewSession has already counted the current launch.
    final sessions = prefs.getInt(_kSessions) ?? 1;
    if (sessions < minSessions) return 'too few sessions';
  }

  if (minDaysSinceInstall > 0) {
    final installed = DateTime.tryParse(prefs.getString(_kInstalled) ?? '');
    // No recorded install date means this build predates the tracking, so the
    // condition cannot be judged — let the prompt through rather than block
    // it forever.
    if (installed != null &&
        DateTime.now().difference(installed).inDays < minDaysSinceInstall) {
      return 'installed too recently';
    }
  }

  if (minDaysSinceLastAsk > 0) {
    final lastAsk = DateTime.tryParse(prefs.getString(_kLastAsk) ?? '');
    if (lastAsk != null &&
        DateTime.now().difference(lastAsk).inDays < minDaysSinceLastAsk) {
      return 'asked too recently';
    }
  }

  return null;
}
