import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Controller interface representing an active QMasonary / QCustomGallery on screen.
abstract class QMasonryController {
  void setColumnCount(int count);
  void setSpacing({dynamic horizontalGap, dynamic verticalGap});
  void openPreview([int index = 0]);
  void nextPreviewItem();
  void previousPreviewItem();
  void closePreview();
  int getColumnCount();
  double getHorizontalGap();
  double getVerticalGap();
  int getCurrentPreviewIndex();
  int getTotalItems();
  bool isPreviewOpen();
  ValueListenable<int> get columnCountListenable;
}

typedef QMasonaryController = QMasonryController;

/// Pending action record for actions triggered before the masonry widget mounts.
class _PendingMasonryAction {
  final String subtype;
  final Map<String, dynamic> params;
  _PendingMasonryAction(this.subtype, this.params);
}

/// Global registry for QMasonary / QCustomGallery instances keyed by widgetId.
class QMasonryControllerRegistry {
  QMasonryControllerRegistry._();
  static final QMasonryControllerRegistry instance = QMasonryControllerRegistry._();

  final Map<String, QMasonryController> _controllers = {};
  final Map<String, List<_PendingMasonryAction>> _pendingActions = {};
  final Map<String, ValueNotifier<int>> _columnCountNotifiers = {};

  ValueNotifier<int> getColumnCountListenable(String widgetId) {
    final cleanId = widgetId.trim();
    return _columnCountNotifiers.putIfAbsent(cleanId, () => ValueNotifier<int>(1));
  }

  void register(String widgetId, QMasonryController controller) {
    final cleanId = widgetId.trim();
    if (cleanId.isEmpty) return;

    _controllers[cleanId] = controller;

    final notifier = getColumnCountListenable(cleanId);
    notifier.value = controller.getColumnCount();

    controller.columnCountListenable.addListener(() {
      notifier.value = controller.getColumnCount();
    });

    // Flush any pending actions queued before this widget mounted
    if (_pendingActions.containsKey(cleanId)) {
      final pendingList = _pendingActions.remove(cleanId) ?? [];
      for (final action in pendingList) {
        execute(cleanId, action.subtype, action.params);
      }
    }
  }

  void unregister(String widgetId, QMasonryController controller) {
    final cleanId = widgetId.trim();
    if (_controllers[cleanId] == controller) {
      _controllers.remove(cleanId);
    }
  }

  QMasonryController? get(String widgetId) {
    final cleanId = widgetId.trim();
    if (cleanId.isNotEmpty && _controllers.containsKey(cleanId)) {
      return _controllers[cleanId];
    }
    // Fallback: If no ID or only 1 masonry widget is mounted
    if (cleanId.isEmpty && _controllers.isNotEmpty) {
      return _controllers.values.first;
    }
    if (_controllers.length == 1) {
      return _controllers.values.first;
    }
    return null;
  }

  int getColumnCount(String widgetId) => get(widgetId)?.getColumnCount() ?? _columnCountNotifiers[widgetId.trim()]?.value ?? 1;
  int getTotalItems(String widgetId) => get(widgetId)?.getTotalItems() ?? 0;
  int getCurrentPreviewIndex(String widgetId) => get(widgetId)?.getCurrentPreviewIndex() ?? 0;
  bool isPreviewOpen(String widgetId) => get(widgetId)?.isPreviewOpen() ?? false;
  double getHorizontalGap(String widgetId) => get(widgetId)?.getHorizontalGap() ?? 0.0;
  double getVerticalGap(String widgetId) => get(widgetId)?.getVerticalGap() ?? 0.0;

  void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    final cleanId = widgetId.trim();
    final controller = get(cleanId);

    if (controller == null) {
      if (cleanId.isNotEmpty) {
        _pendingActions.putIfAbsent(cleanId, () => []).add(_PendingMasonryAction(subtype, params));
      }
      return;
    }

    switch (subtype) {
      case "setColumnCount":
        final rawCount = params["count"] ?? params["column"] ?? params["columns"] ?? params["value"];
        if (rawCount != null) {
          final count = int.tryParse(rawCount.toString()) ?? 1;
          controller.setColumnCount(count);
        }
        break;

      case "setSpacing":
        final hGap = params["horizontalGap"] ?? params["hSpace"] ?? params["hGap"];
        final vGap = params["verticalGap"] ?? params["vSpace"] ?? params["vGap"];
        controller.setSpacing(horizontalGap: hGap, verticalGap: vGap);
        break;

      case "openPreview":
        final rawIndex = params["index"] ?? params["page"] ?? params["value"] ?? 0;
        final index = int.tryParse(rawIndex.toString()) ?? 0;
        controller.openPreview(index);
        break;

      case "nextPreviewItem":
        controller.nextPreviewItem();
        break;

      case "previousPreviewItem":
        controller.previousPreviewItem();
        break;

      case "closePreview":
        controller.closePreview();
        break;

      default:
        break;
    }
    _columnCountNotifiers[cleanId]?.value = controller.getColumnCount();
  }
}

typedef QMasonaryControllerRegistry = QMasonryControllerRegistry;

/// High-level utility for executing masonry operations.
class MasonryUtils {
  static void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    QMasonryControllerRegistry.instance.execute(widgetId, subtype, params);
  }

  static void setColumnCount(String widgetId, int count) {
    execute(widgetId, "setColumnCount", {"count": count});
  }

  static void setSpacing(String widgetId, {dynamic horizontalGap, dynamic verticalGap}) {
    execute(widgetId, "setSpacing", {
      if (horizontalGap != null) "horizontalGap": horizontalGap,
      if (verticalGap != null) "verticalGap": verticalGap,
    });
  }

  static void openPreview(String widgetId, [int index = 0]) {
    execute(widgetId, "openPreview", {"index": index});
  }

  static void nextPreviewItem(String widgetId) {
    execute(widgetId, "nextPreviewItem");
  }

  static void previousPreviewItem(String widgetId) {
    execute(widgetId, "previousPreviewItem");
  }

  static void closePreview(String widgetId) {
    execute(widgetId, "closePreview");
  }

  static int getColumnCount(String widgetId) {
    return QMasonryControllerRegistry.instance.getColumnCount(widgetId);
  }

  static int getTotalItems(String widgetId) {
    return QMasonryControllerRegistry.instance.getTotalItems(widgetId);
  }

  static int getCurrentPreviewIndex(String widgetId) {
    return QMasonryControllerRegistry.instance.getCurrentPreviewIndex(widgetId);
  }

  static bool isPreviewOpen(String widgetId) {
    return QMasonryControllerRegistry.instance.isPreviewOpen(widgetId);
  }

  static double getHorizontalGap(String widgetId) {
    return QMasonryControllerRegistry.instance.getHorizontalGap(widgetId);
  }

  static double getVerticalGap(String widgetId) {
    return QMasonryControllerRegistry.instance.getVerticalGap(widgetId);
  }

  static ValueListenable<int> listenable(String widgetId) {
    return QMasonryControllerRegistry.instance.getColumnCountListenable(widgetId);
  }
}

typedef MasonaryUtils = MasonryUtils;
