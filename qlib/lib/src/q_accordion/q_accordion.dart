import 'package:flutter/material.dart';
import '../../qlib.dart';
import '../reusable/q_animations.dart';

class QAccordion extends QStatelessWidget {
  final List<QWidget> headerChildren;
  final List<QWidget> bodyChildren;
  final bool isExpanded;
  final String? accordionId;
  final int? itemIndex;
  final String? itemId;

  const QAccordion({
    super.key,
    required this.headerChildren,
    this.bodyChildren = const [],
    this.isExpanded = false,
    this.accordionId,
    this.itemIndex,
    this.itemId,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QAnimation(
      animation: activeState.animation,
      child: QAccordionItem(
        pseudoState: pseudoState,
        headerChildren: headerChildren,
        bodyChildren: bodyChildren,
        isExpanded: isExpanded,
        accordionId: accordionId,
        itemIndex: itemIndex,
        itemId: itemId,
      ),
    );
  }
}
