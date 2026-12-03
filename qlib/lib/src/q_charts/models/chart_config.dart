// lib/src/models/chart_config.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'chart_animation.dart';
import 'chart_data.dart';
import 'chart_theme.dart';
import 'chart_gradient_config.dart';

/// Main configuration class for all chart types.
///
/// This class handles the parsing of JSON configuration and provides
/// a type-safe interface for chart widgets.
@immutable
class ChartConfig {
  /// The type of chart to render (e.g., 'bar', 'column')
  final String type;

  /// List of data points to display
  final List<ChartDataPoint> data;

  /// Optional chart title
  final String? title;

  /// X-axis configuration
  final ChartAxis? xAxis;

  /// Y-axis configuration
  final ChartAxis? yAxis;

  /// Legend configuration
  final ChartLegend? legend;

  /// Tooltip configuration
  final ChartTooltip? tooltip;

  /// Theme configuration
  final ChartTheme theme;

  /// Animation configuration
  final ChartAnimationConfig animation;

  /// Gradient configuration
  final ChartGradientConfig? gradient;

  const ChartConfig({
    required this.type,
    required this.data,
    this.title,
    this.xAxis,
    this.yAxis,
    this.legend,
    this.tooltip,
    required this.theme,
    required this.animation,
    this.gradient,
  });

  /// Creates a [ChartConfig] from a JSON map.
  ///
  /// Throws [ArgumentError] if required fields are missing or invalid.
  factory ChartConfig.fromJson(Map<String, dynamic> json) {
    try {
      // Helper to safely convert any Map to Map<String, dynamic>
      Map<String, dynamic> safeMap(dynamic map) {
        if (map == null) return {};
        if (map is Map<String, dynamic>) return map;
        if (map is Map) return Map<String, dynamic>.from(map);
        return {};
      }

      // Handle widgetDefaultData for fallback values
      final widgetDefaultData = safeMap(json['widgetDefaultData']);
      final defaultConfig = safeMap(widgetDefaultData['config']);
      final directConfig = safeMap(json['config']);

      // Merge config: direct overrides default (shallow merge)
      final configData = <String, dynamic>{...defaultConfig, ...directConfig};

      // Handle data fallback
      var rawData = json['data'] as List<dynamic>?;
      if (rawData == null || rawData.isEmpty) {
        rawData = widgetDefaultData['data'] as List<dynamic>?;
      }

      return ChartConfig(
        type: json['type'] as String? ?? 'bar',
        data: _parseDataPoints(rawData ?? []),
        title: configData['title'] as String?,
        xAxis: configData['xAxis'] != null
            ? ChartAxis.fromJson(safeMap(configData['xAxis']))
            : null,
        yAxis: configData['yAxis'] != null
            ? ChartAxis.fromJson(safeMap(configData['yAxis']))
            : null,
        legend: configData['legend'] != null
            ? ChartLegend.fromJson(safeMap(configData['legend']))
            : const ChartLegend(),
        tooltip: configData['tooltip'] != null
            ? ChartTooltip.fromJson(safeMap(configData['tooltip']))
            : null,
        theme: configData['theme'] != null
            ? ChartTheme.fromJson(safeMap(configData['theme']))
            : ChartTheme.defaultLight(),
        animation: configData['animation'] != null
            ? ChartAnimationConfig.fromJson(safeMap(configData['animation']))
            : ChartAnimationConfig.defaultConfig(),
        gradient: configData['gradient'] != null
            ? ChartGradientConfig.fromJson(safeMap(configData['gradient']))
            : null,
      );
    } catch (e) {
      // Provide the problematic JSON for easier debugging
      throw ArgumentError('Invalid chart configuration: $e at JSON: $json');
    }
  }

