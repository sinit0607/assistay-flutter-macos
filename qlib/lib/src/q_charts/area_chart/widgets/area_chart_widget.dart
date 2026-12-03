import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../common/base/chart_base.dart';
import '../../common/base/chart_controller.dart';
import '../../common/chart_theme.dart';
import '../../common/legend.dart';
import '../../common/tooltip.dart';
import '../../common/chart_point.dart';
import '../../models/axis_config.dart';
import '../../models/chart_config.dart' hide LegendPosition, ChartLegend, ChartTooltip;
import '../../models/series_config.dart';
import '../../utils/touch_utils.dart';
import '../../utils/data_sampler.dart';
import 'area_chart_painter.dart';

class QAreaChartWidget extends ChartBase {
  final ChartLineAreaConfig? chartConfig;
  final Color? backgroundColor;
  const QAreaChartWidget({
    Key? key,
    required List<ChartSeries> series,
    AxisConfig? xAxis,
    AxisConfig? yAxis,
    ChartTheme? theme,
    bool showLegend = true,
    LegendPosition legendPosition = LegendPosition.bottom,
    String? title,
    TextStyle? titleStyle,
    EdgeInsets? margin,
    bool enableTooltip = true,
    Duration animationDuration = const Duration(milliseconds: 2000),
    Curve animationCurve = Curves.easeInOutCubic,
    String Function(dynamic, num)? tooltipFormatter,
    this.chartConfig,
    this.backgroundColor,
  }) : super(
    key: key,
    series: series,
    xAxis: xAxis,
    yAxis: yAxis,
    theme: theme,
    showLegend: showLegend,
    legendPosition: legendPosition,
    title: title,
    titleStyle: titleStyle,
    margin: margin,
    enableTooltip: enableTooltip,
    animationDuration: animationDuration,
    animationCurve: animationCurve,
    tooltipFormatter: tooltipFormatter,
  );

  @override
  State<QAreaChartWidget> createState() => _QAreaChartWidgetState();
}

