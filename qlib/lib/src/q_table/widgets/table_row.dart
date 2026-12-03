import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';
import '../q_table_models.dart';
import 'table_cell.dart';

class QTableRowWidget extends QStatelessWidget {
  final QTableRow row;
  final List<QTableColumn> columns;
  final double? parentWidth;

  QTableRowWidget({
    super.key,
    required this.row,
    required this.columns,
    this.parentWidth,
  }) : super(
          actions: row.actions,
          pseudoState: QPseudoState(
            normal: QPseudoStateStyle(
              dimension: row.dimension,
              spacing: row.spacing,
              layout: row.layout,
              position: row.position,
              decoration: row.decoration,
              background: row.background,
            ),
          ),
        );

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QContainer(
      key: key,
      pseudoState: QPseudoState(normal: activeState),
      children: <QWidget>[
        QFlex(
          pseudoState: QPseudoState(
            normal: QPseudoStateStyle(
              layout: QLayout(
                displayType: "flex",
                flex: FlexProp(direction: "horizontal"),
              ),
            ),
          ),
          children: (() {
            final Set<int> usedCellIndices = {};
          
            return columns.asMap().entries.map((entry) {
              final index = entry.key;
            final col = entry.value;

            if (col.isColumnHidden) {
              return QContainer(
                pseudoState: QPseudoState(
                  normal: QPseudoStateStyle(
                    dimension: QDimension(width: "0px", height: "0px"),
                  )
                ),
                children: const <QWidget>[],
              ) as QWidget;
            }

            int cellIndex = -1;
            for (int i = 0; i < row.cells.length; i++) {
              if (usedCellIndices.contains(i)) continue;
              final c = row.cells[i];
              if (c.columnId == col.id || (col.columnKey != null && c.columnId == col.columnKey)) {
                cellIndex = i;
                break;
              }
            }

            if (cellIndex == -1) {
              if (index < row.cells.length && !usedCellIndices.contains(index)) {
                cellIndex = index;
              } else {
                for (int i = 0; i < row.cells.length; i++) {
                  if (!usedCellIndices.contains(i)) {
                    cellIndex = i;
                    break;
                  }
                }
              }
            }

            final cell = cellIndex != -1 ? row.cells[cellIndex] : QTableCell(
              columnId: col.id,
              children: const <QWidget>[],
            );

            if (cellIndex != -1) usedCellIndices.add(cellIndex);

            return QTableCellWidget(
              cell: cell,
              column: col,
              parentWidth: parentWidth,
            ) as QWidget;
          }).toList();
          })(),
        ),
      ],
    );
  }
}
