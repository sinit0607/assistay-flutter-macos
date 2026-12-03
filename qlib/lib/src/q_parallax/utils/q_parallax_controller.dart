import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Controller interface representing an active QParallax on screen.
abstract class QParallaxController {
  void startAutoPlay([Duration? interval]);
  void pauseAutoPlay();
  void nextSlide();
  void previousSlide();
  void setSlideIndex(int index);
  void playAnimation();
  int getCurrentIndex();
  int getTotalSlides();
  bool isAutoPlaying();
  ValueListenable<int> get currentIndexListenable;
  ValueListenable<bool> get isAutoPlayingListenable;
}

/// Pending action record for actions triggered before the parallax widget mounts.
class _PendingParallaxAction {
  final String subtype;
  final Map<String, dynamic> params;
  _PendingParallaxAction(this.subtype, this.params);
}

/// Global registry for QParallax instances keyed by widgetId.
class QParallaxControllerRegistry {
  QParallaxControllerRegistry._();
  static final QParallaxControllerRegistry instance = QParallaxControllerRegistry._();

  final Map<String, QParallaxController> _controllers = {};
  final Map<String, List<_PendingParallaxAction>> _pendingActions = {};
  final Map<String, ValueNotifier<int>> _currentIndexNotifiers = {};
  final Map<String, ValueNotifier<bool>> _isAutoPlayingNotifiers = {};

  ValueNotifier<int> getCurrentIndexListenable(String widgetId) {
    final cleanId = widgetId.trim();
    return _currentIndexNotifiers.putIfAbsent(cleanId, () => ValueNotifier<int>(0));
  }

  ValueNotifier<bool> getIsAutoPlayingListenable(String widgetId) {
    final cleanId = widgetId.trim();
    return _isAutoPlayingNotifiers.putIfAbsent(cleanId, () => ValueNotifier<bool>(false));
  }

  void register(String widgetId, QParallaxController controller) {
    final cleanId = widgetId.trim();
    if (cleanId.isEmpty) return;

    _controllers[cleanId] = controller;

    final indexNotifier = getCurrentIndexListenable(cleanId);
    indexNotifier.value = controller.getCurrentIndex();
    controller.currentIndexListenable.addListener(() {
      indexNotifier.value = controller.getCurrentIndex();
    });

    final autoNotifier = getIsAutoPlayingListenable(cleanId);
    autoNotifier.value = controller.isAutoPlaying();
    controller.isAutoPlayingListenable.addListener(() {
      autoNotifier.value = controller.isAutoPlaying();
    });

    // Flush any pending actions queued before this widget mounted
    if (_pendingActions.containsKey(cleanId)) {
      final pendingList = _pendingActions.remove(cleanId) ?? [];
      for (final action in pendingList) {
        execute(cleanId, action.subtype, action.params);
      }
    }
  }

  void unregister(String widgetId, QParallaxController controller) {
    final cleanId = widgetId.trim();
    if (_controllers[cleanId] == controller) {
      _controllers.remove(cleanId);
    }
  }

  QParallaxController? get(String widgetId) {
    final cleanId = widgetId.trim();
    if (cleanId.isNotEmpty && _controllers.containsKey(cleanId)) {
      return _controllers[cleanId];
    }
    // Fallback: If no ID or only 1 parallax is mounted
    if (cleanId.isEmpty && _controllers.isNotEmpty) {
      return _controllers.values.first;
    }
    if (_controllers.length == 1) {
      return _controllers.values.first;
    }
    return null;
  }

  int getCurrentIndex(String widgetId) =>
      get(widgetId)?.getCurrentIndex() ?? _currentIndexNotifiers[widgetId.trim()]?.value ?? 0;

  int getTotalSlides(String widgetId) => get(widgetId)?.getTotalSlides() ?? 0;

  bool isAutoPlaying(String widgetId) =>
      get(widgetId)?.isAutoPlaying() ?? _isAutoPlayingNotifiers[widgetId.trim()]?.value ?? false;

  void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    final cleanId = widgetId.trim();
    final controller = get(cleanId);

