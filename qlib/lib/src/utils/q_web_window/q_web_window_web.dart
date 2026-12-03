import 'dart:html' as html;

void openNewWindow(String url, String target, String features) {
  html.window.open(url, target, features);
}

void setWebThemeColorMeta(String? color) {
  if (color == null || color.isEmpty) return;
  var meta = html.document.querySelector('meta[name="theme-color"]');
  if (meta == null) {
    meta = html.MetaElement()..name = 'theme-color';
    html.document.head?.append(meta);
  }
  meta.setAttribute('content', color);
}
