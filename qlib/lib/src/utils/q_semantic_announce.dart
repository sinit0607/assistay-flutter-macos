import 'dart:async';
import 'dart:ui' show PlatformDispatcher, TextDirection;

import 'package:flutter/foundation.dart' show ValueNotifier, kIsWeb;
import 'package:flutter/semantics.dart';

import 'semantic_announce_stub.dart'
    if (dart.library.js_interop) 'semantic_announce_web.dart' as platform;

/// The message most recently announced, for pages that want to mirror it
/// visually as well as speak it.
final ValueNotifier<String?> lastAnnouncement = ValueNotifier(null);

/// Announcements still waiting on their delay, so "Clear Queue First" can drop
/// them before speaking something more important.
final List<Timer> _pending = [];

/// Semantic Announce (Accessibility · AC-001).
///
/// Speaks [message] through the platform screen reader: SemanticsService on
/// mobile and desktop (VoiceOver, TalkBack), an aria-live region on the web
/// (VoiceOver, NVDA, JAWS) — Flutter web's semantics tree is off until the user
/// enables it, so a live region is what actually reaches the reader there.
///
///   message           the text to speak; nothing is announced when blank
///   priority          "polite" queues behind current speech, "assertive"
///                     interrupts it
///   textDirection     "auto" | "ltr" | "rtl" — auto follows the text itself,
///                     so Arabic or Hebrew is announced right-to-left
///   delayMs           wait before speaking, e.g. to let a screen settle
///   clearQueueFirst   drop announcements still waiting on their delay
Future<bool> qSemanticAnnounce({
  String message = '',
  String priority = 'polite',
  String textDirection = 'auto',
  int delayMs = 0,
  bool clearQueueFirst = false,
  void Function(String message)? onAnnounced,
  void Function(String message)? onError,
}) async {
  final text = message.trim();
  if (text.isEmpty) {
    const msg = 'Nothing to announce: the message was empty.';
    onError?.call(msg);
    return false;
  }

  if (clearQueueFirst) {
    for (final timer in _pending) {
      timer.cancel();
    }
    _pending.clear();
    if (kIsWeb) platform.clearWebAnnouncements();
  }

  final assertive = priority.trim().toLowerCase().startsWith('assert');
  final direction = _direction(textDirection, text);

  void speak() {
    try {
      if (kIsWeb) {
        platform.announceOnWeb(text, assertive: assertive);
      } else {
        // sendAnnouncement rather than announce: the latter is deprecated
        // after Flutter 3.35 because it assumes a single window.
        final view = PlatformDispatcher.instance.implicitView;
        if (view == null) {
          onError?.call('Could not announce: no view is attached yet.');
          return;
        }
        SemanticsService.sendAnnouncement(
          view,
          text,
          direction,
          assertiveness:
              assertive ? Assertiveness.assertive : Assertiveness.polite,
        );
      }
      lastAnnouncement.value = text;
      onAnnounced?.call(text);
    } catch (e) {
      onError?.call('Could not announce the message: $e');
    }
  }

  if (delayMs > 0) {
    late Timer timer;
    timer = Timer(Duration(milliseconds: delayMs), () {
      _pending.remove(timer);
      speak();
    });
    _pending.add(timer);
    return true;
  }

  speak();
  return true;
}

/// "auto" reads the direction off the message, so a right-to-left string is
/// announced right-to-left without the CMS having to say so.
TextDirection _direction(String setting, String message) {
  switch (setting.trim().toLowerCase()) {
    case 'rtl':
      return TextDirection.rtl;
    case 'ltr':
      return TextDirection.ltr;
    default:
      return _looksRtl(message) ? TextDirection.rtl : TextDirection.ltr;
  }
}

/// True when the first strongly-directional character is Hebrew, Arabic,
/// Syriac, Thaana or an Arabic supplement — enough to pick a direction.
bool _looksRtl(String text) {
  for (final rune in text.runes) {
    if (rune >= 0x0590 && rune <= 0x08FF) return true;
    // Latin, Greek, Cyrillic and CJK are all strongly left-to-right.
    if ((rune >= 0x0041 && rune <= 0x024F) || rune >= 0x2E80) return false;
  }
  return false;
}
