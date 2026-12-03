// lib/src/widgets/base/base_chart_widget.dart
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import '../../models/chart_config.dart';
import '../../models/chart_data.dart';
import '../../utils/chart_utils.dart';
import '../../constants/chart_constants.dart';
import 'base_chart_painter.dart';

/// Base class for all chart widgets in the package.
///
/// Provides common functionality such as:
/// - JSON configuration parsing
/// - Animation management
/// - Touch interaction handling
/// - Tooltip display
/// - Error handling
@immutable
abstract class BaseChartWidget extends StatefulWidget {
  /// Direct configuration object (bypass JSON parsing)
  final ChartConfig? config;

  /// Callback fired when the chart is tapped
  final VoidCallback? onTap;

  /// Callback fired when a data point is tapped
  final Function(ChartDataPoint)? onDataPointTap;

  /// Callback fired when a data point is hovered (desktop/web)
  final Function(ChartDataPoint?)? onDataPointHover;

  /// Custom width for the chart (overrides container width)
  final double? width;

  /// Custom height for the chart (overrides container height)
  final double? height;

  /// Whether to enable animations
  final bool? enableAnimations;

  /// Whether to enable tooltips
  final bool? enableTooltips;

  /// Whether to enable interactions
  final bool? enableInteractions;

  BaseChartWidget({
    super.key,
    required this.config,
    this.onTap,
    this.onDataPointTap,
    this.onDataPointHover,
    this.width,
    this.height,
    this.enableAnimations,
    this.enableTooltips,
    this.enableInteractions,
  }) : assert(config != null, 'Config must be provided');

  @override
  BaseChartState createState();
}

