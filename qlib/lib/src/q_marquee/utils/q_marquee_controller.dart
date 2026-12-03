import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Controller interface representing an active QMarquee on screen.
abstract class QMarqueeController {
  void play();
  void pause();
  void restart();
  void stop();
  void setVelocity(double velocity);
  bool isScrolling();
  bool isPaused();
  double getScrollVelocity();
  ValueListenable<bool> get isScrollingListenable;
  ValueListenable<double> get velocityListenable;
}

/// Pending action record for actions triggered before the marquee widget mounts.
class _PendingMarqueeAction {
  final String subtype;
  final Map<String, dynamic> params;
  _PendingMarqueeAction(this.subtype, this.params);
}

/// Global registry for QMarquee instances keyed by widgetId.
class QMarqueeControllerRegistry {
  QMarqueeControllerRegistry._();
  static final QMarqueeControllerRegistry instance = QMarqueeControllerRegistry._();

  final Map<String, QMarqueeController> _controllers = {};
  final Map<String, List<_PendingMarqueeAction>> _pendingActions = {};
  final Map<String, ValueNotifier<bool>> _isScrollingNotifiers = {};
  final Map<String, ValueNotifier<double>> _velocityNotifiers = {};

  ValueNotifier<bool> getIsScrollingListenable(String widgetId) {
    final cleanId = widgetId.trim();
    return _isScrollingNotifiers.putIfAbsent(cleanId, () => ValueNotifier<bool>(true));
  }

  ValueNotifier<double> getVelocityListenable(String widgetId) {
    final cleanId = widgetId.trim();
    return _velocityNotifiers.putIfAbsent(cleanId, () => ValueNotifier<double>(50.0));
  }

  void register(String widgetId, QMarqueeController controller) {
    final cleanId = widgetId.trim();
    if (cleanId.isEmpty) return;

    _controllers[cleanId] = controller;

    final scrollNotifier = getIsScrollingListenable(cleanId);
    scrollNotifier.value = controller.isScrolling();
    controller.isScrollingListenable.addListener(() {
      scrollNotifier.value = controller.isScrolling();
    });

    final velNotifier = getVelocityListenable(cleanId);
    velNotifier.value = controller.getScrollVelocity();
    controller.velocityListenable.addListener(() {
      velNotifier.value = controller.getScrollVelocity();
    });

    // Flush any pending actions queued before this widget mounted
    if (_pendingActions.containsKey(cleanId)) {
      final pendingList = _pendingActions.remove(cleanId) ?? [];
      for (final action in pendingList) {
        execute(cleanId, action.subtype, action.params);
      }
    }
  }

  void unregister(String widgetId, QMarqueeController controller) {
    final cleanId = widgetId.trim();
    if (_controllers[cleanId] == controller) {
      _controllers.remove(cleanId);
    }
  }

  QMarqueeController? get(String widgetId) {
    final cleanId = widgetId.trim();
    if (cleanId.isNotEmpty && _controllers.containsKey(cleanId)) {
      return _controllers[cleanId];
    }
    // Fallback: If no ID or only 1 marquee is mounted
    if (cleanId.isEmpty && _controllers.isNotEmpty) {
      return _controllers.values.first;
    }
    if (_controllers.length == 1) {
      return _controllers.values.first;
    }
    return null;
  }

  bool isScrolling(String widgetId) => get(widgetId)?.isScrolling() ?? _isScrollingNotifiers[widgetId.trim()]?.value ?? true;
  bool isPaused(String widgetId) => get(widgetId)?.isPaused() ?? !isScrolling(widgetId);
  double getScrollVelocity(String widgetId) => get(widgetId)?.getScrollVelocity() ?? _velocityNotifiers[widgetId.trim()]?.value ?? 50.0;

  void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    final cleanId = widgetId.trim();
    final controller = get(cleanId);

    if (controller == null) {
      if (cleanId.isNotEmpty) {
        _pendingActions.putIfAbsent(cleanId, () => []).add(_PendingMarqueeAction(subtype, params));
        if (subtype == "pause" || subtype == "stop") {
          getIsScrollingListenable(cleanId).value = false;
        } else if (subtype == "play" || subtype == "resume" || subtype == "start" || subtype == "restart") {
          getIsScrollingListenable(cleanId).value = true;
        } else if (subtype == "setVelocity" || subtype == "setSpeed") {
          final rawVelocity = params["velocity"] ?? params["speed"] ?? params["value"] ?? params["count"];
          if (rawVelocity != null) {
            getVelocityListenable(cleanId).value = double.tryParse(rawVelocity.toString()) ?? 50.0;
          }
        }
      }
      return;
    }

    switch (subtype) {
      case "play":
      case "resume":
      case "start":
        controller.play();
        break;

      case "pause":
        controller.pause();
        break;

      case "restart":
      case "reset":
        controller.restart();
        break;

      case "stop":
        controller.stop();
        break;

      case "setVelocity":
      case "setSpeed":
        final rawVelocity = params["velocity"] ?? params["speed"] ?? params["value"] ?? params["count"];
        if (rawVelocity != null) {
          final velocity = double.tryParse(rawVelocity.toString()) ?? 50.0;
          controller.setVelocity(velocity);
        }
        break;

      default:
        break;
    }

    _isScrollingNotifiers[cleanId]?.value = controller.isScrolling();
    _velocityNotifiers[cleanId]?.value = controller.getScrollVelocity();
  }
}

/// High-level utility for executing marquee operations.
class MarqueeUtils {
  static void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    QMarqueeControllerRegistry.instance.execute(widgetId, subtype, params);
  }

  static void play(String widgetId) {
    execute(widgetId, "play");
  }

  static void pause(String widgetId) {
    execute(widgetId, "pause");
  }

  static void restart(String widgetId) {
    execute(widgetId, "restart");
  }

  static void stop(String widgetId) {
    execute(widgetId, "stop");
  }

  static void setVelocity(String widgetId, double velocity) {
    execute(widgetId, "setVelocity", {"velocity": velocity});
  }

  static bool isScrolling(String widgetId) {
    return QMarqueeControllerRegistry.instance.isScrolling(widgetId);
  }

  static bool isPaused(String widgetId) {
    return QMarqueeControllerRegistry.instance.isPaused(widgetId);
  }

  static double getScrollVelocity(String widgetId) {
    return QMarqueeControllerRegistry.instance.getScrollVelocity(widgetId);
  }

  static double scrollVelocity(String widgetId) {
    return getScrollVelocity(widgetId);
  }

  static ValueListenable<bool> isScrollingListenable(String widgetId) {
    return QMarqueeControllerRegistry.instance.getIsScrollingListenable(widgetId);
  }

  static ValueListenable<double> velocityListenable(String widgetId) {
    return QMarqueeControllerRegistry.instance.getVelocityListenable(widgetId);
  }
}

