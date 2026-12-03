import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform, ValueNotifier;
import 'package:quick_actions/quick_actions.dart';

// Web-only PWA manifest writer, stubbed to a no-op off the web so this file
// still compiles for mobile/desktop.
import 'app_shortcuts_pwa_stub.dart'
    if (dart.library.js_interop) 'app_shortcuts_pwa_web.dart' as pwa;

/// A single home-screen shortcut (CMS DP-019 "App Shortcuts / Quick Actions").
///   type   unique id returned when the shortcut is tapped (captured/deep-linked)
///   label  visible title (CMS "Label")
///   route  page the shortcut deep-links to (CMS "Route")
///   icon   native resource name (Android res/drawable, iOS Assets.xcassets) —
///          NOT a Material icon name; a missing asset renders no icon (harmless)
class AppShortcut {
  final String type;
  final String label;
  final String route;
  final String? icon;
  const AppShortcut({
    required this.type,
    required this.label,
    required this.route,
    this.icon,
  });

  Map<String, dynamic> toMap() => <String, dynamic>{
        'type': type,
        'label': label,
        'route': route,
        if (icon != null) 'icon': icon,
      };
}

/// The home-screen shortcut that launched/resumed the app, or null. This is the
/// "Store Triggered Shortcut In" value — held in qlib (not the AppBloc, which
/// the export regenerates from templates on every build) so any widget can read
/// it with a ValueListenableBuilder(valueListenable: appShortcutLaunch, ...).
final ValueNotifier<String?> appShortcutLaunch = ValueNotifier<String?>(null);

/// Demo shortcuts have been removed. When the CMS has no shortcuts configured,
/// [qRegisterAppShortcuts] receives an empty list and is a no-op — the app has
/// no shortcuts, matching the CMS state exactly.

/// True only on iOS/Android, where quick_actions has a native implementation.
/// Uses [defaultTargetPlatform] (web-safe) rather than dart:io Platform so this
/// file still compiles for the Flutter web target.
bool get _isMobile =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

String? _routeFor(String type, List<AppShortcut> items) {
  for (final s in items) {
    if (s.type == type) return s.route;
  }
  return null;
}

/// Registers the app's home-screen quick actions (CMS DP-019 register action).
///
/// Mobile: `quick_actions` → iOS UIApplicationShortcutItem (max 4) / Android
/// ShortcutManager (max ~5). Web: writes the PWA manifest `shortcuts` at
/// runtime (quick_actions has no web backend) so an installed PWA gets these
/// home-screen shortcuts. Desktop: a guarded no-op.
Future<void> qRegisterAppShortcuts({
  List<AppShortcut> items = const [],
  void Function(String message)? onError,
}) async {
  if (kIsWeb) {
    // Web home-screen shortcuts live in the PWA manifest; update it in place.
    pwa.setWebManifestShortcuts(items);
    return;
  }
  if (!_isMobile) {
    onError?.call('App shortcuts are not supported on this platform.');
    return;
  }
  const QuickActions quickActions = QuickActions();
  await quickActions.setShortcutItems(
    items
        .map((s) => ShortcutItem(
              type: s.type,
              localizedTitle: s.label,
              icon: s.icon,
            ))
        .toList(),
  );
}

/// Wires the launch/resume handler ONCE at app startup (from main()).
///
/// Mobile: the `quick_actions` initialize callback fires with the shortcut that
/// launched OR resumed the app (the plugin buffers a cold-launch shortcut and
/// delivers it as soon as this is registered). Web: the launching shortcut is
/// read from the `?shortcut=<type>` query parameter on the start URL (the PWA
/// manifest points each shortcut at `/?shortcut=<type>`).
///
/// In both cases the tapped shortcut is stored into [appShortcutLaunch] and,
/// when its route resolves, [onNavigate] is invoked with that route. Navigation
/// is driven in-app through the router (not the URL), so it works regardless of
/// the app's URL strategy — the caller should route via the app's AppRouter.
void initAppShortcutLauncher({
  List<AppShortcut> items = const [],
  void Function(String route)? onNavigate,
}) {
  void handle(String type) {
    appShortcutLaunch.value = type;
    // CMS-registered shortcuts use the route itself as the shortcut type, so a
    // cold launch can navigate without a persisted lookup table. Fall back to
    // the items list for named types (e.g. the demo defaults).
    final route = _routeFor(type, items) ?? (type.startsWith('/') ? type : null);
    if (route != null && route.isNotEmpty) onNavigate?.call(route);
  }

  if (kIsWeb) {
    // Capture beforeinstallprompt early so the register action can open the
    // install dialog on a user click.
    pwa.initWebInstallPrompt();
    final type = Uri.base.queryParameters['shortcut'];
    if (type != null && type.isNotEmpty) handle(type);
    return;
  }
  if (!_isMobile) return;
  const QuickActions quickActions = QuickActions();
  quickActions.initialize(handle);
}
