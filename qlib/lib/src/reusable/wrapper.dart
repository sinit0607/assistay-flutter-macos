import 'package:flutter/material.dart';

import '../../qlib.dart';

class QWrapper extends QStatelessWidget {
  final Widget child;

  const QWrapper({
    super.key,
    required this.child,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return child;
  }
}
