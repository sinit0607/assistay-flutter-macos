import 'package:flutter/foundation.dart';

/// Item controller interface representing an individual accordion item on screen.
abstract class QAccordionItemController {
  void setExpanded(bool expanded);
  bool isExpanded();
  ValueListenable<bool> get expandedListenable;
}

/// Pending action record for actions triggered before the accordion mounts.
class _PendingAccordionAction {
  final String subtype;
  final Map<String, dynamic> params;
  _PendingAccordionAction(this.subtype, this.params);
}

/// Global registry for QAccordion instances keyed by widgetId.
class QAccordionControllerRegistry {
  QAccordionControllerRegistry._();
  static final QAccordionControllerRegistry instance = QAccordionControllerRegistry._();

  // Map of accordionId -> (itemIndex -> controller)
  final Map<String, Map<int, QAccordionItemController>> _items = {};
  // Map of itemId -> controller (direct item registration)
  final Map<String, QAccordionItemController> _directItems = {};
  final Map<String, List<_PendingAccordionAction>> _pendingActions = {};

  void registerItem(String accordionId, int index, QAccordionItemController controller, [String? itemId]) {
    final cleanAccordionId = accordionId.trim();
    if (cleanAccordionId.isNotEmpty) {
      _items.putIfAbsent(cleanAccordionId, () => {})[index] = controller;
    }
    if (itemId != null && itemId.trim().isNotEmpty) {
      _directItems[itemId.trim()] = controller;
    }

    // Flush any pending actions for this accordion
    final pendingKey = cleanAccordionId.isNotEmpty ? cleanAccordionId : (itemId?.trim() ?? '');
    if (_pendingActions.containsKey(pendingKey)) {
      final pendingList = _pendingActions.remove(pendingKey) ?? [];
      for (final action in pendingList) {
        execute(pendingKey, action.subtype, action.params);
      }
    }
  }

  void unregisterItem(String accordionId, int index, [String? itemId]) {
    final cleanAccordionId = accordionId.trim();
    _items[cleanAccordionId]?.remove(index);
    if (_items[cleanAccordionId]?.isEmpty ?? false) {
      _items.remove(cleanAccordionId);
    }
    if (itemId != null && itemId.trim().isNotEmpty) {
      _directItems.remove(itemId.trim());
    }
  }

  void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    final cleanId = widgetId.trim();
    final itemMap = _items[cleanId];
    final directItem = _directItems[cleanId];

    if ((itemMap == null || itemMap.isEmpty) && directItem == null) {
      _pendingActions.putIfAbsent(cleanId, () => []).add(_PendingAccordionAction(subtype, params));
      return;
    }

    int parseIndex(dynamic val) {
      if (val is int) return val;
      return int.tryParse(val?.toString() ?? '0') ?? 0;
    }

    bool parseBool(dynamic val) {
      if (val is bool) return val;
      return val?.toString().toLowerCase() == 'true';
    }

    final index = parseIndex(params['index'] ?? params['itemIndex']);

    switch (subtype) {
      case 'setCollapseExpand':
        final expand = parseBool(params['expand'] ?? params['isExpanded'] ?? true);
        if (directItem != null) {
          directItem.setExpanded(expand);
        } else if (itemMap != null) {
          itemMap[index]?.setExpanded(expand);
        }
        break;

      case 'expand':
        if (directItem != null) {
          directItem.setExpanded(true);
        } else if (itemMap != null) {
          if (params.containsKey('index') || params.containsKey('itemIndex')) {
            itemMap[index]?.setExpanded(true);
          } else {
            for (final c in itemMap.values) {
              c.setExpanded(true);
            }
          }
        }
        break;

      case 'collapse':
        if (directItem != null) {
          directItem.setExpanded(false);
        } else if (itemMap != null) {
          if (params.containsKey('index') || params.containsKey('itemIndex')) {
            itemMap[index]?.setExpanded(false);
          } else {
            for (final c in itemMap.values) {
              c.setExpanded(false);
            }
          }
        }
        break;

      case 'toggle':
        if (directItem != null) {
          directItem.setExpanded(!directItem.isExpanded());
        } else if (itemMap != null) {
          final c = itemMap[index];
          if (c != null) {
            c.setExpanded(!c.isExpanded());
          }
        }
        break;

      case 'expandAll':
        if (itemMap != null) {
          for (final c in itemMap.values) {
            c.setExpanded(true);
          }
        }
        break;

      case 'collapseAll':
        if (itemMap != null) {
          for (final c in itemMap.values) {
            c.setExpanded(false);
          }
        }
        break;
    }
  }

  bool isExpanded(String widgetId, [int index = 0]) {
    final cleanId = widgetId.trim();
    final direct = _directItems[cleanId];
    if (direct != null) return direct.isExpanded();
    return _items[cleanId]?[index]?.isExpanded() ?? false;
  }
}

/// Static facade for QAccordion operations.
class AccordionUtils {
  static void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    QAccordionControllerRegistry.instance.execute(widgetId, subtype, params);
  }

  static void setCollapseExpand(String widgetId, int index, bool expand) {
    execute(widgetId, 'setCollapseExpand', {'index': index, 'expand': expand});
  }

  static void expand(String widgetId, [int index = 0]) {
    execute(widgetId, 'expand', {'index': index});
  }

  static void collapse(String widgetId, [int index = 0]) {
    execute(widgetId, 'collapse', {'index': index});
  }

  static void toggle(String widgetId, [int index = 0]) {
    execute(widgetId, 'toggle', {'index': index});
  }

  static void expandAll(String widgetId) {
    execute(widgetId, 'expandAll');
  }

  static void collapseAll(String widgetId) {
    execute(widgetId, 'collapseAll');
  }

  static bool isExpanded(String widgetId, [int index = 0]) {
    return QAccordionControllerRegistry.instance.isExpanded(widgetId, index);
  }
}
