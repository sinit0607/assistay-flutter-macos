import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Utility functions for color manipulation and conversion.
class ColorUtils {
  ColorUtils._();

  /// Converts a hex string to a Color object.
  ///
  /// Supports formats: #RGB, #RRGGBB, #ARGB, #AARRGGBB
  /// Examples: "#FF0000", "#F00", "#80FF0000"
  static Color fromHex(String hex) {
    if (hex.isEmpty) {
      throw ArgumentError('Hex string cannot be empty');
    }

    // Remove the hash if present
    hex = hex.replaceFirst('#', '');

    // Validate hex string
    if (!RegExp(r'^[0-9A-Fa-f]+$').hasMatch(hex)) {
      throw ArgumentError('Invalid hex color format: #$hex');
    }

    int value;
    switch (hex.length) {
      case 3: // RGB
        value = int.parse(hex, radix: 16);
        // Convert RGB to RRGGBB
        final r = (value >> 8) & 0xF;
        final g = (value >> 4) & 0xF;
        final b = value & 0xF;
        value = 0xFF000000 | (r << 20) | (r << 16) | (g << 12) | (g << 8) | (b << 4) | b;
        break;
      case 4: // ARGB
        value = int.parse(hex, radix: 16);
        // Convert ARGB to AARRGGBB
        final a = (value >> 12) & 0xF;
        final r = (value >> 8) & 0xF;
        final g = (value >> 4) & 0xF;
        final b = value & 0xF;
        value = (a << 28) | (a << 24) | (r << 20) | (r << 16) | (g << 12) | (g << 8) | (b << 4) | b;
        break;
      case 6: // RRGGBB
        value = 0xFF000000 | int.parse(hex, radix: 16);
        break;
      case 8: // AARRGGBB
        value = int.parse(hex, radix: 16);
        break;
      default:
        throw ArgumentError('Invalid hex color length: $hex (expected 3, 4, 6, or 8 characters)');
    }

    return Color(value);
  }

  /// Converts a Color object to a hex string.
  ///
  /// [includeAlpha] determines whether to include alpha channel in output.
  /// Returns format: #RRGGBB or #AARRGGBB
  static String toHex(Color color, {bool includeAlpha = false}) {
    if (includeAlpha) {
      return '#${color.value.toRadixString(16).padLeft(8, '0').toUpperCase()}';
    } else {
      final rgb = color.value & 0xFFFFFF;
      return '#${rgb.toRadixString(16).padLeft(6, '0').toUpperCase()}';
    }
  }

  /// Creates a color with the specified opacity.
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(math.max(0.0, math.min(1.0, opacity)));
  }

  /// Interpolates between two colors.
  ///
  /// [t] should be between 0.0 and 1.0, where 0.0 returns [a] and 1.0 returns [b].
  static Color lerp(Color a, Color b, double t) {
    return Color.lerp(a, b, math.max(0.0, math.min(1.0, t))) ?? a;
  }

  /// Generates a list of interpolated colors between start and end.
  static List<Color> generateGradient(Color start, Color end, int steps) {
    if (steps < 2) {
      throw ArgumentError('Steps must be at least 2');
    }

    final colors = <Color>[];
    for (int i = 0; i < steps; i++) {
      final t = i / (steps - 1);
      colors.add(lerp(start, end, t));
    }
    return colors;
  }

  /// Darkens a color by the specified amount.
  ///
  /// [amount] should be between 0.0 (no change) and 1.0 (black).
  static Color darken(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    final newLightness = math.max(0.0, hsl.lightness - amount);
    return hsl.withLightness(newLightness).toColor();
  }

  /// Lightens a color by the specified amount.
  ///
  /// [amount] should be between 0.0 (no change) and 1.0 (white).
  static Color lighten(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    final newLightness = math.min(1.0, hsl.lightness + amount);
    return hsl.withLightness(newLightness).toColor();
  }

  /// Returns the luminance of a color (0.0 = black, 1.0 = white).
  static double getLuminance(Color color) {
    return color.computeLuminance();
  }

  /// Determines if a color is considered "dark" based on luminance.
  static bool isDark(Color color) {
    return getLuminance(color) < 0.5;
  }

  /// Determines if a color is considered "light" based on luminance.
  static bool isLight(Color color) {
    return !isDark(color);
  }

  /// Returns a contrasting color (black or white) for the given color.
  static Color getContrastingColor(Color color) {
    return isDark(color) ? Colors.white : Colors.black;
  }

  /// Calculates the contrast ratio between two colors.
  ///
  /// Returns a value between 1.0 (no contrast) and 21.0 (maximum contrast).
  /// A ratio of 4.5:1 is recommended for normal text, 3:1 for large text.
  static double getContrastRatio(Color foreground, Color background) {
    final foregroundLuminance = getLuminance(foreground);
    final backgroundLuminance = getLuminance(background);

    final lighter = math.max(foregroundLuminance, backgroundLuminance);
    final darker = math.min(foregroundLuminance, backgroundLuminance);

    return (lighter + 0.05) / (darker + 0.05);
  }

  /// Generates a random color.
  static Color random([math.Random? random]) {
    random ??= math.Random();
    return Color.fromARGB(
      255,
      random.nextInt(256),
      random.nextInt(256),
      random.nextInt(256),
    );
  }

  /// Predefined color palettes for charts.
  static const List<Color> defaultPalette = [
    Color(0xFF3498DB), // Blue
    Color(0xFFE74C3C), // Red
    Color(0xFF2ECC71), // Green
    Color(0xFFF39C12), // Orange
    Color(0xFF9B59B6), // Purple
    Color(0xFF1ABC9C), // Turquoise
    Color(0xFFE67E22), // Carrot
    Color(0xFF34495E), // Wet Asphalt
  ];

  static const List<Color> pastelPalette = [
    Color(0xFFAED6F1), // Light Blue
    Color(0xFFF1948A), // Light Red
    Color(0xFFA9DFBF), // Light Green
    Color(0xFFFAD7A0), // Light Orange
    Color(0xFFD2B4DE), // Light Purple
    Color(0xFFA3E4D7), // Light Turquoise
    Color(0xFFF8C471), // Light Carrot
    Color(0xFFABB2B9), // Light Gray
  ];

  static const List<Color> vibrantPalette = [
    Color(0xFF007FFF), // Azure
    Color(0xFFFF1493), // Deep Pink
    Color(0xFF00FF7F), // Spring Green
    Color(0xFFFF8C00), // Dark Orange
    Color(0xFF8A2BE2), // Blue Violet
    Color(0xFF00CED1), // Dark Turquoise
    Color(0xFFFF4500), // Orange Red
    Color(0xFF4169E1), // Royal Blue
  ];

  /// Returns a color from the specified palette.
  ///
  /// Cycles through the palette if index exceeds palette length.
  static Color fromPalette(List<Color> palette, int index) {
    if (palette.isEmpty) {
      throw ArgumentError('Palette cannot be empty');
    }
    return palette[index % palette.length];
  }

  /// Gets a color from the default palette.
  static Color getDefaultColor(int index) {
    return fromPalette(defaultPalette, index);
  }

  /// Gets a color from the pastel palette.
  static Color getPastelColor(int index) {
    return fromPalette(pastelPalette, index);
  }

  /// Gets a color from the vibrant palette.
  static Color getVibrantColor(int index) {
    return fromPalette(vibrantPalette, index);
  }
}
