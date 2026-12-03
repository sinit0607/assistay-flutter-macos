import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';

QLayout _withCenteredDefaults(QLayout? layout) {
  final flex = layout?.flex;

  return QLayout(
    displayType: layout?.displayType,
    visibility: layout?.visibility,
    grid: layout?.grid,
    cursor: layout?.cursor,
    flex: FlexProp(
      direction: flex?.direction,
      mainAxisAlignment: flex?.mainAxisAlignment ?? 'start',
      crossAxisAlignment: flex?.crossAxisAlignment ?? 'start',
      alignContent: flex?.alignContent,
      columnGap: flex?.columnGap,
      rowGap: flex?.rowGap,
      flexWrap: flex?.flexWrap,
      flexWrapTitle: flex?.flexWrapTitle,
      flexChildSizingType: flex?.flexChildSizingType,
      flexChildGrow: flex?.flexChildGrow?.toString(),
      flexChildShrink: flex?.flexChildShrink?.toString(),
      flexChildAlign: flex?.flexChildAlign,
      flexChildOrder: flex?.flexChildOrder,
      flexChildBasis: flex?.flexChildBasis,
    ),
  );
}

class QTabBody extends QStatelessWidget {
  final List<QWidget> children;

  const QTabBody({
    super.key,
    required this.children,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    final dim = activeState.dimension;
    final updatedDimension = dim?.copyWith(
      height: 'auto',
      minHeight: (dim.minHeight != null && dim.minHeight != 'auto')
          ? dim.minHeight
          : (dim.height != null && dim.height != 'auto' ? dim.height : '0px'),
    );

    return ClipRect(
      child: QFlex(
        pseudoState: QPseudoState(
          normal: activeState.merge(QPseudoStateStyle(
            layout: _withCenteredDefaults(activeState.layout),
            dimension: updatedDimension,
          )),
        ),
        children: children,
      ),
    );
  }
}
