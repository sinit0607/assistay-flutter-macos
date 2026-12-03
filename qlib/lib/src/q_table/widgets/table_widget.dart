import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';
import '../q_table_models.dart';
import 'table_row.dart';

class TableWidget extends StatefulWidget {
  final List<QTableColumn> columns;
  final List<QTableRow> rows;
  final double? parentWidth;
  final QColumnHeaders? headerWidget;
  final QTableRows? bodyWidget;

  const TableWidget({
    super.key,
    required this.columns,
    required this.rows,
    this.parentWidth,
    this.headerWidget,
    this.bodyWidget,
  });

  @override
  State<TableWidget> createState() => _TableWidgetState();
}

class _TableWidgetState extends State<TableWidget> {
  final ScrollController _horizontalController = ScrollController();

  @override
  void dispose() {
    _horizontalController.dispose();
    super.dispose();
  }

  Widget _buildHeader(BuildContext context) {
    final header = widget.headerWidget;
    if (header == null) return const SizedBox.shrink();

    return QContainer(
      key: header.key,
      pseudoState: header.pseudoState,
      actions: header.actions,
      children: <QWidget>[
        QFlex(
          pseudoState: QPseudoState(
            normal: QPseudoStateStyle(
              layout: QLayout(
                displayType: "flex",
                flex: FlexProp(
                  direction: "horizontal",
                  crossAxisAlignment: "stretch",
                ),
              ),
            )
          ),
          children: widget.columns.map((col) {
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

            final colWidth = col.getCalculatedWidth(context, parentWidth: widget.parentWidth);
            final effectiveDimension = col.dimension?.copyWith(
              width: "${colWidth}px",
              height: "100%",
            ) ?? QDimension(width: "${colWidth}px", height: "100%");

            return QContainer(
              key: col.key,
              pseudoState: QPseudoState(
                normal: QPseudoStateStyle(
                  dimension: effectiveDimension,
                  spacing: col.spacing,
                  layout: col.layout ?? QLayout(
                    displayType: "flex",
                    flex: FlexProp(
                      mainAxisAlignment: "center",
                      crossAxisAlignment: "center",
                    ),
                  ),
                  position: col.position,
                  decoration: col.decoration,
                  background: col.background,
                ),
              ),
              actions: col.actions,
              children: col.children != null && col.children!.isNotEmpty
                  ? col.children!
                  : <QWidget>[
                      QText(
                        pseudoState: QPseudoState(
                          normal: QPseudoStateStyle(
                            content: col.title ?? '',
                            textStyle: col.textStyle,
                          ),
                        ),
                      ),
                    ],
            ) as QWidget;
          }).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    double totalWidth = 0;
    for (var col in widget.columns) {
      totalWidth += col.getCalculatedWidth(context, parentWidth: widget.parentWidth);
    }

    final body = widget.bodyWidget;

    return SingleChildScrollView(
      controller: _horizontalController,
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: totalWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.headerWidget != null)
              SizedBox(
                height: getSizeValue(widget.headerWidget?.pseudoState?.normal?.dimension?.height, context: context) ?? 50.0,
                child: _buildHeader(context),
              ),
            if (body != null)
              QContainer(
                key: body.key,
                pseudoState: body.pseudoState,
                actions: body.actions,
                children: widget.rows.map((row) {
                  return QTableRowWidget(
                    row: row,
                    columns: widget.columns,
                    parentWidth: widget.parentWidth,
                  ) as QWidget;
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }
}
