// lib/src/models/chart_animation.dart
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

/// Animation configuration for charts.
///
/// This class controls how charts animate when they first appear
/// and during interactions.
@immutable
class ChartAnimationConfig {
  /// Duration of the animation in milliseconds
  final int duration;

  /// Animation curve that defines the animation's timing
  final Curve curve;

  /// Whether to enable animations
  final bool enabled;

  /// Delay before starting animation in milliseconds
  final int delay;

  /// Whether to stagger animations for multiple elements
  final bool stagger;

  const ChartAnimationConfig({
    this.duration = 1000,
    this.curve = Curves.easeInOut,
    this.enabled = true,
    this.delay = 0,
    this.stagger = false,
  });

  /// Creates a [ChartAnimationConfig] from a JSON map.
  ///
  /// Example JSON:
  /// ```json
  /// {
  ///   "duration": 1000,
  ///   "curve": "easeInOut",
  ///   "enabled": true,
  ///   "delay": 100,
  ///   "stagger": false
  /// }
  /// ```
  factory ChartAnimationConfig.fromJson(Map<String, dynamic> json) {
    return ChartAnimationConfig(
      duration: json['duration'] as int? ?? 1000,
      curve: _parseCurve(json['curve'] as String?),
      enabled: json['enabled'] as bool? ?? true,
      delay: json['delay'] as int? ?? 0,
      stagger: json['stagger'] as bool? ?? false,
    );
  }

  /// Parses a curve string into a Flutter Curve object.
  static Curve _parseCurve(String? curveString) {
    switch (curveString?.toLowerCase()) {
      case 'easein':
        return Curves.easeIn;
      case 'easeout':
        return Curves.easeOut;
      case 'easeinout':
        return Curves.easeInOut;
      case 'linear':
        return Curves.linear;
      case 'bouncein':
        return Curves.bounceIn;
      case 'bounceout':
        return Curves.bounceOut;
      case 'bounceinout':
        return Curves.bounceInOut;
      case 'elasticin':
        return Curves.elasticIn;
      case 'elasticout':
        return Curves.elasticOut;
      case 'elasticinout':
        return Curves.elasticInOut;
      case 'fastouttwoein':
        return Curves.fastOutSlowIn;
      case 'decelerate':
        return Curves.decelerate;
      case 'ease':
        return Curves.ease;
      case 'easeoutback':
        return Curves.easeOutBack;
      case 'easeoutcirc':
        return Curves.easeOutCirc;
      case 'easeoutcubic':
        return Curves.easeOutCubic;
      case 'easeoutexpo':
        return Curves.easeOutExpo;
      case 'easeoutquad':
        return Curves.easeOutQuad;
      case 'easeoutquart':
        return Curves.easeOutQuart;
      case 'easeoutquint':
        return Curves.easeOutQuint;
      case 'easeoutsine':
        return Curves.easeOutSine;
      default:
        return Curves.easeInOut;
    }
  }

