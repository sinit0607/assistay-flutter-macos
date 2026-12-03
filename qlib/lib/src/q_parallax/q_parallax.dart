import 'dart:async';
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';
import '../q_slider/utils/q_slider_widget.dart';
import '../q_slider/utils/q_slider_controller.dart';
import 'model/parallax_animation.dart';
import 'utils/q_parallax_controller.dart';

/// QParallax - Parallax container supporting media background parallax,
/// animated transitions, and slider delegation.
class QParallax extends QStatefulWidget {
  final String? widgetId;
  final Axis scrollDirection;
  final List<QWidget> children;
  final QParallaxAnimation? parallaxAnimation;

  const QParallax({
    super.key,
    this.widgetId,
    this.scrollDirection = Axis.vertical,
    required this.children,
    this.parallaxAnimation,
    super.actions,
    super.pseudoState,
  });

  @override
  State<QParallax> createState() => _QParallaxState();
}

(double resolvedWidth, double resolvedHeight) _resolveParallaxDimensions({
  required BuildContext context,
  required QPseudoStateStyle activeState,
  required BoxConstraints constraints,
  required List<QWidget> children,
}) {
  final width = getSizeValue(
    activeState.dimension?.width,
    context: context,
    parentSize: constraints.maxWidth,
  );
  final height = getSizeValue(
    activeState.dimension?.height,
    context: context,
    parentSize: constraints.maxHeight,
  );

  double? maxChildHeight;
  double? maxChildWidth;
  for (final child in children) {
    final dim = child.pseudoState?.normal?.dimension;
    if (dim?.height != null) {
      final chH = getSizeValue(dim!.height, context: context);
      if (chH != null && chH.isFinite && chH > 0) {
        if (maxChildHeight == null || chH > maxChildHeight) {
          maxChildHeight = chH;
        }
      }
    }
    if (dim?.width != null) {
      final chW = getSizeValue(dim!.width, context: context);
      if (chW != null && chW.isFinite && chW > 0) {
        if (maxChildWidth == null || chW > maxChildWidth) {
          maxChildWidth = chW;
        }
      }
    }
  }

  final screenSize = MediaQuery.of(context).size;

  double resolvedWidth;
  if (width != null && width.isFinite && width > 0) {
    resolvedWidth = width;
  } else if (constraints.hasBoundedWidth && constraints.maxWidth.isFinite && constraints.maxWidth > 0) {
    resolvedWidth = constraints.maxWidth;
  } else if (maxChildWidth != null && maxChildWidth > 0) {
    resolvedWidth = maxChildWidth;
  } else {
    final wStr = activeState.dimension?.width?.trim().toLowerCase();
    if (wStr != null && wStr.endsWith('%')) {
      final pct = double.tryParse(wStr.replaceAll('%', '').trim());
      if (pct != null && pct > 0) {
        resolvedWidth = (screenSize.width * (pct / 100.0)).clamp(100.0, 99999.0);
      } else {
        resolvedWidth = 300.0;
      }
    } else {
      resolvedWidth = 300.0;
    }
  }

  double resolvedHeight;
  if (height != null && height.isFinite && height > 0) {
    resolvedHeight = height;
  } else if (constraints.hasBoundedHeight && constraints.maxHeight.isFinite && constraints.maxHeight > 0) {
    resolvedHeight = constraints.maxHeight;
  } else if (maxChildHeight != null && maxChildHeight > 0) {
    resolvedHeight = maxChildHeight;
  } else {
    final hStr = activeState.dimension?.height?.trim().toLowerCase();
    if (hStr != null && hStr.endsWith('%')) {
      final pct = double.tryParse(hStr.replaceAll('%', '').trim());
      if (pct != null && pct > 0) {
        resolvedHeight = (screenSize.height * (pct / 100.0)).clamp(100.0, 99999.0);
      } else {
        resolvedHeight = 400.0;
      }
    } else {
      resolvedHeight = 400.0;
    }
  }

  return (resolvedWidth, resolvedHeight);
}

