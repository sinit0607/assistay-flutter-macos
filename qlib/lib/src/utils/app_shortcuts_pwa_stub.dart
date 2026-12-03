import 'q_app_shortcuts.dart' show AppShortcut;

/// Non-web platforms have no PWA manifest — these are no-ops. The real
/// implementations (app_shortcuts_pwa_web.dart) are selected via a conditional
/// import when compiling for web.
void setWebManifestShortcuts(List<AppShortcut> items) {}

void initWebInstallPrompt() {}
