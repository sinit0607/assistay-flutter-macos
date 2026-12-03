import 'package:flutter/material.dart';

class AnimationUtils {
  static Animation<double> createCurvedAnimation(
    AnimationController controller,
    Curve curve,
  ) {
    return CurvedAnimation(
      parent: controller,
      curve: curve,
    );
  }

  static double interpolate(double start, double end, double progress) {
    return start + (end - start) * progress;
  }
}