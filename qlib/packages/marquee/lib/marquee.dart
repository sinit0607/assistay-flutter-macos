library marquee;

import 'dart:async';

import 'package:fading_edge_scrollview/fading_edge_scrollview.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

/// Controller interface representing an active Marquee.
abstract class MarqueeController {
  void play();
  void pause();
  void restart();
  void stop();
  void setVelocity(double velocity);
  bool get isScrolling;
  bool get isPaused;
  double get velocity;
}

/// Default implementation of [MarqueeController].
class MarqueeControllerImpl implements MarqueeController {
  _MarqueeState? _state;

  void attach(_MarqueeState state) {
    _state = state;
  }

  void detach(_MarqueeState state) {
    if (_state == state) {
      _state = null;
    }
  }

  @override
  void play() => _state?.play();

  @override
  void pause() => _state?.pause();

  @override
  void restart() => _state?.restart();

  @override
  void stop() => _state?.stop();

  @override
  void setVelocity(double velocity) => _state?.setVelocity(velocity);

  @override
  bool get isScrolling => _state?.isScrolling ?? false;

  @override
  bool get isPaused => _state?.isPaused ?? false;

  @override
  double get velocity => _state?.velocity ?? 50.0;
}

/// A curve that represents the integral of another curve.
class _IntegralCurve extends Curve {
  /// Delta for integrating.
  static double delta = 0.01;

  _IntegralCurve._(this.original, this.integral, this._values);

  /// The original curve that was integrated.
  final Curve original;

  /// The integral value.
  final double integral;

  /// Cached cumulative values of the integral.
  final Map<double, double> _values;

  /// The constructor that takes the [original] curve.
  factory _IntegralCurve(Curve original) {
    double integral = 0.0;
    final values = Map<double, double>();

    for (double t = 0.0; t <= 1.0; t += delta) {
      integral += original.transform(t) * delta;
      values[t] = integral;
    }
    values[1.0] = integral;

    // Normalize.
    for (final double t in values.keys) values[t] = values[t]! / integral;

    return _IntegralCurve._(original, integral, values);
  }

  /// Transforms a value to the normalized integrated value of the [original]
  /// curve.
  double transform(double t) {
    if (t < 0) return 0.0;
    for (final key in _values.keys) if (key > t) return _values[key]!;
    return 1.0;
  }
}

/// A widget that repeats text/children and automatically scrolls it infinitely.
class Marquee extends StatefulWidget {
  Marquee({
    super.key,
    this.controller,
    required this.children,
    this.textDirection = TextDirection.ltr,
    this.scrollAxis = Axis.horizontal,
    this.direction = "rtl",
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.blankSpace = 0.0,
    this.velocity = 50.0,
    this.autoScrollDuration,
    this.pauseOnHover = false,
    this.startAfter = Duration.zero,
    this.pauseAfterRound = Duration.zero,
    this.showFadingOnlyWhenScrolling = true,
    this.fadingEdgeStartFraction = 0.0,
    this.fadingEdgeEndFraction = 0.0,
    this.numberOfRounds,
    this.startPadding = 0.0,
    this.accelerationDuration = Duration.zero,
    Curve accelerationCurve = Curves.decelerate,
    this.decelerationDuration = Duration.zero,
    Curve decelerationCurve = Curves.decelerate,
    this.onDone,
  })  : assert(!blankSpace.isNaN),
        assert(blankSpace >= 0, "The blankSpace needs to be positive or zero."),
        assert(blankSpace.isFinite),
        assert(!velocity.isNaN),
        assert(velocity != 0.0, "The velocity cannot be zero."),
        assert(velocity.isFinite),
        assert(
        pauseAfterRound >= Duration.zero,
        "The pauseAfterRound cannot be negative as time travel isn't "
            "invented yet.",
        ),
        assert(
        fadingEdgeStartFraction >= 0 && fadingEdgeStartFraction <= 1,
        "The fadingEdgeGradientFractionOnStart value should be between 0 and "
            "1, inclusive",
        ),
        assert(
        fadingEdgeEndFraction >= 0 && fadingEdgeEndFraction <= 1,
        "The fadingEdgeGradientFractionOnEnd value should be between 0 and "
            "1, inclusive",
        ),
        assert(numberOfRounds == null || numberOfRounds > 0),
        assert(
        accelerationDuration >= Duration.zero,
        "The accelerationDuration cannot be negative as time travel isn't "
            "invented yet.",
        ),
        assert(
        decelerationDuration >= Duration.zero,
        "The decelerationDuration must be positive or zero as time travel "
            "isn't invented yet.",
        ),
        this.accelerationCurve = _IntegralCurve(accelerationCurve),
        this.decelerationCurve = _IntegralCurve(decelerationCurve);

