import 'package:flutter/material.dart';

import '../../../qlib.dart';

class QTabHeader extends QStatelessWidget {
  final List<QWidget> children;

  const QTabHeader({
    super.key,
    this.children = const [],
    super.actions,
    super.pseudoState,
  });

  /// Returns a copy of this header with transparent background and no borders,
  /// so that an animated sliding pill indicator in QTabBar can own the active
  /// background fill (matching React's `delete headerStyle.backgroundColor`).
  QTabHeader copyWithTransparentBackground() {
    return QTabHeader(
      key: key,
      actions: actions,
      pseudoState: QPseudoState(
        normal: (pseudoState?.normal ?? const QPseudoStateStyle()).merge(
          QPseudoStateStyle(
            background: QBackground(
              backgroundType: 'solid',
              bgColor: '#00000000',
            ),
            decoration: QDecoration(),
          ),
        ),
      ),
      children: children,
    );
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final hasExplicitHeight = activeState.dimension?.height != null && activeState.dimension?.height != 'auto';
        final rawWidth = activeState.dimension?.width;
        final isPercentWidth = rawWidth != null && rawWidth.contains('%');
        final hasExplicitWidth = rawWidth != null && rawWidth != 'auto';

        // Inside a Tab, constraints.maxWidth is ALREADY the allocated slot for this tab
        // (e.g. 50% of the bar for 2 tabs). In web CSS, '50%' meant 50% of the header row.
        // In Flutter, the Tab already has that width. So inside the Tab, it fills 100%.
        final String? resolvedWidth = isPercentWidth ? '100%' : activeState.dimension?.width;

        final finalDimension = QDimension(
          height: (!hasExplicitHeight && constraints.maxHeight.isFinite) ? '100%' : activeState.dimension?.height,
          width: (!hasExplicitWidth && constraints.maxWidth.isFinite) ? '100%' : resolvedWidth,
          minWidth: activeState.dimension?.minWidth,
          minHeight: activeState.dimension?.minHeight,
          maxWidth: activeState.dimension?.maxWidth,
          maxHeight: activeState.dimension?.maxHeight,
          overflowType: activeState.dimension?.overflowType,
          scrollType: activeState.dimension?.scrollType,
        );

        return QFlex(
          pseudoState: QPseudoState(
            normal: activeState.merge(QPseudoStateStyle(dimension: finalDimension)),
          ),
          children: children,
        );
      },
    );
  }
}