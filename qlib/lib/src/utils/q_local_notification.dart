import 'dart:async';
import 'dart:ui' show Color;

import 'package:flutter/foundation.dart'
    show ValueNotifier, defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import 'local_notification_native.dart'
    if (dart.library.js_interop) 'local_notification_web.dart' as platform;

/// Payload of the most recently TAPPED local notification (its Notification
/// ID). Pages can listen to react to the user opening a reminder. Includes
/// the notification that LAUNCHED the app when it was terminated, provided
/// [initLocalNotificationTaps] ran at startup (wired in app_main).
final ValueNotifier<String?> localNotificationTap = ValueNotifier(null);

/// Result of a Local Notification action.
class QLocalNotificationResult {
  final bool ok;

  /// The Notification ID (CMS "Notification ID" field, or a generated one) —
  /// what "Store Notification ID In" receives.
  final String id;
  final String? error;
  const QLocalNotificationResult({required this.ok, this.id = '', this.error});
}

final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
Future<void>? _initialization;
Future<bool>? _permissionRequest;

/// Wire the notification tap listener at app STARTUP (called from app_main).
/// Without this, a tap on a scheduled notification that launches the app from
/// terminated state — or one that arrives before any notification action ran
/// in the session — would never reach [localNotificationTap].
Future<void> initLocalNotificationTaps() async {
  if (kIsWeb) return;
  try {
    await _ensureInitialized();
    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp ?? false) {
      localNotificationTap.value = launch!.notificationResponse?.payload;
    }
  } catch (_) {
    // Never let notification plumbing break app startup.
  }
}

/// Local Notification (Device & Platform · DP-010).
///
/// Shows a notification immediately ([mode] "Show") or schedules it for
/// [triggerAt] ([mode] "Schedule", the CMS default), with optional [repeat].
/// Mobile uses flutter_local_notifications; web uses the basic browser
/// Notification API (scheduling on web is best-effort — it only fires while
/// the page stays open, per the CMS reference).
///
///   mode              "Show" | "Schedule"
///   title / body      notification content
///   imageUrl          app-only large image (Android BigPicture / iOS attachment)
///   notificationId    stable id — re-using it replaces the previous
///                     notification; blank generates one
///   triggerAt         parseable datetime ("2026-08-01 09:00" / ISO-8601 /
///                     epoch seconds or millis). One-shot with a past/blank
///                     trigger shows immediately; a REPEAT with a past anchor
///                     still schedules (the plugin rolls it to the next
///                     occurrence).
///   repeat            "None" | "Daily" | "Weekly" | "Monthly" | "Yearly" |
///                     "Hourly" | "Every Minute"
///   timezone          IANA name ("Asia/Kolkata"): [triggerAt]'s wall-clock is
///                     interpreted IN that zone and repeats follow it. Blank
///                     uses the device's zone.
///   sound             iOS: "Default" | "None" | custom sound file name
///   interruptionLevel iOS: "Passive" | "Active" | "Time Sensitive" | "Critical"
///   timeSensitive     iOS: overrides interruptionLevel to Time Sensitive
///   channelId         Android notification channel (created on first use)
///   priority          Android: "Min" | "Low" | "Default" | "High" | "Max"
///   smallIcon         Android drawable resource name; blank uses the app icon
///   color             Android accent, "#RRGGBB"
///
/// [onSuccess] receives the Notification ID (the CMS "Store Notification ID
/// In" write); [onError] receives a display-ready message.
Future<QLocalNotificationResult> qLocalNotification({
  String mode = 'Schedule',
  String title = '',
  String body = '',
  String imageUrl = '',
  String notificationId = '',
  String triggerAt = '',
  String repeat = 'None',
  String timezone = '',
  String sound = 'Default',
  String interruptionLevel = 'Active',
  bool timeSensitive = false,
  String channelId = 'general',
  String priority = 'High',
  String smallIcon = '',
  String color = '',
  void Function(String notificationId)? onSuccess,
  void Function(String message)? onError,
}) async {
  final String id = notificationId.isNotEmpty
      ? notificationId
      : 'notif_${DateTime.now().millisecondsSinceEpoch}';

  try {
    if (kIsWeb) {
      return await _webNotification(id, title, body, imageUrl, mode, triggerAt,
          onSuccess, onError);
    }

    await _ensureInitialized();
    if (!await _requestPermission()) {
      const msg = 'Notification permission denied.';
      onError?.call(msg);
      return QLocalNotificationResult(ok: false, id: id, error: msg);
    }

    // One download shared by both platform detail builders (only the current
    // platform's is used, but building NotificationDetails constructs both).
    final imagePath = await platform.downloadImageToTemp(imageUrl);
    final details = NotificationDetails(
      android: _androidDetails(channelId, priority, smallIcon, color, imagePath),
      iOS: _darwinDetails(sound, interruptionLevel, timeSensitive, imagePath),
    );

    final numericId = _numericId(id);
    final scheduledAt = _parseTriggerAt(triggerAt);
    final normalizedRepeat = repeat.trim().toLowerCase();
    final isRepeating = normalizedRepeat.isNotEmpty && normalizedRepeat != 'none';

    // Schedule when asked to, for a future one-shot OR any repeat — a past
    // repeat anchor is fine (interval repeats need no anchor; component
    // repeats are rolled forward to the next occurrence by the plugin).
    final isSchedule = mode.trim().toLowerCase() != 'show' &&
        (isRepeating || (scheduledAt != null && scheduledAt.isAfter(DateTime.now())));

    if (!isSchedule) {
      await _plugin.show(
          id: numericId, title: title, body: body, notificationDetails: details, payload: id);
    } else {
      await _scheduleNative(numericId, title, body, details, scheduledAt,
          normalizedRepeat, timezone, id);
    }

    onSuccess?.call(id);
    return QLocalNotificationResult(ok: true, id: id);
  } catch (e) {
    final msg = 'Could not show the notification: $e';
    onError?.call(msg);
    return QLocalNotificationResult(ok: false, id: id, error: msg);
  }
}