  /// Optional controller to programmatically play, pause, restart, and set velocity.
  final MarqueeController? controller;

  /// The children to be displayed.
  final List<Widget> children;

  /// The text direction of the children.
  final TextDirection textDirection;

  /// The axis along which the marquee scrolls.
  final Axis scrollAxis;

  /// The scroll direction: 'rtl', 'ltr', 'btt', 'ttb', etc.
  final String direction;

  /// The cross-axis alignment of children.
  final CrossAxisAlignment crossAxisAlignment;

  /// Blank space between repeating copies of the children.
  final double blankSpace;

  /// Velocity in pixels per second.
  final double velocity;

  /// Optional authored duration for one full loop cycle (Auto Scroll Speed in CMS).
  final Duration? autoScrollDuration;

  /// Whether to pause marquee when mouse hovers over it.
  final bool pauseOnHover;

  /// Delay before initial scrolling starts.
  final Duration startAfter;

  /// Duration to pause after each round.
  final Duration pauseAfterRound;

  /// Maximum number of rounds before stopping.
  final int? numberOfRounds;

  /// Whether fading edge is only displayed when actively scrolling.
  final bool showFadingOnlyWhenScrolling;

  /// Fraction of fading on the start edge.
  final double fadingEdgeStartFraction;

  /// Fraction of fading on the end edge.
  final double fadingEdgeEndFraction;

  /// Starting offset padding.
  final double startPadding;

  /// Acceleration duration.
  final Duration accelerationDuration;

  /// Acceleration curve.
  final _IntegralCurve accelerationCurve;

  /// Deceleration duration.
  final Duration decelerationDuration;

  /// Deceleration curve.
  final _IntegralCurve decelerationCurve;

  /// Callback when all rounds complete.
  final VoidCallback? onDone;

  @override
  _MarqueeState createState() => _MarqueeState();
}

class _MarqueeState extends State<Marquee> with SingleTickerProviderStateMixin {
  final ScrollController _controller = ScrollController();
  final GlobalKey _contentKey = GlobalKey();

  double _startPosition = 0.0;
  double _accelerationTarget = 0.0;
  double _linearTarget = 0.0;
  double _decelerationTarget = 0.0;

  Duration _totalDuration = Duration.zero;
  Duration get _accelerationDuration => widget.accelerationDuration;
  Duration? _linearDuration;
  Duration get _decelerationDuration => widget.decelerationDuration;

  bool _running = false;
  bool _isOnPause = false;
  bool _isPaused = false;
  bool _isResuming = false;
  double? _customVelocity;
  double? _effectiveVelocity;
  double? _lastMeasuredSize;
  double? _lastVelocity;

  int _scrollGeneration = 0;

  double get velocity => _customVelocity ?? _effectiveVelocity ?? widget.velocity;
  bool get isScrolling => _running && !_isPaused && !_isOnPause;
  bool get isPaused => _isPaused;

  int _roundCounter = 0;
  bool get isDone => widget.numberOfRounds == null
      ? false
      : widget.numberOfRounds == _roundCounter;
  bool get showFading =>
      !widget.showFadingOnlyWhenScrolling ? true : !_isOnPause;

