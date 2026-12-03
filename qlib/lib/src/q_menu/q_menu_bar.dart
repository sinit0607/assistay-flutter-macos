import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';
import 'package:qlib/src/q_menu/widgets/menu_widget.dart';
import '../reusable/q_animations.dart';

class QMenuBar extends QStatelessWidget {
  final String? widgetId;
  final List<QWidget> children;

  const QMenuBar({
    super.key,
    super.pseudoState,
    this.widgetId,
    required this.children,
    super.actions,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QAnimation(
      animation: activeState.animation,
      child: MenuWidget(
        pseudoState: QPseudoState(
          normal: activeState
        ),
        children: children,
      ),
    );
  }
}