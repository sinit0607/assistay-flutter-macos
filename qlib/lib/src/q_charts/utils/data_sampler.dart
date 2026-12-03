// lib/src/q_chart/utils/data_sampler.dart

import '../models/chart_data.dart' hide BarColumnChartSeries;
import '../models/series_config.dart';

/// A utility class for sampling chart data to improve performance.
class DataSampler {
  /// Samples data points if they exceed the threshold.
  /// Returns a result including the sampled data and sampling info.
  static DataSampleResult<T> sampleDataPoints<T>(
    List<ChartData<T>> data, {
    required int maxPointsThreshold,
    required int targetPoints,
  }) {
    if (data.isEmpty) {
      return DataSampleResult<T>(
        sampledData: data,
        isDataSampled: false,
        originalCount: 0,
        sampledCount: 0,
      );
    }

    if (data.length <= maxPointsThreshold) {
      return DataSampleResult<T>(
        sampledData: data,
        isDataSampled: false,
        originalCount: data.length,
        sampledCount: data.length,
      );
    }

    final interval = (data.length / targetPoints).ceil();
    final sampledData = <ChartData<T>>[];

    // Always include first point
    sampledData.add(data.first);

    // Sample intermediate points
    for (int i = interval; i < data.length - 1; i += interval) {
      sampledData.add(data[i]);
    }

    // Always include last point
    if (sampledData.last != data.last) {
      sampledData.add(data.last);
    }

    return DataSampleResult<T>(
      sampledData: sampledData,
      isDataSampled: true,
      originalCount: data.length,
      sampledCount: sampledData.length,
      samplingInterval: interval,
      message:
          'Data sampled from ${data.length} to ${sampledData.length} points (every ${interval}th point)',
    );
  }

  /// Samples all series in a list using the provided thresholds.
  static List<SampledSeries> sampleSeriesList(
    List<ChartSeries> seriesList, {
    required int maxPointsThreshold,
    required int targetPoints,
  }) {
    final sampledSeriesList = <SampledSeries>[];

    for (final series in seriesList) {
      final sampleResult = sampleDataPoints(
        series.data,
        maxPointsThreshold: maxPointsThreshold,
        targetPoints: targetPoints,
      );

      final sampledSeries = ChartSeries(
        name: series.name,
        data: sampleResult.sampledData,
        color: series.color,
        strokeWidth: series.strokeWidth,
        showDataLabels: series.showDataLabels,
        enableTooltip: series.enableTooltip,
        type: series.type,
        showMarkers: series.showMarkers,
        markerSize: series.markerSize,
        markerColor: series.markerColor,
      );

      sampledSeriesList.add(SampledSeries(
        series: sampledSeries,
        sampleInfo: sampleResult,
      ));
    }

    return sampledSeriesList;
  }
}

/// Holds the result of a data sampling operation.
class DataSampleResult<T> {
  final List<ChartData<T>> sampledData;
  final bool isDataSampled;
  final int originalCount;
  final int sampledCount;
  final int? samplingInterval;
  final String? message;

  DataSampleResult({
    required this.sampledData,
    required this.isDataSampled,
    required this.originalCount,
    required this.sampledCount,
    this.samplingInterval,
    this.message,
  });
}

/// Holds a sampled series along with its metadata.
class SampledSeries {
  final ChartSeries series;
  final DataSampleResult sampleInfo;

  SampledSeries({
    required this.series,
    required this.sampleInfo,
  });
}