/// Cancels a notification previously created with [qLocalNotification]
/// (pending schedule or one already showing) by its Notification ID.
Future<void> qCancelLocalNotification(String notificationId) async {
  if (kIsWeb || notificationId.isEmpty) return;
  await _ensureInitialized();
  await _plugin.cancel(id: _numericId(notificationId));
}

// ---------------------------------------------------------------------------
// Web — basic Notification API per the CMS reference. Scheduling is a Timer,
// so it only fires while the page stays open; repeats are not supported.
// ---------------------------------------------------------------------------

Future<QLocalNotificationResult> _webNotification(
  String id,
  String title,
  String body,
  String imageUrl,
  String mode,
  String triggerAt,
  void Function(String notificationId)? onSuccess,
  void Function(String message)? onError,
) async {
  if (!await platform.ensureWebNotificationPermission()) {
    const msg = 'Notification permission denied.';
    onError?.call(msg);
    return QLocalNotificationResult(ok: false, id: id, error: msg);
  }
  final scheduledAt = _parseTriggerAt(triggerAt);
  final delay = mode.trim().toLowerCase() != 'show' && scheduledAt != null
      ? scheduledAt.difference(DateTime.now())
      : Duration.zero;
  if (delay > Duration.zero) {
    Timer(delay, () => platform.showWebNotification(title, body, imageUrl));
  } else {
    platform.showWebNotification(title, body, imageUrl);
  }
  onSuccess?.call(id);
  return QLocalNotificationResult(ok: true, id: id);
}

// ---------------------------------------------------------------------------
// Native — flutter_local_notifications.
// ---------------------------------------------------------------------------

