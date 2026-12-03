import 'package:flutter/material.dart';
import 'dart:ui';
import 'dart:math' as math;
import 'package:visibility_detector/visibility_detector.dart';
import '../utils/q_widget.dart';
import '../utils/q_widget_utils.dart';

class QAnimation extends StatefulWidget {
  final Widget child;
  final List<QAnimationWidget>? animation;

  const QAnimation({super.key, required this.child, this.animation});

  @override
  State<QAnimation> createState() => _QAnimatedWrapperState();
}

class _QAnimatedWrapperState extends State<QAnimation>
    with TickerProviderStateMixin {
  bool _hasTriggered = false;
  bool _normalAnimationCompleted = false;
  int _currentIndex = 0;
  int _generation = 0;

  // ---------------------------------------------------------------------------
  // Dual-controller state for Normal (Entry) vs Hover animations
  // ---------------------------------------------------------------------------
  final List<AnimationController> _normalControllers = [];
  final List<Animation<double>> _normalAnimations = [];
  List<QAnimationWidget>? _normalAnimationConfig;

  final List<AnimationController> _hoverControllers = [];
  final List<Animation<double>> _hoverAnimations = [];
  List<QAnimationWidget>? _hoverAnimationConfig;

  bool _hoverActive = false;
  bool _isHoverReversing = false;

  bool _isLive(int generation) => mounted && generation == _generation;

  @override
  void initState() {
    super.initState();
    _setupNormalAnimations();
  }

  @override
  void didUpdateWidget(QAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (_sameAnimations(widget.animation, oldWidget.animation)) return;

    final isNormalConfig = _sameAnimations(
      widget.animation,
      _normalAnimationConfig,
    );

    // ── Case 1: Hover ENTER ──────────────────────────────────────────────────
    // The new animation list is non-empty and DIFFERENT from the normal config.
    if (widget.animation != null &&
        widget.animation!.isNotEmpty &&
        !isNormalConfig) {
      _hoverActive = true;
      _isHoverReversing = false;
      final gen = ++_generation;

      // Pause any normal entry animation in-flight
      for (final c in _normalControllers) {
        if (c.isAnimating) c.stop();
      }

      // Rebuild hover controllers if configuration changed
      if (!_sameAnimations(widget.animation, _hoverAnimationConfig)) {
        _disposeHoverControllers();
        _setupHoverAnimations(widget.animation!);
      }

      _playHoverAnimation(gen);
      return;
    }

    // ── Case 2: Hover EXIT ───────────────────────────────────────────────────
    // We were in hover mode, and the widget animation returned to the normal config (or null).
    if (_hoverActive && isNormalConfig) {
      _hoverActive = false;
      final gen = ++_generation;
      _reverseHoverAnimation(gen);
      return;
    }

    // ── Case 3: Genuine configuration change (not a hover toggle) ─────────────
    _hoverActive = false;
    _isHoverReversing = false;
    _normalAnimationCompleted = false;
    _generation++;
    _disposeHoverControllers();
    _disposeNormalControllers();
    _setupNormalAnimations();

    if (_normalControllers.isNotEmpty) {
      _hasTriggered = true;
      _playNormalAnimation(0, _generation);
    } else {
      _hasTriggered = false;
      _normalAnimationCompleted = true;
    }
  }

  // ---------------------------------------------------------------------------
  // Controller Setup & Teardown
  // ---------------------------------------------------------------------------

  void _setupNormalAnimations() {
    if (widget.animation == null || widget.animation!.isEmpty) {
      _normalAnimationCompleted = true;
      return;
    }

    _normalAnimationCompleted = false;
    _normalAnimationConfig = widget.animation;
    for (final config in widget.animation!) {
      final direction = config.direction?.toLowerCase() ?? 'normal';
      final bool startReversed =
          direction == 'reverse' || direction == 'alternatereverse';

      final controller = AnimationController(
        vsync: this,
        duration:
            getDuration(config.duration, config.durationUnit) ??
            const Duration(milliseconds: 300),
        value: startReversed ? 1.0 : 0.0,
      );

      _normalControllers.add(controller);
      final curve = getCurve(config.curve ?? config.fillMode);
      _normalAnimations.add(CurvedAnimation(parent: controller, curve: curve));
    }
  }

  void _setupHoverAnimations(List<QAnimationWidget> configs) {
    _hoverAnimationConfig = configs;
    for (final config in configs) {
      final direction = config.direction?.toLowerCase() ?? 'normal';
      final bool startReversed =
          direction == 'reverse' || direction == 'alternatereverse';

      final controller = AnimationController(
        vsync: this,
        duration:
            getDuration(config.duration, config.durationUnit) ??
            const Duration(milliseconds: 300),
        value: startReversed ? 1.0 : 0.0,
      );

      _hoverControllers.add(controller);
      final curve = getCurve(config.curve ?? config.fillMode);
      _hoverAnimations.add(CurvedAnimation(parent: controller, curve: curve));
    }
  }

  void _disposeNormalControllers() {
    for (final c in _normalControllers) {
      c.dispose();
    }
    _normalControllers.clear();
    _normalAnimations.clear();
    _normalAnimationConfig = null;
  }

  void _disposeHoverControllers() {
    for (final c in _hoverControllers) {
      c.dispose();
    }
    _hoverControllers.clear();
    _hoverAnimations.clear();
    _hoverAnimationConfig = null;
  }

  // ---------------------------------------------------------------------------
  // Animation Playback
  // ---------------------------------------------------------------------------

  Future<void> _playNormalAnimation(int index, int generation) async {
    if (index >= _normalControllers.length) {
      if (_isLive(generation)) {
        _normalAnimationCompleted = true;
        if (mounted) setState(() {});
      }
      return;
    }
    if (!_isLive(generation) || _hoverActive) return;

    if (mounted) {
      setState(() => _currentIndex = index);
    }

    final controller = _normalControllers[index];
    final config = _normalAnimationConfig![index];
    final delay = getDuration(config.delay, config.delayUnit);

    if (delay != null) {
      await Future.delayed(delay);
    }

    if (!_isLive(generation) || _hoverActive) return;

    final iterationCount = config.iterationCount?.toLowerCase();
    final direction = config.direction?.toLowerCase() ?? 'normal';
    final bool alternate =
        direction == 'alternate' ||
        direction == 'alternatereverse' ||
        (config.isReversed ?? false);
    final bool startReversed =
        direction == 'reverse' || direction == 'alternatereverse';

    if (iterationCount == 'infinite') {
      if (alternate) {
        controller.repeat(reverse: true);
      } else {
        if (startReversed) {
          _runInfiniteReverse(controller, generation);
        } else {
          controller.repeat(reverse: false);
        }
      }
    } else {
      int count = int.tryParse(iterationCount?.trim() ?? '1') ?? 1;
      await _runFiniteRepeat(
        controller,
        generation,
        count,
        startReversed,
        alternate,
        config.fillMode?.toLowerCase(),
      );

      if (_isLive(generation) && !_hoverActive) {
        _playNormalAnimation(index + 1, generation);
      }
    }
  }

  Future<void> _playHoverAnimation(int generation) async {
    if (_hoverControllers.isEmpty || _hoverAnimationConfig == null) return;

    if (mounted) {
      setState(() => _currentIndex = 0);
    }

    for (int i = 0; i < _hoverControllers.length; i++) {
      if (!_isLive(generation) || !_hoverActive) return;

      final controller = _hoverControllers[i];
      final config = _hoverAnimationConfig![i];

      // If controller is already at 0, respect start delay; if resuming mid-reverse, skip delay
      if (controller.value == 0.0) {
        final delay = getDuration(config.delay, config.delayUnit);
        if (delay != null) {
          await Future.delayed(delay);
        }
      }

      if (!_isLive(generation) || !_hoverActive) return;

      if (controller.isAnimating) controller.stop();
      await controller.forward();
    }
  }

  Future<void> _reverseHoverAnimation(int generation) async {
    _isHoverReversing = true;
    if (mounted) setState(() {});

    for (final controller in _hoverControllers.reversed) {
      if (!_isLive(generation) || _hoverActive) return;
      if (controller.isAnimating) controller.stop();
      await controller.animateTo(0.0);
    }

    if (!_isLive(generation) || _hoverActive) return;

    _isHoverReversing = false;
    _normalAnimationCompleted = true;
    for (final c in _normalControllers) {
      c.value = 1.0;
    }

    if (mounted) {
      setState(() {
        _currentIndex = math.max(0, _normalControllers.length - 1);
      });
    }
  }

  void _runInfiniteReverse(
    AnimationController controller,
    int generation,
  ) async {
    while (_isLive(generation)) {
      await controller.reverse(from: 1.0);
    }
  }

  Future<void> _runFiniteRepeat(
    AnimationController controller,
    int generation,
    int count,
    bool startReversed,
    bool alternate,
    String? fillMode,
  ) async {
    for (int i = 0; i < count; i++) {
      if (!_isLive(generation)) return;
      if (startReversed) {
        await controller.reverse(from: 1.0);
        if (alternate) {
          if (!_isLive(generation)) return;
          await controller.forward(from: 0.0);
        }
      } else {
        await controller.forward(from: 0.0);
        if (alternate) {
          if (!_isLive(generation)) return;
          await controller.reverse(from: 1.0);
        }
      }
    }

    if (!_isLive(generation)) return;
    if (fillMode == 'none' || fillMode == 'backwards') {
      controller.value = startReversed ? 1.0 : 0.0;
    }
  }

  static bool _sameAnimations(
    List<QAnimationWidget>? a,
    List<QAnimationWidget>? b,
  ) {
    if (identical(a, b)) return true;
    if (a == null || b == null) return a == null && b == null;
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  void dispose() {
    _generation++;
    _disposeNormalControllers();
    _disposeHoverControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isHoveringOrReversing =
        _hoverActive || (_isHoverReversing && _hoverControllers.isNotEmpty);

    // When normal animation has completed and not hovering, render child directly in rest position
    if (_normalAnimationCompleted && !isHoveringOrReversing) {
      return widget.child;
    }

    final configs = isHoveringOrReversing
        ? _hoverAnimationConfig
        : _normalAnimationConfig;
    final animations = isHoveringOrReversing
        ? _hoverAnimations
        : _normalAnimations;

    if (configs == null || configs.isEmpty || animations.isEmpty) {
      return widget.child;
    }

    int activeIndex = _currentIndex;
    if (activeIndex >= configs.length) {
      activeIndex = configs.length - 1;
    }
    if (activeIndex < 0 || activeIndex >= animations.length) {
      activeIndex = 0;
    }

    final config = configs[activeIndex];
    final animation = animations[activeIndex];
    final type = config.animationType?.toLowerCase() ?? 'none';

    if (type == 'none') {
      return _wrapVisibility(widget.child, isHoveringOrReversing);
    }

    final animatedChild = AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final t = animation.value;
        final v = _keyframeMap(config, t);
        final safeChild = child!;

        switch (type) {
          case 'zoom':
          case 'scale':
            return Transform.scale(scale: v / 100.0, child: safeChild);

          case 'fade':
            return Opacity(
              opacity: (v / 100.0).clamp(0.0, 1.0),
              child: safeChild,
            );

          case 'slideleftright':
          case 'slideinleft':
          case 'slideinright':
          case 'slideoutleft':
          case 'slideoutright':
            // Only entry/exit animations apply involuntary opacity fade, not hover effects
            final isIn = !isHoveringOrReversing && type.startsWith('slidein');
            final isOut = !isHoveringOrReversing && type.startsWith('slideout');
            final transform = Transform.translate(
              offset: Offset(v, 0),
              child: safeChild,
            );
            if (isIn) {
              return Opacity(
                opacity: _opacityFromInOut(config, t, isIn: true),
                child: transform,
              );
            }
            if (isOut) {
              return Opacity(
                opacity: _opacityFromInOut(config, t, isIn: false),
                child: transform,
              );
            }
            return transform;

          case 'slideupdown':
          case 'slideintop':
          case 'slideinbottom':
          case 'slideouttop':
          case 'slideoutbottom':
            // Only entry/exit animations apply involuntary opacity fade, not hover effects
            final isIn = !isHoveringOrReversing && type.startsWith('slidein');
            final isOut = !isHoveringOrReversing && type.startsWith('slideout');
            final transform = Transform.translate(
              offset: Offset(0, v),
              child: safeChild,
            );
            if (isIn) {
              return Opacity(
                opacity: _opacityFromInOut(config, t, isIn: true),
                child: transform,
              );
            }
            if (isOut) {
              return Opacity(
                opacity: _opacityFromInOut(config, t, isIn: false),
                child: transform,
              );
            }
            return transform;

          case 'blur':
            return ImageFiltered(
              imageFilter: ImageFilter.blur(
                sigmaX: v.clamp(0.0, 80.0),
                sigmaY: v.clamp(0.0, 80.0),
              ),
              child: safeChild,
            );

          case 'rotate':
            return Transform.rotate(
              angle: v * (math.pi / 180.0),
              child: safeChild,
            );

          case 'shake':
            final left = double.tryParse(config.minValue ?? '0') ?? 0.0;
            final right = double.tryParse(config.maxValue ?? '0') ?? 0.0;
            final seg = (t * 10).floor();
            final isEven = seg.isEven;
            final amp = (math.sin(t * math.pi)).abs();
            final x = (isEven ? left : right) * amp;
            return Transform.translate(offset: Offset(x, 0), child: safeChild);

          case 'flip':
          case 'flipright':
          case 'flipleft':
            return Transform(
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateY(v * (math.pi / 180.0)),
              alignment: Alignment.center,
              child: safeChild,
            );

          case 'fliptop':
          case 'flipbottom':
            return Transform(
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateX(v * (math.pi / 180.0)),
              alignment: Alignment.center,
              child: safeChild,
            );

          case 'saturate':
            return ColorFiltered(
              colorFilter: ColorFilter.matrix(
                _saturationMatrix((v / 100.0).clamp(0.0, 5.0)),
              ),
              child: safeChild,
            );

          default:
            return safeChild;
        }
      },
      child: widget.child,
    );

    return _wrapVisibility(animatedChild, isHoveringOrReversing);
  }

  Widget _wrapVisibility(Widget child, bool isHoveringOrReversing) {
    if (isHoveringOrReversing ||
        _normalControllers.isEmpty ||
        _normalAnimationCompleted) {
      return child;
    }

    return VisibilityDetector(
      key: widget.key ?? ValueKey(this),
      onVisibilityChanged: (info) {
        if (!_hasTriggered && info.visibleFraction > 0.0) {
          _hasTriggered = true;
          _playNormalAnimation(0, _generation);
        }
      },
      child: child,
    );
  }

  double _keyframeMap(QAnimationWidget config, double t) {
    final minValue = double.tryParse(config.minValue ?? '0') ?? 0.0;
    final maxValue = double.tryParse(config.maxValue ?? '0') ?? 0.0;
    final midValueStr = config.midValue;

    if (midValueStr != null) {
      final midValue = double.tryParse(midValueStr) ?? 0.0;
      if (t <= 0.5) {
        final tt = (t / 0.5).clamp(0.0, 1.0);
        return minValue + (midValue - minValue) * tt;
      } else {
        final tt = ((t - 0.5) / 0.5).clamp(0.0, 1.0);
        return midValue + (maxValue - midValue) * tt;
      }
    }
    return minValue + (maxValue - minValue) * t;
  }

  double _opacityFromInOut(
    QAnimationWidget config,
    double t, {
    required bool isIn,
  }) {
    if (config.midValue != null) {
      if (t <= 0.5) {
        final tt = (t / 0.5).clamp(0.0, 1.0);
        return isIn ? (0.0 + (0.5 - 0.0) * tt) : (1.0 + (0.5 - 1.0) * tt);
      } else {
        final tt = ((t - 0.5) / 0.5).clamp(0.0, 1.0);
        return isIn ? (0.5 + (1.0 - 0.5) * tt) : (0.5 + (0.0 - 0.5) * tt);
      }
    }
    return isIn ? t : (1.0 - t);
  }

  List<double> _saturationMatrix(double value) {
    final v = value;
    final r = 0.213 * (1 - v);
    final g = 0.715 * (1 - v);
    final b = 0.072 * (1 - v);
    return [
      r + v,
      g,
      b,
      0,
      0,
      r,
      g + v,
      b,
      0,
      0,
      r,
      g,
      b + v,
      0,
      0,
      0,
      0,
      0,
      1,
      0,
    ];
  }
}
