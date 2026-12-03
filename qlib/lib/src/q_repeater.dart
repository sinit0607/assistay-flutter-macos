import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';

class QRepeater extends QStatelessWidget {
  final int itemCount;
  final QWidget Function(BuildContext context, int index) itemBuilder;
  final String? repeaterId;

  const QRepeater({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.repeaterId,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    List<QWidget> flexChildren = List.generate(itemCount, (index) {
      return QRepeaterIndex(
        index: index,
        repeaterId: repeaterId,
        child: itemBuilder(context, index),
      );
    });
    return QFlex(
      pseudoState: QPseudoState(
        normal: activeState
      ),
      children: flexChildren,
    );
  }
}