  /// Converts this animation config to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'duration': duration,
      'curve': _curveToString(curve),
      'enabled': enabled,
      'delay': delay,
      'stagger': stagger,
    };
  }

  /// Converts a Flutter Curve object to a string representation.
  static String _curveToString(Curve curve) {
    if (curve == Curves.easeIn) return 'easeIn';
    if (curve == Curves.easeOut) return 'easeOut';
    if (curve == Curves.easeInOut) return 'easeInOut';
    if (curve == Curves.linear) return 'linear';
    if (curve == Curves.bounceIn) return 'bounceIn';
    if (curve == Curves.bounceOut) return 'bounceOut';
    if (curve == Curves.bounceInOut) return 'bounceInOut';
    if (curve == Curves.elasticIn) return 'elasticIn';
    if (curve == Curves.elasticOut) return 'elasticOut';
    if (curve == Curves.elasticInOut) return 'elasticInOut';
    if (curve == Curves.fastOutSlowIn) return 'fastOutSlowIn';
    if (curve == Curves.decelerate) return 'decelerate';
    if (curve == Curves.ease) return 'ease';
    if (curve == Curves.easeOutBack) return 'easeOutBack';
    if (curve == Curves.easeOutCirc) return 'easeOutCirc';
    if (curve == Curves.easeOutCubic) return 'easeOutCubic';
    if (curve == Curves.easeOutExpo) return 'easeOutExpo';
    if (curve == Curves.easeOutQuad) return 'easeOutQuad';
    if (curve == Curves.easeOutQuart) return 'easeOutQuart';
    if (curve == Curves.easeOutQuint) return 'easeOutQuint';
    if (curve == Curves.easeOutSine) return 'easeOutSine';
    return 'easeInOut';
  }

  /// Default animation configuration.
  ///
  /// Duration: 1000ms, Curve: easeInOut, Enabled: true
  factory ChartAnimationConfig.defaultConfig() {
    return const ChartAnimationConfig();
  }

  /// No animation configuration.
  ///
  /// Disables all animations by setting enabled to false and duration to 0.
  factory ChartAnimationConfig.none() {
    return const ChartAnimationConfig(
      enabled: false,
      duration: 0,
    );
  }

  /// Fast animation configuration.
  ///
  /// Duration: 500ms, Curve: easeOut
  factory ChartAnimationConfig.fast() {
    return const ChartAnimationConfig(
      duration: 500,
      curve: Curves.easeOut,
    );
  }

  /// Slow animation configuration.
  ///
  /// Duration: 2000ms, Curve: easeInOut
  factory ChartAnimationConfig.slow() {
    return const ChartAnimationConfig(
      duration: 2000,
      curve: Curves.easeInOut,
    );
  }

  /// Bouncy animation configuration.
  ///
  /// Duration: 1200ms, Curve: bounceOut
  factory ChartAnimationConfig.bouncy() {
    return const ChartAnimationConfig(
      duration: 1200,
      curve: Curves.bounceOut,
    );
  }

  /// Elastic animation configuration.
  ///
  /// Duration: 1500ms, Curve: elasticOut
  factory ChartAnimationConfig.elastic() {
    return const ChartAnimationConfig(
      duration: 1500,
      curve: Curves.elasticOut,
    );
  }

  /// Smooth animation configuration.
  ///
  /// Duration: 800ms, Curve: fastOutSlowIn
  factory ChartAnimationConfig.smooth() {
    return const ChartAnimationConfig(
      duration: 800,
      curve: Curves.fastOutSlowIn,
    );
  }

  /// Staggered animation configuration.
  ///
  /// Duration: 1000ms, Curve: easeInOut, Stagger: true
  factory ChartAnimationConfig.staggered() {
    return const ChartAnimationConfig(
      duration: 1000,
      curve: Curves.easeInOut,
      stagger: true,
    );
  }

  /// Creates a copy of this animation config with updated values.
  ChartAnimationConfig copyWith({
    int? duration,
    Curve? curve,
    bool? enabled,
    int? delay,
    bool? stagger,
  }) {
    return ChartAnimationConfig(
      duration: duration ?? this.duration,
      curve: curve ?? this.curve,
      enabled: enabled ?? this.enabled,
      delay: delay ?? this.delay,
      stagger: stagger ?? this.stagger,
    );
  }

  /// Returns the effective duration considering if animations are enabled.
  int get effectiveDuration => enabled ? duration : 0;

  /// Returns the effective curve considering if animations are enabled.
  Curve get effectiveCurve => enabled ? curve : Curves.linear;

  /// Returns true if this animation should be instant (no animation).
  bool get isInstant => !enabled || duration == 0;

  /// Returns true if this animation has a delay.
  bool get hasDelay => delay > 0;

  /// Returns the total animation time including delay.
  int get totalDuration => duration + delay;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is ChartAnimationConfig &&
              runtimeType == other.runtimeType &&
              duration == other.duration &&
              curve == other.curve &&
              enabled == other.enabled &&
              delay == other.delay &&
              stagger == other.stagger;

  @override
  int get hashCode =>
      duration.hashCode ^
      curve.hashCode ^
      enabled.hashCode ^
      delay.hashCode ^
      stagger.hashCode;

  @override
  String toString() {
    return 'ChartAnimationConfig('
        'duration: $duration, '
        'curve: $curve, '
        'enabled: $enabled, '
        'delay: $delay, '
        'stagger: $stagger'
        ')';
  }
}

/// Predefined animation configurations for common use cases.
class AnimationPresets {
  AnimationPresets._();

  /// Quick entrance animation
  static const ChartAnimationConfig quick = ChartAnimationConfig(
    duration: 300,
    curve: Curves.easeOut,
  );

  /// Standard entrance animation
  static const ChartAnimationConfig standard = ChartAnimationConfig(
    duration: 1000,
    curve: Curves.easeInOut,
  );

  /// Dramatic entrance animation
  static const ChartAnimationConfig dramatic = ChartAnimationConfig(
    duration: 1800,
    curve: Curves.bounceOut,
  );

  /// Subtle entrance animation
  static const ChartAnimationConfig subtle = ChartAnimationConfig(
    duration: 600,
    curve: Curves.ease,
  );

  /// Playful entrance animation
  static const ChartAnimationConfig playful = ChartAnimationConfig(
    duration: 1200,
    curve: Curves.elasticOut,
  );

  /// Professional entrance animation
  static const ChartAnimationConfig professional = ChartAnimationConfig(
    duration: 800,
    curve: Curves.fastOutSlowIn,
  );

  /// All available presets
  static const Map<String, ChartAnimationConfig> all = {
    'quick': quick,
    'standard': standard,
    'dramatic': dramatic,
    'subtle': subtle,
    'playful': playful,
    'professional': professional,
  };

  /// Get a preset by name, returns standard if not found
  static ChartAnimationConfig getByName(String name) {
    return all[name.toLowerCase()] ?? standard;
  }
}
