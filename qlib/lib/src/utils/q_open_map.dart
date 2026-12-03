import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:url_launcher/url_launcher.dart';

/// Open Map / Directions (Device & Platform · DP-012).
///
/// Builds a maps URL and hands it to the OS: on mobile that opens the maps app
/// (Google/Apple/Waze claim these https links), on web/desktop it opens a new
/// tab — which is exactly the CMS reference behaviour, so no map_launcher
/// plugin is needed. The URL rules mirror the ReactJS util
/// (`OpenMapDirections.js`), so both platforms open the same place.
///
///   mode             "Show Location" | "Directions" | "Navigation" | "Search Nearby"
///                    ("Navigation" = Directions that starts guidance straight away)
///   latitude/longitude  destination / search centre when both are set
///   address          street address, or a "lat,lng" string
///   placeName        last-resort destination when nothing else is set
///   travelMode       "Driving" | "Walking" | "Cycling" | "Transit" | "Two-wheeler"
///   origin           "lat,lng", an address, or "current" (blank = current)
///   preferredMapApp  "System Default" | "Google Maps" | "Apple Maps" | "Waze"
///   keyword          Search Nearby term, e.g. "hotel"
///   radius           Search Nearby radius: 500, "500m", "5km" (see [radiusUnit])
///   radiusUnit       "m" | "km" for a bare [radius] number
///
/// [onSuccess] receives the URL that was opened (the CMS "Store URL In" value).
/// Returns whether the map was opened.
Future<bool> qOpenMap({
  String mode = 'Show Location',
  String latitude = '',
  String longitude = '',
  String address = '',
  String placeName = '',
  String travelMode = 'Driving',
  String origin = '',
  String preferredMapApp = 'System Default',
  String keyword = '',
  String radius = '',
  String radiusUnit = '',
  void Function(String url)? onSuccess,
  void Function(String message)? onError,
}) async {
  final built = qBuildMapUrl(
    mode: mode,
    latitude: latitude,
    longitude: longitude,
    address: address,
    placeName: placeName,
    travelMode: travelMode,
    origin: origin,
    preferredMapApp: preferredMapApp,
    keyword: keyword,
    radius: radius,
    radiusUnit: radiusUnit,
  );
  final url = built.url;
  if (url == null) {
    onError?.call(built.error ?? 'Could not build the map link.');
    return false;
  }

  try {
    final ok = await launchUrl(Uri.parse(url),
        mode: LaunchMode.externalApplication);
    if (ok) {
      onSuccess?.call(url);
    } else {
      onError?.call('Could not open the map.');
    }
    return ok;
  } catch (e) {
    onError?.call('Could not open the map: $e');
    return false;
  }
}

// "22.6810, 88.3638" or "22.6810 88.3638".
final RegExp _latLng =
    RegExp(r'^\s*(-?\d+(?:\.\d+)?)\s*[\s,]\s*(-?\d+(?:\.\d+)?)\s*$');

