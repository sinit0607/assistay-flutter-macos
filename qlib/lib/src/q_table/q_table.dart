import 'package:flutter/material.dart';
import '../../qlib.dart';
import 'q_table_models.dart';
import 'widgets/table_widget.dart';

class QTable extends QStatelessWidget {
  final List<QWidget> children;

  const QTable({
    super.key,
    required this.children,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    // Find QColumnHeaders and QTableRows in children
    final header = children.whereType<QColumnHeaders>().firstOrNull;
    final body = children.whereType<QTableRows>().firstOrNull;

    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tableWidth = getSizeValue(activeState.dimension?.width, context: context, parentSize: constraints.maxWidth);
          
          return Container(
            width: tableWidth,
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
            child: TableWidget(
              columns: header?.columns ?? [],
              rows: body?.rows ?? [],
              parentWidth: tableWidth ?? constraints.maxWidth,
              headerWidget: header,
              bodyWidget: body,
            ),
          );
        },
      ),
    );
  }
}

class QColumnHeaders extends QStatelessWidget {
  final List<QTableColumn> columns;

  const QColumnHeaders({
    super.key,
    required this.columns,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) => const SizedBox.shrink(); // Handled by TableWidget
}

class QTableRows extends QStatelessWidget {
  final List<QTableRow> rows;

  const QTableRows({
    super.key,
    required this.rows,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) => const SizedBox.shrink(); // Handled by TableWidget
}
