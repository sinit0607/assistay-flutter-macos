// lib/src/widgets/chart_factory.dart
import 'package:flutter/material.dart';
import '../constants/chart_constants.dart';
import '../models/chart_data.dart';
import '../models/chart_config.dart';
import 'bar/q_bar_chart_widget.dart';
import 'column/q_column_chart_widget.dart';

/// Factory class for creating chart widgets based on configuration.
///
/// Provides a unified interface for creating different types of charts
/// from JSON configuration without needing to know the specific widget type.
class ChartFactory {
  ChartFactory._();

  /// Creates a chart widget from JSON configuration.
  ///
  /// Throws [UnsupportedChartTypeException] if the chart type is not supported.
  /// Throws [ArgumentError] if the configuration is invalid.
  ///
  /// Example:
  /// ```dart
  /// final config = {
  ///   "type": "bar",
  ///   "data": [{"x": "A", "y": 10}]
  /// };
  ///
  /// final chart = ChartFactory.createChart(config);
  /// ```
  static Widget createChart(
      Map<String, dynamic> jsonConfig, {
        VoidCallback? onTap,
        Function(ChartDataPoint)? onDataPointTap,
        Function(ChartDataPoint?)? onDataPointHover,
        double? width,
        double? height,
        bool? enableAnimations,
        bool? enableTooltips,
        bool? enableInteractions,
      }) {
    final chartType = (jsonConfig['type'] as String? ?? 'bar').toLowerCase();

    if (!ChartConstants.supportedChartTypes.contains(chartType)) {
      throw UnsupportedChartTypeException(chartType);
    }

    // Validate basic structure
    // Allow missing data if we want to show empty state or handle it in widgets
    // if (jsonConfig['data'] == null) {
    //   throw ArgumentError('Chart configuration must include "data" field');
    // }

    // Parse configuration immediately
    final config = ChartConfig.fromJson(jsonConfig);

    switch (chartType) {
      case ChartConstants.chartTypeBar:
        return QChartBar(
          config: config,
          // onTap: onTap,
          // onDataPointTap: onDataPointTap,
          onDataPointHover: onDataPointHover,
          width: width,
          height: height,
          enableAnimations: enableAnimations,
          enableTooltips: enableTooltips,
          enableInteractions: enableInteractions,
        );

      case ChartConstants.chartTypeColumn:
        return QChartColumn(
          config: config,
          onTap: onTap,
          onDataPointTap: onDataPointTap,
          onDataPointHover: onDataPointHover,
          width: width,
          height: height,
          enableAnimations: enableAnimations,
          enableTooltips: enableTooltips,
          enableInteractions: enableInteractions,
        );
      default:
        throw UnsupportedChartTypeException(chartType);
    }
  }

  /// Creates a chart widget with a builder pattern for cleaner API.
  ///
  /// Example:
  /// ```dart
  /// final chart = ChartFactory.builder()
  ///   .type('bar')
  ///   .data([{'x': 'A', 'y': 10}])
  ///   .title('My Chart')
  ///   .onTap(() => print('Chart tapped'))
  ///   .build();
  /// ```
  static ChartBuilder builder() => ChartBuilder();

  /// Gets the list of supported chart types.
  static List<String> get supportedTypes => List.from(ChartConstants.supportedChartTypes);

  /// Checks if a chart type is supported.
  static bool isSupported(String chartType) {
    return ChartConstants.supportedChartTypes.contains(chartType.toLowerCase());
  }

  /// Validates a chart configuration without creating the widget.
  ///
  /// Returns a list of validation errors, empty if valid.
  static List<String> validateConfiguration(Map<String, dynamic> jsonConfig) {
    final errors = <String>[];

    // Check chart type
    final chartType = jsonConfig['type'] as String?;
    if (chartType == null || chartType.isEmpty) {
      errors.add('Chart type is required');
    } else if (!isSupported(chartType)) {
      errors.add('Unsupported chart type: $chartType');
    }

    // Check data
    final data = jsonConfig['data'];
    if (data == null) {
      errors.add('Chart data is required');
    } else if (data is! List) {
      errors.add('Chart data must be a list');
    } else if (data.isEmpty) {
      errors.add('Chart data cannot be empty');
    } else {
      // Validate data points
      for (int i = 0; i < data.length; i++) {
        final point = data[i];
        if (point is! Map<String, dynamic>) {
          errors.add('Data point at index $i must be an object');
          continue;
        }

        if (point['x'] == null) {
          errors.add('Data point at index $i missing x value');
        }

        if (point['y'] == null) {
          errors.add('Data point at index $i missing y value');
        } else if (point['y'] is! num) {
          errors.add('Data point at index $i has non-numeric y value');
        }
      }
    }

    return errors;
  }
}

/// Builder class for creating charts with a fluent API.
class ChartBuilder {
  final Map<String, dynamic> _config = {'config': {}};
  final List<Map<String, dynamic>> _data = [];