  @override
  void initState() {
    super.initState();
    if (widget.controller is MarqueeControllerImpl) {
      (widget.controller as MarqueeControllerImpl).attach(this);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      _measureAndInitialize();
      if (!_running && !_isPaused) {
        if (_controller.hasClients) {
          try {
            _controller.jumpTo(_startPosition);
          } catch (_) {}
          if (widget.startAfter > Duration.zero) {
            await Future<void>.delayed(widget.startAfter);
          }
          if (mounted && !_isPaused) {
            _startLoop();
          }
        }
      }
    });
  }

  void _measureAndInitialize() {
    final context = _contentKey.currentContext;
    if (context == null) return;

    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;

    final size = widget.scrollAxis == Axis.horizontal
        ? box.size.width
        : box.size.height;

    if (size == _lastMeasuredSize && _lastVelocity == velocity) return;
    _lastMeasuredSize = size;
    _lastVelocity = velocity;
    _initialize(size);
  }

  void _startLoop() {
    final int generation = ++_scrollGeneration;
    _running = true;
    _isPaused = false;
    _runScrollLoop(generation);
  }

  Future<void> _runScrollLoop(int generation) async {
    // Yield to event loop to allow any cancelled animation from a previous generation to settle
    await Future<void>.delayed(Duration.zero);
    if (!mounted || generation != _scrollGeneration || !_running || _isPaused) {
      return;
    }

    while (mounted && generation == _scrollGeneration && _running && !_isPaused && !isDone) {
      if (!_controller.hasClients) {
        await Future<void>.delayed(const Duration(milliseconds: 50));
        continue;
      }

      final bool roundCompleted = await _makeRoundTrip(generation);
      if (!roundCompleted || generation != _scrollGeneration) {
        break;
      }

      if (isDone) {
        if (widget.onDone != null) {
          widget.onDone!();
        }
        break;
      }

      // Yield between rounds to prevent UI thread starvation on Web and desktop
      await Future<void>.delayed(Duration.zero);
    }
  }

  @override
  void didUpdateWidget(Widget oldWidget) {
    super.didUpdateWidget(oldWidget as Marquee);
    final old = oldWidget;
    if (old.controller != widget.controller) {
      if (old.controller is MarqueeControllerImpl) {
        (old.controller as MarqueeControllerImpl).detach(this);
      }
      if (widget.controller is MarqueeControllerImpl) {
        (widget.controller as MarqueeControllerImpl).attach(this);
      }
    }
    if (old.velocity != widget.velocity && _customVelocity == null) {
      _measureAndInitialize();
    }
  }

  @override
  void dispose() {
    _scrollGeneration++;
    _running = false;
    _isPaused = true;
    if (widget.controller is MarqueeControllerImpl) {
      (widget.controller as MarqueeControllerImpl).detach(this);
    }
    _controller.dispose();
    super.dispose();
  }

  void play() {
    if (_running && !_isPaused) return;
    _isPaused = false;
    _running = true;
    _isResuming = true;
    _startLoop();
  }

  void pause() {
    if (!_running || _isPaused) return;
    _scrollGeneration++;
    _isPaused = true;
    _running = false;
    if (_controller.hasClients) {
      try {
        _controller.jumpTo(_controller.offset);
      } catch (_) {}
    }
  }

  void restart() {
    _scrollGeneration++;
    _roundCounter = 0;
    _isPaused = false;
    _isResuming = false;
    _running = true;
    if (_controller.hasClients) {
      try {
        _controller.jumpTo(_startPosition);
      } catch (_) {}
    }
    _startLoop();
  }

  void stop() {
    _scrollGeneration++;
    _isPaused = true;
    _running = false;
    _isResuming = false;
    if (_controller.hasClients) {
      try {
        _controller.jumpTo(_startPosition);
      } catch (_) {}
    }
  }

  void setVelocity(double v) {
    if (v == 0) {
      pause();
      return;
    }
    _customVelocity = v;
    _measureAndInitialize();
    if (_running && !_isPaused) {
      if (_controller.hasClients) {
        try {
          _controller.jumpTo(_controller.offset);
        } catch (_) {}
      }
      _isResuming = true;
      _startLoop();
    }
  }

  void _initialize(double contentSize) {
    final totalLength = contentSize + widget.blankSpace;
    _lastMeasuredSize = contentSize;

    final dir = widget.direction.toLowerCase();
    final isReverse = dir == "ltr" ||
        dir == "lefttoright" ||
        dir == "left_to_right" ||
        dir == "ttb" ||
        dir == "toptobottom" ||
        dir == "top_to_bottom" ||
        widget.velocity < 0;

    double currentVelocity;
    if (_customVelocity != null) {
      currentVelocity = isReverse ? -_customVelocity!.abs() : _customVelocity!;
    } else if (widget.autoScrollDuration != null && widget.autoScrollDuration! > Duration.zero) {
      final seconds = widget.autoScrollDuration!.inMilliseconds / 1000.0;
      final speed = seconds > 0 ? (totalLength / seconds) : 50.0;
      currentVelocity = isReverse ? -speed : speed;
    } else if (widget.velocity != 0) {
      currentVelocity = isReverse ? -widget.velocity.abs() : widget.velocity.abs();
    } else {
      currentVelocity = isReverse ? -50.0 : 50.0;
    }

    _effectiveVelocity = currentVelocity;
    _lastVelocity = currentVelocity;
    final accelerationLength = widget.accelerationCurve.integral *
        currentVelocity *
        _accelerationDuration.inMilliseconds /
        1000.0;
    final decelerationLength = widget.decelerationCurve.integral *
        currentVelocity *
        _decelerationDuration.inMilliseconds /
        1000.0;
    final linearLength =
        (totalLength - accelerationLength.abs() - decelerationLength.abs()) *
            (currentVelocity > 0 ? 1 : -1);

    _startPosition = 2 * totalLength - widget.startPadding;
    _accelerationTarget = _startPosition + accelerationLength;
    _linearTarget = _accelerationTarget + linearLength;
    _decelerationTarget = _linearTarget + decelerationLength;

    _totalDuration = _accelerationDuration +
        _decelerationDuration +
        Duration(milliseconds: (linearLength.abs() / currentVelocity.abs() * 1000).toInt());
    _linearDuration =
        _totalDuration - _accelerationDuration - _decelerationDuration;
  }

  Future<bool> _makeRoundTrip(int generation) async {
    if (!_controller.hasClients || !_running || _isPaused || generation != _scrollGeneration) {
      return false;
    }

    if (!_isResuming) {
      try {
        _controller.jumpTo(_startPosition);
      } catch (_) {}
    }
    _isResuming = false;

    if (!_running || _isPaused || generation != _scrollGeneration) return false;

    if (_accelerationDuration > Duration.zero &&
        ((_effectiveVelocity ?? 50.0) > 0
            ? _controller.offset < _accelerationTarget
            : _controller.offset > _accelerationTarget)) {
      final ok = await _accelerate(generation);
      if (!ok || !_running || _isPaused || generation != _scrollGeneration) return false;
    }

    final okLinear = await _moveLinearly(generation);
    if (!okLinear || !_running || _isPaused || generation != _scrollGeneration) return false;

    if (_decelerationDuration > Duration.zero) {
      final okDecel = await _decelerate(generation);
      if (!okDecel || !_running || _isPaused || generation != _scrollGeneration) return false;
    }

    _roundCounter++;

    if (!_running || _isPaused || !mounted || generation != _scrollGeneration) return false;

    if (widget.pauseAfterRound > Duration.zero) {
      if (mounted) {
        setState(() => _isOnPause = true);
      }

      await Future.delayed(widget.pauseAfterRound);

      if (!mounted || isDone || !_running || _isPaused || generation != _scrollGeneration) {
        return false;
      }
      if (mounted) {
        setState(() => _isOnPause = false);
      }
    }

    return true;
  }

  Future<bool> _accelerate(int generation) async {
    return await _animateTo(
      _accelerationTarget,
      _accelerationDuration,
      widget.accelerationCurve,
      generation,
    );
  }

  Future<bool> _moveLinearly(int generation) async {
    if (!_controller.hasClients || generation != _scrollGeneration) return false;
    final currentOffset = _controller.offset;
    final target = _linearTarget;
    final currentVelocity = velocity != 0 ? velocity : 50.0;
    final remainingDistance = (target - currentOffset) * (currentVelocity > 0 ? 1 : -1);

    if (remainingDistance > 0) {
      final remainingMs = (remainingDistance / currentVelocity.abs() * 1000).toInt();
      final duration = Duration(milliseconds: remainingMs.clamp(1, 10000000));
      return await _animateTo(target, duration, Curves.linear, generation);
    } else {
      // Offset already reached or passed target for this round
      return generation == _scrollGeneration && _running && !_isPaused;
    }
  }

  Future<bool> _decelerate(int generation) async {
    return await _animateTo(
      _decelerationTarget,
      _decelerationDuration,
      widget.decelerationCurve.flipped,
      generation,
    );
  }

  Future<bool> _animateTo(
    double? target,
    Duration? duration,
    Curve curve,
    int generation,
  ) async {
    if (!_controller.hasClients || !_running || _isPaused || generation != _scrollGeneration) {
      return false;
    }
    if (target == null) return false;

    if (duration != null && duration > Duration.zero) {
      try {
        await _controller.animateTo(target, duration: duration, curve: curve);
        return generation == _scrollGeneration && _running && !_isPaused;
      } catch (_) {
        return false;
      }
    } else {
      try {
        _controller.jumpTo(target);
      } catch (_) {}
      return generation == _scrollGeneration && _running && !_isPaused;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_running && !_isPaused) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _measureAndInitialize();
      });
    }
    bool isHorizontal = widget.scrollAxis == Axis.horizontal;

    Alignment? alignment;
    switch (widget.crossAxisAlignment) {
      case CrossAxisAlignment.start:
        alignment = isHorizontal ? Alignment.topCenter : Alignment.centerLeft;
        break;
      case CrossAxisAlignment.end:
        alignment = isHorizontal ? Alignment.bottomCenter : Alignment.centerRight;
        break;
      case CrossAxisAlignment.center:
        alignment = Alignment.center;
        break;
      case CrossAxisAlignment.stretch:
      case CrossAxisAlignment.baseline:
        alignment = null;
        break;
    }

    Widget marquee = ListView.builder(
      controller: _controller,
      scrollDirection: widget.scrollAxis,
      reverse: widget.textDirection == TextDirection.rtl,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (_, i) {
        final List<Widget> separatedChildren = [];
        for (int idx = 0; idx < widget.children.length; idx++) {
          separatedChildren.add(widget.children[idx]);
          if (idx < widget.children.length - 1 && widget.blankSpace > 0) {
            separatedChildren.add(
              isHorizontal
                  ? SizedBox(width: widget.blankSpace)
                  : SizedBox(height: widget.blankSpace),
            );
          }
        }

        final content = i.isEven
            ? Container(
          key: i == 0 ? _contentKey : null,
          child: isHorizontal
              ? Row(
            mainAxisSize: MainAxisSize.min,
            textDirection: widget.textDirection,
            crossAxisAlignment: widget.crossAxisAlignment,
            children: separatedChildren,
          )
              : Column(
              mainAxisSize: MainAxisSize.min,
              textDirection: widget.textDirection,
              crossAxisAlignment: widget.crossAxisAlignment,
              children: separatedChildren),
        )
            : _buildBlankSpace();
        return alignment == null
            ? content
            : Align(alignment: alignment, child: content);
      },
    );

    Widget result = kIsWeb ? marquee : _wrapWithFadingEdgeScrollView(marquee);
    if (widget.pauseOnHover) {
      result = MouseRegion(
        onEnter: (_) => pause(),
        onExit: (_) => play(),
        child: result,
      );
    }
    return result;
  }

  Widget _buildBlankSpace() {
    return SizedBox(
      width: widget.scrollAxis == Axis.horizontal ? widget.blankSpace : null,
      height: widget.scrollAxis == Axis.vertical ? widget.blankSpace : null,
    );
  }

  Widget _wrapWithFadingEdgeScrollView(Widget child) {
    return FadingEdgeScrollView.fromScrollView(
      gradientFractionOnStart:
      !showFading ? 0.0 : widget.fadingEdgeStartFraction,
      gradientFractionOnEnd: !showFading ? 0.0 : widget.fadingEdgeEndFraction,
      child: child as ScrollView,
    );
  }
}

