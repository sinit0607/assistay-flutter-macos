import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform, ValueNotifier;
import 'package:flutter/widgets.dart'
    show AppLifecycleState, WidgetsBinding, WidgetsBindingObserver;
import 'package:flutter_dynamic_icon_plus/flutter_dynamic_icon_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Web-only favicon swapper, stubbed to a no-op off the web so this file still
// compiles for mobile/desktop.
import 'app_icon_stub.dart'
    if (dart.library.js_interop) 'app_icon_web.dart' as favicon;

/// The current app icon name (CMS DP-018 "Store Current Icon In" value):
/// "default" or an alternate icon name. Held in qlib — not the AppBloc, which
/// the export regenerates from templates on every build — so any widget can
/// read it with ValueListenableBuilder(valueListenable: appIconCurrent, ...).
final ValueNotifier<String> appIconCurrent = ValueNotifier<String>('default');

bool get _isMobile =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

/// One CMS Dynamic App Icon item (DP-018 `dynamicAppIconItems` entry).
///   name      the icon slug (CMS `category`, e.g. "utility", "social");
///             "default" is the primary icon. On mobile this must match a
///             pre-bundled alternate icon of the same name.
///   label     display name (CMS `categoryName`, e.g. "New Offer", "Diwali")
///   imageUrl  the CMS icon image URL. Mobile launcher icons cannot load from
///             a URL at runtime (platform rule) — the URL is used on web
///             (favicon) and by the export pipeline to bake native assets.
///   timing    "default" | "immediate" | "scheduled"
///   startAt / endAt   the scheduled window (endAt is inclusive: the icon
///             applies through the end of that day)
class QDynamicIconItem {
  final String name;
  final String? label;
  final String? imageUrl;
  final String timing;
  final DateTime? startAt;
  final DateTime? endAt;
  const QDynamicIconItem({
    required this.name,
    this.label,
    this.imageUrl,
    this.timing = 'default',
    this.startAt,
    this.endAt,
  });

  Map<String, dynamic> toMap() => <String, dynamic>{
        'name': name,
        if (label != null) 'label': label,
        if (imageUrl != null) 'imageUrl': imageUrl,
        'timing': timing,
        if (startAt != null) 'startAt': startAt!.toIso8601String(),
        if (endAt != null) 'endAt': endAt!.toIso8601String(),
      };

  factory QDynamicIconItem.fromMap(Map<String, dynamic> m) => QDynamicIconItem(
        name: (m['name'] ?? 'default').toString(),
        label: m['label']?.toString(),
        imageUrl: m['imageUrl']?.toString(),
        timing: (m['timing'] ?? 'default').toString(),
        startAt: DateTime.tryParse(m['startAt']?.toString() ?? ''),
        endAt: DateTime.tryParse(m['endAt']?.toString() ?? ''),
      );
}

/// Picks which item should currently be applied: an active scheduled window
/// wins, then "immediate", then the "default" item.
QDynamicIconItem? _activeDynamicIconItem(
    List<QDynamicIconItem> items, DateTime now) {
  for (final it in items) {
    if (it.timing == 'scheduled' && it.startAt != null) {
      final DateTime? endExclusive = it.endAt?.add(const Duration(days: 1));
      if (!now.isBefore(it.startAt!) &&
          (endExclusive == null || now.isBefore(endExclusive))) {
        return it;
      }
    }
  }
  for (final it in items) {
    if (it.timing == 'immediate') return it;
  }
  for (final it in items) {
    if (it.timing == 'default' || it.timing.isEmpty) return it;
  }
  return items.isEmpty ? null : items.first;
}

/// Applies the CMS Dynamic App Icon item list (DP-018 with scheduling).
///
/// Resolution order: an item whose scheduled window contains now → an
/// "immediate" item → the "default" item. On web the winning item's [imageUrl]
/// is applied to the favicon directly. On mobile the winning item's [name]
/// must correspond to a pre-bundled alternate icon (see [qSetDynamicAppIcon]) —
/// the export pipeline bakes the CMS item images into native assets named by
/// their slug, so CMS-configured icons render without manual setup.
const String _dynamicIconItemsPrefsKey = 'q_dynamic_app_icon_items';

Future<void> _persistDynamicIconItems(List<QDynamicIconItem> items) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _dynamicIconItemsPrefsKey,
      jsonEncode(items.map((it) => it.toMap()).toList()),
    );
  } catch (_) {
    // Persistence is best-effort; the action itself still applies below.
  }
}

Timer? _dynamicIconTimer;
bool _lifecycleHooked = false;

class _DynamicIconLifecycleObserver extends WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Re-evaluate whenever the app returns to the foreground — the schedule
    // boundary may have passed while it sat in the background.
    if (state == AppLifecycleState.resumed) initDynamicAppIconScheduler();
  }
}

/// Arms a one-shot timer for the NEXT schedule boundary (a scheduled window
/// opening or closing) so the icon changes automatically at that moment while
/// the app is running — not only on the next launch or action tap.
void _armNextDynamicIconBoundary(List<QDynamicIconItem> items, DateTime now) {
  _dynamicIconTimer?.cancel();
  DateTime? next;
  for (final it in items) {
    if (it.timing != 'scheduled') continue;
    final DateTime? start = it.startAt;
    final DateTime? endExclusive = it.endAt?.add(const Duration(days: 1));
    for (final DateTime? t in [start, endExclusive]) {
      if (t != null && t.isAfter(now) && (next == null || t.isBefore(next))) {
        next = t;
      }
    }
  }
  if (next == null) return;
  _dynamicIconTimer = Timer(
    next.difference(now) + const Duration(seconds: 1),
    () => initDynamicAppIconScheduler(),
  );
}

