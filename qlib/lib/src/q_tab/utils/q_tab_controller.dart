import 'package:flutter/foundation.dart';

/// Controller interface representing an active QTabBar on screen.
abstract class QTabBarController {
  void nextTab();
  void previousTab();
  void setTab(int index);

  int getCurrentTab();
  int getTotalTabs();

  ValueListenable<int> get currentTabListenable;
}

/// Pending action record for actions triggered before the tab bar mounts.
class _PendingTabAction {
  final String subtype;
  final Map<String, dynamic> params;
  _PendingTabAction(this.subtype, this.params);
}

/// Global registry for QTabBar instances keyed by widgetId.
class QTabBarControllerRegistry {
  QTabBarControllerRegistry._();
  static final QTabBarControllerRegistry instance = QTabBarControllerRegistry._();

  final Map<String, QTabBarController> _controllers = {};
  final Map<String, List<_PendingTabAction>> _pendingActions = {};
  final Map<String, ValueNotifier<int>> _tabNotifiers = {};

  ValueNotifier<int> getTabListenable(String widgetId) {
    final cleanId = widgetId.trim();
    return _tabNotifiers.putIfAbsent(cleanId, () => ValueNotifier<int>(0));
  }

  void register(String widgetId, QTabBarController controller) {
    final cleanId = widgetId.trim();
    if (cleanId.isEmpty) return;

    _controllers[cleanId] = controller;

    final notifier = getTabListenable(cleanId);
    notifier.value = controller.getCurrentTab();

    controller.currentTabListenable.addListener(() {
      notifier.value = controller.getCurrentTab();
    });

    // Flush any pending actions queued before this widget mounted
    if (_pendingActions.containsKey(cleanId)) {
      final pendingList = _pendingActions.remove(cleanId) ?? [];
      for (final action in pendingList) {
        execute(cleanId, action.subtype, action.params);
      }
    }
  }

  void unregister(String widgetId, QTabBarController controller) {
    final cleanId = widgetId.trim();
    if (_controllers[cleanId] == controller) {
      _controllers.remove(cleanId);
    }
  }

  QTabBarController? get(String widgetId) {
    final cleanId = widgetId.trim();
    if (cleanId.isNotEmpty && _controllers.containsKey(cleanId)) {
      return _controllers[cleanId];
    }
    // Fallback: If no ID or only 1 tab bar is mounted
    if (cleanId.isEmpty && _controllers.isNotEmpty) {
      return _controllers.values.first;
    }
    if (_controllers.length == 1) {
      return _controllers.values.first;
    }
    return null;
  }

  int getCurrentTab(String widgetId) {
    return get(widgetId)?.getCurrentTab() ?? _tabNotifiers[widgetId.trim()]?.value ?? 0;
  }

  int getTotalTabs(String widgetId) {
    return get(widgetId)?.getTotalTabs() ?? 0;
  }

  void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    final cleanId = widgetId.trim();
    final controller = get(cleanId);

    if (controller == null) {
      if (cleanId.isNotEmpty) {
        _pendingActions.putIfAbsent(cleanId, () => []).add(_PendingTabAction(subtype, params));
      }
      return;
    }

    switch (subtype) {
      case "nextTab":
        controller.nextTab();
        break;
      case "previousTab":
        controller.previousTab();
        break;
      case "setTab":
        final rawIndex = params["index"] ?? params["tab"] ?? params["value"] ?? params["page"];
        if (rawIndex != null) {
          final target = int.tryParse(rawIndex.toString()) ?? 0;
          controller.setTab(target);
        }
        break;
      default:
        break;
    }
    _tabNotifiers[cleanId]?.value = controller.getCurrentTab();
  }
}

/// High-level utility for executing tab operations and reading tab state.
class TabUtils {
  static void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    QTabBarControllerRegistry.instance.execute(widgetId, subtype, params);
  }

  static void nextTab(String widgetId) {
    execute(widgetId, "nextTab");
  }

  static void previousTab(String widgetId) {
    execute(widgetId, "previousTab");
  }

  static void setTab(String widgetId, int index) {
    execute(widgetId, "setTab", {"index": index});
  }

  static int getCurrentTab(String widgetId) {
    return QTabBarControllerRegistry.instance.getCurrentTab(widgetId);
  }

  static int getTotalTabs(String widgetId) {
    return QTabBarControllerRegistry.instance.getTotalTabs(widgetId);
  }

  static ValueListenable<int> listenable(String widgetId) {
    return QTabBarControllerRegistry.instance.getTabListenable(widgetId);
  }
}

