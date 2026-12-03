import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';

class QBottomMenu extends QStatelessWidget {
  final String? widgetId;
  final List<QWidget> children;

  const QBottomMenu({
    super.key,
    super.pseudoState,
    this.widgetId,
    super.actions,
    required this.children,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QFlex(
      pseudoState: QPseudoState(
        normal: activeState,
      ),
      children: children,
    );
  }
}
