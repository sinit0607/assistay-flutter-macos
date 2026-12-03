/// Non-web platforms have no favicon — this is a no-op. The real
/// implementation (app_icon_web.dart) is selected via a conditional import
/// when compiling for web.
void setWebFavicon(String? iconName) {}

void setWebFaviconUrl(String url) {}
