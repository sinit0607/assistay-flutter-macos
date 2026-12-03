import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'carousel_controller.dart';

/// Controller interface representing an active QSlider on screen.
abstract class QSliderController {
  void nextPage({Duration? duration, Curve? curve});
  void previousPage({Duration? duration, Curve? curve});
  void setPage(int index);
  int getCurrentPage();
  int getTotalPages();
  ValueListenable<int> get currentPageListenable;
}

/// Concrete implementation wrapping CarouselControllers.
class QSliderControllerImpl implements QSliderController {
  final CarouselControllers carouselController;
  final ValueNotifier<int> _currentPageNotifier;
  final int Function() _totalSlidesGetter;

  QSliderControllerImpl({
    required this.carouselController,
    required int initialPage,
    required int Function() totalSlidesGetter,
  })  : _currentPageNotifier = ValueNotifier<int>(initialPage),
        _totalSlidesGetter = totalSlidesGetter;

  void updateCurrentPage(int index) {
    if (_currentPageNotifier.value != index) {
      _currentPageNotifier.value = index;
    }
  }

  @override
  ValueListenable<int> get currentPageListenable => _currentPageNotifier;

  @override
  int getCurrentPage() => _currentPageNotifier.value;

  @override
  int getTotalPages() => _totalSlidesGetter();

  @override
  void nextPage({Duration? duration, Curve? curve}) {
    carouselController.nextPage(
      duration: duration ?? const Duration(milliseconds: 300),
      curve: curve ?? Curves.linear,
    );
  }

  @override
  void previousPage({Duration? duration, Curve? curve}) {
    carouselController.previousPage(
      duration: duration ?? const Duration(milliseconds: 300),
      curve: curve ?? Curves.linear,
    );
  }

  @override
  void setPage(int index) {
    final total = getTotalPages();
    int target = index;
    if (total > 0) {
      if (target >= total) {
        target = total - 1;
      }
      if (target < 0) {
        target = 0;
      }
    }
    carouselController.animateToPage(
      target,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void dispose() {
    _currentPageNotifier.dispose();
  }
}

/// Pending action record for actions triggered before the slider mounts.
class _PendingSliderAction {
  final String subtype;
  final Map<String, dynamic> params;
  _PendingSliderAction(this.subtype, this.params);
}

/// Global registry for QSlider instances keyed by widgetId.
class QSliderControllerRegistry {
  QSliderControllerRegistry._();
  static final QSliderControllerRegistry instance = QSliderControllerRegistry._();

  final Map<String, QSliderController> _controllers = {};
  final Map<String, List<_PendingSliderAction>> _pendingActions = {};

  void register(String widgetId, QSliderController controller) {
    final cleanId = widgetId.trim();
    if (cleanId.isEmpty) return;

    _controllers[cleanId] = controller;

    // Flush any pending actions queued before this widget mounted
    if (_pendingActions.containsKey(cleanId)) {
      final pendingList = _pendingActions.remove(cleanId) ?? [];
      for (final action in pendingList) {
        execute(cleanId, action.subtype, action.params);
      }
    }
  }

  void unregister(String widgetId, QSliderController controller) {
    final cleanId = widgetId.trim();
    if (_controllers[cleanId] == controller) {
      _controllers.remove(cleanId);
    }
  }

  QSliderController? get(String widgetId) {
    final cleanId = widgetId.trim();
    if (cleanId.isNotEmpty && _controllers.containsKey(cleanId)) {
      return _controllers[cleanId];
    }
    // Fallback: If no ID or only 1 slider is mounted
    if (cleanId.isEmpty && _controllers.isNotEmpty) {
      return _controllers.values.first;
    }
    if (_controllers.length == 1) {
      return _controllers.values.first;
    }
    return null;
  }

  int getCurrentPage(String widgetId) {
    return get(widgetId)?.getCurrentPage() ?? 0;
  }

  int getTotalPages(String widgetId) {
    return get(widgetId)?.getTotalPages() ?? 0;
  }

  void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    final cleanId = widgetId.trim();
    final controller = get(cleanId);

    if (controller == null) {
      if (cleanId.isNotEmpty) {
        _pendingActions.putIfAbsent(cleanId, () => []).add(_PendingSliderAction(subtype, params));
      }
      return;
    }

    switch (subtype) {
      case "nextPage":
        controller.nextPage();
        break;
      case "previousPage":
        controller.previousPage();
        break;
      case "setPage":
        final rawPage = params["page"] ?? params["index"] ?? params["value"];
        if (rawPage != null) {
          final target = int.tryParse(rawPage.toString()) ?? 0;
          controller.setPage(target);
        }
        break;
      default:
        break;
    }
  }
}

/// High-level utility for executing slider operations.
class SliderUtils {
  static void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    QSliderControllerRegistry.instance.execute(widgetId, subtype, params);
  }

  static void nextPage(String widgetId) {
    execute(widgetId, "nextPage");
  }

  static void previousPage(String widgetId) {
    execute(widgetId, "previousPage");
  }

  static void setPage(String widgetId, int index) {
    execute(widgetId, "setPage", {"index": index});
  }

  static int getCurrentPage(String widgetId) {
    return QSliderControllerRegistry.instance.getCurrentPage(widgetId);
  }

  static int getTotalPages(String widgetId) {
    return QSliderControllerRegistry.instance.getTotalPages(widgetId);
  }
}