class _QAreaChartWidgetState extends State<QAreaChartWidget>
    with SingleTickerProviderStateMixin {
  late ChartController _controller;
  late ChartTheme _theme;
  late AxisConfig _xAxis;
  late AxisConfig _yAxis;
  late ChartLineAreaConfig _chartConfig;
  List<ChartPoint> _chartPoints = [];
  ChartPoint? _hoveredPoint;
  ChartSeries? _hoveredSeries;
  
  // Validation properties
  bool _hasValidationErrors = false;
  List<String> _validationErrors = [];
  
  // Data sampling properties
  List<ChartSeries> _processedSeries = [];
  List<SampledSeries> _sampledSeriesInfo = [];
  bool _isDataSampled = false;

  @override
  void initState() {
    super.initState();
    _controller = ChartController();
    _controller.initialize(this, widget.animationDuration, widget.animationCurve);
    _chartConfig = widget.chartConfig ?? const ChartLineAreaConfig();
    
    // Process data (validation and sampling)
    _processChartData();
    
    if (!_hasValidationErrors) {
      _controller.startAnimation();
    }
  }

  @override
  void didUpdateWidget(QAreaChartWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    // Re-process when widget updates
    _processChartData();
    
    if (!_hasValidationErrors && widget.series != oldWidget.series) {
      _controller.reset();
      _controller.startAnimation();
    }
  }

  void _processChartData() {
    // First validate the data
    _validateChartData();
    
    if (!_hasValidationErrors && _chartConfig.enableDataSampling) {
      // Apply data sampling if enabled
     _sampledSeriesInfo = DataSampler.sampleSeriesList(
  widget.series,
  maxPointsThreshold: _chartConfig.maxDataPoints,
  targetPoints: _chartConfig.targetDataPoints,
);

      _processedSeries = _sampledSeriesInfo.map((s) => s.series).toList();
      
      // Check if any series was sampled
      _isDataSampled = _sampledSeriesInfo.any((s) => s.sampleInfo.isDataSampled);
      
      // Show sampling info if data was sampled
      if (_isDataSampled && _chartConfig.showSamplingInfo) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
         
        });
      }
    } else {
      _processedSeries = widget.series;
      _isDataSampled = false;
    }
  }

  void _validateChartData() {
    _validationErrors.clear();
    _hasValidationErrors = false;

    // Check if series is empty
    if (widget.series.isEmpty) {
      _validationErrors.add('No series data provided. Please add at least one data series.');
      _hasValidationErrors = true;
      return;
    }

    // Area chart specific validations
    bool hasNegativeValues = false;
    
    // Validate each series
    for (int i = 0; i < widget.series.length; i++) {
      final series = widget.series[i];
      final seriesName = series.name.isNotEmpty ? series.name : 'Series ${i + 1}';

      // Check if data is empty
      if (series.data.isEmpty) {
        _validationErrors.add('$seriesName: No data points found. Please provide data points.');
        _hasValidationErrors = true;
        continue;
      }

      // Check for null or invalid values
      Set<dynamic> xValues = {};
      bool hasDuplicateX = false;
      
      for (int j = 0; j < series.data.length; j++) {
        final point = series.data[j];
        
        // Check X value
        if (point.x == null) {
          _validationErrors.add('$seriesName: Missing X value at position ${j + 1}');
          _hasValidationErrors = true;
        } else {
          // Check for duplicate X values
          if (xValues.contains(point.x)) {
            hasDuplicateX = true;
          }
          xValues.add(point.x);
        }
        
        // Check Y value
        if (point.y == null) {
          _validationErrors.add('$seriesName: Missing Y value at position ${j + 1}');
          _hasValidationErrors = true;
        } else if (point.y.isNaN || point.y.isInfinite) {
          _validationErrors.add('$seriesName: Invalid Y value (${point.y}) at position ${j + 1}');
          _hasValidationErrors = true;
        } else if (point.y < 0) {
          hasNegativeValues = true;
        }
      }
      
      if (hasDuplicateX) {
        _validationErrors.add('$seriesName: Warning - Duplicate X values found. This may cause rendering issues.');
      }
    }

    // Warning for negative values in area chart
    if (hasNegativeValues) {
      _validationErrors.add('Warning: Negative values detected. Area charts may not render negative values correctly.');
    }

    // Check for consistent X values across series
    if (widget.series.length > 1) {
      final firstSeriesXValues = widget.series[0].data.map((d) => d.x).toSet();
      
      for (int i = 1; i < widget.series.length; i++) {
        final currentXValues = widget.series[i].data.map((d) => d.x).toSet();
        
        // Check for missing X values
        final missingInCurrent = firstSeriesXValues.difference(currentXValues);
        final extraInCurrent = currentXValues.difference(firstSeriesXValues);
        
        if (missingInCurrent.isNotEmpty || extraInCurrent.isNotEmpty) {
          _validationErrors.add('Warning: ${widget.series[i].name} has different X values than ${widget.series[0].name}. '
              'Area charts work best with matching X values across all series.');
        }
      }
    }

    // Show validation errors after frame is built
    if (_hasValidationErrors) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showValidationDialog();
      });
    }
  }



  void _showValidationDialog() {
    if (!mounted) return;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(Icons.error, color: Colors.red),
              SizedBox(width: 8),
              Text('Chart Data Validation Error'),
            ],
          ),
          content: Container(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'The following issues were found with your area chart data:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                Container(
                  constraints: BoxConstraints(maxHeight: 300),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _validationErrors.map((error) {
                        IconData icon;
                        Color color;
                        
                        if (error.startsWith('Warning:')) {
                          icon = Icons.warning;
                          color = Colors.orange;
                        } else if (error.startsWith('Info:')) {
                          icon = Icons.info;
                          color = Colors.blue;
                        } else {
                          icon = Icons.error;
                          color = Colors.red;
                        }
                        
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(icon, size: 16, color: color),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(error),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _theme = widget.theme ?? ChartTheme();
    _xAxis = widget.xAxis ?? AxisConfig();
    _yAxis = widget.yAxis ?? AxisConfig();

    // Show error state if validation failed
    if (_hasValidationErrors) {
      return Container(
        margin: widget.margin,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.red, width: 2),
          borderRadius: BorderRadius.circular(8),
          color: Colors.red.shade50,
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 48,
                  color: Colors.red,
                ),
                SizedBox(height: 16),
                Text(
                  'Area Chart Data Error',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: _showValidationDialog,
                  icon: Icon(Icons.info_outline),
                  label: Text('View Details'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Normal chart rendering with processed (possibly sampled) data
    return Container(
      margin: widget.margin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.title != null)
            Padding(
              padding: EdgeInsets.only(bottom: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title!,
                      style: widget.titleStyle ?? _theme.titleStyle,
                    ),
                  ),
                  if (_isDataSampled)
                    Tooltip(
                      message: 'Data has been sampled for better performance',
                      child: Icon(
                        Icons.compress,
                        size: 16,
                        color: Colors.blue,
                      ),
                    ),
                ],
              ),
            ),
          if (widget.showLegend && widget.legendPosition == LegendPosition.top)
            Padding(
              padding: EdgeInsets.only(bottom: 16.0),
              child: ChartLegend(
                series: _processedSeries,
                position: widget.legendPosition,
              ),
            ),
          Expanded(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return LayoutBuilder(
                  builder: (context, constraints) {
                    final chartSize = constraints.biggest;
                    return MouseRegion(
                      cursor: SystemMouseCursors.click,
                      onHover: widget.enableTooltip ? _handleHover : null,
                      onExit: widget.enableTooltip ? (_) => _clearTooltip() : null,
                      child: Stack(
                        children: [
                          CustomPaint(
                            size: Size.infinite,
                            painter: AreaChartPainter(
                              series: _processedSeries,
                              xAxis: _xAxis,
                              yAxis: _yAxis,
                              theme: _theme,
                              animationValue: _controller.animationValue,
                              padding: _theme.padding,
                              onPointsCalculated: (points) {
                                _chartPoints = points;
                              },
                              backgroundColor: widget.backgroundColor,
                            ),
                          ),
                          if (_hoveredPoint != null && _hoveredSeries != null)
                            ChartTooltip(
                              data: _hoveredPoint!.dataPoint,
                              seriesName: _hoveredSeries!.name,
                              position: _hoveredPoint!.screenPoint,
                              theme: _theme,
                              formatter: widget.tooltipFormatter,
                              chartSize: chartSize,
                            ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
          if (widget.showLegend && widget.legendPosition == LegendPosition.bottom)
            Padding(
              padding: EdgeInsets.only(top: 16.0),
              child: ChartLegend(
                series: _processedSeries,
                position: widget.legendPosition,
              ),
            ),
        ],
      ),
    );
  }

  void _handleHover(PointerHoverEvent event) {
    final hoverPoint = event.localPosition;
    final nearest = TouchUtils.findNearestPoint(hoverPoint, _chartPoints, 20.0);
    if (nearest != null) {
      // Find which series this point belongs to
      for (final series in _processedSeries) {
        if (series.data.contains(nearest.dataPoint)) {
          setState(() {
            _hoveredPoint = nearest;
            _hoveredSeries = series;
          });
          break;
        }
      }
    } else {
      _clearTooltip();
    }
  }

  void _clearTooltip() {
    setState(() {
      _hoveredPoint = null;
      _hoveredSeries = null;
    });
  }
}