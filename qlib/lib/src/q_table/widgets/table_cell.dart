import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';
import '../q_table_models.dart';

class QTableCellWidget extends QStatelessWidget {
  final QTableCell cell;
  final QTableColumn column;
  final double? parentWidth;

  QTableCellWidget({
    super.key,
    required this.cell,
    required this.column,
    this.parentWidth,
  }) : super(
          actions: cell.actions,
          pseudoState: QPseudoState(
            normal: QPseudoStateStyle(
              dimension: cell.dimension,
              spacing: cell.spacing,
              layout: cell.layout,
              position: cell.position,
              decoration: cell.decoration,
              background: cell.background,
            ),
          ),
        );

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    final colWidth = column.getCalculatedWidth(context, parentWidth: parentWidth);

    final effectiveDimension = activeState.dimension?.copyWith(
      width: "${colWidth}px",
    ) ?? QDimension(width: "${colWidth}px");

    return QContainer(
      key: key,
      pseudoState: QPseudoState(
        normal: activeState.merge(
          QPseudoStateStyle(
            dimension: effectiveDimension,
          )
        )
      ),
      children: cell.children,
    );
  }
}
