import 'package:flutter/material.dart' hide Decoration;
import 'package:qlib/qlib.dart';
import 'package:qlib/src/reusable/q_animations.dart';

class QButton extends QStatelessWidget {
  final VoidCallback? onPressed;
  // Removed legacy text styling fields

  const QButton({
    super.key,
    this.onPressed,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isPercentWidth = activeState.dimension?.width?.trim().endsWith('%') ?? false;
          final isPercentHeight = activeState.dimension?.height?.trim().endsWith('%') ?? false;

          final width = isPercentWidth && constraints.hasTightWidth
              ? constraints.maxWidth
              : getSizeValue(
                  activeState.dimension?.width,
                  context: context,
                  parentSize: constraints.maxWidth,
                );
          final height = isPercentHeight && constraints.hasTightHeight
              ? constraints.maxHeight
              : getSizeValue(
                  activeState.dimension?.height,
                  context: context,
                  parentSize: constraints.maxHeight,
                );

          final effectiveOnTap = onPressed ?? actions?.onClick;
          final content = Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    alignment: activeState.textStyle?.textAlign != null ? getAlignment(activeState.textStyle!.textAlign) : Alignment.center,
                    width: width,
                    height: height,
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
                    child: QText(
                      pseudoState: QPseudoState(normal: QPseudoStateStyle(
                        textStyle: activeState.textStyle,
                        content: activeState.content,
                      )),
                    ),
                  ),
                ],
              ),
            ],
          );

          if (effectiveOnTap == null) {
            return content;
          }

          return InkWell(
            hoverColor: Colors.transparent,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            focusColor: Colors.transparent,
            onTap: () {
              QDrawerScope.maybeOf(context)?.onClose();
              effectiveOnTap();
            },
            mouseCursor: getMouseCursor(activeState.cursor ?? "pointer"),
            child: content,
          );
        },
      ),
    );
  }
}