  VoidCallback? _onTap;
  Function(ChartDataPoint)? _onDataPointTap;
  Function(ChartDataPoint?)? _onDataPointHover;
  double? _width;
  double? _height;
  bool? _enableAnimations;
  bool? _enableTooltips;
  bool? _enableInteractions;

  /// Sets the chart type.
  ChartBuilder type(String chartType) {
    _config['type'] = chartType;
    return this;
  }

  /// Adds a single data point.
  ChartBuilder dataPoint(dynamic x, double y, {String? label, String? color}) {
    final point = <String, dynamic>{'x': x, 'y': y};
    if (label != null) point['label'] = label;
    if (color != null) point['color'] = color;
    _data.add(point);
    return this;
  }

  /// Sets all data points at once.
  ChartBuilder data(List<Map<String, dynamic>> data) {
    _data.clear();
    _data.addAll(data);
    return this;
  }

  /// Sets the chart title.
  ChartBuilder title(String title) {
    _config['config']['title'] = title;
    return this;
  }

  /// Configures the X-axis.
  ChartBuilder xAxis({
    String? title,
    bool? showGrid,
    bool? showLabels,
  }) {
    final xAxisConfig = <String, dynamic>{};
    if (title != null) xAxisConfig['title'] = title;
    if (showGrid != null) xAxisConfig['showGrid'] = showGrid;
    if (showLabels != null) xAxisConfig['showLabels'] = showLabels;

    _config['config']['xAxis'] = xAxisConfig;
    return this;
  }

  /// Configures the Y-axis.
  ChartBuilder yAxis({
    String? title,
    bool? showGrid,
    bool? showLabels,
    double? min,
    double? max,
  }) {
    final yAxisConfig = <String, dynamic>{};
    if (title != null) yAxisConfig['title'] = title;
    if (showGrid != null) yAxisConfig['showGrid'] = showGrid;
    if (showLabels != null) yAxisConfig['showLabels'] = showLabels;
    if (min != null) yAxisConfig['min'] = min;
    if (max != null) yAxisConfig['max'] = max;

    _config['config']['yAxis'] = yAxisConfig;
    return this;
  }

  /// Configures the theme.
  ChartBuilder theme({
    String? primaryColor,
    String? backgroundColor,
    String? textColor,
  }) {
    final themeConfig = <String, dynamic>{};
    if (primaryColor != null) themeConfig['primaryColor'] = primaryColor;
    if (backgroundColor != null) themeConfig['backgroundColor'] = backgroundColor;
    if (textColor != null) themeConfig['textColor'] = textColor;

    _config['config']['theme'] = themeConfig;
    return this;
  }

  /// Configures animations.
  ChartBuilder animation({
    int? duration,
    String? curve,
    bool? enabled,
  }) {
    final animationConfig = <String, dynamic>{};
    if (duration != null) animationConfig['duration'] = duration;
    if (curve != null) animationConfig['curve'] = curve;
    if (enabled != null) animationConfig['enabled'] = enabled;

    _config['config']['animation'] = animationConfig;
    return this;
  }

  /// Sets the tap callback.
  ChartBuilder onTap(VoidCallback callback) {
    _onTap = callback;
    return this;
  }

  /// Sets the data point tap callback.
  ChartBuilder onDataPointTap(Function(ChartDataPoint) callback) {
    _onDataPointTap = callback;
    return this;
  }

  /// Sets the data point hover callback.
  ChartBuilder onDataPointHover(Function(ChartDataPoint?) callback) {
    _onDataPointHover = callback;
    return this;
  }

  /// Sets the widget dimensions.
  ChartBuilder size({double? width, double? height}) {
    _width = width;
    _height = height;
    return this;
  }

  /// Enables or disables animations.
  ChartBuilder animations(bool enabled) {
    _enableAnimations = enabled;
    return this;
  }

  /// Enables or disables tooltips.
  ChartBuilder tooltips(bool enabled) {
    _enableTooltips = enabled;
    return this;
  }

  /// Enables or disables interactions.
  ChartBuilder interactions(bool enabled) {
    _enableInteractions = enabled;
    return this;
  }

  /// Builds the chart widget.
  Widget build() {
    _config['data'] = _data;

    return ChartFactory.createChart(
      _config,
      onTap: _onTap,
      onDataPointTap: _onDataPointTap,
      onDataPointHover: _onDataPointHover,
      width: _width,
      height: _height,
      enableAnimations: _enableAnimations,
      enableTooltips: _enableTooltips,
      enableInteractions: _enableInteractions,
    );
  }
}

/// Exception thrown when an unsupported chart type is requested.
class UnsupportedChartTypeException implements Exception {
  final String chartType;

  const UnsupportedChartTypeException(this.chartType);

  @override
  String toString() {
    return 'UnsupportedChartTypeException: Chart type "$chartType" is not supported. '
        'Supported types: ${ChartConstants.supportedChartTypes.join(', ')}';
  }
}
