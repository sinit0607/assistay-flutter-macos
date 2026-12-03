import 'package:flutter/material.dart';

/// A custom ThemeExtension for [qlib] to allow app-defined brand colors.
class QThemeExtension extends ThemeExtension<QThemeExtension> {
  final Object extensionKey;
  final Map<String, Color> customColors;
  final Map<String, String Function(BuildContext)> customSizes;
  final Map<String, String Function(BuildContext)> customPercentage;
  final Map<String, String Function(BuildContext)> customNumber;
  final Map<String, String Function(BuildContext)> customFontFamily;

  const QThemeExtension({
    this.extensionKey = QThemeExtension,
    required this.customColors,
    this.customSizes = const {},
    this.customPercentage = const {},
    this.customNumber = const {},
    this.customFontFamily = const {},
  });

  @override
  Object get type => extensionKey;

  @override
  QThemeExtension copyWith({
    Object? extensionKey,
    Map<String, Color>? customColors,
    Map<String, String Function(BuildContext)>? customSizes,
    Map<String, String Function(BuildContext)>? customPercentage,
    Map<String, String Function(BuildContext)>? customNumber,
    Map<String, String Function(BuildContext)>? customFontFamily,
  }) {
    return QThemeExtension(
      extensionKey: extensionKey ?? this.extensionKey,
      customColors: customColors ?? this.customColors,
      customSizes: customSizes ?? this.customSizes,
      customPercentage: customPercentage ?? this.customPercentage,
      customNumber: customNumber ?? this.customNumber,
      customFontFamily: customFontFamily ?? this.customFontFamily,
    );
  }

  @override
  QThemeExtension lerp(ThemeExtension<QThemeExtension>? other, double t) {
    if (other is! QThemeExtension) return this;

    final lerpedColors = <String, Color>{};
    final allKeys = {...customColors.keys, ...other.customColors.keys};

    for (final key in allKeys) {
      final color1 = customColors[key];
      final color2 = other.customColors[key];

      if (color1 != null && color2 != null) {
        lerpedColors[key] = Color.lerp(color1, color2, t)!;
      } else {
        lerpedColors[key] = color2 ?? color1!;
      }
    }

    final mergedSizes = {...customSizes, ...other.customSizes};
    final mergedPercentage = {...customPercentage, ...other.customPercentage};
    final mergedNumber = {...customNumber, ...other.customNumber};
    final mergedFontFamily = {...customFontFamily, ...other.customFontFamily};

    return QThemeExtension(
      extensionKey: extensionKey,
      customColors: lerpedColors,
      customSizes: mergedSizes,
      customPercentage: mergedPercentage,
      customNumber: mergedNumber,
      customFontFamily: mergedFontFamily,
    );
  }
}