/// Pure URL builder behind [qOpenMap]: returns `url`, or `error` when the inputs
/// give nothing to open. [platform] / [web] are injectable for tests.
({String? url, String? error}) qBuildMapUrl({
  String mode = 'Show Location',
  String latitude = '',
  String longitude = '',
  String address = '',
  String placeName = '',
  String travelMode = 'Driving',
  String origin = '',
  String preferredMapApp = 'System Default',
  String keyword = '',
  String radius = '',
  String radiusUnit = '',
  TargetPlatform? platform,
  bool? web,
}) {
  final onWeb = web ?? kIsWeb;
  final target = platform ?? defaultTargetPlatform;
  final isApple = !onWeb &&
      (target == TargetPlatform.iOS || target == TargetPlatform.macOS);
  final isMobile = !onWeb &&
      (target == TargetPlatform.iOS || target == TargetPlatform.android);

  final rawAddress = address.trim();
  final rawOrigin = origin.trim().toLowerCase() == 'current' ? '' : origin.trim();

  final m = mode.toLowerCase();
  final isNavigation = m.contains('navigat');
  final isDirections = m.contains('direction') || isNavigation;
  final isNearby = m.contains('nearby') || m.contains('search');
  final isShow =
      m.contains('show') || m.contains('location') || (!isDirections && !isNearby);

  final lat = latitude.trim();
  final lng = longitude.trim();
  var hasExplicitCoords = lat.isNotEmpty && lng.isNotEmpty;
  var coords = hasExplicitCoords ? '$lat,$lng' : '';
  if (coords.isEmpty && lat.isNotEmpty) {
    final latMatch = _latLng.firstMatch(lat);
    if (latMatch != null) {
      coords = '${latMatch[1]},${latMatch[2]}';
      hasExplicitCoords = true;
    }
  }

  var street = '';
  if ((isShow || isNearby) && rawOrigin.isNotEmpty) {
    // Show Location / Search Nearby centre on the origin when one is given.
    final originMatch = _latLng.firstMatch(rawOrigin);
    if (originMatch != null) {
      coords = '${originMatch[1]},${originMatch[2]}';
      street = rawAddress;
    } else {
      street = rawOrigin;
      if (!hasExplicitCoords) coords = '';
    }
  } else if (!hasExplicitCoords) {
    final locMatch = rawAddress.isEmpty ? null : _latLng.firstMatch(rawAddress);
    if (locMatch != null) {
      coords = '${locMatch[1]},${locMatch[2]}';
    } else {
      street = rawAddress;
    }
  } else {
    street = rawAddress;
  }
  if (coords.isEmpty && street.isEmpty && rawOrigin.isEmpty) {
    street = placeName.trim();
  }

  final hasCoords = coords.isNotEmpty;
  final searchKw = keyword.trim().isNotEmpty
      ? keyword.trim()
      : (isNearby && !hasCoords ? rawAddress : '');
  // The address stood in as the search term, so it is not also a place to search
  // "near" (React would search "petrol pump near petrol pump").
  if (isNearby && keyword.trim().isEmpty && !hasCoords && street == rawAddress) {
    street = '';
  }
  final dest = coords.isNotEmpty
      ? coords
      : (street.isNotEmpty ? street : rawOrigin);

  if (isDirections) {
    if (coords.isEmpty && street.isEmpty) {
      return (url: null, error: 'No destination (lat/lng or address) provided.');
    }
  } else if (isShow) {
    if (coords.isEmpty && street.isEmpty && rawOrigin.isEmpty) {
      return (
        url: null,
        error: 'No location (lat/lng, address, or origin) provided.',
      );
    }
  } else if (isNearby) {
    if (searchKw.isEmpty && coords.isEmpty && street.isEmpty) {
      return (
        url: null,
        error: 'No keyword or location address provided for Search Nearby.',
      );
    }
  }

  final req = _Req(
    directions: isDirections,
    navigation: isNavigation,
    nearby: isNearby,
    coords: coords,
    street: street,
    dest: dest,
    origin: rawOrigin,
    travel: travelMode.trim().toLowerCase(),
    keyword: searchKw,
    radius: _parseRadius(radius, radiusUnit),
  );

  final app = preferredMapApp.trim().toLowerCase();
  final isCycling = req.travel == 'cycling' ||
      req.travel == 'bicycling' ||
      req.travel == 'bicycle';

  String url;
  if (app.contains('apple')) {
    // Apple Maps cannot route cyclists off Apple devices, so Google takes over.
    url = (isDirections && isCycling && !isApple) ? _google(req) : _apple(req);
  } else if (app.contains('waze')) {
    url = _waze(req);
  } else if (app.contains('google')) {
    url = _google(req);
  } else if (isApple) {
    url = _apple(req);
  } else if (isMobile && !isDirections) {
    // System Default on Android: hand off through a geo: URI.
    url = _geo(req);
  } else {
    url = _google(req);
  }
  return (url: url, error: null);
}

class _Req {
  const _Req({
    required this.directions,
    required this.navigation,
    required this.nearby,
    required this.coords,
    required this.street,
    required this.dest,
    required this.origin,
    required this.travel,
    required this.keyword,
    required this.radius,
  });
  final bool directions, navigation, nearby;
  final String coords, street, dest, origin, travel, keyword;
  final ({double meters, String text})? radius;
}

String _fmt(double v) => v == v.roundToDouble() ? v.toInt().toString() : '$v';

/// 500, "500m", "5km", or a bare number with [unit]. A bare number with no unit
/// is kilometres up to 50 and metres above it (same rule as React).
({double meters, String text})? _parseRadius(String radius, String unit) {
  final s = radius.trim().toLowerCase();
  if (s.isEmpty) return null;
  final n = double.tryParse(RegExp(r'^-?\d+(\.\d+)?').stringMatch(s) ?? '');
  if (n == null || n <= 0) return null;
  if (s.contains('km') || s.contains('kilometer')) {
    return (meters: n * 1000, text: '${_fmt(n)}km');
  }
  if (s.contains('m') || s.contains('meter')) {
    return (meters: n, text: '${_fmt(n)}m');
  }
  final u = unit.trim().toLowerCase();
  if (u.startsWith('k')) return (meters: n * 1000, text: '${_fmt(n)}km');
  if (u.startsWith('m')) return (meters: n, text: '${_fmt(n)}m');
  return n <= 50
      ? (meters: n * 1000, text: '${_fmt(n)}km')
      : (meters: n, text: '${_fmt(n)}m');
}

int _zoom(double? meters) {
  if (meters == null || meters <= 0) return 15;
  if (meters <= 100) return 18;
  if (meters <= 250) return 17;
  if (meters <= 500) return 16;
  if (meters <= 1000) return 15;
  if (meters <= 2000) return 14;
  if (meters <= 5000) return 13;
  if (meters <= 10000) return 12;
  if (meters <= 20000) return 11;
  if (meters <= 50000) return 10;
  return 9;
}

String _e(String s) => Uri.encodeComponent(s);

