import 'dart:ui_web' as ui_web;
import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;

Widget buildWebIframe(String url, String viewId) {
  // Register the factory for this specific video URL
  ui_web.platformViewRegistry.registerViewFactory(
    viewId,
    (int id) {
      final iframe = web.HTMLIFrameElement()
        ..src = url
        ..style.border = 'none'
        ..allow = 'autoplay; encrypted-media; picture-in-picture'
        ..allowFullscreen = true;
      return iframe;
    },
  );

  return HtmlElementView(viewType: viewId);
}

web.Element? _findVideoElement(String? widgetId) {
  final video = web.document.querySelector('video');
  if (video != null) return video;

  final iframe = web.document.querySelector('iframe');
  if (iframe != null) return iframe;

  final flutterView = web.document.querySelector('flutter-view');
  if (flutterView != null) {
    final shadow = flutterView.shadowRoot;
    if (shadow != null) {
      final sVideo = shadow.querySelector('video');
      if (sVideo != null) return sVideo;
      final sIframe = shadow.querySelector('iframe');
      if (sIframe != null) return sIframe;
    }
  }

  final pv = web.document.querySelector('flt-platform-view');
  if (pv != null) {
    final v = pv.querySelector('video') ?? pv.querySelector('iframe');
    if (v != null) return v;
  }

  return null;
}

bool isWebVideoFullscreen() {
  return web.document.fullscreenElement != null;
}

bool exitWebVideoFullscreen() {
  if (web.document.fullscreenElement != null) {
    web.document.exitFullscreen();
    return true;
  }
  return false;
}

bool toggleWebVideoFullscreen({String? widgetId}) {
  if (web.document.fullscreenElement != null) {
    web.document.exitFullscreen();
    return false;
  }
  final target = _findVideoElement(widgetId);
  if (target != null) {
    target.requestFullscreen();
    return true;
  }
  return false;
}
