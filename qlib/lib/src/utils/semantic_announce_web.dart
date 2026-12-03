import 'package:web/web.dart' as web;

/// Web side of Semantic Announce. Flutter web's SemanticsService only reaches a
/// screen reader once the engine's semantics tree is enabled, so the reference
/// implementation injects an aria-live region instead — that works with
/// VoiceOver, NVDA and JAWS regardless of engine state.
const _politeId = 'q-announce-polite';
const _assertiveId = 'q-announce-assertive';

web.HTMLElement _region(String id, String politeness) {
  final existing = web.document.getElementById(id) as web.HTMLElement?;
  if (existing != null) return existing;

  final region = web.HTMLDivElement()
    ..id = id
    ..setAttribute('aria-live', politeness)
    ..setAttribute('aria-atomic', 'true')
    ..setAttribute('role', politeness == 'assertive' ? 'alert' : 'status');
  // Off-screen rather than display:none — a hidden region is not announced.
  region.style
    ..position = 'absolute'
    ..width = '1px'
    ..height = '1px'
    ..overflow = 'hidden'
    ..clip = 'rect(0 0 0 0)'
    ..whiteSpace = 'nowrap';
  web.document.body?.append(region);
  return region;
}

void announceOnWeb(String message, {required bool assertive}) {
  final region = assertive
      ? _region(_assertiveId, 'assertive')
      : _region(_politeId, 'polite');
  // Re-setting identical text is not a DOM change, so a repeated message would
  // be silent; clearing first guarantees every call is announced.
  region.textContent = '';
  region.textContent = message;
}

void clearWebAnnouncements() {
  (web.document.getElementById(_politeId) as web.HTMLElement?)?.textContent = '';
  (web.document.getElementById(_assertiveId) as web.HTMLElement?)?.textContent = '';
}
