import 'package:flutter/foundation.dart';

abstract class QMenuController {
  bool isOpen();
  ValueListenable<bool> get isOpenListenable;
  void open();
  void close();
  void toggle();
}

class QMenuControllerRegistry {
  QMenuControllerRegistry._();
  static final QMenuControllerRegistry instance = QMenuControllerRegistry._();

  final Map<String, QMenuController> _controllers = {};

  void register(String widgetId, QMenuController controller) {
    final cleanId = widgetId.trim();
    if (cleanId.isNotEmpty) {
      _controllers[cleanId] = controller;
    }
  }

  void unregister(String widgetId, QMenuController controller) {
    final cleanId = widgetId.trim();
    if (cleanId.isNotEmpty) {
      _controllers.remove(cleanId);
    }
  }

  QMenuController? get(String widgetId) => _controllers[widgetId.trim()];
}
