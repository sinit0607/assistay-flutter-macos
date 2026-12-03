import 'package:flutter/material.dart';
import '../utils/color_utils.dart';

/// Theme configuration for charts.
@immutable
class ChartTheme {
  /// Primary color used for chart elements
  final Color primaryColor;

  /// Background color of the chart
  final Color backgroundColor;

  /// Color for text elements
  final Color textColor;

  /// Color for grid lines
  final Color gridColor;

  /// Color for borders and outlines
  final Color borderColor;

  /// Color for hover/selected states
  final Color accentColor;

  /// Text style for chart title
  final TextStyle titleStyle;

  /// Text style for axis labels
  final TextStyle labelStyle;

  /// Text style for tooltips
  final TextStyle tooltipStyle;

  const ChartTheme({
    required this.primaryColor,
    required this.backgroundColor,
    required this.textColor,
    required this.gridColor,
    required this.borderColor,
    required this.accentColor,
    required this.titleStyle,
    required this.labelStyle,
    required this.tooltipStyle,
  });

  /// Creates a [ChartTheme] from a JSON map.
  factory ChartTheme.fromJson(Map<String, dynamic> json) {
    // Helper to safely extract String
    String? safeString(dynamic value) {
        if (value is String) return value;
        if (value != null) return value.toString();
        return null;
    }

    final primaryColor =
        ColorUtils.fromHex(safeString(json['primaryColor']) ?? '#3498DB');
    final backgroundColor =
        ColorUtils.fromHex(safeString(json['backgroundColor']) ?? '#FFFFFF');
    final textColor =
        ColorUtils.fromHex(safeString(json['textColor']) ?? '#2C3E50');

    return ChartTheme(
      primaryColor: primaryColor,
      backgroundColor: backgroundColor,
      textColor: textColor,
      gridColor: ColorUtils.fromHex(safeString(json['gridColor']) ?? '#CCCCCC'),
      borderColor: ColorUtils.fromHex(safeString(json['borderColor']) ?? '#CCCCCC'),
      accentColor: ColorUtils.fromHex(safeString(json['accentColor']) ?? '#3498DB'),
      titleStyle: _parseTextStyle(
          (json['titleStyle'] is Map) ? Map<String, dynamic>.from(json['titleStyle']) : null,
          textColor, 16, FontWeight.bold),
      labelStyle: _parseTextStyle(
           (json['labelStyle'] is Map) ? Map<String, dynamic>.from(json['labelStyle']) : null,
          textColor, 12, FontWeight.normal),
      tooltipStyle: _parseTextStyle(
           (json['tooltipStyle'] is Map) ? Map<String, dynamic>.from(json['tooltipStyle']) : null,
          Colors.white,
          12,
          FontWeight.normal),
    );
  }

  static TextStyle _parseTextStyle(Map<String, dynamic>? json,
      Color defaultColor, double defaultSize, FontWeight defaultWeight) {
    if (json == null) {
      return TextStyle(
        color: defaultColor,
        fontSize: defaultSize,
        fontWeight: defaultWeight,
      );
    }
    
    // Helper to safely extract String
    String? safeString(dynamic value) {
        if (value is String) return value;
        if (value != null) return value.toString();
        return null;
    }

    return TextStyle(
      color: json['color'] != null
          ? ColorUtils.fromHex(safeString(json['color']) ?? '#000000')
          : defaultColor,
      fontSize: (json['fontSize'] as num?)?.toDouble() ?? defaultSize,
      fontWeight:
          _parseFontWeight(safeString(json['fontWeight'])) ?? defaultWeight,
      fontFamily: safeString(json['fontFamily']),
    );
  }

  static FontWeight? _parseFontWeight(String? weight) {
    switch (weight?.toLowerCase()) {
      case 'bold':
        return FontWeight.bold;
      case 'normal':
        return FontWeight.normal;
      case 'light':
        return FontWeight.w300;
      case 'medium':
        return FontWeight.w500;
      case 'semibold':
        return FontWeight.w600;
      case 'extrabold':
        return FontWeight.w800;
      default:
        return null;
    }
  }

  /// Default light theme.
  factory ChartTheme.defaultLight() {
    const primaryColor = Color(0xFF3498DB);
    const backgroundColor = Color(0xFFFFFFFF);
    const textColor = Color(0xFF2C3E50);

    return ChartTheme(
      primaryColor: primaryColor,
      backgroundColor: backgroundColor,
      textColor: textColor,
      gridColor: textColor.withOpacity(0.2),
      borderColor: textColor.withOpacity(0.3),
      accentColor: primaryColor.withOpacity(0.8),
      titleStyle: const TextStyle(
        color: textColor,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
      labelStyle: const TextStyle(
        color: textColor,
        fontSize: 12,
        fontWeight: FontWeight.normal,
      ),
      tooltipStyle: const TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.normal,
      ),
    );
  }

