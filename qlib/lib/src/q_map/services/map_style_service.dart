/// Provides style names for dropdowns and style arrays for Google Maps Tile API.
class MapStyleService {
  MapStyleService._();

  static final Map<String, List<Map<String, dynamic>>> _styles = {
    "Eclipse": [
      { "featureType": "all", "elementType": "labels.text.fill", "stylers": [{ "color": "#ffffff" }] },
      { "featureType": "all", "elementType": "labels.text.stroke", "stylers": [{ "color": "#000000" }, { "lightness": 13 }] },
      { "featureType": "administrative", "elementType": "geometry.fill", "stylers": [{ "color": "#000000" }] },
      { "featureType": "administrative", "elementType": "geometry.stroke", "stylers": [{ "color": "#144b53" }, { "lightness": 14 }, { "weight": 1 }] },
      { "featureType": "landscape", "elementType": "all", "stylers": [{ "color": "#08304b" }] },
      { "featureType": "poi", "elementType": "geometry", "stylers": [{ "color": "#0c4152" }, { "lightness": 5 }] },
      { "featureType": "road.highway", "elementType": "geometry.fill", "stylers": [{ "color": "#000000" }] },
      { "featureType": "road.highway", "elementType": "geometry.stroke", "stylers": [{ "color": "#0b434f" }, { "lightness": 25 }] },
      { "featureType": "road.arterial", "elementType": "geometry.fill", "stylers": [{ "color": "#000000" }] },
      { "featureType": "road.arterial", "elementType": "geometry.stroke", "stylers": [{ "color": "#0b3d51" }, { "lightness": 16 }] },
      { "featureType": "road.local", "elementType": "geometry", "stylers": [{ "color": "#000000" }] },
      { "featureType": "transit", "elementType": "all", "stylers": [{ "color": "#146474" }] },
      { "featureType": "water", "elementType": "all", "stylers": [{ "color": "#021019" }] }
    ],
    "Alabaster": [
      { "featureType": "all", "elementType": "labels.text.fill", "stylers": [{ "color": "#616161" }] },
      { "featureType": "all", "elementType": "labels.text.stroke", "stylers": [{ "color": "#f5f5f5" }] },
      { "featureType": "administrative", "elementType": "geometry.fill", "stylers": [{ "color": "#f5f5f5" }] },
      { "featureType": "administrative", "elementType": "geometry.stroke", "stylers": [{ "color": "#e0e0e0" }, { "weight": 1 }] },
      { "featureType": "landscape", "elementType": "all", "stylers": [{ "color": "#f5f5f5" }] },
      { "featureType": "poi", "elementType": "geometry", "stylers": [{ "color": "#eeeeee" }] },
      { "featureType": "road.highway", "elementType": "geometry.fill", "stylers": [{ "color": "#ffffff" }] },
      { "featureType": "road.highway", "elementType": "geometry.stroke", "stylers": [{ "color": "#dadada" }] },
      { "featureType": "road.arterial", "elementType": "geometry.fill", "stylers": [{ "color": "#ffffff" }] },
      { "featureType": "road.arterial", "elementType": "geometry.stroke", "stylers": [{ "color": "#e8e8e8" }] },
      { "featureType": "road.local", "elementType": "geometry", "stylers": [{ "color": "#ffffff" }] },
      { "featureType": "transit", "elementType": "all", "stylers": [{ "color": "#e5e5e5" }] },
      { "featureType": "water", "elementType": "all", "stylers": [{ "color": "#c9c9c9" }] }
    ],
    "Candy": [
      { "featureType": "all", "elementType": "labels.text.fill", "stylers": [{ "color": "#4a4a4a" }] },
      { "featureType": "all", "elementType": "labels.text.stroke", "stylers": [{ "visibility": "on" }, { "color": "#ffffff" }, { "weight": 3 }] },
      { "featureType": "administrative", "elementType": "geometry.fill", "stylers": [{ "color": "#eef3ec" }] },
      { "featureType": "administrative", "elementType": "geometry.stroke", "stylers": [{ "color": "#d0e0cc" }, { "weight": 1 }] },
      { "featureType": "landscape", "elementType": "all", "stylers": [{ "color": "#eef3ec" }] },
      { "featureType": "poi", "elementType": "geometry", "stylers": [{ "color": "#b3e59f" }] },
      { "featureType": "road.highway", "elementType": "geometry.fill", "stylers": [{ "color": "#fffc00" }] },
      { "featureType": "road.highway", "elementType": "geometry.stroke", "stylers": [{ "color": "#ffffff" }, { "weight": 2 }] },
      { "featureType": "road.arterial", "elementType": "geometry.fill", "stylers": [{ "color": "#fffc00" }] },
      { "featureType": "road.arterial", "elementType": "geometry.stroke", "stylers": [{ "color": "#ffffff" }, { "weight": 1 }] },
      { "featureType": "road.local", "elementType": "geometry", "stylers": [{ "color": "#ffffff" }] },
      { "featureType": "transit", "elementType": "all", "stylers": [{ "color": "#e8f5e9" }] },
      { "featureType": "water", "elementType": "all", "stylers": [{ "color": "#44c1e6" }] }
    ],
    "Nautical": [
      { "featureType": "all", "elementType": "labels.text.fill", "stylers": [{ "color": "#1a1a1a" }] },
      { "featureType": "all", "elementType": "labels.text.stroke", "stylers": [{ "color": "#ffffff" }, { "weight": 3 }] },
      { "featureType": "administrative", "elementType": "geometry.fill", "stylers": [{ "color": "#f2f2f2" }] },
      { "featureType": "administrative", "elementType": "geometry.stroke", "stylers": [{ "color": "#d1d1d1" }, { "weight": 1 }] },
      { "featureType": "landscape", "elementType": "all", "stylers": [{ "color": "#f2f2f2" }] },
      { "featureType": "poi", "elementType": "geometry", "stylers": [{ "color": "#e0e8e2" }] },
      { "featureType": "road.highway", "elementType": "geometry.fill", "stylers": [{ "color": "#ffffff" }] },
      { "featureType": "road.highway", "elementType": "geometry.stroke", "stylers": [{ "color": "#d1d1d1" }] },
      { "featureType": "road.arterial", "elementType": "geometry.fill", "stylers": [{ "color": "#ffffff" }] },
      { "featureType": "road.arterial", "elementType": "geometry.stroke", "stylers": [{ "color": "#d1d1d1" }] },
      { "featureType": "road.local", "elementType": "geometry", "stylers": [{ "color": "#ffffff" }] },
      { "featureType": "transit", "elementType": "all", "stylers": [{ "visibility": "off" }] },
      { "featureType": "water", "elementType": "all", "stylers": [{ "color": "#0055a5" }] }
    ],
    "Parchment": [
      { "featureType": "all", "elementType": "labels.text.fill", "stylers": [{ "color": "#5c5c5c" }] },
      { "featureType": "all", "elementType": "labels.text.stroke", "stylers": [{ "color": "#f0f3f4" }] },
      { "featureType": "administrative", "elementType": "geometry.fill", "stylers": [{ "color": "#f0f3f4" }] },
      { "featureType": "administrative", "elementType": "geometry.stroke", "stylers": [{ "color": "#cfcfcf" }, { "weight": 1 }] },
      { "featureType": "landscape", "elementType": "all", "stylers": [{ "color": "#f0f3f4" }] },
      { "featureType": "poi", "elementType": "geometry", "stylers": [{ "visibility": "off" }] },
      { "featureType": "road.highway", "elementType": "geometry.fill", "stylers": [{ "color": "#ffffff" }] },
      { "featureType": "road.highway", "elementType": "geometry.stroke", "stylers": [{ "color": "#cfcfcf" }, { "weight": 1 }] },
      { "featureType": "road.arterial", "elementType": "geometry.fill", "stylers": [{ "color": "#ffffff" }] },
      { "featureType": "road.arterial", "elementType": "geometry.stroke", "stylers": [{ "color": "#e0e0e0" }, { "weight": 1 }] },
      { "featureType": "road.local", "elementType": "geometry", "stylers": [{ "color": "#ffffff" }] },
      { "featureType": "transit", "elementType": "all", "stylers": [{ "visibility": "off" }] },
      { "featureType": "water", "elementType": "all", "stylers": [{ "color": "#cddced" }] }
    ]
  }
  ;

  static List<String>? _styleNames;

  /// Returns style names for dropdown (Alabaster, Candy, Eclipse, Nautical, Parchment).
  static List<String> get styleNames {
    _styleNames ??= _styles.keys.toList()..sort();
    return List.unmodifiable(_styleNames!);
  }

  /// Returns the style array for the given name, or null if not found.
  static List<Map<String, dynamic>>? getStyles(String styleName) {
    return _styles[styleName];
  }

  /// Whether styles are available.
  static bool get isLoaded => true;

  /// Placeholder for backward compatibility.
  static Future<void> load() async {}
}