    if (controller == null) {
      if (cleanId.isNotEmpty) {
        _pendingActions.putIfAbsent(cleanId, () => []).add(_PendingParallaxAction(subtype, params));
        if (subtype == "startAutoPlay" || subtype == "play" || subtype == "start" || subtype == "resumeAutoPlay") {
          getIsAutoPlayingListenable(cleanId).value = true;
        } else if (subtype == "pauseAutoPlay" || subtype == "pause" || subtype == "stopAutoPlay" || subtype == "stop") {
          getIsAutoPlayingListenable(cleanId).value = false;
        } else if (subtype == "setSlideIndex" || subtype == "setIndex" || subtype == "setPage") {
          final rawIdx = params["index"] ?? params["slideIndex"] ?? params["page"] ?? params["value"];
          if (rawIdx != null) {
            final idx = int.tryParse(rawIdx.toString()) ?? 0;
            getCurrentIndexListenable(cleanId).value = idx;
          }
        }
      }
      return;
    }

    switch (subtype) {
      case "startAutoPlay":
      case "play":
      case "start":
      case "resumeAutoPlay":
      case "resume":
        Duration? interval;
        final rawInterval = params["interval"] ?? params["duration"] ?? params["intervalMs"];
        if (rawInterval != null) {
          final numVal = double.tryParse(rawInterval.toString());
          if (numVal != null && numVal > 0) {
            final ms = numVal <= 60 ? (numVal * 1000).toInt() : numVal.toInt();
            interval = Duration(milliseconds: ms);
          }
        }
        controller.startAutoPlay(interval);
        break;

      case "pauseAutoPlay":
      case "pause":
      case "stopAutoPlay":
      case "stop":
        controller.pauseAutoPlay();
        break;

      case "nextSlide":
      case "next":
      case "nextPage":
        controller.nextSlide();
        break;

      case "previousSlide":
      case "previous":
      case "prev":
      case "prevSlide":
      case "previousPage":
        controller.previousSlide();
        break;

      case "setSlideIndex":
      case "setIndex":
      case "setPage":
      case "jumpToSlide":
      case "goToSlide":
        final rawIndex = params["index"] ?? params["slideIndex"] ?? params["page"] ?? params["value"];
        if (rawIndex != null) {
          final target = int.tryParse(rawIndex.toString()) ?? 0;
          controller.setSlideIndex(target);
        }
        break;

      case "playAnimation":
      case "replayAnimation":
      case "animate":
        controller.playAnimation();
        break;

      default:
        break;
    }

    _currentIndexNotifiers[cleanId]?.value = controller.getCurrentIndex();
    _isAutoPlayingNotifiers[cleanId]?.value = controller.isAutoPlaying();
  }
}

/// High-level utility for executing parallax operations.
class ParallaxUtils {
  static void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    QParallaxControllerRegistry.instance.execute(widgetId, subtype, params);
  }

  static void startAutoPlay(String widgetId) {
    execute(widgetId, "startAutoPlay");
  }

  static void pauseAutoPlay(String widgetId) {
    execute(widgetId, "pauseAutoPlay");
  }

  static void nextSlide(String widgetId) {
    execute(widgetId, "nextSlide");
  }

  static void previousSlide(String widgetId) {
    execute(widgetId, "previousSlide");
  }

  static void setSlideIndex(String widgetId, int index) {
    execute(widgetId, "setSlideIndex", {"index": index});
  }

  static void playAnimation(String widgetId) {
    execute(widgetId, "playAnimation");
  }

  static int getCurrentIndex(String widgetId) {
    return QParallaxControllerRegistry.instance.getCurrentIndex(widgetId);
  }

  static int getTotalSlides(String widgetId) {
    return QParallaxControllerRegistry.instance.getTotalSlides(widgetId);
  }

  static bool isAutoPlaying(String widgetId) {
    return QParallaxControllerRegistry.instance.isAutoPlaying(widgetId);
  }

  static ValueListenable<int> currentIndexListenable(String widgetId) {
    return QParallaxControllerRegistry.instance.getCurrentIndexListenable(widgetId);
  }

  static ValueListenable<bool> isAutoPlayingListenable(String widgetId) {
    return QParallaxControllerRegistry.instance.getIsAutoPlayingListenable(widgetId);
  }
}