Future<void> _ensureInitialized() {
  return _initialization ??= () async {
    tzdata.initializeTimeZones();
    // Point tz.local at the real device zone (the timezone package defaults
    // to UTC, which would silently pin repeat wall-clock times to UTC).
    try {
      tz.setLocalLocation(tz.getLocation(await FlutterTimezone.getLocalTimezone()));
    } catch (_) {
      // Unknown zone name — tz.local stays UTC; one-shot instants are still
      // exact, repeats follow UTC wall-clock.
    }
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        // Permissions are requested explicitly in _requestPermission so denial
        // is surfaced to the action's onError instead of failing silently.
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: (response) {
        localNotificationTap.value = response.payload;
      },
    );
  }();
}

// Shared in-flight future: concurrent actions await one system dialog instead
// of erroring (same pattern as q_get_current_location / q_sensor).
Future<bool> _requestPermission() {
  return _permissionRequest ??= () async {
    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        final android = _plugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
        // Android 13+ POST_NOTIFICATIONS runtime permission; granted
        // automatically below 13 (returns true).
        return await android?.requestNotificationsPermission() ?? true;
      }
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        final ios = _plugin.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();
        return await ios?.requestPermissions(
                alert: true, badge: true, sound: true) ??
            true;
      }
      return true;
    } catch (_) {
      return true; // Never let a permission-plumbing error block the action.
    } finally {
      _permissionRequest = null; // Allow a fresh request after settling.
    }
  }();
}

AndroidNotificationDetails _androidDetails(
  String channelId,
  String priority,
  String smallIcon,
  String color,
  String? imagePath,
) {
  final (importance, prio) = switch (priority.trim().toLowerCase()) {
    'max' => (Importance.max, Priority.max),
    'low' => (Importance.low, Priority.low),
    'min' => (Importance.min, Priority.min),
    'default' || 'normal' => (Importance.defaultImportance, Priority.defaultPriority),
    _ => (Importance.high, Priority.high),
  };

  final channel = channelId.trim().isNotEmpty ? channelId.trim() : 'general';
  return AndroidNotificationDetails(
    channel,
    // Channel display name: the CMS configures only the id, so prettify it
    // ("order_updates" -> "Order updates") for the system settings screen.
    '${channel[0].toUpperCase()}${channel.substring(1).replaceAll(RegExp(r'[_-]+'), ' ')}',
    importance: importance,
    priority: prio,
    icon: smallIcon.trim().isNotEmpty ? smallIcon.trim() : null,
    color: _parseColor(color),
    styleInformation: imagePath != null
        ? BigPictureStyleInformation(FilePathAndroidBitmap(imagePath))
        : null,
  );
}

DarwinNotificationDetails _darwinDetails(
  String sound,
  String interruptionLevel,
  bool timeSensitive,
  String? imagePath,
) {
  final soundName = sound.trim().toLowerCase();
  final level = timeSensitive
      ? InterruptionLevel.timeSensitive
      : switch (interruptionLevel.trim().toLowerCase()) {
          'passive' => InterruptionLevel.passive,
          'time sensitive' => InterruptionLevel.timeSensitive,
          'critical' => InterruptionLevel.critical,
          _ => InterruptionLevel.active,
        };

  return DarwinNotificationDetails(
    presentSound: soundName != 'none',
    sound: soundName != 'none' && soundName != 'default' && soundName.isNotEmpty
        ? sound.trim()
        : null,
    interruptionLevel: level,
    attachments: [
      if (imagePath != null) DarwinNotificationAttachment(imagePath),
    ],
  );
}

