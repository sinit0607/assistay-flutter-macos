import 'package:flutter/material.dart';

import '../../qlib.dart';

class WrapLayout extends StatelessWidget {
  final QLayout? layout;
  final List<QWidget> children;
  final BoxConstraints constraints;

  const WrapLayout({
    super.key,
    required this.layout,
    required this.children,
    required this.constraints,
  });

  @override
  Widget build(BuildContext context) {
    final (textDirection, verticalDirection) = getWrapTextVerticalDirection(
      layout?.flex?.flexWrapTitle,
      layout?.flex?.flexWrap,
    );

    final rowGap = getSizeValue(
      layout?.flex?.rowGap,
      context: context,
      parentSize: constraints.maxWidth,
    );

    final columnGap = getSizeValue(
      layout?.flex?.columnGap,
      context: context,
      parentSize: constraints.maxHeight,
    );

    var childList = children
        .map(
          (e) => QWrapper(
        pseudoState: e.pseudoState,
        actions: e.actions,
        child: ConstrainedBox(
          constraints: BoxConstraints(
              maxHeight: constraints.maxHeight,
              maxWidth: constraints.maxWidth),
          child: e,
        ),
      ),
    )
        .toList();

    final wrapDir = getWrapDirection(layout?.flex?.flexWrapTitle);
    final isHorizontal = wrapDir == Axis.horizontal;
    final mainSpacing = isHorizontal ? (columnGap ?? rowGap ?? 0.0) : (rowGap ?? columnGap ?? 0.0);
    final crossSpacing = isHorizontal ? (rowGap ?? columnGap ?? 0.0) : (columnGap ?? rowGap ?? 0.0);

    return Wrap(
      direction: wrapDir,
      textDirection: textDirection,
      verticalDirection: verticalDirection,
      alignment: getWrapAlignment(layout?.flex?.mainAxisAlignment),
      runAlignment: getWrapAlignment(
        layout?.flex?.alignContent ?? layout?.flex?.crossAxisAlignment,
      ),
      crossAxisAlignment: getWrapCrossAlignment(
        layout?.flex?.crossAxisAlignment,
      ),
      spacing: mainSpacing,
      runSpacing: crossSpacing,
      children: childList,
    );
  }
}