/// Base state class for chart widgets.
abstract class BaseChartState<T extends BaseChartWidget> extends State<T>
    with TickerProviderStateMixin {

  // Configuration and data
  late ChartConfig _config;
  late List<String> _validationErrors;

  // Animation
  late AnimationController _animationController;
  late Animation<double> _animation;

  // Interaction state
  Offset? _lastTapPosition;
  int? _hoveredDataPointIndex;
  bool _showTooltip = false;

  // Performance flags
  late bool _animationsEnabled;
  late bool _tooltipsEnabled;
  late bool _interactionsEnabled;

  /// The parsed chart configuration
  ChartConfig get config => _config;

  /// Current animation value (0.0 to 1.0)
  double get animationValue => _animation.value;

  /// Whether the chart has validation errors
  bool get hasErrors => _validationErrors.isNotEmpty;

  /// List of validation errors
  List<String> get validationErrors => _validationErrors;

  /// Index of currently hovered data point (-1 if none)
  int get hoveredDataPointIndex => _hoveredDataPointIndex ?? -1;

  /// Whether tooltip is currently visible
  bool get isTooltipVisible => _showTooltip && _hoveredDataPointIndex != null;

  @override
  void initState() {
    super.initState();
    _initializeChart();
    _setupAnimation();
  }

  @override
  void didUpdateWidget(T oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Reinitialize if configuration changed
    if (widget.config != oldWidget.config) {
      _initializeChart();
      _restartAnimation();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  /// Initializes the chart configuration and validates data.
  void _initializeChart() {
    try {
      if (widget.config != null) {
        _config = widget.config!;
      } else {
        throw ArgumentError('No configuration provided');
      }
      
      _validationErrors = ChartUtils.validateChartData(_config.data);

      // Determine performance settings
      _animationsEnabled = widget.enableAnimations ??
          (_config.animation.enabled && ChartUtils.shouldEnableAnimations(_config.data));
      _tooltipsEnabled = widget.enableTooltips ??
          ChartUtils.shouldEnableTooltips(_config.data);
      _interactionsEnabled = widget.enableInteractions ??
          ChartUtils.shouldEnableInteractions(_config.data);

    } catch (e) {
      _validationErrors = ['Failed to parse chart configuration: $e'];
      _config = _createFallbackConfig();
      _animationsEnabled = false;
      _tooltipsEnabled = false;
      _interactionsEnabled = false;
    }
  }

  /// Creates a fallback configuration for error cases.
  ChartConfig _createFallbackConfig() {
    return ChartConfig.fromJson( {
      'type': 'bar',
      'data': [],
      'config': {}
    });
  }

  /// Sets up the animation controller and animation.
  void _setupAnimation() {
    final duration = widget.enableAnimations == false
        ? 0
        : ChartUtils.calculateOptimalAnimationDuration(_config.data);

    _animationController = AnimationController(
      duration: Duration(milliseconds: duration),
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: _config.animation.curve,
    ));

    if (_animationsEnabled && _validationErrors.isEmpty) {
      // Add delay if specified
      if (_config.animation.delay > 0) {
        Future.delayed(Duration(milliseconds: _config.animation.delay), () {
          if (mounted) {
            _animationController.forward();
          }
        });
      } else {
        _animationController.forward();
      }
    } else {
      _animationController.value = 1.0; // Skip animation
    }
  }

  /// Restarts the animation.
  void _restartAnimation() {
    if (_animationsEnabled && _validationErrors.isEmpty) {
      _animationController.reset();
      _animationController.forward();
    }
  }

  /// Handles tap down events.
  void _handleTapDown(TapDownDetails details) {
    if (!_interactionsEnabled) return;

    _lastTapPosition = details.localPosition;

    final dataPointIndex = getDataPointIndexAt(_lastTapPosition!);
    if (dataPointIndex != -1) {
      setState(() {
        _hoveredDataPointIndex = dataPointIndex;
        _showTooltip = _tooltipsEnabled && _config.tooltip?.show == true;
      });

      // Notify callbacks
      final dataPoint = _config.data[dataPointIndex];
      widget.onDataPointTap?.call(dataPoint);
      widget.onDataPointHover?.call(dataPoint);
    } else {
      setState(() {
        _hoveredDataPointIndex = null;
        _showTooltip = false;
      });
      widget.onDataPointHover?.call(null);
    }

    widget.onTap?.call();
  }

  /// Handles tap up events.
  void _handleTapUp(TapUpDetails details) {
    if (!_interactionsEnabled) return;

    // Hide tooltip after a delay
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        setState(() {
          _showTooltip = false;
          _hoveredDataPointIndex = null;
        });
        widget.onDataPointHover?.call(null);
      }
    });
  }

  /// Handles exit events.
  void _handleExit(PointerExitEvent event) {
    if (!_interactionsEnabled) return;
    if (_showTooltip || _hoveredDataPointIndex != null) {
      setState(() {
        _showTooltip = false;
        _hoveredDataPointIndex = null;
      });
      widget.onDataPointHover?.call(null);
    }
  }

  /// Handles hover events (for web/desktop).
  void _handleHover(PointerHoverEvent event) {
    if (!_interactionsEnabled) return;

    final dataPointIndex = getDataPointIndexAt(event.localPosition);
    if (dataPointIndex != _hoveredDataPointIndex) {
      setState(() {
        _hoveredDataPointIndex = dataPointIndex == -1 ? null : dataPointIndex;
        _showTooltip = _tooltipsEnabled &&
            _config.tooltip?.show == true &&
            _hoveredDataPointIndex != null;
        if (_hoveredDataPointIndex != null) {
          _lastTapPosition = event.localPosition;
        }
      });

      final dataPoint = _hoveredDataPointIndex != null
          ? _config.data[_hoveredDataPointIndex!]
          : null;
      widget.onDataPointHover?.call(dataPoint);
    } else if (_showTooltip && _hoveredDataPointIndex != null) {
      setState(() {
        _lastTapPosition = event.localPosition;
      });
    }
  }

  /// Gets the data point index at the given position.
  ///
  /// Must be implemented by subclasses to handle chart-specific hit testing.
  @protected
  int getDataPointIndexAt(Offset position);

  /// Creates the custom painter for this chart.
  ///
  /// Must be implemented by subclasses.
  @protected
  BaseChartPainter createPainter();

  @override
  Widget build(BuildContext context) {
    // Show error state if there are validation errors
    if (hasErrors) {
      return _buildErrorWidget();
    }

    return Container(
      width: widget.width,
      height: widget.height ?? ChartConstants.defaultChartHeight,
      color: _config.theme.backgroundColor,
      child: _interactionsEnabled
          ? _buildInteractiveChart()
          : _buildStaticChart(),
    );
  }

  /// Builds the interactive version of the chart.
  Widget _buildInteractiveChart() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onHover: _handleHover,
      onExit: _handleExit,
      child: GestureDetector(
        onTapDown: _handleTapDown,
        onTapUp: _handleTapUp,
        child: _buildChartContent(),
      ),
    );
  }

  /// Builds the static version of the chart.
  Widget _buildStaticChart() {
    return _buildChartContent();
  }

  /// Builds the main chart content.
  Widget _buildChartContent() {
    return Stack(
      children: [
        // Main chart
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return CustomPaint(
              size: Size.infinite,
              painter: createPainter(),
            );
          },
        ),

        // Tooltip overlay
        if (isTooltipVisible && _lastTapPosition != null)
          _buildTooltip(),
      ],
    );
  }

  /// Builds the tooltip widget.
  /// Builds the tooltip widget.
  Widget _buildTooltip() {
    final dataPoint = _config.data[_hoveredDataPointIndex!];

    // Get tooltip configuration, fallback to default if null
    final tooltip = _config.tooltip ?? const ChartTooltip();

    return Positioned(
      left: _lastTapPosition!.dx + ChartConstants.tooltipOffset,
      top: _lastTapPosition!.dy - 30,
      child: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(tooltip.borderRadius),
        child: Opacity(
          opacity: tooltip.opacity,
          child: Container(
            padding: const EdgeInsets.all(ChartConstants.tooltipPadding),
            decoration: BoxDecoration(
              color: tooltip.backgroundColorValue,
              borderRadius: BorderRadius.circular(tooltip.borderRadius),
              border: Border.all(
                color: tooltip.borderColorValue,
                width: tooltip.borderWidth,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dataPoint.x.toString(),
                  style: TextStyle(
                    color: tooltip.textColorValue,
                    fontSize: tooltip.fontSize + 2,
                    fontFamily: tooltip.fontFamily,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Value: ${dataPoint.y}',
                  style: TextStyle(
                    color: tooltip.textColorValue.withOpacity(0.9),
                    fontSize: tooltip.fontSize,
                    fontFamily: tooltip.fontFamily,
                    fontWeight: tooltip.fontWeightValue,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Builds the error widget when validation fails.
  Widget _buildErrorWidget() {
    return Container(
      width: widget.width,
      height: widget.height ?? ChartConstants.defaultChartHeight,
      color: _config.theme.backgroundColor,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: _config.theme.textColor.withOpacity(0.5),
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              'Chart Error',
              style: _config.theme.titleStyle.copyWith(
                color: _config.theme.textColor.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 8),
            ...validationErrors.map((error) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
              child: Text(
                error,
                style: _config.theme.labelStyle.copyWith(
                  color: _config.theme.textColor.withOpacity(0.6),
                ),
                textAlign: TextAlign.center,
              ),
            )),
          ],
        ),
      ),
    );
  }
}
