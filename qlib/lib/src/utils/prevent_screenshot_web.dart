import 'dart:js_interop';

import 'package:web/web.dart' as web;

const _styleId = 'q-no-select';

web.EventListener? _blockContextMenu;

/// Web side of Prevent Screenshot. Browsers cannot block a screen capture, so
/// per the CMS reference this is a deterrent only: no context menu and no text
/// selection. Easily bypassed — it is not security.
void setWebDeterrent({
  required bool enable,
  required bool disableRightClick,
  required bool disableTextSelection,
}) {
  _setContextMenuBlocked(enable && disableRightClick);
  _setTextSelectionBlocked(enable && disableTextSelection);
}

void _setContextMenuBlocked(bool blocked) {
  if (blocked) {
    if (_blockContextMenu != null) return;
    _blockContextMenu = ((web.Event e) => e.preventDefault()).toJS;
    web.document.addEventListener('contextmenu', _blockContextMenu);
  } else if (_blockContextMenu != null) {
    web.document.removeEventListener('contextmenu', _blockContextMenu);
    _blockContextMenu = null;
  }
}

void _setTextSelectionBlocked(bool blocked) {
  final existing = web.document.getElementById(_styleId);
  if (blocked) {
    if (existing != null) return;
    final style = web.HTMLStyleElement()
      ..id = _styleId
      ..textContent =
          '*{-webkit-user-select:none;-moz-user-select:none;user-select:none;}';
    web.document.head?.append(style);
  } else {
    existing?.remove();
  }
}