class _QParallaxState extends QState<QParallax>
    with TickerProviderStateMixin
    implements QParallaxController {
  late PageController _pageController;
  int _currentIndex = 0;
  bool _isAutoPlaying = false;
  bool _isSlider = false;
  Timer? _autoPlayTimer;
  Duration _autoPlayInterval = const Duration(seconds: 4);
  int _lastWheelTime = 0;
  AnimationController? _animController;
  late final ValueNotifier<int> _currentIndexNotifier;
  late final ValueNotifier<bool> _isAutoPlayingNotifier;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
    _currentIndexNotifier = ValueNotifier<int>(_currentIndex);
    _isAutoPlayingNotifier = ValueNotifier<bool>(_isAutoPlaying);
    _initAnimController();
    _registerController();
  }

  void _initAnimController() {
    _animController?.dispose();
    _animController = null;
    if (widget.parallaxAnimation != null) {
      int durationMs = getTimeInMs(
        widget.parallaxAnimation!.duration,
        widget.parallaxAnimation!.durationUnit,
        defaultValue: 1000,
      );
      int delayMs = getTimeInMs(
        widget.parallaxAnimation!.delay,
        widget.parallaxAnimation!.delayUnit,
        defaultValue: 0,
      );
      _animController = AnimationController(
        duration: Duration(milliseconds: durationMs),
        vsync: this,
      );
      if (delayMs > 0) {
        Future.delayed(Duration(milliseconds: delayMs), () {
          if (mounted) _animController?.forward();
        });
      } else {
        _animController!.forward();
      }
    }
  }

  void _registerController() {
    if (widget.widgetId != null && widget.widgetId!.trim().isNotEmpty) {
      QParallaxControllerRegistry.instance.register(widget.widgetId!, this);
    }
  }

  @override
  void didUpdateWidget(covariant QParallax oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.widgetId != widget.widgetId) {
      if (oldWidget.widgetId != null) {
        QParallaxControllerRegistry.instance.unregister(oldWidget.widgetId!, this);
      }
      _registerController();
    }
    if (widget.parallaxAnimation != oldWidget.parallaxAnimation) {
      _initAnimController();
    }
  }

  void _startAutoPlayTimer() {
    _autoPlayTimer?.cancel();
    if (widget.children.length > 1) {
      _autoPlayTimer = Timer.periodic(_autoPlayInterval, (_) {
        if (!mounted) return;
        nextSlide();
      });
    }
  }

  void _stopAutoPlayTimer() {
    _autoPlayTimer?.cancel();
    _autoPlayTimer = null;
  }

  @override
  void startAutoPlay([Duration? interval]) {
    if (interval != null) {
      _autoPlayInterval = interval;
    }
    _isAutoPlaying = true;
    _isAutoPlayingNotifier.value = true;
    _startAutoPlayTimer();
    if (_isSlider && mounted) {
      setState(() {});
    }
  }

  @override
  void pauseAutoPlay() {
    _isAutoPlaying = false;
    _isAutoPlayingNotifier.value = false;
    _stopAutoPlayTimer();
    if (_isSlider && mounted) {
      setState(() {});
    }
  }

  @override
  void nextSlide() {
    if (_isSlider) {
      if (widget.widgetId != null) {
        SliderUtils.nextPage(widget.widgetId!);
      }
    } else if (widget.children.isNotEmpty) {
      int next = _currentIndex + 1;
      if (next >= widget.children.length) next = 0;
      setSlideIndex(next);
    }
  }

  @override
  void previousSlide() {
    if (_isSlider) {
      if (widget.widgetId != null) {
        SliderUtils.previousPage(widget.widgetId!);
      }
    } else if (widget.children.isNotEmpty) {
      int prev = _currentIndex - 1;
      if (prev < 0) prev = widget.children.length - 1;
      setSlideIndex(prev);
    }
  }

  @override
  void setSlideIndex(int index) {
    final total = getTotalSlides();
    int target = index;
    if (total > 0) {
      target = target.clamp(0, total - 1);
    } else {
      target = 0;
    }
    _currentIndex = target;
    _currentIndexNotifier.value = target;

    if (_isSlider) {
      if (widget.widgetId != null) {
        SliderUtils.setPage(widget.widgetId!, target);
      }
    } else {
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          target,
          duration: const Duration(milliseconds: 380),
          curve: Curves.easeInOut,
        );
      } else if (mounted) {
        setState(() {});
      }
    }
  }

  @override
  void playAnimation() {
    if (_animController != null) {
      _animController!.reset();
      _animController!.forward();
    }
  }

  @override
  int getCurrentIndex() => _currentIndex;

  @override
  int getTotalSlides() => widget.children.length;

  @override
  bool isAutoPlaying() => _isAutoPlayingNotifier.value;

  @override
  ValueListenable<int> get currentIndexListenable => _currentIndexNotifier;

  @override
  ValueListenable<bool> get isAutoPlayingListenable => _isAutoPlayingNotifier;

  void _handlePointerSignal(PointerSignalEvent event) {
    if (event is PointerScrollEvent && widget.children.length > 1) {
      final now = DateTime.now().millisecondsSinceEpoch;
      if (now - _lastWheelTime < 280) return;

      final delta = event.scrollDelta.dy.abs() >= event.scrollDelta.dx.abs()
          ? event.scrollDelta.dy
          : event.scrollDelta.dx;

      if (delta > 15) {
        _lastWheelTime = now;
        nextSlide();
      } else if (delta < -15) {
        _lastWheelTime = now;
        previousSlide();
      }
    }
  }

  @override
  void dispose() {
    if (widget.widgetId != null) {
      QParallaxControllerRegistry.instance.unregister(widget.widgetId!, this);
    }
    _stopAutoPlayTimer();
    _pageController.dispose();
    _animController?.dispose();
    _currentIndexNotifier.dispose();
    _isAutoPlayingNotifier.dispose();
    super.dispose();
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return LayoutBuilder(builder: (context, constraints) {
      final (resolvedWidth, resolvedHeight) = _resolveParallaxDimensions(
        context: context,
        activeState: activeState,
        constraints: constraints,
        children: widget.children,
      );

      final sliderStyle = activeState.specialStyle;
      _isSlider = sliderStyle != null &&
          ((getBool(sliderStyle.sliderAutoPlay) ?? false) ||
              sliderStyle.sliderDirection != null ||
              sliderStyle.indicatorConfig?.indicatorType != null);

      Widget contentWrapper;
      if (_isSlider) {
        final autoPlay = (getBool(sliderStyle!.sliderAutoPlay) ?? false) || _isAutoPlaying;
        int intervalMs = 4000;
        if (sliderStyle.autoPlayInterval != null) {
          intervalMs = int.tryParse(sliderStyle.autoPlayInterval!) ?? 4000;
        }
        _autoPlayInterval = Duration(milliseconds: intervalMs);

        contentWrapper = Container(
            width: resolvedWidth,
            height: resolvedHeight,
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
            constraints: getConstraints(
              minHeight: activeState.dimension?.minHeight,
              maxHeight: activeState.dimension?.maxHeight,
              minWidth: activeState.dimension?.minWidth,
              maxWidth: activeState.dimension?.maxWidth,
              context: context,
              constraints: constraints,
            ),
            child: LayoutBuilder(
                builder: (context, con) {
                  return QSliderWidget(
                    widgetId: widget.widgetId,
                    onPageChanged: (index, total) {
                      _currentIndex = index;
                      _currentIndexNotifier.value = index;
                    },
                    autoPlay: autoPlay,
                    autoPlayInterval: Duration(milliseconds: intervalMs),
                    scrollDirection: getDirection(sliderStyle.sliderDirection),
                    height: resolvedHeight,
                    indicatorType: sliderStyle.indicatorConfig?.indicatorType,
                    indicatorPosition: sliderStyle.indicatorConfig?.indicatorPosition,
                    showArrows: getBool(sliderStyle.arrowConfig?.sliderArrowVisible) ?? false,
                    arrowActiveColor: getColor(sliderStyle.arrowConfig?.arrowActiveColor, context),
                    arrowDeactivatedColor: getColor(sliderStyle.arrowConfig?.arrowDeactivatedColor, context),
                    indicatorActiveColor: getColor(sliderStyle.indicatorConfig?.indicatorActiveColor, context),
                    indicatorDeactivatedColor:
                        getColor(sliderStyle.indicatorConfig?.indicatorDeactivatedColor, context),
                    children: widget.children.map((e) => QWrapper(child: ConstrainedBox(constraints: con, child: e))).toList(),
                  );
                }
            ));
      } else {
        final bgUrl = activeState.background?.bgUrl;
        final isMediaBackground =
            getBackgroundType(activeState.background?.backgroundType) ==
                BackgroundType.media &&
                bgUrl != null;

        if (isMediaBackground) {
          final mainAxisAlignment =
              getMainAxisAlignment(activeState.layout?.flex?.mainAxisAlignment);
          final crossAxisAlignment =
              getCrossAxisAlignment(activeState.layout?.flex?.crossAxisAlignment);

          Widget mainContent = LayoutBuilder(
            builder: (context, innerConstraints) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: mainAxisAlignment,
                crossAxisAlignment: crossAxisAlignment,
                children: widget.children
                    .map(
                      (e) => ConstrainedBox(
                    constraints: innerConstraints,
                    child: e,
                  ),
                )
                    .toList(),
              );
            },
          );

          Alignment contentAlignment = Alignment.topLeft;
          if (mainAxisAlignment == MainAxisAlignment.center &&
              crossAxisAlignment == CrossAxisAlignment.center) {
            contentAlignment = Alignment.center;
          } else if (mainAxisAlignment == MainAxisAlignment.center) {
            contentAlignment = crossAxisAlignment == CrossAxisAlignment.end
                ? Alignment.centerRight
                : Alignment.centerLeft;
          } else if (crossAxisAlignment == CrossAxisAlignment.center) {
            contentAlignment = mainAxisAlignment == MainAxisAlignment.end
                ? Alignment.bottomCenter
                : Alignment.topCenter;
          } else {
            contentAlignment = Alignment.topLeft;
          }

          mainContent = Align(
            alignment: contentAlignment,
            child: mainContent,
          );

          contentWrapper = Container(
            width: resolvedWidth,
            height: resolvedHeight,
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
              background: activeState.background?.copyWith(bgUrl: null),
              decoration: activeState.decoration,
              context: context,
            ),
            constraints: getConstraints(
              minHeight: activeState.dimension?.minHeight,
              maxHeight: activeState.dimension?.maxHeight,
              minWidth: activeState.dimension?.minWidth,
              maxWidth: activeState.dimension?.maxWidth,
              context: context,
              constraints: constraints,
            ),
            clipBehavior: Clip.none,
            child: Stack(
              children: [
                Positioned.fill(
                  child: _ParallaxImage(
                    imageUrl: bgUrl,
                    fit: getBoxFit(activeState.background?.boxfit) ?? BoxFit.none,
                    parallaxSpeed: 0.3,
                  ),
                ),
                mainContent,
              ],
            ),
          );
        } else {
          // Multi-child stacked presentation
          final effectiveWidth = resolvedWidth;
          final effectiveHeight = resolvedHeight;

          Widget bodyWidget;
          if (widget.children.length <= 1) {
            bodyWidget = widget.children.isNotEmpty ? widget.children.first : const SizedBox();
          } else {
            bodyWidget = ScrollConfiguration(
              behavior: const MaterialScrollBehavior().copyWith(
                dragDevices: {
                  PointerDeviceKind.mouse,
                  PointerDeviceKind.touch,
                  PointerDeviceKind.stylus,
                  PointerDeviceKind.trackpad,
                },
              ),
              child: Listener(
                onPointerSignal: _handlePointerSignal,
                child: PageView.builder(
                  controller: _pageController,
                  physics: const ClampingScrollPhysics(),
                  itemCount: widget.children.length,
                  onPageChanged: (index) {
                    _currentIndex = index;
                    _currentIndexNotifier.value = index;
                  },
                  itemBuilder: (context, index) {
                    return SizedBox(
                      width: effectiveWidth,
                      height: effectiveHeight,
                      child: widget.children[index],
                    );
                  },
                ),
              ),
            );
          }

          contentWrapper = Container(
            width: resolvedWidth,
            height: resolvedHeight,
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
            constraints: getConstraints(
              minHeight: activeState.dimension?.minHeight,
              maxHeight: activeState.dimension?.maxHeight,
              minWidth: activeState.dimension?.minWidth,
              maxWidth: activeState.dimension?.maxWidth,
              context: context,
              constraints: constraints,
            ),
            clipBehavior: Clip.hardEdge,
            child: SizedBox.expand(
              child: bodyWidget,
            ),
          );
        }
      }

      if (_animController != null && widget.parallaxAnimation != null) {
        return getAnimatedWidget(
          child: contentWrapper,
          type: widget.parallaxAnimation!.animationType,
          controller: _animController!,
        );
      }

      return contentWrapper;
    });
  }
}

