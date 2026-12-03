import 'package:web/web.dart' as web;

// The favicon the page loaded with (the export's SEO pipeline may point it at
// a project-specific icon rather than the stock favicon.png). Captured before
// the first swap so "default" restores it exactly.
String? _originalFaviconHref;

/// Web implementation of Dynamic App Icon (DP-018). There is no real app-icon
/// API on the web, so — mirroring the ReactJS reference (DynamicAppIcon.js) —
/// the closest equivalent is swapping the page favicon at runtime:
/// `icons/<iconName>.png`, or back to the original favicon for the default.
void setWebFavicon(String? iconName) {
  var link =
      web.document.querySelector('link[rel="icon"]') as web.HTMLLinkElement?;
  if (link == null) {
    link = web.HTMLLinkElement()..rel = 'icon';
    web.document.head?.append(link);
  }
  _originalFaviconHref ??= link.href;
  link.href = (iconName == null || iconName.isEmpty)
      ? (_originalFaviconHref!.isNotEmpty ? _originalFaviconHref! : 'favicon.png')
      : 'icons/${Uri.encodeComponent(iconName)}.png';
}

/// Points the favicon at an absolute image URL. The CMS Dynamic App Icon items
/// carry icon image URLs, which the web can use directly — unlike mobile,
/// where launcher icons must be pre-bundled in the binary.
void setWebFaviconUrl(String url) {
  var link =
      web.document.querySelector('link[rel="icon"]') as web.HTMLLinkElement?;
  if (link == null) {
    link = web.HTMLLinkElement()..rel = 'icon';
    web.document.head?.append(link);
  }
  _originalFaviconHref ??= link.href;
  link.href = url;
}
