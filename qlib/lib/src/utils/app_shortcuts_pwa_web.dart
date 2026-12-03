import 'dart:convert';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

import 'q_app_shortcuts.dart' show AppShortcut;

/// Minimal typed interop for the Chromium BeforeInstallPromptEvent — just the
/// prompt() method used to open the install dialog.
extension type _BeforeInstallPromptEvent(JSObject _event) implements JSObject {
  external JSPromise<JSAny?> prompt();
}

// The `beforeinstallprompt` event is stashed on window.deferredInstallPrompt by
// the early-capture script in web/index.html (which runs before Flutter boots,
// so the event isn't missed). These bind to that same window slot.
@JS('deferredInstallPrompt')
external JSObject? get _deferredInstallPrompt;
@JS('deferredInstallPrompt')
external set _deferredInstallPrompt(JSObject? value);

/// Late fallback capture, in case beforeinstallprompt fires after Flutter has
/// booted. Writes to the same window.deferredInstallPrompt slot that
/// index.html's early script uses, so [_promptInstall] finds it either way.
void initWebInstallPrompt() {
  web.window.addEventListener(
    'beforeinstallprompt',
    (web.Event e) {
      e.preventDefault();
      _deferredInstallPrompt = e as JSObject;
    }.toJS,
  );
}

/// Opens the PWA install dialog if a captured prompt is available (installable,
/// not yet installed, Chromium). The deferred prompt is single-use.
void _promptInstall() {
  final prompt = _deferredInstallPrompt;
  if (prompt == null) return;
  _BeforeInstallPromptEvent(prompt).prompt();
  _deferredInstallPrompt = null;
}

/// Web implementation of App Shortcuts (DP-019). quick_actions has no web
/// backend, so home-screen shortcuts for an installed PWA come from the web app
/// manifest's `shortcuts` array. This writes them at runtime: it fetches the
/// current manifest, merges in the shortcuts derived from [items], and points
/// the `<link rel="manifest">` at a freshly built blob so the browser uses the
/// updated manifest for PWA install / update.
///
/// Caveats (inherent to the PWA manifest, not this code): shortcuts take effect
/// at install/update time — an already-installed PWA updates them only when the
/// browser next re-reads the manifest, and the persisted source of truth across
/// launches is the static web/manifest.json served with the app.
void setWebManifestShortcuts(List<AppShortcut> items) {
  final link =
      web.document.querySelector('link[rel="manifest"]') as web.HTMLLinkElement?;
  if (link != null) {
    final shortcuts = items
        .map((s) => <String, dynamic>{
              'name': s.label,
              'short_name': s.label,
              // Root URL + query so the start page always loads; the app reads
              // ?shortcut=<type> at startup and routes in-app.
              'url': '/?shortcut=${Uri.encodeComponent(s.type)}',
            })
        .toList();

    // Fire-and-forget; failures (e.g. manifest fetch blocked) leave the static
    // manifest in place rather than throwing into the caller's handler.
    _applyManifest(link, shortcuts);
  }

  // Open the install dialog on the click — the visible, on-demand equivalent of
  // the browser's address-bar install button. The installed PWA then carries
  // the manifest's shortcuts. No-op if already installed / not installable.
  _promptInstall();
}

Future<void> _applyManifest(
  web.HTMLLinkElement link,
  List<Map<String, dynamic>> shortcuts,
) async {
  Map<String, dynamic> manifest;
  try {
    final resp = await web.window.fetch(link.href.toJS).toDart;
    final text = (await resp.text().toDart).toDart;
    final decoded = jsonDecode(text);
    // Only swap in a COMPLETE manifest. A partial one (missing name/icons/
    // start_url) would break PWA installability, which is worse than leaving
    // the static web/manifest.json (which already carries the shortcuts).
    if (decoded is! Map<String, dynamic> || !decoded.containsKey('name')) {
      return;
    }
    manifest = decoded;
  } catch (_) {
    // Fetch failed — keep the static manifest in place, don't degrade it.
    return;
  }

  manifest['shortcuts'] = shortcuts;

  final blob = web.Blob(
    <JSAny>[jsonEncode(manifest).toJS].toJS,
    web.BlobPropertyBag(type: 'application/manifest+json'),
  );
  link.href = web.URL.createObjectURL(blob);
}
