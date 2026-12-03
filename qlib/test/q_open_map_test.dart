import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter_test/flutter_test.dart';
// qlib also exports string helpers named endsWith / startsWith, which clash with
// the matchers this test uses.
import 'package:qlib/qlib.dart' hide contains, endsWith, startsWith;

/// Open Map / Directions (DP-012): the URL rules mirror the ReactJS util.
String url(
  String mode, {
  String latitude = '',
  String longitude = '',
  String address = '',
  String travelMode = 'Driving',
  String origin = '',
  String app = 'Google Maps',
  String keyword = '',
  String radius = '',
  String radiusUnit = '',
  TargetPlatform platform = TargetPlatform.android,
  bool web = false,
}) {
  final built = qBuildMapUrl(
    mode: mode,
    latitude: latitude,
    longitude: longitude,
    address: address,
    travelMode: travelMode,
    origin: origin,
    preferredMapApp: app,
    keyword: keyword,
    radius: radius,
    radiusUnit: radiusUnit,
    platform: platform,
    web: web,
  );
  expect(built.error, isNull);
  return built.url!;
}

String? error(String mode, {String address = '', String keyword = ''}) =>
    qBuildMapUrl(mode: mode, address: address, keyword: keyword).error;

void main() {
  group('Google Maps', () {
    test('show location by coordinates', () {
      expect(url('Show Location', latitude: '21.2147296', longitude: '72.8762885'),
          'https://www.google.com/maps/search/?api=1&query=21.2147296%2C72.8762885');
    });

    test('a "lat,lng" address is read as coordinates', () {
      expect(url('Show Location', address: '22.3072, 73.1812'),
          'https://www.google.com/maps/search/?api=1&query=22.3072%2C73.1812');
    });

    test('directions with an origin and travel mode', () {
      expect(url('Directions', address: 'yogi chowk', origin: 'kamrej', travelMode: 'Cycling'),
          'https://www.google.com/maps/dir/?api=1&destination=yogi%20chowk&origin=kamrej&travelmode=bicycling');
    });

    test('"current" origin is left to the maps app', () {
      expect(url('Directions', address: 'Surat', origin: 'current'),
          'https://www.google.com/maps/dir/?api=1&destination=Surat&travelmode=driving');
    });

    test('Navigation starts guidance, Directions does not', () {
      expect(url('Navigation', address: 'Surat'), endsWith('&dir_action=navigate'));
      expect(url('Directions', address: 'Surat'), isNot(contains('dir_action')));
    });

    test('two-wheeler is its own Google mode', () {
      expect(url('Directions', address: 'Surat', travelMode: 'Two-wheeler'),
          contains('travelmode=two-wheeler'));
    });

    test('search nearby around coordinates uses the keyword and radius zoom', () {
      expect(
          url('Search Nearby',
              latitude: '21.2147296', longitude: '72.8762885', keyword: 'hotel', radius: '500m'),
          'https://www.google.com/maps/search/hotel/@21.2147296,72.8762885,16z');
    });

    test('search nearby around an address folds the radius into the query', () {
      expect(url('Search Nearby', address: 'Surat', keyword: 'hotel', radius: '5km'),
          'https://www.google.com/maps/search/?api=1&query=hotel%20within%205km%20near%20Surat');
    });

    test('search nearby with only an address searches for it', () {
      expect(url('Search Nearby', address: 'petrol pump'),
          'https://www.google.com/maps/search/?api=1&query=petrol%20pump');
    });
  });

  group('Apple Maps and Waze', () {
    test('apple directions use dirflg and saddr', () {
      expect(url('Directions', address: 'Surat', origin: 'Kamrej', travelMode: 'Walking', app: 'Apple Maps'),
          'https://maps.apple.com/?daddr=Surat&saddr=Kamrej&dirflg=w');
    });

    test('apple nearby around coordinates', () {
      expect(
          url('Search Nearby',
              latitude: '21.2', longitude: '72.8', keyword: 'hotel', radius: '5', app: 'Apple Maps'),
          'https://maps.apple.com/?q=hotel&sll=21.2,72.8&ll=21.2,72.8&z=13');
    });

    test('apple cannot route cyclists off Apple devices, so Google does', () {
      expect(url('Directions', address: 'Surat', travelMode: 'Cycling', app: 'Apple Maps'),
          contains('google.com/maps/dir'));
      expect(
          url('Directions',
              address: 'Surat', travelMode: 'Cycling', app: 'Apple Maps', platform: TargetPlatform.iOS),
          contains('dirflg=c'));
    });

    test('waze directions navigate straight away', () {
      expect(url('Directions', latitude: '21.2', longitude: '72.8', app: 'Waze'),
          'https://waze.com/ul?ll=21.2,72.8&navigate=yes');
      expect(url('Directions', address: 'Surat', origin: 'Kamrej', app: 'Waze'),
          'https://waze.com/ul?q=Surat&navigate=yes&from=Kamrej');
    });

    test('waze search nearby', () {
      expect(url('Search Nearby', address: 'Surat', keyword: 'hotel', app: 'Waze'),
          'https://waze.com/ul?q=hotel%20near%20Surat');
    });
  });

  group('System Default', () {
    test('Android show location hands off through a geo: link', () {
      expect(url('Show Location', latitude: '21.2', longitude: '72.8', app: 'System Default'),
          'geo:21.2,72.8?q=21.2%2C72.8');
      expect(url('Search Nearby', latitude: '21.2', longitude: '72.8', keyword: 'hotel', app: 'System Default'),
          'geo:21.2,72.8?q=hotel');
    });

    test('Android directions use Google', () {
      expect(url('Directions', address: 'Surat', app: 'System Default'),
          contains('google.com/maps/dir'));
    });

    test('iOS uses Apple Maps; web and desktop use Google', () {
      expect(url('Show Location', address: 'Surat', app: 'System Default', platform: TargetPlatform.iOS),
          'https://maps.apple.com/?q=Surat');
      expect(url('Show Location', address: 'Surat', app: 'System Default', web: true),
          contains('google.com/maps/search'));
      expect(url('Show Location', address: 'Surat', app: 'System Default', platform: TargetPlatform.windows),
          contains('google.com/maps/search'));
    });
  });

  group('Show Location / Search Nearby centre on the origin when given', () {
    test('a coordinate origin becomes the centre', () {
      expect(url('Show Location', address: 'Office', origin: '21.2, 72.8'),
          'https://www.google.com/maps/search/?api=1&query=21.2%2C72.8');
    });
  });

  group('errors', () {
    test('directions need a destination', () {
      expect(error('Directions'), 'No destination (lat/lng or address) provided.');
    });
    test('show location needs something to show', () {
      expect(error('Show Location'), 'No location (lat/lng, address, or origin) provided.');
    });
    test('search nearby needs a keyword or a place', () {
      expect(error('Search Nearby'), 'No keyword or location address provided for Search Nearby.');
      expect(error('Search Nearby', keyword: 'hotel'), isNull);
    });
  });

  group('radius', () {
    String z(String radius, {String unit = ''}) => url('Search Nearby',
        latitude: '1', longitude: '2', keyword: 'x', radius: radius, radiusUnit: unit);
    test('a bare number is km up to 50, metres above', () {
      expect(z('5'), endsWith(',13z')); // 5 km
      expect(z('500'), endsWith(',16z')); // 500 m
    });
    test('the unit field decides a bare number', () {
      expect(z('500', unit: 'km'), endsWith(',9z'));
      expect(z('500', unit: 'm'), endsWith(',16z'));
    });
    test('no radius keeps the default zoom', () {
      expect(z(''), endsWith(',15z'));
    });
  });
}