  /// Default dark theme.
  factory ChartTheme.defaultDark() {
    const primaryColor = Color(0xFF5DADE2);
    const backgroundColor = Color(0xFF2C3E50);
    const textColor = Color(0xFFECF0F1);

    return ChartTheme(
      primaryColor: primaryColor,
      backgroundColor: backgroundColor,
      textColor: textColor,
      gridColor: textColor.withOpacity(0.2),
      borderColor: textColor.withOpacity(0.3),
      accentColor: primaryColor.withOpacity(0.8),
      titleStyle: const TextStyle(
        color: textColor,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
      labelStyle: const TextStyle(
        color: textColor,
        fontSize: 12,
        fontWeight: FontWeight.normal,
      ),
      tooltipStyle: const TextStyle(
        color: Color(0xFF2C3E50),
        fontSize: 12,
        fontWeight: FontWeight.normal,
      ),
    );
  }

  /// Converts this theme to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'primaryColor': ColorUtils.toHex(primaryColor),
      'backgroundColor': ColorUtils.toHex(backgroundColor),
      'textColor': ColorUtils.toHex(textColor),
      'gridColor': ColorUtils.toHex(gridColor),
      'borderColor': ColorUtils.toHex(borderColor),
      'accentColor': ColorUtils.toHex(accentColor),
      'titleStyle': {
        'color': ColorUtils.toHex(titleStyle.color ?? textColor),
        'fontSize': titleStyle.fontSize,
        'fontWeight': _fontWeightToString(titleStyle.fontWeight),
        'fontFamily': titleStyle.fontFamily,
      },
      'labelStyle': {
        'color': ColorUtils.toHex(labelStyle.color ?? textColor),
        'fontSize': labelStyle.fontSize,
        'fontWeight': _fontWeightToString(labelStyle.fontWeight),
        'fontFamily': labelStyle.fontFamily,
      },
      'tooltipStyle': {
        'color': ColorUtils.toHex(tooltipStyle.color ?? Colors.white),
        'fontSize': tooltipStyle.fontSize,
        'fontWeight': _fontWeightToString(tooltipStyle.fontWeight),
        'fontFamily': tooltipStyle.fontFamily,
      },
    };
  }

  static String? _fontWeightToString(FontWeight? weight) {
    switch (weight) {
      case FontWeight.bold:
        return 'bold';
      case FontWeight.normal:
        return 'normal';
      case FontWeight.w300:
        return 'light';
      case FontWeight.w500:
        return 'medium';
      case FontWeight.w600:
        return 'semibold';
      case FontWeight.w800:
        return 'extrabold';
      default:
        return null;
    }
  }

  /// Creates a copy of this theme with updated values.
  ChartTheme copyWith({
    Color? primaryColor,
    Color? backgroundColor,
    Color? textColor,
    Color? gridColor,
    Color? borderColor,
    Color? accentColor,
    TextStyle? titleStyle,
    TextStyle? labelStyle,
    TextStyle? tooltipStyle,
  }) {
    return ChartTheme(
      primaryColor: primaryColor ?? this.primaryColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textColor: textColor ?? this.textColor,
      gridColor: gridColor ?? this.gridColor,
      borderColor: borderColor ?? this.borderColor,
      accentColor: accentColor ?? this.accentColor,
      titleStyle: titleStyle ?? this.titleStyle,
      labelStyle: labelStyle ?? this.labelStyle,
      tooltipStyle: tooltipStyle ?? this.tooltipStyle,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChartTheme &&
          runtimeType == other.runtimeType &&
          primaryColor == other.primaryColor &&
          backgroundColor == other.backgroundColor &&
          textColor == other.textColor &&
          gridColor == other.gridColor &&
          borderColor == other.borderColor &&
          accentColor == other.accentColor;

  @override
  int get hashCode =>
      primaryColor.hashCode ^
      backgroundColor.hashCode ^
      textColor.hashCode ^
      gridColor.hashCode ^
      borderColor.hashCode ^
      accentColor.hashCode;

  @override
  String toString() {
    return 'ChartTheme(primaryColor: $primaryColor, backgroundColor: $backgroundColor, textColor: $textColor)';
  }
}
