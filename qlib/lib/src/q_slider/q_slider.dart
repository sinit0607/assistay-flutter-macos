import 'package:flutter/material.dart';

import '../../qlib.dart';
import '../reusable/q_animations.dart';
import 'utils/q_slider_widget.dart';

class QSlider extends QStatelessWidget {
  final String? widgetId;
  final void Function(int index, int total)? onPageChanged;
  final List<Widget> children;
  final List<String>? thumbnailUrls;

  const QSlider({
    super.key,
    super.actions,
    super.pseudoState,
    this.widgetId,
    this.onPageChanged,
    this.children = const [],
    this.thumbnailUrls,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    final sliderStyle = activeState.specialStyle;
    final indicatorConfig = sliderStyle?.indicatorConfig;
    final arrowConfig = sliderStyle?.arrowConfig;

    final indicatorType = indicatorConfig?.indicatorType;
    final indicatorPosition = indicatorConfig?.indicatorPosition;
    final arrowVisible = getBool(arrowConfig?.sliderArrowVisible);

    final arrowActiveColor = getColor(arrowConfig?.arrowActiveColor, context);
    final arrowDeactivatedColor = getColor(arrowConfig?.arrowDeactivatedColor, context);
    final indicatorActiveColor = getColor(indicatorConfig?.indicatorActiveColor, context);
    final indicatorDeactivatedColor = getColor(
      indicatorConfig?.indicatorDeactivatedColor,
      context,
    );

    final autoPlay = getBool(sliderStyle?.sliderAutoPlay);
    final loop = getBool(sliderStyle?.sliderLoop) ?? true;

    final autoPlayDuration = getDuration(sliderStyle?.autoPlayInterval, "ms");

    // Parse indicator config values
    final indicatorWidth = indicatorConfig?.indicatorWidth != null
        ? double.tryParse(indicatorConfig!.indicatorWidth!)
        : null;
    final indicatorHeight = indicatorConfig?.indicatorHeight != null
        ? double.tryParse(indicatorConfig!.indicatorHeight!)
        : null;
    final indicatorBorderRadius = indicatorConfig?.indicatorBorderRadius != null
        ? double.tryParse(indicatorConfig!.indicatorBorderRadius!)
        : null;
    final indicatorActiveWidth = indicatorConfig?.indicatorActiveWidth != null
        ? double.tryParse(indicatorConfig!.indicatorActiveWidth!)
        : null;
    final indicatorActiveHeight = indicatorConfig?.indicatorActiveHeight != null
        ? double.tryParse(indicatorConfig!.indicatorActiveHeight!)
        : null;
    final indicatorActiveBorderRadius = indicatorConfig?.indicatorActiveBorderRadius != null
        ? double.tryParse(indicatorConfig!.indicatorActiveBorderRadius!)
        : null;
    final indicatorDeactivatedWidth = indicatorConfig?.indicatorDeactivatedWidth != null
        ? double.tryParse(indicatorConfig!.indicatorDeactivatedWidth!)
        : null;
    final indicatorDeactivatedHeight = indicatorConfig?.indicatorDeactivatedHeight != null
        ? double.tryParse(indicatorConfig!.indicatorDeactivatedHeight!)
        : null;
    final indicatorDeactivatedBorderRadius = indicatorConfig?.indicatorDeactivatedBorderRadius != null
        ? double.tryParse(indicatorConfig!.indicatorDeactivatedBorderRadius!)
        : null;
    final indicatorMargin = indicatorConfig?.indicatorMargin != null
        ? double.tryParse(indicatorConfig!.indicatorMargin!)
        : null;
    final indicatorOpacity = indicatorConfig?.indicatorOpacity != null
        ? double.tryParse(indicatorConfig!.indicatorOpacity!)
        : null;
    final indicatorActiveBorderWidth = indicatorConfig?.indicatorActiveBorderWidth != null
        ? double.tryParse(indicatorConfig!.indicatorActiveBorderWidth!)
        : null;
    final indicatorDeactivatedBorderWidth = indicatorConfig?.indicatorDeactivatedBorderWidth != null
        ? double.tryParse(indicatorConfig!.indicatorDeactivatedBorderWidth!)
        : null;


    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            width: getSizeValue(
              activeState.dimension?.width,
              context: context,
              parentSize: constraints.maxWidth,
            ),
            height: getSizeValue(
              activeState.dimension?.height,
              context: context,
              parentSize: constraints.maxHeight,
            ),

            constraints: getConstraints(
              minHeight: activeState.dimension?.minHeight,
              maxHeight: activeState.dimension?.maxHeight,
              minWidth: activeState.dimension?.minWidth,
              maxWidth: activeState.dimension?.maxWidth,
              context: context,
              constraints: constraints,
            ),
            padding: getPadding(
              paddingLeft: activeState.spacing?.paddingLeft,
              paddingRight: activeState.spacing?.paddingRight,
              paddingTop: activeState.spacing?.paddingTop,
              paddingBottom: activeState.spacing?.paddingBottom,
              context: context,
            ),
            margin: getMargin(
              marginLeft: activeState.spacing?.marginLeft,
              marginRight: activeState.spacing?.marginRight,
              marginTop: activeState.spacing?.marginTop,
              marginBottom: activeState.spacing?.marginBottom,
              context: context,
            ),
            decoration: getDecoration(
              dimension: activeState.dimension,
              background: activeState.background,
              decoration: activeState.decoration,
              context: context,
            ),
            child: QSliderWidget(
              widgetId: widgetId,
              onPageChanged: onPageChanged,
              children: children,
              thumbnailUrls: thumbnailUrls,
              showArrows: arrowVisible ?? true,
              autoPlay: autoPlay ?? false,
              loop: loop,
              autoPlayInterval: autoPlayDuration,
              indicatorType: indicatorType ?? "default",
              indicatorPosition: indicatorPosition ?? "overlay",
              arrowActiveColor: arrowActiveColor,
              arrowDeactivatedColor: arrowDeactivatedColor,
              indicatorActiveColor: indicatorActiveColor,
              indicatorDeactivatedColor: indicatorDeactivatedColor,
              width: getSizeValue(
                activeState.dimension?.width,
                context: context,
                parentSize: constraints.maxWidth,
              ),
              height: getSizeValue(
                activeState.dimension?.height,
                context: context,
                parentSize: constraints.maxHeight,
              ),
              // Apply custom indicator configs
              indicatorWidth: indicatorWidth,
              indicatorHeight: indicatorHeight,
              indicatorBorderRadius: indicatorBorderRadius,
              indicatorActiveWidth: indicatorActiveWidth,
              indicatorActiveHeight: indicatorActiveHeight,
              indicatorActiveBorderRadius: indicatorActiveBorderRadius,
              indicatorDeactivatedWidth: indicatorDeactivatedWidth,
              indicatorDeactivatedHeight: indicatorDeactivatedHeight,
              indicatorDeactivatedBorderRadius: indicatorDeactivatedBorderRadius,
              indicatorMargin: indicatorMargin,
              indicatorOpacity: indicatorOpacity,
              indicatorActiveBorderWidth: indicatorActiveBorderWidth,
              indicatorDeactivatedBorderWidth: indicatorDeactivatedBorderWidth,
            ),
          );
        },
      ),
    );
  }
}
