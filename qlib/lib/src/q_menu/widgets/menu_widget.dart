  import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';

import '../../reusable/q_animations.dart';

class MenuWidget extends QStatelessWidget {
  final List<QWidget> children;

  const MenuWidget({
    super.key,
    required this.children,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            width: getSizeValue(
              activeState.dimension?.width,
              context: context,
              parentSize: constraints.maxWidth,
            ),
            height: getSizeValue(
              activeState.dimension?.height,
              context: context,
              parentSize: constraints.maxHeight,
            ),
            constraints: getConstraints(
              minHeight: activeState.dimension?.minHeight,
              maxHeight: activeState.dimension?.maxHeight,
              minWidth: activeState.dimension?.minWidth,
              maxWidth: activeState.dimension?.maxWidth,
              context: context,
              constraints: constraints,
            ),
            padding: getPadding(
              paddingLeft: activeState.spacing?.paddingLeft,
              paddingRight: activeState.spacing?.paddingRight,
              paddingTop: activeState.spacing?.paddingTop,
              paddingBottom: activeState.spacing?.paddingBottom,
              context: context,
            ),
            margin: getMargin(
              marginLeft: activeState.spacing?.marginLeft,
              marginRight: activeState.spacing?.marginRight,
              marginTop: activeState.spacing?.marginTop,
              marginBottom: activeState.spacing?.marginBottom,
              context: context,
            ),
            decoration: getDecoration(
              dimension: activeState.dimension,
              background: activeState.background,
              decoration: activeState.decoration,
              context: context,
            ),
            child: applyOverflowScroll(
              overflowType: activeState.dimension?.overflowType,
              scrollType: activeState.dimension?.scrollType,
              child: _buildLayout(context, constraints, activeState),
            ),
          );
        },
      ),
    );
  }

  static bool _isExplicitSize(String? size) {
    if (size == null) return false;
    final v = size.trim().toLowerCase();
    return v.isNotEmpty &&
        v != 'auto' &&
        v != 'fit-content' &&
        v != 'max-content' &&
        v != 'min-content';
  }

  Widget _buildLayout(BuildContext context, BoxConstraints constraints, QPseudoStateStyle activeState) {
    final innerConstraints = getInnerConstraints(constraints, activeState.spacing, activeState.decoration, activeState.layout, children.length, context);
    final (normalChildren, positionedChildren) = splitChildren(children);

    final direction = getDirection(activeState.layout?.flex?.direction);

    final hasExplicitW = _isExplicitSize(activeState.dimension?.width);
    final hasExplicitH = _isExplicitSize(activeState.dimension?.height);
    final isExplicitMain = direction == Axis.horizontal ? hasExplicitW : hasExplicitH;

    final rowGap = getSizeValue(
      activeState.layout?.flex?.rowGap,
      context: context,
      parentSize: constraints.maxWidth,
    );
    final columnGap = getSizeValue(
      activeState.layout?.flex?.columnGap,
      context: context,
      parentSize: constraints.maxHeight,
    );
    final gap = getFlexGap(rowGap, columnGap, direction);

    var childList = normalChildren
        .map(
          (e) => QWrapper(
            pseudoState: e.pseudoState,
            actions: e.actions,
            child: e,
          ),
        )
        .toList();

    Widget baseLayout;
    if (direction == Axis.vertical) {
      baseLayout = Column(
        crossAxisAlignment:
            getCrossAxisAlignment(activeState.layout?.flex?.crossAxisAlignment),
        mainAxisAlignment:
            getMainAxisAlignment(activeState.layout?.flex?.mainAxisAlignment),
        mainAxisSize: isExplicitMain ? MainAxisSize.max : MainAxisSize.min,
        spacing: gap ?? 0.0,
        children: childList,
      );
    } else {
      baseLayout = Row(
        crossAxisAlignment:
            getCrossAxisAlignment(activeState.layout?.flex?.crossAxisAlignment),
        mainAxisAlignment:
            getMainAxisAlignment(activeState.layout?.flex?.mainAxisAlignment),
        mainAxisSize: isExplicitMain ? MainAxisSize.max : MainAxisSize.min,
        spacing: gap ?? 0.0,
        children: childList,
      );
    }

    return buildStackLayout(
      context: context,
      baseLayout: baseLayout,
      positionedChildren: positionedChildren,
      innerConstraints: innerConstraints,
    );
  }
}
