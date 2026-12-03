import 'package:flutter/material.dart';
import 'carousel_slider.dart';
import 'q_slider_controller.dart';

class QSliderWidget extends StatefulWidget {
  final String? widgetId;
  final void Function(int index, int total)? onPageChanged;
  final bool autoPlay;
  final bool loop;
  final double? width;
  final double? height;
  final Axis scrollDirection;
  final List<Widget> children;
  final List<String>? thumbnailUrls;
  final String? indicatorType;
  final String? indicatorPosition;
  final bool showArrows;
  final Color? arrowActiveColor;
  final Color? arrowDeactivatedColor;
  final Color? indicatorActiveColor;
  final Color? indicatorDeactivatedColor;
  // Indicator config fields
  final double? indicatorWidth;
  final double? indicatorHeight;
  final double? indicatorBorderRadius;
  final double? indicatorActiveWidth;
  final double? indicatorActiveHeight;
  final double? indicatorActiveBorderRadius;
  final double? indicatorDeactivatedWidth;
  final double? indicatorDeactivatedHeight;
  final double? indicatorDeactivatedBorderRadius;
  final double? indicatorMargin;
  final EdgeInsets? indicatorPadding;
  final double? indicatorOpacity;
  final double? indicatorActiveBorderWidth;
  final double? indicatorDeactivatedBorderWidth;
  final Duration? autoPlayInterval;

  const QSliderWidget({
    super.key,
    this.widgetId,
    this.onPageChanged,
    this.width,
    this.height,
    this.scrollDirection = Axis.horizontal,
    this.autoPlay = false,
    this.loop = true,
    this.children = const [],
    this.thumbnailUrls,
    this.indicatorType,
    this.indicatorPosition,
    this.showArrows = false,
    this.arrowActiveColor,
    this.arrowDeactivatedColor,
    this.indicatorActiveColor,
    this.indicatorDeactivatedColor,
    this.indicatorWidth,
    this.indicatorHeight,
    this.indicatorBorderRadius,
    this.indicatorActiveWidth,
    this.indicatorActiveHeight,
    this.indicatorActiveBorderRadius,
    this.indicatorDeactivatedWidth,
    this.indicatorDeactivatedHeight,
    this.indicatorDeactivatedBorderRadius,
    this.indicatorMargin,
    this.indicatorPadding,
    this.indicatorOpacity,
    this.indicatorActiveBorderWidth,
    this.indicatorDeactivatedBorderWidth,
    this.autoPlayInterval,
  });

  @override
  State<QSliderWidget> createState() => _QSliderWidgetState();
}

class _QSliderWidgetState extends State<QSliderWidget> {
  final CarouselControllerImpl _controller = CarouselControllerImpl();
  QSliderControllerImpl? _sliderController;
  int _current = 0;

  @override
  void initState() {
    super.initState();
    _registerController();
  }