/// Re-evaluates the persisted Dynamic App Icon schedule. Called at app startup
/// (from main()), on every return to the foreground, and by the boundary timer
/// — so a scheduled window applies automatically the moment it opens or
/// closes, and on the next launch when it happened while the app was not
/// running (no code can run then; that is a platform limit). A no-op until the
/// dynamic_app_icon action has run at least once and persisted its items.
Future<void> initDynamicAppIconScheduler() async {
  try {
    if (!_lifecycleHooked) {
      _lifecycleHooked = true;
      WidgetsBinding.instance.addObserver(_DynamicIconLifecycleObserver());
    }
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_dynamicIconItemsPrefsKey);
    if (raw == null || raw.isEmpty) return;
    final decoded = jsonDecode(raw);
    if (decoded is! List) return;
    final items = decoded
        .whereType<Map>()
        .map((m) => QDynamicIconItem.fromMap(Map<String, dynamic>.from(m)))
        .toList();
    if (items.isEmpty) return;
    await qApplyDynamicAppIcons(items: items, persist: false);
  } catch (_) {
    // Never let icon scheduling interfere with app startup.
  }
}

Future<void> qApplyDynamicAppIcons({
  required List<QDynamicIconItem> items,
  bool persist = true,
  void Function(String iconName)? onSuccess,
  void Function(String message)? onError,
}) async {
  if (persist) await _persistDynamicIconItems(items);
  final DateTime now = DateTime.now();
  // Keep the schedule live: fire again exactly when the next window opens or
  // closes while the app is running.
  _armNextDynamicIconBoundary(items, now);
  final QDynamicIconItem? item = _activeDynamicIconItem(items, now);
  if (item == null) {
    onError?.call('No dynamic app icon item to apply.');
    return;
  }
  final bool isDefault =
      item.timing == 'default' || item.timing.isEmpty || item.name == 'default';

  if (kIsWeb &&
      !isDefault &&
      (item.imageUrl ?? '').startsWith('http')) {
    favicon.setWebFaviconUrl(item.imageUrl!);
    appIconCurrent.value = item.name;
    onSuccess?.call(item.name);
    return;
  }
  await qSetDynamicAppIcon(
    iconName: isDefault ? 'default' : item.name,
    onSuccess: onSuccess,
    onError: onError,
  );
}

/// Dynamic App Icon (CMS DP-018). Switches the app's launcher icon to a
/// PRE-BUNDLED alternate ("default" or empty reverts to the primary icon).
///
/// iOS: UIApplication alternate icons — [iconName] must be declared under
/// CFBundleAlternateIcons in Info.plist with matching `<name>@2x/@3x.png` bundle
/// files (the export pipeline bakes these from the CMS config). iOS shows a
/// system alert on every switch.
///
/// Android: activity-alias switching — [iconName] must match a manifest
/// activity-alias named `.<iconName>` with its own @mipmap icon (baked from
/// the CMS config at export time). The switch is applied by the plugin's
/// service WHEN THE APP
/// TASK IS CLOSED, not immediately — this avoids the component swap killing
/// the app mid-use, so expect the new icon after the user exits the app.
///
/// Web: no real app icon exists — mirrors the ReactJS reference by swapping
/// the favicon to `icons/<iconName>.png`. Desktop: unsupported no-op.
Future<void> qSetDynamicAppIcon({
  String iconName = 'default',
  void Function(String iconName)? onSuccess,
  void Function(String message)? onError,
}) async {
  final name = iconName.trim();
  final bool isDefault = name.isEmpty || name.toLowerCase() == 'default';
  final String current = isDefault ? 'default' : name;

  if (kIsWeb) {
    favicon.setWebFavicon(isDefault ? null : name);
    appIconCurrent.value = current;
    onSuccess?.call(current);
    return;
  }
  if (!_isMobile) {
    onError?.call('Dynamic app icon is not supported on this platform.');
    return;
  }

  try {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      if (!await FlutterDynamicIconPlus.supportsAlternateIcons) {
        onError?.call('This device does not support alternate icons.');
        return;
      }
      // Skip when already current — otherwise the startup scheduler would
      // show the iOS icon-change alert on every launch.
      final String? target = isDefault ? null : name;
      final String? active = await FlutterDynamicIconPlus.alternateIconName;
      if (active == target) {
        appIconCurrent.value = current;
        onSuccess?.call(current);
        return;
      }
      // iOS: the Info.plist alternate-icon key; null reverts to the primary.
      await FlutterDynamicIconPlus.setAlternateIconName(iconName: target);
    } else {
      // Android: the plugin expects the FULL component name of the manifest
      // activity-alias (".red" -> "<package>.red"); reverting means re-enabling
      // MainActivity itself. Applied when the app task closes (see doc above).
      final String package = (await PackageInfo.fromPlatform()).packageName;
      await FlutterDynamicIconPlus.setAlternateIconName(
        iconName: isDefault ? '$package.MainActivity' : '$package.$name',
      );
    }
    appIconCurrent.value = current;
    onSuccess?.call(current);
  } catch (e) {
    onError?.call(e.toString());
  }
}
