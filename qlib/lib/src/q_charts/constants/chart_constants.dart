// lib/src/constants/chart_constants.dart

/// Constants used throughout the chart package.
class ChartConstants {
  ChartConstants._();

  // Default dimensions
  static const double defaultChartHeight = 228.56;
  static const double defaultChartWidth = 400.0;
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 8.0;

  // Chart area margins
  static const double defaultLeftMargin = 60.0;
  static const double defaultRightMargin = 20.0;
  static const double defaultTopMargin = 40.0;
  static const double defaultBottomMargin = 60.0;

  // Bar chart specific
  static const double defaultBarPadding = 0.05;
  static const double minBarHeight = 20.0;
  static const double maxBarHeight = 60.0;
  static const double defaultBarCornerRadius = 4.0;

  // Column chart specific
  static const double defaultColumnPadding = 0.05;
  static const double minColumnWidth = 20.0;
  static const double maxColumnWidth = 80.0;
  static const double defaultColumnCornerRadius = 4.0;

  // Grid and axis
  static const double defaultGridLineWidth = 1.0;
  static const double defaultAxisLineWidth = 2.0;
  static const int defaultGridDivisions = 5;
  static const double defaultLabelPadding = 8.0;

  // Animation
  static const int defaultAnimationDuration = 1000;
  static const int fastAnimationDuration = 500;
  static const int slowAnimationDuration = 2000;

  // Interaction
  static const double tapTargetSize = 44.0;
  static const double hoverEffectOpacity = 0.8;
  static const double tooltipOffset = 10.0;
  static const double tooltipPadding = 8.0;
  static const double tooltipBorderRadius = 4.0;

  // Performance thresholds
  static const int maxDataPointsForAnimation = 50;
  static const int maxDataPointsForTooltip = 100;
  static const int maxDataPointsForInteraction = 200;

  // Text
  static const double defaultTitleFontSize = 16.0;
  static const double defaultLabelFontSize = 12.0;
  static const double defaultTooltipFontSize = 12.0;
  static const double minFontSize = 8.0;
  static const double maxFontSize = 24.0;

  // Colors
  static const int defaultColorOpacity = 255;
  static const double defaultGridOpacity = 0.2;
  static const double defaultBorderOpacity = 0.3;
  static const double defaultHoverOpacity = 0.8;

  // Chart types
  static const String chartTypeBar = 'bar';
  static const String chartTypeColumn = 'column';
  static const String chartTypeLine = 'line';
  static const String chartTypePie = 'pie';
  static const String chartTypeArea = 'area';

  // Supported chart types for this package
  static const List<String> supportedChartTypes = [
    chartTypeBar,
    chartTypeColumn,
    chartTypeLine,
    chartTypePie,
    chartTypeArea,
  ];

  // Legend
  static const double defaultLegendIconSize = 12.0;
  static const double defaultLegendSpacing = 8.0;
  static const double defaultLegendPadding = 16.0;

  // Validation
  static const double minValidValue = double.negativeInfinity;
  static const double maxValidValue = double.infinity;
}