/// QParallaxGroup - Stacked child slider where children are positioned in the same
/// viewport, showing only one child at a time. Supports scroll gestures (mouse wheel,
/// swipe, touch/mouse drag) and full widget controls (next, previous, setIndex, autoplay).
class QParallaxGroup extends QStatefulWidget {
  final String? widgetId;
  final Axis scrollDirection;
  final List<QWidget> children;
  final QParallaxAnimation? parallaxAnimation;

  const QParallaxGroup({
    super.key,
    this.widgetId,
    this.scrollDirection = Axis.vertical,
    required this.children,
    this.parallaxAnimation,
    super.actions,
    super.pseudoState,
  });

  @override
  State<QParallaxGroup> createState() => _QParallaxGroupState();
}

class _QParallaxGroupState extends QState<QParallaxGroup>
    with TickerProviderStateMixin
    implements QParallaxController {
  int _currentIndex = 0;
  int _previousIndex = -1;
  bool _isTransitioning = false;
  bool _isPlayingAnimation = false;
  bool _isNext = true;
  late AnimationController _transitionController;
  bool _isAutoPlaying = false;
  Timer? _autoPlayTimer;
  Duration _autoPlayInterval = const Duration(seconds: 4);
  int _lastWheelTime = 0;
  late final ValueNotifier<int> _currentIndexNotifier;
  late final ValueNotifier<bool> _isAutoPlayingNotifier;

  @override
  void initState() {
    super.initState();
    _currentIndexNotifier = ValueNotifier<int>(_currentIndex);
    _isAutoPlayingNotifier = ValueNotifier<bool>(_isAutoPlaying);
    _initTransitionController();
    _registerController();
  }

  void _initTransitionController() {
    int durationMs = 600;
    if (widget.parallaxAnimation != null) {
      durationMs = getTimeInMs(
        widget.parallaxAnimation!.duration,
        widget.parallaxAnimation!.durationUnit,
        defaultValue: 600,
      );
    }
    _transitionController = AnimationController(
      duration: Duration(milliseconds: durationMs),
      vsync: this,
    );
    _transitionController.addListener(() {
      if (mounted) setState(() {});
    });
    _transitionController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if (mounted) {
          setState(() {
            _isTransitioning = false;
            _isPlayingAnimation = false;
          });
        }
      }
    });

    int delayMs = 0;
    if (widget.parallaxAnimation != null) {
      delayMs = getTimeInMs(
        widget.parallaxAnimation!.delay,
        widget.parallaxAnimation!.delayUnit,
        defaultValue: 0,
      );
    }
    if (delayMs > 0) {
      Future.delayed(Duration(milliseconds: delayMs), () {
        if (mounted) {
          _isPlayingAnimation = true;
          _transitionController.forward(from: 0.0);
        }
      });
    } else if (widget.parallaxAnimation != null) {
      _isPlayingAnimation = true;
      _transitionController.forward(from: 0.0);
    }
  }

  void _registerController() {
    if (widget.widgetId != null && widget.widgetId!.trim().isNotEmpty) {
      QParallaxControllerRegistry.instance.register(widget.widgetId!, this);
    }
  }

  @override
  void didUpdateWidget(covariant QParallaxGroup oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.widgetId != widget.widgetId) {
      if (oldWidget.widgetId != null) {
        QParallaxControllerRegistry.instance.unregister(oldWidget.widgetId!, this);
      }
      _registerController();
    }
    if (widget.parallaxAnimation != oldWidget.parallaxAnimation) {
      _transitionController.dispose();
      _initTransitionController();
    }
    if (widget.children.length != oldWidget.children.length) {
      if (_currentIndex >= widget.children.length) {
        _currentIndex = (widget.children.length - 1).clamp(0, 99999);
        _currentIndexNotifier.value = _currentIndex;
      }
    }
  }

  void _startAutoPlayTimer() {
    _autoPlayTimer?.cancel();
    if (widget.children.length > 1) {
      _autoPlayTimer = Timer.periodic(_autoPlayInterval, (_) {
        if (!mounted) return;
        nextSlide();
      });
    }
  }

  void _stopAutoPlayTimer() {
    _autoPlayTimer?.cancel();
    _autoPlayTimer = null;
  }

  @override
  void startAutoPlay([Duration? interval]) {
    if (interval != null) {
      _autoPlayInterval = interval;
    }
    _isAutoPlaying = true;
    _isAutoPlayingNotifier.value = true;
    _startAutoPlayTimer();
  }

  @override
  void pauseAutoPlay() {
    _isAutoPlaying = false;
    _isAutoPlayingNotifier.value = false;
    _stopAutoPlayTimer();
  }

  void animateToSlide(int target, {bool? isForward}) {
    if (widget.children.isEmpty) return;
    final clamped = target.clamp(0, widget.children.length - 1);
    if (clamped == _currentIndex && !_isPlayingAnimation && !_isTransitioning) return;

    if (_transitionController.isAnimating) {
      _transitionController.stop();
    }

    _isNext = isForward ?? (clamped >= _currentIndex);
    _previousIndex = _currentIndex;
    _currentIndex = clamped;
    _currentIndexNotifier.value = clamped;
    _isTransitioning = true;
    _isPlayingAnimation = false;

    _transitionController.forward(from: 0.0);
    if (mounted) setState(() {});
  }

  @override
  void nextSlide() {
    if (widget.children.isEmpty) return;
    int next = _currentIndex + 1;
    if (next >= widget.children.length) {
      next = 0;
    }
    animateToSlide(next, isForward: true);
  }

  @override
  void previousSlide() {
    if (widget.children.isEmpty) return;
    int prev = _currentIndex - 1;
    if (prev < 0) {
      prev = widget.children.length - 1;
    }
    animateToSlide(prev, isForward: false);
  }

  @override
  void setSlideIndex(int index) {
    animateToSlide(index);
  }

  @override
  void playAnimation() {
    if (widget.children.isEmpty) return;
    if (_transitionController.isAnimating) {
      _transitionController.stop();
    }
    _isPlayingAnimation = true;
    _isTransitioning = false;
    _transitionController.forward(from: 0.0);
    if (mounted) setState(() {});
  }

  @override
  int getCurrentIndex() => _currentIndex;

  @override
  int getTotalSlides() => widget.children.length;

  @override
  bool isAutoPlaying() => _isAutoPlayingNotifier.value;

  @override
  ValueListenable<int> get currentIndexListenable => _currentIndexNotifier;

  @override
  ValueListenable<bool> get isAutoPlayingListenable => _isAutoPlayingNotifier;

  void _handlePointerSignal(PointerSignalEvent event) {
    if (event is PointerScrollEvent && widget.children.length > 1) {
      final now = DateTime.now().millisecondsSinceEpoch;
      if (now - _lastWheelTime < 350) {
        return;
      }

      final delta = event.scrollDelta.dy.abs() >= event.scrollDelta.dx.abs()
          ? event.scrollDelta.dy
          : event.scrollDelta.dx;

      if (delta > 15) {
        _lastWheelTime = now;
        nextSlide();
      } else if (delta < -15) {
        _lastWheelTime = now;
        previousSlide();
      }
    }
  }

  @override
  void dispose() {
    if (widget.widgetId != null) {
      QParallaxControllerRegistry.instance.unregister(widget.widgetId!, this);
    }
    _stopAutoPlayTimer();
    _transitionController.dispose();
    _currentIndexNotifier.dispose();
    _isAutoPlayingNotifier.dispose();
    super.dispose();
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return LayoutBuilder(builder: (context, constraints) {
      final (resolvedWidth, resolvedHeight) = _resolveParallaxDimensions(
        context: context,
        activeState: activeState,
        constraints: constraints,
        children: widget.children,
      );

      final specialStyle = activeState.specialStyle;
      final sliderDir = specialStyle?.sliderDirection?.toLowerCase().trim();

      Axis effectiveScrollDirection = widget.scrollDirection;
      if (sliderDir == 'left' || sliderDir == 'right' || sliderDir == 'horizontal') {
        effectiveScrollDirection = Axis.horizontal;
      } else if (sliderDir == 'up' || sliderDir == 'down' || sliderDir == 'vertical') {
        effectiveScrollDirection = Axis.vertical;
      }

      final animType = widget.parallaxAnimation?.animationType?.toLowerCase().trim();
      final bool isZoom = animType == 'zoom' || animType == 'scale' || animType == null || animType.isEmpty || animType == 'none';
      final bool isHorizontal = effectiveScrollDirection == Axis.horizontal;
      final bool isVertical = effectiveScrollDirection == Axis.vertical;

      Widget stackContent;
      if (widget.children.isEmpty) {
        stackContent = const SizedBox();
      } else {
        final progress = _transitionController.value;

        if (!_isTransitioning && !_isPlayingAnimation) {
          stackContent = SizedBox(
            width: resolvedWidth,
            height: resolvedHeight,
            child: widget.children[_currentIndex],
          );
        } else if (_isPlayingAnimation) {
          final scale = 0.5 + (0.5 * Curves.easeOutCubic.transform(progress));
          final opacity = Curves.easeIn.transform(progress).clamp(0.0, 1.0);
          final offsetY = (1.0 - Curves.easeOutCubic.transform(progress)) * 25.0;

          stackContent = Transform.translate(
            offset: Offset(0, offsetY),
            child: Opacity(
              opacity: opacity,
              child: Transform.scale(
                scale: scale,
                child: SizedBox(
                  width: resolvedWidth,
                  height: resolvedHeight,
                  child: widget.children[_currentIndex],
                ),
              ),
            ),
          );
        } else {
          final bool isForward = _isNext;
          Widget baseChild;
          Widget topChild;

          if (isForward) {
            final prevIdx = _previousIndex.clamp(0, widget.children.length - 1);
            baseChild = SizedBox(
              width: resolvedWidth,
              height: resolvedHeight,
              child: widget.children[prevIdx],
            );

            final scale = 0.5 + (0.5 * Curves.easeOutCubic.transform(progress));
            final opacity = Curves.easeIn.transform(progress).clamp(0.0, 1.0);
            final offsetY = (1.0 - Curves.easeOutCubic.transform(progress)) * 30.0;

            topChild = Transform.translate(
              offset: isVertical ? Offset(0, offsetY) : (isHorizontal ? Offset(offsetY, 0) : Offset.zero),
              child: Opacity(
                opacity: opacity,
                child: Transform.scale(
                  scale: isZoom ? scale : 1.0,
                  child: SizedBox(
                    width: resolvedWidth,
                    height: resolvedHeight,
                    child: widget.children[_currentIndex],
                  ),
                ),
              ),
            );
          } else {
            baseChild = SizedBox(
              width: resolvedWidth,
              height: resolvedHeight,
              child: widget.children[_currentIndex],
            );

            final prevIdx = _previousIndex.clamp(0, widget.children.length - 1);
            final scale = 1.0 - (0.5 * Curves.easeInCubic.transform(progress));
            final opacity = (1.0 - Curves.easeIn.transform(progress)).clamp(0.0, 1.0);
            final offsetY = Curves.easeIn.transform(progress) * 30.0;

            topChild = Transform.translate(
              offset: isVertical ? Offset(0, offsetY) : (isHorizontal ? Offset(offsetY, 0) : Offset.zero),
              child: Opacity(
                opacity: opacity,
                child: Transform.scale(
                  scale: isZoom ? scale : 1.0,
                  child: SizedBox(
                    width: resolvedWidth,
                    height: resolvedHeight,
                    child: widget.children[prevIdx],
                  ),
                ),
              ),
            );
          }

          stackContent = Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.hardEdge,
            children: [
              baseChild,
              topChild,
            ],
          );
        }
      }

      Widget interactiveContent = GestureDetector(
        behavior: HitTestBehavior.opaque,
        onVerticalDragEnd: (details) {
          final v = details.primaryVelocity;
          if (v != null) {
            if (v < -120) {
              nextSlide();
            } else if (v > 120) {
              previousSlide();
            }
          }
        },
        onHorizontalDragEnd: (details) {
          final v = details.primaryVelocity;
          if (v != null) {
            if (v < -120) {
              nextSlide();
            } else if (v > 120) {
              previousSlide();
            }
          }
        },
        child: Listener(
          behavior: HitTestBehavior.opaque,
          onPointerSignal: _handlePointerSignal,
          child: SizedBox(
            width: resolvedWidth,
            height: resolvedHeight,
            child: stackContent,
          ),
        ),
      );

      Widget contentWrapper = Container(
        width: resolvedWidth,
        height: resolvedHeight,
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
        constraints: getConstraints(
          minHeight: activeState.dimension?.minHeight,
          maxHeight: activeState.dimension?.maxHeight,
          minWidth: activeState.dimension?.minWidth,
          maxWidth: activeState.dimension?.maxWidth,
          context: context,
          constraints: constraints,
        ),
        clipBehavior: Clip.hardEdge,
        child: interactiveContent,
      );

      return contentWrapper;
    });
  }
}

