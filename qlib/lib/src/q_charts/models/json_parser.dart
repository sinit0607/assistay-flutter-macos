
import 'series_config.dart';
import 'axis_config.dart';

class ChartJsonParser {
  static Map<String, dynamic> parseChartConfig(String jsonString) {
    // Implementation for parsing JSON configuration
    return {};
  }

  static List<ChartSeries> parseSeriesFromJson(List<dynamic> jsonList) {
    return jsonList.map((json) => ChartSeries.fromJson(json)).toList();
  }

  static AxisConfig parseAxisConfig(Map<String, dynamic> json) {
    return AxisConfig.fromJson(json);
  }
}