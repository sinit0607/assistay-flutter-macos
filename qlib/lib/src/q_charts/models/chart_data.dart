// lib/src/models/chart_data.dart
import 'package:flutter/material.dart';
import '../utils/color_utils.dart';

/// Represents a gradient configuration for chart elements
@immutable
class ChartGradient {
  /// List of colors for the gradient
  final List<Color> colors;

  /// Optional stops for gradient colors (0.0 to 1.0)
  final List<double>? stops;

  /// Direction of the gradient
  final String direction;

  const ChartGradient({
    required this.colors,
    this.stops,
    this.direction = 'horizontal', // horizontal, vertical, diagonal, etc.
  });

  /// Creates a [ChartGradient] from a JSON map.
  factory ChartGradient.fromJson(Map<String, dynamic> json) {
    final List<String> colorStrings = List<String>.from(json['colors'] ?? []);
    final List<Color> colors = colorStrings.map((colorStr) => ColorUtils.fromHex(colorStr)).toList();

    List<double>? stops;
    if (json['stops'] != null) {
      stops = List<double>.from(json['stops']);
    }

    return ChartGradient(
      colors: colors,
      stops: stops,
      direction: json['direction'] ?? 'horizontal',
    );
  }

  /// Converts this gradient to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'colors': colors.map((color) => ColorUtils.toHex(color)).toList(),
      if (stops != null) 'stops': stops,
      'direction': direction,
    };
  }

  /// Validates that this gradient has valid configuration.
  bool isValid() {
    return colors.isNotEmpty &&
        (stops == null || stops!.length == colors.length);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is ChartGradient &&
              runtimeType == other.runtimeType &&
              colors.toString() == other.colors.toString() &&
              stops.toString() == other.stops.toString() &&
              direction == other.direction;

  @override
  int get hashCode => colors.hashCode ^ stops.hashCode ^ direction.hashCode;

  @override
  String toString() => 'ChartGradient(colors: ${colors.length}, direction: $direction)';
}

/// Represents a single data point in a chart.
@immutable
class ChartDataPoint {
  /// The x-axis value (can be String, num, or DateTime)
  final dynamic x;

  /// The y-axis value (must be numeric)
  final double y;

  /// Optional label for the data point
  final String? label;

  /// Optional custom color for this data point
  final Color? color;

  /// Optional gradient configuration for this data point
  final ChartGradient? gradient;

  /// Optional metadata for custom use cases
  final Map<String, dynamic>? metadata;

  const ChartDataPoint({
    required this.x,
    required this.y,
    this.label,
    this.color,
    this.gradient,
    this.metadata,
  });

  /// Creates a [ChartDataPoint] from a JSON map.
  factory ChartDataPoint.fromJson(Map<String, dynamic> json) {
    Color? color;
    if (json['color'] != null) {
      color = ColorUtils.fromHex(json['color'] as String);
    }

    ChartGradient? gradient;
    if (json['gradient'] != null) {
      final gradientMap = json['gradient'];
      if (gradientMap is Map<String, dynamic>) {
        gradient = ChartGradient.fromJson(gradientMap);
      } else if (gradientMap is Map) {
         gradient = ChartGradient.fromJson(Map<String, dynamic>.from(gradientMap));
      }
    }

    return ChartDataPoint(
      x: json['x'] ?? 0,
      y: (json['y'] as num?)?.toDouble() ?? 0.0,
      label: json['label'] as String?,
      color: color,
      gradient: gradient,
      metadata: (json['metadata'] is Map)
          ? Map<String, dynamic>.from(json['metadata'] as Map)
          : const {},
    );
  }

