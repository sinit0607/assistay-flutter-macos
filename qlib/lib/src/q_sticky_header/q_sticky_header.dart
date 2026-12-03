import 'package:flutter/widgets.dart';
import 'package:qlib/qlib.dart';

import 'widgets/sticky_header_widget.dart';

class QStickyHeader extends QStatelessWidget {
  final List<QWidget> children;

  const QStickyHeader({
    super.key,
    super.pseudoState,
    required this.children,
    super.actions,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    if (children.isEmpty) {
      return const SizedBox();
    }

    final headerChild = children.first;
    final sliverChildren = children.sublist(1);

    return StickyHeader(
      header: headerChild,
      content: QFlex(
        pseudoState: QPseudoState(
          normal: activeState
        ),
        children: sliverChildren,
      ),
    );
  }
}
