import 'package:flutter/foundation.dart';

/// Controller interface representing an active QDrawer on screen.
abstract class QDrawerController {
  void open();
  void close();
  void toggle();
  void setPosition(String position);

  bool isOpen();
  String getPosition();

  ValueListenable<bool> get isOpenListenable;
  ValueListenable<String> get positionListenable;
}

/// Pending action record for actions triggered before the drawer mounts.
class _PendingDrawerAction {
  final String subtype;
  final Map<String, dynamic> params;
  _PendingDrawerAction(this.subtype, this.params);
}

/// Global registry for QDrawer instances keyed by widgetId.
class QDrawerControllerRegistry {
  QDrawerControllerRegistry._();
  static final QDrawerControllerRegistry instance = QDrawerControllerRegistry._();

  final Map<String, QDrawerController> _controllers = {};
  final Map<String, List<_PendingDrawerAction>> _pendingActions = {};
  final Map<String, ValueNotifier<bool>> _isOpenNotifiers = {};
  final Map<String, ValueNotifier<String>> _positionNotifiers = {};

  ValueNotifier<bool> getIsOpenListenable(String widgetId) {
    final cleanId = widgetId.trim();
    return _isOpenNotifiers.putIfAbsent(cleanId, () => ValueNotifier<bool>(false));
  }

  ValueNotifier<String> getPositionListenable(String widgetId) {
    final cleanId = widgetId.trim();
    return _positionNotifiers.putIfAbsent(cleanId, () => ValueNotifier<String>('left'));
  }

  void register(String widgetId, QDrawerController controller) {
    final cleanId = widgetId.trim();
    if (cleanId.isNotEmpty) {
      _controllers[cleanId] = controller;
    }
    // Also keep in fallback bucket if empty
    if (cleanId.isEmpty && !_controllers.containsKey('')) {
      _controllers[''] = controller;
    }

    final openNotifier = getIsOpenListenable(cleanId);
    openNotifier.value = controller.isOpen();
    controller.isOpenListenable.addListener(() {
      openNotifier.value = controller.isOpen();
    });

    final posNotifier = getPositionListenable(cleanId);
    posNotifier.value = controller.getPosition();
    controller.positionListenable.addListener(() {
      posNotifier.value = controller.getPosition();
    });

    // Flush any pending actions queued before this widget mounted
    final pendingKey = cleanId.isNotEmpty ? cleanId : '';
    if (_pendingActions.containsKey(pendingKey)) {
      final pendingList = _pendingActions.remove(pendingKey) ?? [];
      for (final action in pendingList) {
        execute(cleanId, action.subtype, action.params);
      }
    }
  }

  void unregister(String widgetId, QDrawerController controller) {
    final cleanId = widgetId.trim();
    if (_controllers[cleanId] == controller) {
      _controllers.remove(cleanId);
    }
    if (_controllers[''] == controller) {
      _controllers.remove('');
    }
  }

  QDrawerController? get(String widgetId) {
    final cleanId = widgetId.trim();
    if (cleanId.isNotEmpty && _controllers.containsKey(cleanId)) {
      return _controllers[cleanId];
    }
    if (cleanId.isEmpty && _controllers.isNotEmpty) {
      return _controllers.values.first;
    }
    if (_controllers.length == 1) {
      return _controllers.values.first;
    }
    return null;
  }

  bool isOpen(String widgetId) {
    return get(widgetId)?.isOpen() ?? _isOpenNotifiers[widgetId.trim()]?.value ?? false;
  }

  String getPosition(String widgetId) {
    return get(widgetId)?.getPosition() ?? _positionNotifiers[widgetId.trim()]?.value ?? 'left';
  }

  void open(String widgetId) {
    execute(widgetId, "open");
  }

  void close(String widgetId) {
    execute(widgetId, "close");
  }

  void toggle(String widgetId) {
    execute(widgetId, "toggle");
  }

  void setPosition(String widgetId, String position) {
    execute(widgetId, "setPosition", {"position": position});
  }

  void closeAll() {
    for (final controller in _controllers.values) {
      if (controller.isOpen()) {
        controller.close();
      }
    }
  }

  void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    final cleanId = widgetId.trim();
    final controller = get(cleanId);

    if (controller == null) {
      _pendingActions.putIfAbsent(cleanId, () => []).add(_PendingDrawerAction(subtype, params));
      return;
    }

    final action = subtype.toLowerCase().trim();
    switch (action) {
      case "open":
      case "opendrawer":
        controller.open();
        break;
      case "close":
      case "closedrawer":
      case "dismiss":
      case "dismissdrawer":
        controller.close();
        break;
      case "toggle":
      case "toggledrawer":
        controller.toggle();
        break;
      case "setposition":
      case "position":
        final rawPos = params["position"] ?? params["pos"] ?? params["value"] ?? params["direction"] ?? params["side"];
        if (rawPos != null) {
          controller.setPosition(rawPos.toString());
        }
        break;
      default:
        break;
    }

    _isOpenNotifiers[cleanId]?.value = controller.isOpen();
    _positionNotifiers[cleanId]?.value = controller.getPosition();
  }
}

/// High-level static facade for QDrawer operations.
class DrawerUtils {
  static void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    QDrawerControllerRegistry.instance.execute(widgetId, subtype, params);
  }

  static void open([String widgetId = ""]) {
    execute(widgetId, "open");
  }

  static void close([String widgetId = ""]) {
    execute(widgetId, "close");
  }

  static void toggle([String widgetId = ""]) {
    execute(widgetId, "toggle");
  }

  static void setPosition(String widgetId, String position) {
    execute(widgetId, "setPosition", {"position": position});
  }

  static void closeAll() {
    QDrawerControllerRegistry.instance.closeAll();
  }

  static bool isOpen([String widgetId = ""]) {
    return QDrawerControllerRegistry.instance.isOpen(widgetId);
  }

  static String getPosition([String widgetId = ""]) {
    return QDrawerControllerRegistry.instance.getPosition(widgetId);
  }

  static ValueListenable<bool> isOpenListenable(String widgetId) {
    return QDrawerControllerRegistry.instance.getIsOpenListenable(widgetId);
  }

  static ValueListenable<String> positionListenable(String widgetId) {
    return QDrawerControllerRegistry.instance.getPositionListenable(widgetId);
  }
}