  /// Converts this data point to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'x': x,
      'y': y,
      if (label != null) 'label': label,
      if (color != null) 'color': ColorUtils.toHex(color!),
      if (gradient != null) 'gradient': gradient!.toJson(),
      if (metadata != null) 'metadata': metadata,
    };
  }

  /// Validates that this data point has valid values.
  bool isValid() {
    final hasValidCoordinates = x != null && y.isFinite && !y.isNaN;
    final hasValidGradient = gradient == null || gradient!.isValid();
    return hasValidCoordinates && hasValidGradient;
  }

  /// Creates a copy of this data point with updated values.
  ChartDataPoint copyWith({
    dynamic x,
    double? y,
    String? label,
    Color? color,
    ChartGradient? gradient,
    Map<String, dynamic>? metadata,
  }) {
    return ChartDataPoint(
      x: x ?? this.x,
      y: y ?? this.y,
      label: label ?? this.label,
      color: color ?? this.color,
      gradient: gradient ?? this.gradient,
      metadata: metadata ?? this.metadata,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is ChartDataPoint &&
              runtimeType == other.runtimeType &&
              x == other.x &&
              y == other.y &&
              label == other.label &&
              color == other.color &&
              gradient == other.gradient;

  @override
  int get hashCode =>
      x.hashCode ^
      y.hashCode ^
      label.hashCode ^
      color.hashCode ^
      gradient.hashCode;

  @override
  String toString() => 'ChartDataPoint(x: $x, y: $y, label: $label)';
}

/// Represents a series of data points with common styling.
@immutable
class BarColumnChartSeries {
  /// Unique identifier for this series
  final String id;

  /// Display name for this series
  final String name;

  /// Data points in this series
  final List<ChartDataPoint> data;

  /// Color for this series (overrides individual point colors)
  final Color? color;

  /// Gradient for this series (overrides individual point gradients)
  final ChartGradient? gradient;

  /// Whether this series is visible
  final bool visible;

  /// Custom styling options
  final Map<String, dynamic>? style;

  const BarColumnChartSeries({
    required this.id,
    required this.name,
    required this.data,
    this.color,
    this.gradient,
    this.visible = true,
    this.style,
  });

  /// Creates a [BarColumnChartSeries] from a JSON map.
  factory BarColumnChartSeries.fromJson(Map<String, dynamic> json) {
    Color? color;
    if (json['color'] != null) {
      color = ColorUtils.fromHex(json['color'] as String);
    }

    ChartGradient? gradient;
    if (json['gradient'] != null) {
      final gradientMap = json['gradient'];
       if (gradientMap is Map<String, dynamic>) {
        gradient = ChartGradient.fromJson(gradientMap);
      } else if (gradientMap is Map) {
         gradient = ChartGradient.fromJson(Map<String, dynamic>.from(gradientMap));
      }
    }

    return BarColumnChartSeries(
      id: json['id'] as String,
      name: json['name'] as String,
      data: (json['data'] as List<dynamic>)
          .map((item) {
             if (item is Map<String, dynamic>) {
               return ChartDataPoint.fromJson(item);
             } else if (item is Map) {
               return ChartDataPoint.fromJson(Map<String, dynamic>.from(item));
             }
             throw ArgumentError('Invalid data point format');
          })
          .toList(),
      color: color,
      gradient: gradient,
      visible: json['visible'] as bool? ?? true,
      style: (json['style'] is Map)
        ? Map<String, dynamic>.from(json['style'] as Map)
        : null,
    );
  }

  /// Converts this series to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'data': data.map((point) => point.toJson()).toList(),
      if (color != null) 'color': ColorUtils.toHex(color!),
      if (gradient != null) 'gradient': gradient!.toJson(),
      'visible': visible,
      if (style != null) 'style': style,
    };
  }

  /// Returns the minimum Y value in this series.
  double get minY =>
      data.map((point) => point.y).reduce((a, b) => a < b ? a : b);

  /// Returns the maximum Y value in this series.
  double get maxY =>
      data.map((point) => point.y).reduce((a, b) => a > b ? a : b);

  /// Returns the number of data points in this series.
  int get length => data.length;

  /// Returns whether this series has any data points.
  bool get isEmpty => data.isEmpty;

  /// Returns whether this series has data points.
  bool get isNotEmpty => data.isNotEmpty;

  /// Creates a copy of this series with updated values.
  BarColumnChartSeries copyWith({
    String? id,
    String? name,
    List<ChartDataPoint>? data,
    Color? color,
    ChartGradient? gradient,
    bool? visible,
    Map<String, dynamic>? style,
  }) {
    return BarColumnChartSeries(
      id: id ?? this.id,
      name: name ?? this.name,
      data: data ?? this.data,
      color: color ?? this.color,
      gradient: gradient ?? this.gradient,
      visible: visible ?? this.visible,
      style: style ?? this.style,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is BarColumnChartSeries &&
              runtimeType == other.runtimeType &&
              id == other.id &&
              name == other.name &&
              data == other.data &&
              color == other.color &&
              gradient == other.gradient &&
              visible == other.visible;

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      data.hashCode ^
      color.hashCode ^
      gradient.hashCode ^
      visible.hashCode;

  @override
  String toString() =>
      'ChartSeries(id: $id, name: $name, points: ${data.length})';
}

class ChartData<T> {
  final T x;
  final T y;
  final Color? color;
  final String? label;
  final Map<String, dynamic>? metadata;

  ChartData({
    required this.x,
    required this.y,
    this.color,
    this.label,
    this.metadata,
  });

  factory ChartData.fromJson(Map<String, dynamic> json) {
    return ChartData(
      x: json['x'],
      y: json['y'],
      color: json['color'] != null ? Color(json['color']) : null,
      label: json['label'],
      metadata: json['metadata'],
    );
  }

  Map<String, dynamic> toJson() => {
    'x': x,
    'y': y,
    'color': color?.value,
    'label': label,
    'metadata': metadata,
  };
}
