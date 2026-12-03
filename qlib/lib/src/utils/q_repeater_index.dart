import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';

class QRepeaterIndex extends QStatelessWidget {
  final int index;
  final String? repeaterId;
  final QWidget child;

  const QRepeaterIndex({
    super.key,
    required this.index,
    this.repeaterId,
    required this.child,
    super.actions,
    super.pseudoState,
  });

  static QRepeaterIndexData? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_QRepeaterInheritedIndex>()?.data;
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return _QRepeaterInheritedIndex(
      data: QRepeaterIndexData(index: index, repeaterId: repeaterId),
      child: child,
    );
  }
}

class QRepeaterIndexData {
  final int index;
  final String? repeaterId;
  QRepeaterIndexData({required this.index, this.repeaterId});
}

class _QRepeaterInheritedIndex extends InheritedWidget {
  final QRepeaterIndexData data;

  const _QRepeaterInheritedIndex({
    required this.data,
    required super.child,
  });

  @override
  bool updateShouldNotify(_QRepeaterInheritedIndex oldWidget) {
    return data.index != oldWidget.data.index || data.repeaterId != oldWidget.data.repeaterId;
  }
}
