import 'package:flutter/material.dart';

import '../../qlib.dart';
import '../reusable/q_animations.dart';
import '../q_slider/utils/carousel_slider.dart';

class QCarousel extends QStatelessWidget {
  final List<QWidget> children;

  const QCarousel({
    super.key,
    super.actions,
    super.pseudoState,
    this.children = const [],
    this.closeWidget,
  });

  final QWidget? closeWidget;

  QCarousel copyWith({
    QDimension? dimension,
    QBackground? background,
    QDecoration? decoration,
    QPosition? position,
    QLayout? layout,
    QSpacing? spacing,
    QSliderStyle? specialStyle,
    QActions? actions,
    List<QAnimationWidget>? animation,
    List<QWidget>? children,
    QWidget? closeWidget,
  }) {
    return QCarousel(
      key: key,
      pseudoState: QPseudoState(
        normal: (pseudoState?.normal ?? const QPseudoStateStyle()).merge(
          QPseudoStateStyle(
            dimension: dimension,
            background: background,
            decoration: decoration,
            position: position,
            layout: layout,
            spacing: spacing,
            specialStyle: specialStyle,
            animation: animation,
          )
        )
      ),
      actions: actions ?? this.actions,
      children: children ?? this.children,
      closeWidget: closeWidget ?? this.closeWidget,
    );
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {

          double? carouselWidth = getSizeValue(
            activeState.dimension?.width,
            context: context,
            parentSize: constraints.maxWidth,
          );

          double? carouselHeight = getSizeValue(
            activeState.dimension?.height,
            context: context,
            parentSize: constraints.maxHeight,
          );

          if (carouselHeight == null || carouselHeight == 0) {
            // If height is auto, we try to use a more flexible approach
            // Fallback to parent max height if available, else a reasonable default
            carouselHeight = constraints.maxHeight != double.infinity ? null : 400.0;
          }

          if (carouselWidth == null || carouselWidth == 0) carouselWidth = constraints.maxWidth;

          final calculatedConstraints = getConstraints(
            minHeight: activeState.dimension?.minHeight,
            maxHeight: activeState.dimension?.maxHeight,
            minWidth: activeState.dimension?.minWidth,
            maxWidth: activeState.dimension?.maxWidth,
            context: context,
            constraints: constraints,
          );

          if (calculatedConstraints != null) {
            if (carouselHeight != null && calculatedConstraints.maxHeight != double.infinity) {
              carouselHeight = carouselHeight.clamp(calculatedConstraints.minHeight, calculatedConstraints.maxHeight);
            }
            if (carouselWidth != null && calculatedConstraints.maxWidth != double.infinity) {
              carouselWidth = carouselWidth.clamp(calculatedConstraints.minWidth, calculatedConstraints.maxWidth);
            }
          }

          final autoPlay = getBool(activeState.specialStyle?.sliderAutoPlay) ?? false;
          final int initialIndex = CarouselIndexProvider.of(context)?.initialIndex ?? 0;
          final controller = CarouselControllerProvider.of(context)?.carouselController;

          return Center(
            child: Container(
              width: carouselWidth,
              height: carouselHeight,
              constraints: calculatedConstraints,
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
              child: CarouselSlider(
                carouselControllers: controller,
                options: CarouselOptions(
                  initialPage: initialIndex,
                  autoPlay: autoPlay,
                  enableInfiniteScroll: true,
                  autoPlayInterval: const Duration(seconds: 4),
                  viewportFraction: 1.0,
                  enlargeCenterPage: false,
                  height: carouselHeight,
                  aspectRatio: 2.0, // Wider aspect ratio to fit landscape images better
                ),
                items: children.map((item) {
                  return LayoutBuilder(builder: (context, itemConstraints) {
                    return SingleChildScrollView(
                      physics: const NeverScrollableScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: itemConstraints.maxHeight),
                        child: Center(
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              item,
                              if (closeWidget != null)
                                Positioned(
                                  top: 10,
                                  right: 10,
                                  child: GestureDetector(
                                    onTap: () => Navigator.of(context).pop(),
                                    child: closeWidget!,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  });
                }).toList(),
              ),
            ),
          );
        },
      ),
    );
  }
}
