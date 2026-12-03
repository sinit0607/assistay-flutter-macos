import 'package:flutter/material.dart';
import 'package:qlib/src/reusable/q_animations.dart';
import 'utils/q_widget.dart';
import 'package:qlib/src/reusable/q_fixed.dart';
import 'utils/q_widget_utils.dart';

class QStack extends QStatelessWidget {
  final List<QWidget> children;

  const QStack({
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
          final width = getSizeValue(
            activeState.dimension?.width,
            context: context,
            parentSize: constraints.maxWidth,
          );
          final height = getSizeValue(
            activeState.dimension?.height,
            context: context,
            parentSize: constraints.maxHeight,
          );

          final (normal, absolute, fixed) = splitChildrenByType(children);
          final scrollableChildren = [...normal, ...absolute];

          final resolvedMinHeight = (height != null && activeState.dimension?.minHeight != null)
              ? ((getSizeValue(activeState.dimension?.minHeight, context: context) ?? 0.0) > height
                  ? null
                  : activeState.dimension?.minHeight)
              : activeState.dimension?.minHeight;
          final resolvedMinWidth = (width != null && activeState.dimension?.minWidth != null)
              ? ((getSizeValue(activeState.dimension?.minWidth, context: context) ?? 0.0) > width
                  ? null
                  : activeState.dimension?.minWidth)
              : activeState.dimension?.minWidth;

          Widget scrollableContent = Container(
            width: width,
            height: height,
            constraints: getConstraints(
              minHeight: resolvedMinHeight,
              maxHeight: activeState.dimension?.maxHeight,
              minWidth: resolvedMinWidth,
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
              child: Stack(
                clipBehavior: Clip.none,
                children: scrollableChildren
                    .map(
                      (child) => Positioned(
                    top: getSizeValue(child.pseudoState?.normal?.position?.top, context: context),
                    right: getSizeValue(
                      child.pseudoState?.normal?.position?.right,
                      context: context,
                    ),
                    bottom: getSizeValue(
                      child.pseudoState?.normal?.position?.bottom,
                      context: context,
                    ),
                    left: getSizeValue(
                      child.pseudoState?.normal?.position?.left,
                      context: context,
                    ),
                    child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: width ?? constraints.maxWidth,
                          maxHeight: height ?? constraints.maxHeight,
                        ),
                        child: child),
                  ),
                )
                    .toList(),
              ),
            ),
          );

          if (fixed.isEmpty) {
            return scrollableContent;
          }

          return Stack(
            clipBehavior: Clip.none,
            children: [
              scrollableContent,
              ...fixed.map((child) => QFixed(child: child)),
            ],
          );
        },
      ),
    );
  }
}