  static List<ChartDataPoint> _parseDataPoints(List<dynamic> dataList) {
    return dataList
        .map((item) => ChartDataPoint.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Validates the chart configuration.
  ///
  /// Returns `true` if the configuration is valid, `false` otherwise.
  bool isValid() {
    return data.isNotEmpty &&
        type.isNotEmpty &&
        data.every((point) => point.isValid());
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChartConfig &&
          runtimeType == other.runtimeType &&
          type == other.type &&
          data == other.data &&
          title == other.title &&
          theme == other.theme;

  @override
  int get hashCode =>
      type.hashCode ^ data.hashCode ^ title.hashCode ^ theme.hashCode;

  @override
  String toString() => 'ChartConfig(type: $type, dataPoints: ${data.length})';
}

/// Configuration for chart axes.
@immutable
class ChartAxis {
  final String? title;
  final bool showGrid;
  final double? min;
  final double? max;
  final bool showLabels;

  const ChartAxis({
    this.title,
    this.showGrid = true,
    this.min,
    this.max,
    this.showLabels = true,
  });

  factory ChartAxis.fromJson(Map<String, dynamic> json) {
    return ChartAxis(
      title: json['title'] as String?,
      showGrid: json['showGrid'] as bool? ?? true,
      min: (json['min'] as num?)?.toDouble(),
      max: (json['max'] as num?)?.toDouble(),
      showLabels: json['showLabels'] as bool? ?? true,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChartAxis &&
          runtimeType == other.runtimeType &&
          title == other.title &&
          showGrid == other.showGrid &&
          min == other.min &&
          max == other.max &&
          showLabels == other.showLabels;

  @override
  int get hashCode =>
      title.hashCode ^
      showGrid.hashCode ^
      min.hashCode ^
      max.hashCode ^
      showLabels.hashCode;
}

/// Configuration for chart legends.
@immutable
class ChartLegend {
  final bool show;
  final LegendPosition position;

  const ChartLegend({
    this.show = true,
    this.position = LegendPosition.bottom,
  });

  factory ChartLegend.fromJson(Map<String, dynamic> json) {
    return ChartLegend(
      show: json['show'] as bool? ?? true,
      position:
          LegendPosition.fromString(json['position'] as String? ?? 'bottom'),
    );
  }
}

/// Available legend positions.
enum LegendPosition {
  top,
  bottom,
  left,
  right;

  static LegendPosition fromString(String value) {
    switch (value.toLowerCase()) {
      case 'top':
        return LegendPosition.top;
      case 'bottom':
        return LegendPosition.bottom;
      case 'left':
        return LegendPosition.left;
      case 'right':
        return LegendPosition.right;
      default:
        return LegendPosition.bottom;
    }
  }
}

/// Configuration for chart tooltips.
@immutable
class ChartTooltip {
  final bool show;
  final String format;
  final String backgroundColor;
  final String textColor;
  final String borderColor;
  final double borderWidth;
  final double borderRadius;
  final double opacity;
  final String fontFamily;
  final double fontSize;
  final String fontWeight;

  const ChartTooltip({
    this.show = true,
    this.format = '{x}: {y}',
    this.backgroundColor = '#000000',
    this.textColor = '#FFFFFF',
    this.borderColor = '#666666',
    this.borderWidth = 1.0,
    this.borderRadius = 4.0,
    this.opacity = 0.8,
    this.fontFamily = 'Roboto',
    this.fontSize = 12.0,
    this.fontWeight = 'normal',
  });

  factory ChartTooltip.fromJson(Map<String, dynamic> json) {
    return ChartTooltip(
      show: json['show'] as bool? ?? true,
      format: json['format'] as String? ?? '{x}: {y}',
      backgroundColor: json['backgroundColor'] as String? ?? '#000000',
      textColor: json['textColor'] as String? ?? '#FFFFFF',
      borderColor: json['borderColor'] as String? ?? '#666666',
      borderWidth: (json['borderWidth'] as num?)?.toDouble() ?? 1.0,
      borderRadius: (json['borderRadius'] as num?)?.toDouble() ?? 4.0,
      opacity: (json['opacity'] as num?)?.toDouble() ?? 0.8,
      fontFamily: json['fontFamily'] as String? ?? 'Roboto',
      fontSize: (json['fontSize'] as num?)?.toDouble() ?? 12.0,
      fontWeight: json['fontWeight'] as String? ?? 'normal',
    );
  }

  /// Formats tooltip text with data point values.
  String formatTooltip(ChartDataPoint dataPoint) {
    return format
        .replaceAll('{x}', dataPoint.x.toString())
        .replaceAll('{y}', dataPoint.y.toString())
        .replaceAll('{label}', dataPoint.label ?? '');
  }

  /// Converts hex color string to Flutter Color object.
  Color get backgroundColorValue => _hexToColor(backgroundColor);
  Color get textColorValue => _hexToColor(textColor);
  Color get borderColorValue => _hexToColor(borderColor);

  /// Converts fontWeight string to FontWeight enum.
  FontWeight get fontWeightValue {
    switch (fontWeight) {
      case 'bold':
        return FontWeight.bold;
      case 'light':
        return FontWeight.w300;
      default:
        return FontWeight.normal;
    }
  }

  /// Helper method to convert hex string to Color.
  Color _hexToColor(String hexString) {
    hexString = hexString.replaceAll('#', '');
    if (hexString.length == 6) {
      hexString = 'FF$hexString';
    }
    if (hexString.length == 8) {
      return Color(int.parse(hexString, radix: 16));
    }
    return Colors.grey; // Fallback color
  }

  /// Creates a copy of this ChartTooltip with updated values.
  ChartTooltip copyWith({
    bool? show,
    String? format,
    String? backgroundColor,
    String? textColor,
    String? borderColor,
    double? borderWidth,
    double? borderRadius,
    double? opacity,
    String? fontFamily,
    double? fontSize,
    String? fontWeight,
  }) {
    return ChartTooltip(
      show: show ?? this.show,
      format: format ?? this.format,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textColor: textColor ?? this.textColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      opacity: opacity ?? this.opacity,
      fontFamily: fontFamily ?? this.fontFamily,
      fontSize: fontSize ?? this.fontSize,
      fontWeight: fontWeight ?? this.fontWeight,
    );
  }

  /// Converts this ChartTooltip to a Map for JSON serialization.
  Map<String, dynamic> toJson() {
    return {
      'show': show,
      'format': format,
      'backgroundColor': backgroundColor,
      'textColor': textColor,
      'borderColor': borderColor,
      'borderWidth': borderWidth,
      'borderRadius': borderRadius,
      'opacity': opacity,
      'fontFamily': fontFamily,
      'fontSize': fontSize,
      'fontWeight': fontWeight,
    };
  }
}

class ChartLineAreaConfig {
  /// Enable automatic data sampling for large datasets
  final bool enableDataSampling;

  /// Maximum number of data points before sampling is triggered
  final int maxDataPoints;

  /// Target number of data points after sampling
  final int targetDataPoints;

  /// Show a notification when data is sampled
  final bool showSamplingInfo;

  const ChartLineAreaConfig({
    this.enableDataSampling = true,
    this.maxDataPoints = 50,
    this.targetDataPoints = 10,
    this.showSamplingInfo = true,
  });

  /// Creates a config that disables all sampling
  factory ChartLineAreaConfig.noSampling() {
    return const ChartLineAreaConfig(
      enableDataSampling: false,
      showSamplingInfo: false,
    );
  }

  /// Creates a config for aggressive sampling
  factory ChartLineAreaConfig.aggressive() {
    return const ChartLineAreaConfig(
      enableDataSampling: true,
      maxDataPoints: 30,
      targetDataPoints: 5,
      showSamplingInfo: true,
    );
  }

  /// Creates a config for minimal sampling
  factory ChartLineAreaConfig.minimal() {
    return const ChartLineAreaConfig(
      enableDataSampling: true,
      maxDataPoints: 100,
      targetDataPoints: 20,
      showSamplingInfo: true,
    );
  }
}
