import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';

class QHeaderBar extends QStatelessWidget {
  final String? widgetId;
  final List<QWidget> children;

  const QHeaderBar({
    super.key,
    super.pseudoState,
    this.widgetId,
    required this.children,
    super.actions,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QFlex(
      pseudoState: QPseudoState(
        normal: activeState
      ),
      children: children,
    );
  }
}
