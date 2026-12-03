import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Controller interface representing an active QGallery on screen.
abstract class QGalleryController {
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

/// Pending action record for actions triggered before the gallery mounts.
class _PendingGalleryAction {
  final String subtype;
  final Map<String, dynamic> params;
  _PendingGalleryAction(this.subtype, this.params);
}

/// Global registry for QGallery instances keyed by widgetId.
class QGalleryControllerRegistry {
  QGalleryControllerRegistry._();
  static final QGalleryControllerRegistry instance = QGalleryControllerRegistry._();

  final Map<String, QGalleryController> _controllers = {};
  final Map<String, List<_PendingGalleryAction>> _pendingActions = {};

  void register(String widgetId, QGalleryController controller) {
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

  void unregister(String widgetId, QGalleryController controller) {
    final cleanId = widgetId.trim();
    if (_controllers[cleanId] == controller) {
      _controllers.remove(cleanId);
    }
  }

  QGalleryController? get(String widgetId) {
    final cleanId = widgetId.trim();
    if (cleanId.isNotEmpty && _controllers.containsKey(cleanId)) {
      return _controllers[cleanId];
    }
    // Fallback: If no ID or only 1 gallery is mounted
    if (cleanId.isEmpty && _controllers.isNotEmpty) {
      return _controllers.values.first;
    }
    if (_controllers.length == 1) {
      return _controllers.values.first;
    }
    return null;
  }

  int getColumnCount(String widgetId) => get(widgetId)?.getColumnCount() ?? 1;
  int getTotalItems(String widgetId) => get(widgetId)?.getTotalItems() ?? 0;
  int getCurrentPreviewIndex(String widgetId) => get(widgetId)?.getCurrentPreviewIndex() ?? 0;
  bool isPreviewOpen(String widgetId) => get(widgetId)?.isPreviewOpen() ?? false;

  void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    final cleanId = widgetId.trim();
    final controller = get(cleanId);

    if (controller == null) {
      if (cleanId.isNotEmpty) {
        _pendingActions.putIfAbsent(cleanId, () => []).add(_PendingGalleryAction(subtype, params));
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
  }
}

/// High-level utility for executing gallery operations.
class GalleryUtils {
  static void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    QGalleryControllerRegistry.instance.execute(widgetId, subtype, params);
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
    return QGalleryControllerRegistry.instance.getColumnCount(widgetId);
  }

  static int getTotalItems(String widgetId) {
    return QGalleryControllerRegistry.instance.getTotalItems(widgetId);
  }
}