Future<void> _scheduleNative(
  int numericId,
  String title,
  String body,
  NotificationDetails details,
  DateTime? scheduledAt,
  String normalizedRepeat,
  String timezone,
  String payload,
) async {
  // Hourly / every-minute repeats have no anchor time — the plugin models
  // them as periodicallyShow.
  final interval = switch (normalizedRepeat) {
    'hourly' => RepeatInterval.hourly,
    'every minute' || 'minutely' => RepeatInterval.everyMinute,
    _ => null,
  };
  if (interval != null) {
    await _plugin.periodicallyShow(
      id: numericId,
      title: title,
      body: body,
      repeatInterval: interval,
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      payload: payload,
    );
    return;
  }

  // Component repeats and one-shots need an anchor; a repeat with an
  // unparseable trigger has nothing to anchor to — deliver immediately
  // rather than dropping the action.
  if (scheduledAt == null) {
    await _plugin.show(
        id: numericId, title: title, body: body, notificationDetails: details, payload: payload);
    return;
  }

  final match = switch (normalizedRepeat) {
    'daily' => DateTimeComponents.time,
    'weekly' => DateTimeComponents.dayOfWeekAndTime,
    'monthly' => DateTimeComponents.dayOfMonthAndTime,
    'yearly' => DateTimeComponents.dateAndTime,
    _ => null,
  };

  // Zone semantics: an explicit CMS timezone means "this wall-clock IN that
  // zone" — re-interpret the parsed components there. Blank keeps the
  // device-local reading (tz.local is set to the device zone at init).
  tz.TZDateTime tzTime;
  try {
    final location =
        timezone.trim().isNotEmpty ? tz.getLocation(timezone.trim()) : tz.local;
    tzTime = timezone.trim().isNotEmpty
        ? tz.TZDateTime(location, scheduledAt.year, scheduledAt.month,
            scheduledAt.day, scheduledAt.hour, scheduledAt.minute,
            scheduledAt.second)
        : tz.TZDateTime.from(scheduledAt, location);
  } catch (_) {
    tzTime = tz.TZDateTime.from(scheduledAt, tz.local);
  }

  // 19+ dropped uiLocalNotificationDateInterpretation (it always meant the
  // absolute time, which is what 18.x was given here) and 20+ takes named
  // parameters only.
  try {
    await _plugin.zonedSchedule(
      id: numericId,
      title: title,
      body: body,
      scheduledDate: tzTime,
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: match,
      payload: payload,
    );
  } on PlatformException {
    // Exact alarms not permitted (Android 14+ toggle) — deliver inexactly
    // rather than failing the action.
    await _plugin.zonedSchedule(
      id: numericId,
      title: title,
      body: body,
      scheduledDate: tzTime,
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: match,
      payload: payload,
    );
  }
}

// ---------------------------------------------------------------------------
// Parsing helpers.
// ---------------------------------------------------------------------------

/// Stable positive 31-bit id from the string Notification ID (FNV-1a, far
/// better distributed than a 31-multiplier hash), so re-using the same CMS id
/// replaces/cancels the same notification.
int _numericId(String id) {
  var hash = 0x811c9dc5;
  for (final unit in id.codeUnits) {
    hash = ((hash ^ unit) * 0x01000193) & 0xffffffff;
  }
  return hash & 0x7fffffff;
}

DateTime? _parseTriggerAt(String value) {
  final v = value.trim();
  if (v.isEmpty) return null;
  // All-digit values are epoch timestamps — checked BEFORE tryParse, which
  // would misread e.g. a 10-digit epoch as year 175338+ with rollover.
  if (RegExp(r'^\d+$').hasMatch(v)) {
    final n = int.tryParse(v);
    if (n == null) return null;
    if (n >= 1000000000000) return DateTime.fromMillisecondsSinceEpoch(n);
    if (n >= 1000000000) return DateTime.fromMillisecondsSinceEpoch(n * 1000);
    return null;
  }
  return DateTime.tryParse(v);
}

Color? _parseColor(String value) {
  final v = value.trim().replaceFirst('#', '');
  if (v.length != 6) return null;
  final rgb = int.tryParse(v, radix: 16);
  return rgb == null ? null : Color(0xFF000000 | rgb);
}
