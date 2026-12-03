// GENERATED FILE — do not edit by hand.
// dart:html is intentional here: this file is only reachable on web via the
// conditional import in seo_meta.dart, so the web-library lints are expected.
// ignore_for_file: deprecated_member_use, avoid_web_libraries_in_flutter
import 'dart:html' as html;

import 'seo_types.dart';

/// Resolve the active route — by name when GoRouter provides it, otherwise from
/// the browser URL (works with both path and `#/` hash routing) — and update
/// the document head. Called by qSeoRouteObserver on every navigation.
void applySeoFromContext(Map<String, QSeoMeta> byRoute, String? routeName) {
  final fromLocation = _slugFromLocation();
  final meta = _match(byRoute, routeName) ?? _match(byRoute, fromLocation);
  assert(() {
    // Debug-only: visible in the browser DevTools console. Stripped in release.
    // ignore: avoid_print
    print('[QSEO] name=$routeName location=$fromLocation matched=${meta != null}');
    return true;
  }());
  if (meta != null) _writeHead(meta);
}

/// Normalize a route name / URL fragment to a slug key and look it up.
QSeoMeta? _match(Map<String, QSeoMeta> byRoute, String? raw) {
  if (raw == null || raw.isEmpty) return null;
  var key = raw;
  final q = key.indexOf('?');
  if (q != -1) key = key.substring(0, q);
  final h = key.indexOf('#');
  if (h != -1) key = key.substring(0, h);
  while (key.startsWith('/')) {
    key = key.substring(1);
  }
  while (key.endsWith('/')) {
    key = key.substring(0, key.length - 1);
  }
  return byRoute[key] ?? byRoute[raw];
}

/// Current route slug from the browser location (hash routing first, then path).
String? _slugFromLocation() {
  final hash = html.window.location.hash; // e.g. '#/contacts'
  if (hash.isNotEmpty) return hash.startsWith('#') ? hash.substring(1) : hash;
  return html.window.location.pathname; // e.g. '/contacts'
}

/// Upsert the head tags for [meta]: an existing matching tag is updated,
/// otherwise it is created.
void _writeHead(QSeoMeta meta) {
  if (meta.title.isNotEmpty) html.document.title = meta.title;
  _setMeta(name: 'description', content: meta.description);
  _setMeta(name: 'keywords', content: meta.keywords);
  _setMeta(name: 'robots', content: meta.robots);
  _setMeta(property: 'og:title', content: meta.title);
  _setMeta(property: 'og:description', content: meta.description);
  _setMeta(property: 'og:site_name', content: meta.siteName);
  _setMeta(property: 'og:image', content: meta.image);
  _setMeta(property: 'og:url', content: meta.canonical);
  _setMeta(property: 'og:type', content: 'website');
  _setMeta(name: 'twitter:card', content: 'summary_large_image');
  _setMeta(name: 'twitter:title', content: meta.title);
  _setMeta(name: 'twitter:description', content: meta.description);
  _setMeta(name: 'twitter:image', content: meta.image);
  _setLink(rel: 'canonical', href: meta.canonical);
  _setLink(rel: 'icon', href: meta.favicon);
}

void _setMeta({String? name, String? property, required String content}) {
  if (content.isEmpty) return;
  final head = html.document.head;
  if (head == null) return;
  final selector =
      name != null ? 'meta[name="$name"]' : 'meta[property="$property"]';
  var el = head.querySelector(selector) as html.MetaElement?;
  if (el == null) {
    el = html.MetaElement();
    if (name != null) {
      el.setAttribute('name', name);
    } else {
      el.setAttribute('property', property!);
    }
    head.append(el);
  }
  el.content = content;
}

void _setLink({required String rel, required String href}) {
  if (href.isEmpty) return;
  final head = html.document.head;
  if (head == null) return;
  var el = head.querySelector('link[rel="$rel"]') as html.LinkElement?;
  if (el == null) {
    el = html.LinkElement()..rel = rel;
    head.append(el);
  }
  el.href = href;
}
