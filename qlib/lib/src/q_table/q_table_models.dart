import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';

class QTableColumn {
  final Key? key;
  final String id;
  final String? title;
  final bool isColumnHidden;
  final String? columnKey;
  final QTextStyle? textStyle;
  final QDimension? dimension;
  final QSpacing? spacing;
  final QLayout? layout;
  final QPosition? position;
  final QDecoration? decoration;
  final QBackground? background;
  final QActions? actions;
  final List<QWidget>? children;

  QTableColumn({
    this.key,
    required this.id,
    this.title,
    this.isColumnHidden = false,
    this.columnKey,
    this.textStyle,
    this.dimension,
    this.spacing,
    this.layout,
    this.position,
    this.decoration,
    this.background,
    this.actions,
    this.children,
  });

  double getCalculatedWidth(BuildContext context, {double? parentWidth}) {
    if (isColumnHidden) return 0;
    return getSizeValue(dimension?.width, context: context, parentSize: parentWidth ?? 0) ?? 150.0;
  }
}

class QTableRow {
  final Key? key;
  final List<QTableCell> cells;
  final QDimension? dimension;
  final QSpacing? spacing;
  final QLayout? layout;
  final QPosition? position;
  final QDecoration? decoration;
  final QBackground? background;
  final QActions? actions;

  QTableRow({
    this.key,
    required this.cells,
    this.dimension,
    this.spacing,
    this.layout,
    this.position,
    this.decoration,
    this.background,
    this.actions,
  });
}

class QTableCell {
  final Key? key;
  final String columnId;
  final List<QWidget> children;
  final QDimension? dimension;
  final QSpacing? spacing;
  final QLayout? layout;
  final QPosition? position;
  final QDecoration? decoration;
  final QBackground? background;
  final QActions? actions;

  QTableCell({
    this.key,
    required this.columnId,
    required this.children,
    this.dimension,
    this.spacing,
    this.layout,
    this.position,
    this.decoration,
    this.background,
    this.actions,
  });
}
