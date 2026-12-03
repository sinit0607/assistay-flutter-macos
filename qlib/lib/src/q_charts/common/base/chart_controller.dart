// ===== lib/src/q_chart/base/chart_controller.dart =====
import 'package:flutter/material.dart';

class ChartController extends ChangeNotifier {
  AnimationController? _animationController;
  Animation<double>? _animation;

  double get animationValue => _animation?.value ?? 0.0;

  void initialize(TickerProvider vsync, Duration duration, Curve curve) {
    _animationController = AnimationController(
      vsync: vsync,
      duration: duration,
    );
    _animation = CurvedAnimation(
      parent: _animationController!,
      curve: curve,
    );
    _animation!.addListener(notifyListeners);
  }

  void startAnimation() {
    _animationController?.forward();
  }

  void reset() {
    _animationController?.reset();
  }

  @override
  void dispose() {
    _animationController?.dispose();
    super.dispose();
  }
}
