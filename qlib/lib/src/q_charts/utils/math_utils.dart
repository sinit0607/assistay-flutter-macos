import 'dart:math' as math;
import 'package:flutter/material.dart';

class MathUtils {
   final String description;

  MathUtils({this.description = 'Math utilities'});
  static double normalize(double value, double min, double max) {
    if (max == min) return 0.5;
    return (value - min) / (max - min);
  }

  static double lerp(double a, double b, double t) {
    return a + (b - a) * t;
  }

  static Offset calculateBezierPoint(Offset p0, Offset p1, Offset p2, double t) {
    final x = math.pow(1 - t, 2) * p0.dx + 2 * (1 - t) * t * p1.dx + math.pow(t, 2) * p2.dx;
    final y = math.pow(1 - t, 2) * p0.dy + 2 * (1 - t) * t * p1.dy + math.pow(t, 2) * p2.dy;
    return Offset(x.toDouble(), y.toDouble());
  }

  static List<double> calculateNiceInterval(double min, double max, int targetDivisions) {
    if (min == max) {
      if (min == 0) return [0.0, 10.0, 2.0];
      return [min - (min.abs() * 0.1), min + (min.abs() * 0.1), min.abs() * 0.04];
    }
    final range = max - min;
    final roughInterval = range / targetDivisions;
    
    final magnitude = math.pow(10, (math.log(roughInterval) / math.ln10).floor());
    final normalizedInterval = roughInterval / magnitude;
    
    double niceInterval;
    if (normalizedInterval <= 1) {
      niceInterval = 1 * magnitude.toDouble();
    } else if (normalizedInterval <= 2) {
      niceInterval = 2 * magnitude.toDouble();
    } else if (normalizedInterval <= 5) {
      niceInterval = 5 * magnitude.toDouble();
    } else {
      niceInterval = 10 * magnitude.toDouble();
    }
    
    final niceMin = (min / niceInterval).floor() * niceInterval;
    final niceMax = (max / niceInterval).ceil() * niceInterval;
    
    return [niceMin, niceMax, niceInterval];
  }
}