class _ParallaxImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit fit;
  final double parallaxSpeed;

  const _ParallaxImage({
    required this.imageUrl,
    required this.fit,
    required this.parallaxSpeed,
  });

  @override
  Widget build(BuildContext context) {
    ScrollableState? scrollable = Scrollable.maybeOf(context);

    bool isNearestStuck = false;
    if (scrollable != null) {
      try {
        final position = scrollable.position;
        if (position.hasContentDimensions) {
          isNearestStuck = position.maxScrollExtent == 0;
        } else {
          isNearestStuck = true;
        }
      } catch (_) {
        isNearestStuck = true;
      }
    }

    if (isNearestStuck) {
      ScrollableState? ancestor;
      context.visitAncestorElements((element) {
        if (element.widget is Scrollable) {
          final state = (element as StatefulElement).state;
          if (state is ScrollableState && state != scrollable) {
            try {
              final pos = state.position;
              if (pos.hasContentDimensions && pos.maxScrollExtent > 0) {
                ancestor = state;
                return false;
              }
            } catch (_) {}
          }
        }
        return true;
      });
      if (ancestor != null) {
        scrollable = ancestor;
      }
    }

    if (scrollable == null) {
      return Image.network(
        imageUrl,
        fit: fit,
      );
    }

    return Flow(
      delegate: _ParallaxFlowDelegate(
        scrollable: scrollable,
        listItemContext: context,
        parallaxSpeed: parallaxSpeed,
      ),
      children: [
        Image.network(
          imageUrl,
          fit: fit,
        ),
      ],
    );
  }
}