  @override
  void didUpdateWidget(covariant QSliderWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.widgetId != widget.widgetId) {
      if (oldWidget.widgetId != null && _sliderController != null) {
        QSliderControllerRegistry.instance.unregister(oldWidget.widgetId!, _sliderController!);
      }
      _registerController();
    }
  }

  void _registerController() {
    if (widget.widgetId != null && widget.widgetId!.trim().isNotEmpty) {
      _sliderController = QSliderControllerImpl(
        carouselController: _controller,
        initialPage: _current,
        totalSlidesGetter: () => widget.children.length,
      );
      QSliderControllerRegistry.instance.register(widget.widgetId!, _sliderController!);
    }
  }

  @override
  void dispose() {
    if (widget.widgetId != null && _sliderController != null) {
      QSliderControllerRegistry.instance.unregister(widget.widgetId!, _sliderController!);
      _sliderController?.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.children.isEmpty) {
      return SizedBox(
        height: widget.height,
        child: const Center(child: Text("No items")),
      );
    }

    final position = widget.indicatorPosition?.toLowerCase().trim() ?? 'overlay';
    final isBelow = position.contains("below");
    final isAbove = position.contains("above");

    final indicatorH = (widget.indicatorHeight ?? 10.0);
    final indicatorReserve = (widget.indicatorType != null && widget.indicatorType != "none" && (isBelow || isAbove))
        ? (indicatorH + 16.0)
        : 0.0;
    final carouselHeight = widget.height != null
        ? (widget.height! - indicatorReserve).clamp(0.0, double.infinity)
        : null;

    final carousel = CarouselSlider(
      items: widget.children,
      carouselControllers: _controller,
      options: CarouselOptions(
        scrollDirection: widget.scrollDirection,
        height: carouselHeight ?? widget.height,
        autoPlay: widget.autoPlay,
        enableInfiniteScroll: widget.loop,
        pauseAutoPlayInFiniteScroll: true,
        autoPlayInterval: widget.autoPlayInterval ?? const Duration(seconds: 4),
        viewportFraction: 1.0,
        onPageChanged: (index, reason) {
          setState(() {
            _current = index;
          });
          _sliderController?.updateCurrentPage(index);
          widget.onPageChanged?.call(index, widget.children.length);
        },
      ),
    );

    List<Widget> stackChildren = [carousel];

    if (widget.showArrows) {
      final canGoBack = widget.loop || _current > 0;
      final canGoForward = widget.loop || _current < widget.children.length - 1;

      final backArrowColor = canGoBack
          ? (widget.arrowActiveColor ?? Colors.black)
          : (widget.arrowDeactivatedColor ?? Colors.grey);
      final forwardArrowColor = canGoForward
          ? (widget.arrowActiveColor ?? Colors.black)
          : (widget.arrowDeactivatedColor ?? Colors.grey);

      stackChildren.add(Positioned(
        left: 10,
        top: 0,
        bottom: 0,
        child: Center(
          child: IconButton(
            icon: Icon(Icons.arrow_back_ios, color: backArrowColor),
            onPressed: canGoBack ? () => _controller.previousPage() : null,
          ),
        ),
      ));
      stackChildren.add(Positioned(
        right: 10,
        top: 0,
        bottom: 0,
        child: Center(
          child: IconButton(
            icon: Icon(Icons.arrow_forward_ios, color: forwardArrowColor),
            onPressed: canGoForward ? () => _controller.nextPage() : null,
          ),
        ),
      ));
    }

    if (widget.indicatorType != null && widget.indicatorType != "none") {
      return LayoutBuilder(
        builder: (context, constraints) {
          final sliderWidth = widget.width ?? (constraints.maxWidth.isFinite ? constraints.maxWidth : 300.0);
          final sliderHeight = widget.height ?? (constraints.maxHeight.isFinite ? constraints.maxHeight : 200.0);
          Widget indicators = _buildIndicators(sliderWidth, sliderHeight);

          if (isBelow) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: stackChildren,
                ),
                const SizedBox(height: 10),
                indicators,
              ],
            );
          } else if (position.contains("above")) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                indicators,
                const SizedBox(height: 10),
                Stack(
                  alignment: Alignment.center,
                  children: stackChildren,
                ),
              ],
            );
          } else {
            stackChildren.add(Positioned(
              bottom: 10,
              left: 0,
              right: 0,
              child: Center(child: indicators),
            ));
            return Stack(
              alignment: Alignment.bottomCenter,
              children: stackChildren,
            );
          }
        },
      );
    }

    return Stack(
      alignment: Alignment.bottomCenter,
      children: stackChildren,
    );
  }

  Widget _buildIndicators(double sliderWidth, double sliderHeight) {
    final type = (widget.indicatorType?.toLowerCase().trim() ?? 'default');
    final isThumbnail = type == 'thumbnail';

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: widget.children.asMap().entries.map((entry) {
          final isSelected = _current == entry.key;

          if (isThumbnail) {
            final width = widget.indicatorWidth ?? 50.0;
            final height = widget.indicatorHeight ?? 50.0;
            final borderRadius = widget.indicatorBorderRadius ?? 4.0;
            final margin = (widget.indicatorMargin != null) ? widget.indicatorMargin! / 2.0 : 4.0;
            final activeBorderWidth = widget.indicatorActiveBorderWidth ?? 2.0;
            final deactivatedBorderWidth = widget.indicatorDeactivatedBorderWidth ?? 1.0;

            final borderColor = isSelected
                ? (widget.indicatorActiveColor ?? (Theme.of(context).brightness == Brightness.dark ? Colors.white : const Color(0xFF1874DA)))
                : (widget.indicatorDeactivatedColor ?? Colors.grey.withValues(alpha: 0.4));
            final borderWidth = isSelected ? activeBorderWidth : deactivatedBorderWidth;

            Widget thumbContent;
            if (entry.key < widget.children.length) {
              thumbContent = SizedBox(
                width: sliderWidth,
                height: sliderHeight,
                child: AbsorbPointer(
                  child: widget.children[entry.key],
                ),
              );
            } else {
              final thumbnailUrl = widget.thumbnailUrls != null && entry.key < widget.thumbnailUrls!.length
                  ? widget.thumbnailUrls![entry.key]
                  : null;
              thumbContent = thumbnailUrl != null && thumbnailUrl.trim().isNotEmpty
                  ? Image.network(
                      thumbnailUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.image, size: 16, color: Colors.white),
                    )
                  : const Icon(Icons.image, size: 16, color: Colors.white);
            }

            return GestureDetector(
              onTap: () => _controller.animateToPage(entry.key),
              child: Container(
                width: width,
                height: height,
                margin: EdgeInsets.symmetric(horizontal: margin),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(borderRadius),
                  border: borderWidth > 0
                      ? Border.all(
                          color: borderColor,
                          width: borderWidth,
                        )
                      : null,
                ),
                clipBehavior: Clip.antiAlias,
                child: FittedBox(
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  clipBehavior: Clip.hardEdge,
                  child: thumbContent,
                ),
              ),
            );
          } else {
            // Default indicator: shape, sizing, border radius & borders driven by JSON
            final isSquare = widget.indicatorType?.toLowerCase().trim() == 'square';

            final activeW = widget.indicatorActiveWidth ?? widget.indicatorWidth ?? 15.0;
            final activeH = widget.indicatorActiveHeight ?? widget.indicatorHeight ?? 15.0;
            final deactW = widget.indicatorDeactivatedWidth ?? widget.indicatorWidth ?? 10.0;
            final deactH = widget.indicatorDeactivatedHeight ?? widget.indicatorHeight ?? 10.0;

            final activeRadius = isSquare
                ? (widget.indicatorActiveBorderRadius ?? 0.0)
                : ((widget.indicatorActiveBorderRadius != null && widget.indicatorActiveBorderRadius! > 0)
                    ? widget.indicatorActiveBorderRadius!
                    : ((widget.indicatorBorderRadius != null && widget.indicatorBorderRadius! > 0)
                        ? widget.indicatorBorderRadius!
                        : (activeH / 2)));

            final deactRadius = isSquare
                ? (widget.indicatorDeactivatedBorderRadius ?? 0.0)
                : ((widget.indicatorDeactivatedBorderRadius != null && widget.indicatorDeactivatedBorderRadius! > 0)
                    ? widget.indicatorDeactivatedBorderRadius!
                    : ((widget.indicatorBorderRadius != null && widget.indicatorBorderRadius! > 0)
                        ? widget.indicatorBorderRadius!
                        : (deactH / 2)));

            final width = isSelected ? activeW : deactW;
            final height = isSelected ? activeH : deactH;
            final borderRadius = isSelected ? activeRadius : deactRadius;

            final margin = (widget.indicatorMargin != null) ? widget.indicatorMargin! / 2.0 : 4.0;
            final activeBorderWidth = widget.indicatorActiveBorderWidth ?? 0.0;
            final deactivatedBorderWidth = widget.indicatorDeactivatedBorderWidth ?? 0.0;

            final activeColor = widget.indicatorActiveColor ??
                (Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black).withValues(alpha: 0.9);
            final bool hasDistinctDeactivatedColor = widget.indicatorDeactivatedColor != null &&
                widget.indicatorDeactivatedColor != widget.indicatorActiveColor;
            final deactivatedColor = hasDistinctDeactivatedColor
                ? widget.indicatorDeactivatedColor!
                : (widget.indicatorDeactivatedColor ?? widget.indicatorActiveColor ??
                    (Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black))
                    .withValues(alpha: widget.indicatorOpacity ?? 0.4);

            final baseColor = isSelected ? activeColor : deactivatedColor;
            final borderWidth = isSelected ? activeBorderWidth : deactivatedBorderWidth;
            final hasBorder = borderWidth > 0 && (borderWidth * 2 < width) && (borderWidth * 2 < height);

            return GestureDetector(
              onTap: () => _controller.animateToPage(entry.key),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                width: width,
                height: height,
                margin: EdgeInsets.symmetric(horizontal: margin),
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: borderRadius > 0 ? BorderRadius.circular(borderRadius) : null,
                  border: hasBorder
                      ? Border.all(
                          color: isSelected
                              ? (widget.indicatorActiveColor ?? baseColor)
                              : (widget.indicatorDeactivatedColor ?? baseColor),
                          width: borderWidth,
                        )
                      : null,
                ),
              ),
            );
          }
        }).toList(),
      ),
    );
  }
}
