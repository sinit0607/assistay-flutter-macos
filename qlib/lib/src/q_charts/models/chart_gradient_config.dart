import 'package:flutter/material.dart';

@immutable
class ChartGradientConfig {
  final bool enabled;
  final List<Color> colors;
  final List<double>? stops;
  final AlignmentGeometry begin;
  final AlignmentGeometry end;

  const ChartGradientConfig({
    this.enabled = true,
    required this.colors,
    this.stops,
    this.begin = Alignment.topCenter,
    this.end = Alignment.bottomCenter,
  });

  factory ChartGradientConfig.fromJson(Map<String, dynamic> json) {
    // Parse colors
    List<Color> colors = [];
    if (json['colors'] is List) {
      colors = (json['colors'] as List).map<Color>((c) {
        if (c is Color) return c;
        if (c is String) {
          final hex = c.replaceAll('#', '');
          return Color(int.parse('FF$hex', radix: 16));
        }
        return Colors.blue; 
      }).toList();
    }

    return ChartGradientConfig(
      enabled: json['enabled'] as bool? ?? true,
      colors: colors,
      stops: (json['stops'] as List?)?.map((e) => (e as num).toDouble()).toList(),
      // Simple parsing of alignment strings, fallback to default
      begin: _parseAlignment(json['begin']) ?? Alignment.topCenter,
      end: _parseAlignment(json['end']) ?? Alignment.bottomCenter,
    );
  }

  static Alignment? _parseAlignment(String? value) {
    switch (value) {
      case 'topLeft': return Alignment.topLeft;
      case 'topCenter': return Alignment.topCenter;
      case 'topRight': return Alignment.topRight;
      case 'centerLeft': return Alignment.centerLeft;
      case 'center': return Alignment.center;
      case 'centerRight': return Alignment.centerRight;
      case 'bottomLeft': return Alignment.bottomLeft;
      case 'bottomCenter': return Alignment.bottomCenter;
      case 'bottomRight': return Alignment.bottomRight;
      default: return null;
    }
  }
}