class _ParallaxFlowDelegate extends FlowDelegate {
  _ParallaxFlowDelegate({
    required this.scrollable,
    required this.listItemContext,
    required this.parallaxSpeed,
  }) : super(repaint: scrollable.position);

  final ScrollableState scrollable;
  final BuildContext listItemContext;
  final double parallaxSpeed;

  @override
  BoxConstraints getConstraintsForChild(int i, BoxConstraints constraints) {
    final multiplier = 1.0 + (0.5 * parallaxSpeed.abs());
    return BoxConstraints.tightFor(
      width: constraints.maxWidth,
    ).copyWith(
      minHeight: constraints.maxHeight * multiplier,
    );
  }

  @override
  void paintChildren(FlowPaintingContext context) {
    final scrollableBox = scrollable.context.findRenderObject() as RenderBox;
    final listItemBox = listItemContext.findRenderObject() as RenderBox;

    final listItemOffset = listItemBox.localToGlobal(
      listItemBox.size.centerLeft(Offset.zero),
      ancestor: scrollableBox,
    );

    final viewportDimension = scrollable.position.viewportDimension;

    if (viewportDimension == 0) {
      context.paintChild(0);
      return;
    }

    final scrollFraction = (listItemOffset.dy / viewportDimension).clamp(0.0, 1.0);
    final alignmentValue = (scrollFraction * 2 - 1) * parallaxSpeed;
    final verticalAlignment = Alignment(0.0, alignmentValue.clamp(-1.0, 1.0));

    final backgroundSize = context.getChildSize(0)!;
    final listItemSize = context.size;
    final childRect = verticalAlignment.inscribe(backgroundSize, Offset.zero & listItemSize);

    context.paintChild(
      0,
      transform: Transform.translate(offset: Offset(0.0, childRect.top)).transform,
    );
  }

  @override
  bool shouldRepaint(_ParallaxFlowDelegate oldDelegate) {
    return scrollable != oldDelegate.scrollable ||
        listItemContext != oldDelegate.listItemContext ||
        parallaxSpeed != oldDelegate.parallaxSpeed;
  }
}

