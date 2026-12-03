import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';
import 'package:qlib/src/reusable/q_animations.dart';

class QFloatingButton extends QStatelessWidget {
  final VoidCallback? onPressed;
  final String iconUrl;
  final String? iconColor;
  final QDimension? iconDimension;
  final QDecoration? iconDecoration;

  const QFloatingButton({
    super.key,
    this.onPressed,
    required this.iconUrl,
    this.iconColor,
    super.actions,
    super.pseudoState,
    this.iconDimension,
    this.iconDecoration,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return InkWell(
            hoverColor: Colors.transparent,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            focusColor: Colors.transparent,
            onTap: onPressed,
            child: Container(
              width: getSizeValue(activeState.dimension?.width, context: context, parentSize: constraints.maxWidth),
              height: getSizeValue(activeState.dimension?.height, context: context, parentSize: constraints.maxHeight),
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
              child: QImage(
                pseudoState: QPseudoState(
                  normal: QPseudoStateStyle(
                    animation: activeState.animation,
                    dimension: iconDimension,
                    decoration: iconDecoration,
                    background: QBackground(bgColor: iconColor),
                  )
                ),
                imageUrl: iconUrl,
              ),
            ),
          );
        },
      ),
    );
  }
}