String _google(_Req r) {
  if (r.directions) {
    // Google spells cycling "bicycling"; two-wheeler is its own mode.
    final t = switch (r.travel) {
      'walking' => 'walking',
      'cycling' || 'bicycling' => 'bicycling',
      'transit' => 'transit',
      'two-wheeler' || 'twowheeler' || 'two wheeler' ||
      'motorcycle' || 'scooter' => 'two-wheeler',
      _ => 'driving',
    };
    final o = r.origin.isEmpty ? '' : '&origin=${_e(r.origin)}';
    // dir_action=navigate starts guidance at once instead of the route preview.
    final nav = r.navigation ? '&dir_action=navigate' : '';
    return 'https://www.google.com/maps/dir/?api=1&destination=${_e(r.dest)}'
        '$o&travelmode=$t$nav';
  }
  if (r.nearby) {
    final kw = r.keyword.isEmpty ? 'places' : r.keyword;
    if (r.coords.isNotEmpty) {
      return 'https://www.google.com/maps/search/${_e(kw)}/@${r.coords},'
          '${_zoom(r.radius?.meters)}z';
    }
    if (r.street.isNotEmpty) {
      final within = r.radius == null ? '' : ' within ${r.radius!.text}';
      return 'https://www.google.com/maps/search/?api=1&query='
          '${_e('$kw$within near ${r.street}')}';
    }
    return 'https://www.google.com/maps/search/?api=1&query=${_e(kw)}';
  }
  if (r.coords.isNotEmpty) {
    return 'https://www.google.com/maps/search/?api=1&query=${_e(r.coords)}';
  }
  return 'https://www.google.com/maps/search/?api=1&query=${_e(r.street.isEmpty ? r.dest : r.street)}';
}

String _apple(_Req r) {
  if (r.directions) {
    // The Apple Maps scheme has no "start guidance" flag, so Navigation and
    // Directions give the same route preview.
    final flag = switch (r.travel) {
      'walking' => '&dirflg=w',
      'transit' => '&dirflg=r',
      'cycling' || 'bicycling' || 'bicycle' => '&dirflg=c',
      'driving' => '&dirflg=d',
      _ => '',
    };
    final saddr = r.origin.isEmpty ? '' : '&saddr=${_e(r.origin)}';
    return 'https://maps.apple.com/?daddr=${_e(r.dest)}$saddr$flag';
  }
  if (r.nearby) {
    final kw = r.keyword.isEmpty ? 'places' : r.keyword;
    final z = r.radius == null ? '' : '&z=${_zoom(r.radius!.meters)}';
    final q = r.street.isEmpty ? kw : '$kw near ${r.street}';
    if (r.coords.isNotEmpty) {
      return 'https://maps.apple.com/?q=${_e(q)}&sll=${r.coords}&ll=${r.coords}$z';
    }
    return 'https://maps.apple.com/?q=${_e(r.street.isEmpty ? kw : q)}$z';
  }
  if (r.coords.isNotEmpty) {
    final q = r.street.isEmpty ? r.coords : _e(r.street);
    return 'https://maps.apple.com/?ll=${r.coords}&q=$q';
  }
  return 'https://maps.apple.com/?q=${_e(r.street.isEmpty ? r.dest : r.street)}';
}

String _waze(_Req r) {
  if (r.directions) {
    final from = r.origin.isEmpty ? '' : '&from=${_e(r.origin)}';
    if (r.coords.isNotEmpty) {
      return 'https://waze.com/ul?ll=${r.coords}&navigate=yes$from';
    }
    return 'https://waze.com/ul?q=${_e(r.dest)}&navigate=yes$from';
  }
  if (r.nearby) {
    final kw = r.keyword.isEmpty ? 'places' : r.keyword;
    final z = r.radius == null ? '' : '&z=${_zoom(r.radius!.meters)}';
    if (r.coords.isNotEmpty) {
      final q = r.street.isEmpty ? kw : '$kw near ${r.street}';
      return 'https://waze.com/ul?q=${_e(q)}&ll=${r.coords}$z';
    }
    final q = r.street.isEmpty ? kw : '$kw near ${r.street}';
    return 'https://waze.com/ul?q=${_e(q)}$z';
  }
  if (r.coords.isNotEmpty) return 'https://waze.com/ul?ll=${r.coords}';
  return 'https://waze.com/ul?q=${_e(r.street.isEmpty ? r.dest : r.street)}';
}

/// Android's system handler for Show Location / Search Nearby.
String _geo(_Req r) {
  if (r.nearby) {
    final kw = r.keyword.isEmpty ? 'places' : r.keyword;
    if (r.coords.isNotEmpty) return 'geo:${r.coords}?q=${_e(kw)}';
    if (r.street.isNotEmpty) return 'geo:0,0?q=${_e('$kw near ${r.street}')}';
    return 'geo:0,0?q=${_e(kw)}';
  }
  if (r.coords.isNotEmpty) {
    return 'geo:${r.coords}?q=${_e(r.street.isEmpty ? r.coords : r.street)}';
  }
  return 'geo:0,0?q=${_e(r.street.isEmpty ? 'Location' : r.street)}';
}
