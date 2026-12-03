import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../qlib.dart';

class GridLayout extends StatelessWidget {
  final QLayout? layout;
  final List<QWidget> children;
  final BoxConstraints constraints;

  const GridLayout({
    super.key,
    required this.layout,
    required this.children,
    required this.constraints,
  });

  @override
  Widget build(BuildContext context) {
    final grid = layout?.grid;
    final columnCount = getInt(grid?.columnCount) ?? 1;
    final rowCount = getInt(grid?.rowCount) ?? 1;
    final columnGap = getSizeValue(grid?.hSpace, context: context) ??
        getSizeValue(layout?.flex?.columnGap, context: context) ??
        0.0;
    final rowGap = getSizeValue(grid?.vSpace, context: context) ??
        getSizeValue(layout?.flex?.rowGap, context: context) ??
        0.0;

    final direction = getDirection(
      grid?.gridDirection?.toLowerCase() ?? 'horizontal',
    );
    final isColumnFlow = direction == Axis.vertical;

    final gridJustifyContent =
        grid?.justifyContent?.toLowerCase() ??
            grid?.gridColumnAlignment?.toLowerCase() ??
            'stretch';
    final gridAlignContent =
        grid?.alignContent?.toLowerCase() ??
            grid?.gridRowAlignment?.toLowerCase() ??
            'start';
    final gridJustifyItems = grid?.justifyItems?.toLowerCase() ??
        grid?.gridColumnAlignment?.toLowerCase() ??
        grid?.justifyContent?.toLowerCase() ??
        'stretch';
    final gridAlignItems = grid?.alignItems?.toLowerCase() ??
        grid?.gridRowAlignment?.toLowerCase() ??
        grid?.alignContent?.toLowerCase() ??
        'stretch';
    const childAspectRatio = 1.0;

    return _buildCustomGrid(
      children: children,
      columnCount: columnCount,
      rowCount: rowCount,
      columnGap: columnGap,
      rowGap: rowGap,
      isColumnFlow: isColumnFlow,
      childAspectRatio: childAspectRatio,
      gridJustifyContent: gridJustifyContent,
      gridAlignContent: gridAlignContent,
      gridJustifyItems: gridJustifyItems,
      gridAlignItems: gridAlignItems,
    );
  }

  Widget _buildCustomGrid({
    required List<QWidget> children,
    required int columnCount,
    required int rowCount,
    required double columnGap,
    required double rowGap,
    required bool isColumnFlow,
    required double childAspectRatio,
    required String gridJustifyContent,
    required String gridAlignContent,
    required String gridJustifyItems,
    required String gridAlignItems,
  }) {
    final gridItems = <GridItem>[];
    final occupiedCells = <String>{};

    List<QWidget> sortedChildren = List.from(children);
    sortedChildren.sort((a, b) {
      final orderA = getFlexChildOrder(a.pseudoState?.normal?.layout?.flex?.flexChildOrder);
      final orderB = getFlexChildOrder(b.pseudoState?.normal?.layout?.flex?.flexChildOrder);
      return orderA.compareTo(orderB);
    });

    final hasManualPositions = sortedChildren.any((c) => _hasManualPosition(c.pseudoState?.normal?.layout?.grid));
    final hasCustomSpans = sortedChildren.any((c) {
      final g = c.pseudoState?.normal?.layout?.grid;
      final cs = getInt(g?.columnCount) ?? 1;
      final rs = getInt(g?.rowCount) ?? 1;
      return cs > 1 || rs > 1;
    });

    if (!isColumnFlow && !hasManualPositions && !hasCustomSpans && columnCount > 0) {
      // Standard grid: render as Column of Rows so each row sizes naturally to child content
      final rows = <Widget>[];
      for (int i = 0; i < sortedChildren.length; i += columnCount) {
        if (i > 0 && rowGap > 0) {
          rows.add(SizedBox(height: rowGap));
        }
        final rowWidgets = <Widget>[];
        for (int col = 0; col < columnCount; col++) {
          final index = i + col;
          if (col > 0 && columnGap > 0) {
            rowWidgets.add(SizedBox(width: columnGap));
          }
          if (index < sortedChildren.length) {
            rowWidgets.add(
              Expanded(
                child: QWrapper(
                  pseudoState: sortedChildren[index].pseudoState,
                  actions: sortedChildren[index].actions,
                  child: sortedChildren[index],
                ),
              ),
            );
          } else {
            rowWidgets.add(const Expanded(child: SizedBox.shrink()));
          }
        }
        rows.add(
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: rowWidgets,
          ),
        );
      }
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: rows,
      );
    }

    final autoPositionChildren = <QWidget>[];

    for (final child in sortedChildren) {
      final childGrid = child.pseudoState?.normal?.layout?.grid;

      if (_hasManualPosition(childGrid)) {
        final gridItem = _createManualGridItem(child, columnCount, rowCount);
        if (gridItem != null) {
          gridItems.add(gridItem);
          _markCellsOccupied(gridItem, occupiedCells);
        }
      } else {
        autoPositionChildren.add(child);
      }
    }

    _autoPositionChildren(
      autoPositionChildren,
      gridItems,
      occupiedCells,
      columnCount,
      rowCount,
      isColumnFlow,
    );

    return _buildGridWidget(
      gridItems: gridItems,
      columnCount: columnCount,
      rowCount: rowCount,
      columnGap: columnGap,
      rowGap: rowGap,
      childAspectRatio: childAspectRatio,
      gridJustifyContent: gridJustifyContent,
      gridAlignContent: gridAlignContent,
      gridJustifyItems: gridJustifyItems,
      gridAlignItems: gridAlignItems,
      isColumnFlow: isColumnFlow,
    );
  }

  Widget _buildGridWidget({
    required List<GridItem> gridItems,
    required int columnCount,
    required int rowCount,
    required double columnGap,
    required double rowGap,
    required double childAspectRatio,
    required String gridJustifyContent,
    required String gridAlignContent,
    required String gridJustifyItems,
    required String gridAlignItems,
    required bool isColumnFlow,
  }) {
    int maxColumn = columnCount;
    int maxRow = rowCount;

    for (final gridItem in gridItems) {
      final itemMaxColumn = gridItem.columnStart + gridItem.columnSpan;
      final itemMaxRow = gridItem.rowStart + gridItem.rowSpan;
      maxColumn = math.max(maxColumn, itemMaxColumn);
      maxRow = math.max(maxRow, itemMaxRow);
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final margin = EdgeInsets.zero;
        final totalHorizontalMargin = margin.left + margin.right;
        final totalVerticalMargin = margin.top + margin.bottom;

        final double effectiveGridWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 1000.0;

        final maxAvailableWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth - totalHorizontalMargin
            : effectiveGridWidth - totalHorizontalMargin;

        final maxAvailableHeight = constraints.maxHeight.isFinite
            ? constraints.maxHeight - totalVerticalMargin
            : null;

        final GridDimensions dimensions = _calculateGridDimensions(
          context: context,
          maxColumn: maxColumn,
          maxRow: maxRow,
          columnGap: columnGap,
          rowGap: rowGap,
          childAspectRatio: childAspectRatio,
          maxAvailableWidth: maxAvailableWidth,
          parentWidth: maxAvailableWidth,
          parentHeight: maxAvailableHeight,
          gridJustifyContent: gridJustifyContent,
          gridAlignContent: gridAlignContent,
          requestedRowCount: rowCount,
          gridItems: gridItems,
          isColumnFlow: isColumnFlow,
        );

        return Container(
          margin: margin,
          child: SingleChildScrollView(
            scrollDirection: isColumnFlow ? Axis.horizontal : Axis.vertical,
            child: SizedBox(
              width: math.max(dimensions.containerWidth, maxAvailableWidth),
              height: math.max(
                dimensions.containerHeight,
                maxAvailableHeight ?? dimensions.containerHeight,
              ),
              child: Align(
                alignment: dimensions.gridAlignment,
                child: SizedBox(
                  width: dimensions.containerWidth,
                  height: dimensions.containerHeight,
                  child: Stack(
                    children: [
                      ...gridItems.map(
                            (gridItem) => _buildPositionedGridItem(
                          gridItem: gridItem,
                          cellWidth: dimensions.cellWidth,
                          rowHeights: dimensions.rowHeights,
                          columnGap: dimensions.adjustedColumnGap,
                          rowGap: dimensions.adjustedRowGap,
                          gridJustifyItems: gridJustifyItems,
                          gridAlignItems: gridAlignItems,
                          horizontalOffset: dimensions.horizontalOffset,
                          verticalOffset: dimensions.verticalOffset,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPositionedGridItem({
    required GridItem gridItem,
    required double cellWidth,
    required Map<int, double> rowHeights,
    required double columnGap,
    required double rowGap,
    required String gridJustifyItems,
    required String gridAlignItems,
    required double horizontalOffset,
    required double verticalOffset,
  }) {
    final childGrid = gridItem.child.pseudoState?.normal?.layout?.grid;

    final left =
        gridItem.columnStart * (cellWidth + columnGap) + horizontalOffset;

    double top = verticalOffset;
    for (int row = 0; row < gridItem.rowStart; row++) {
      top += (rowHeights[row] ?? (cellWidth / 1.0)) + rowGap;
    }

    final width =
        (gridItem.columnSpan * cellWidth) +
            ((gridItem.columnSpan - 1) * columnGap);

    double height = 0.0;
    for (
    int row = gridItem.rowStart;
    row < gridItem.rowStart + gridItem.rowSpan;
    row++
    ) {
      height += (rowHeights[row] ?? (cellWidth / 1.0));
      if (row < gridItem.rowStart + gridItem.rowSpan - 1) {
        height += rowGap;
      }
    }

    final childJustifySelf =
        childGrid?.justifySelf?.toLowerCase() ?? gridJustifyItems;
    final childAlignSelf =
        childGrid?.alignSelf?.toLowerCase() ?? gridAlignItems;

    return Positioned(
      left: left,
      top: top,
      width: width,
      height: height,
      child: _applyGridItemAlignment(
        child: gridItem.child,
        width: width,
        height: height,
        justifySelf: childJustifySelf,
        alignSelf: childAlignSelf,
      ),
    );
  }

  Widget _applyGridItemAlignment({
    required QWidget child,
    required double width,
    required double height,
    required String justifySelf,
    required String alignSelf,
  }) {
    final alignment = _getGridItemAlignment(justifySelf, alignSelf);

    Widget wrappedChild = QWrapper(
      pseudoState: child.pseudoState,
      actions: child.actions,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: width,
          maxHeight: height,
        ),
        child: child,
      ),
    );

    final hasWidth =
        child.pseudoState?.normal?.dimension?.width != null && child.pseudoState?.normal?.dimension?.width != 'auto';
    final hasHeight =
        child.pseudoState?.normal?.dimension?.height != null && child.pseudoState?.normal?.dimension?.height != 'auto';

    final bool shouldStretchJustify = justifySelf == 'stretch' && !hasWidth;
    final bool shouldStretchAlign = alignSelf == 'stretch' && !hasHeight;

    if (shouldStretchJustify && shouldStretchAlign) {
      return SizedBox.expand(child: wrappedChild);
    } else if (shouldStretchJustify) {
      return Align(
        alignment: alignment,
        child: SizedBox(width: double.infinity, child: wrappedChild),
      );
    } else if (shouldStretchAlign) {
      return Align(
        alignment: alignment,
        child: SizedBox(height: double.infinity, child: wrappedChild),
      );
    } else {
      return Align(alignment: alignment, child: wrappedChild);
    }
  }

  GridDimensions _calculateGridDimensions({
    required BuildContext context,
    required int maxColumn,
    required int maxRow,
    required double columnGap,
    required double rowGap,
    required double childAspectRatio,
    required double maxAvailableWidth,
    required double parentWidth,
    required double? parentHeight,
    required String gridJustifyContent,
    required String gridAlignContent,
    required int requestedRowCount,
    required List<GridItem> gridItems,
    required bool isColumnFlow,
  }) {
    if (isColumnFlow) {
      double effectiveParentHeight = parentHeight ?? 0.0;
      if (effectiveParentHeight == 0) {
         effectiveParentHeight = 600.0; // Fallback
      }

      final totalGapHeight = rowGap * (math.max(requestedRowCount, maxRow) - 1);
      final availableHeightForCells = effectiveParentHeight - totalGapHeight;
      final rowsToUse = math.max(requestedRowCount, maxRow);
      double cellHeight = availableHeightForCells / rowsToUse;
      if (cellHeight < 0) cellHeight = 0;
      double cellWidth = cellHeight * childAspectRatio;
      final colsToUse = maxColumn;
      var containerWidth = (cellWidth * colsToUse) + (columnGap * (colsToUse - 1));
       final rowHeights = _getMaxRowHeights(
        context,
        gridItems,
        childAspectRatio,
        cellWidth,
        rowsToUse,
      );
       
      double totalHeight = 0.0;
      for (int i=0; i<rowsToUse; i++) {
        totalHeight += (rowHeights[i] ?? cellHeight);
        if (i < rowsToUse - 1) totalHeight += rowGap;
      }

      double adjustedColumnGap = columnGap;
      double adjustedRowGap = rowGap; // Not changing row gap in horizontal alignment logic usually
      double horizontalOffset = 0.0;
      double verticalOffset = 0.0;

      final extraWidth = parentWidth - containerWidth;
      
      switch (gridJustifyContent.toLowerCase()) {
        case 'stretch':
          if (extraWidth > 0) {
            // Stretch width: Recalculate cellWidth to fill parent width
            // cellWidth * cols + gap * (cols - 1) = parentWidth
            // cellWidth * cols = parentWidth - gap * (cols - 1)
            // cellWidth = (parentWidth - gap * (cols - 1)) / cols
            
            if (colsToUse > 0) {
               cellWidth = (parentWidth - (columnGap * (colsToUse - 1))) / colsToUse;
               if (cellWidth < 0) cellWidth = 0;
               
               // We need to re-run _getMaxRowHeights because cellWidth changed
               // which might affect minHeight calculation if it depends on width/aspectRatio
               
               final updatedRowHeights = _getMaxRowHeights(
                context,
                gridItems,
                childAspectRatio,
                cellWidth,
                rowsToUse,
              );
              rowHeights.clear();
              rowHeights.addAll(updatedRowHeights);
              
              // effective height might start to differ from our forced cellHeight if content pushes it?
              // For now, let's assume we keep the strict row alignment.
              
              containerWidth = parentWidth;
            }
          }
          break;
        case 'spacebetween':
          if (colsToUse > 1 && extraWidth > 0) {
            adjustedColumnGap = extraWidth / (colsToUse - 1) + columnGap;
            containerWidth = parentWidth;
          }
          break;
        case 'spacearound':
          if (colsToUse > 0 && extraWidth > 0) {
            final spacePerColumn = extraWidth / colsToUse;
            adjustedColumnGap = columnGap + spacePerColumn;
            horizontalOffset = spacePerColumn / 2;
            containerWidth = parentWidth;
          }
          break;
        case 'spaceevenly':
          if (colsToUse > 0 && extraWidth > 0) {
            final totalSpaces = colsToUse + 1;
            final spaceSize = extraWidth / totalSpaces;
            adjustedColumnGap = columnGap + spaceSize;
            horizontalOffset = spaceSize;
            containerWidth = parentWidth;
          }
          break;
        case 'center':
          if (extraWidth > 0) {
            horizontalOffset = extraWidth / 2;
            containerWidth = parentWidth;
          }
          break;
        case 'end':
          if (extraWidth > 0) {
            horizontalOffset = extraWidth;
            containerWidth = parentWidth;
          }
          break;
      }
      
      return GridDimensions(
        cellWidth: cellWidth,
        cellHeight: null,
        rowHeights: rowHeights,
        adjustedColumnGap: adjustedColumnGap,
        adjustedRowGap: adjustedRowGap,
        horizontalOffset: horizontalOffset,
        verticalOffset: verticalOffset,
        containerWidth: containerWidth,
        containerHeight: totalHeight,
        parentWidth: parentWidth, 
        gridAlignment: Alignment.topLeft, // Default for now
      );


    }

    // Default Row Flow Logic (original)
    final totalGapWidth = columnGap * (maxColumn - 1);
    final availableWidthForCells = maxAvailableWidth - totalGapWidth;
    double cellWidth = availableWidthForCells / maxColumn;

    if (cellWidth < 0) cellWidth = 0;

    final rowHeights = _getMaxRowHeights(
      context,
      gridItems,
      childAspectRatio,
      cellWidth,
      maxRow,
    );

    double baseGridHeight = 0.0;
    for (int row = 0; row < requestedRowCount; row++) {
      baseGridHeight += (rowHeights[row] ?? (cellWidth / childAspectRatio));
      if (row < requestedRowCount - 1) {
        baseGridHeight += rowGap;
      }
    }

    double adjustedColumnGap = columnGap;
    double adjustedRowGap = rowGap;
    double horizontalOffset = 0.0;
    double verticalOffset = 0.0;
    double containerWidth =
        (cellWidth * maxColumn) + (columnGap * (maxColumn - 1));
    double containerHeight = baseGridHeight;

    final extraWidth = parentWidth - containerWidth;
    switch (gridJustifyContent.toLowerCase()) {
      case 'stretch':
        if (extraWidth > 0) {
          cellWidth = (parentWidth - (columnGap * (maxColumn - 1))) / maxColumn;
          final updatedRowHeights = _getMaxRowHeights(
            context,
            gridItems,
            childAspectRatio,
            cellWidth,
            maxRow,
          );
          rowHeights.clear();
          rowHeights.addAll(updatedRowHeights);
          containerWidth = parentWidth;
        }
        break;
      case 'spacebetween':
        if (maxColumn > 1 && extraWidth > 0) {
          adjustedColumnGap = extraWidth / (maxColumn - 1) + columnGap;
          containerWidth = parentWidth;
        }
        break;
      case 'spacearound':
        if (maxColumn > 0 && extraWidth > 0) {
          final spacePerColumn = extraWidth / maxColumn;
          adjustedColumnGap = columnGap + spacePerColumn;
          horizontalOffset = spacePerColumn / 2;
          containerWidth = parentWidth;
        }
        break;
      case 'spaceevenly':
        if (maxColumn > 0 && extraWidth > 0) {
          final totalSpaces = maxColumn + 1;
          final spaceSize = extraWidth / totalSpaces;
          adjustedColumnGap = columnGap + spaceSize;
          horizontalOffset = spaceSize;
          containerWidth = parentWidth;
        }
        break;
      case 'center':
        if (extraWidth > 0) {
          horizontalOffset = extraWidth / 2;
          containerWidth = parentWidth;
        }
        break;
      case 'end':
        if (extraWidth > 0) {
          horizontalOffset = extraWidth;
          containerWidth = parentWidth;
        }
        break;
    }

    if (parentHeight != null) {
      final extraHeight = parentHeight - baseGridHeight;
      switch (gridAlignContent.toLowerCase()) {
        case 'stretch':
          if (requestedRowCount > 0 && extraHeight > 0) {
            final heightIncrease = extraHeight / requestedRowCount;
            for (int row = 0; row < requestedRowCount; row++) {
              rowHeights[row] =
                  (rowHeights[row] ?? (cellWidth / childAspectRatio)) +
                      heightIncrease;
            }
            containerHeight = parentHeight;
          }
          break;
        case 'spacebetween':
          if (requestedRowCount > 1 && extraHeight > 0) {
            adjustedRowGap = rowGap + (extraHeight / (requestedRowCount - 1));
            containerHeight = parentHeight;
          }
          break;
        case 'spacearound':
          if (requestedRowCount > 0 && extraHeight > 0) {
            final spacePerRow = extraHeight / requestedRowCount;
            adjustedRowGap = rowGap + spacePerRow;
            verticalOffset = spacePerRow / 2;
            containerHeight = parentHeight;
          }
          break;
        case 'spaceevenly':
          if (requestedRowCount > 0 && extraHeight > 0) {
            final totalSpaces = requestedRowCount + 1;
            final spaceSize = extraHeight / totalSpaces;
            adjustedRowGap = rowGap + spaceSize;
            verticalOffset = spaceSize;
            containerHeight = parentHeight;
          }
          break;
        case 'center':
          if (extraHeight > 0) {
            verticalOffset = extraHeight / 2;
            containerHeight = parentHeight;
          }
          break;
        case 'end':
          if (extraHeight > 0) {
            verticalOffset = extraHeight;
            containerHeight = parentHeight;
          }
          break;
      }
    }

    if (gridAlignContent.toLowerCase() == 'start' ||
        gridAlignContent.toLowerCase() == 'flexstart' ||
        (parentHeight != null &&
            gridAlignContent.toLowerCase() == 'spacebetween') ||
        (parentHeight != null &&
            gridAlignContent.toLowerCase() == 'spacearound') ||
        (parentHeight != null &&
            gridAlignContent.toLowerCase() == 'spaceevenly')) {
      if (parentHeight == null ||
          (gridAlignContent.toLowerCase() != 'spacebetween' &&
              gridAlignContent.toLowerCase() != 'spacearound' &&
              gridAlignContent.toLowerCase() != 'spaceevenly' &&
              gridAlignContent.toLowerCase() != 'center' &&
              gridAlignContent.toLowerCase() != 'end' &&
              gridAlignContent.toLowerCase() != 'stretch')) {
        containerHeight = 0.0;
        for (int row = 0; row < requestedRowCount; row++) {
          containerHeight +=
          (rowHeights[row] ?? (cellWidth / childAspectRatio));
          if (row < requestedRowCount - 1) {
            containerHeight += adjustedRowGap;
          }
        }
      }
    }

    final gridAlignment = _getGridAlignment(
      gridJustifyContent,
      gridAlignContent,
    );

    return GridDimensions(
      cellWidth: cellWidth,
      cellHeight: null,
      rowHeights: rowHeights,
      adjustedColumnGap: adjustedColumnGap,
      adjustedRowGap: adjustedRowGap,
      horizontalOffset: horizontalOffset,
      verticalOffset: verticalOffset,
      containerWidth: containerWidth,
      containerHeight: containerHeight,
      parentWidth: parentWidth,
      gridAlignment: gridAlignment,
    );
  }

  Alignment _getGridAlignment(String justifyContent, String alignContent) {
    double x = 0.0;
    double y = 0.0;

    switch (justifyContent.toLowerCase()) {
      case 'start':
      case 'flexstart':
        x = -1.0;
        break;
      case 'center':
        x = 0.0;
        break;
      case 'end':
      case 'flexend':
        x = 1.0;
        break;
      case 'stretch':
      case 'spacebetween':
      case 'spacearound':
      case 'spaceevenly':
        x = -1.0;
        break;
      default:
        x = -1.0;
    }

    switch (alignContent.toLowerCase()) {
      case 'start':
      case 'flexstart':
        y = -1.0;
        break;
      case 'center':
        y = 0.0;
        break;
      case 'end':
      case 'flexend':
        y = 1.0;
        break;
      case 'stretch':
      case 'spacebetween':
      case 'spacearound':
      case 'spaceevenly':
        y = -1.0;
        break;
      default:
        y = -1.0;
    }
    return Alignment(x, y);
  }

  Map<int, double> _getMaxRowHeights(
      BuildContext context,
      List<GridItem> gridItems,
      double childAspectRatio,
      double cellWidth,
      int maxRow,
      ) {
    final rowHeights = <int, double>{};

    for (final gridItem in gridItems) {
      final childDimension = gridItem.child.pseudoState?.normal?.dimension;
      final rowStart = gridItem.rowStart;
      final rowSpan = gridItem.rowSpan;

      double? specifiedHeight;
      if (childDimension?.height != null) {
          specifiedHeight = getSizeValue(childDimension?.height, context: context);
      }

      final minHeight = getSizeValue(childDimension?.minHeight, context: context) ?? (cellWidth / childAspectRatio);

      final height = specifiedHeight ?? minHeight;

      for (int row = rowStart; row < rowStart + rowSpan; row++) {
        rowHeights[row] = math.max(rowHeights[row] ?? 0.0, height);
      }
    }

    for (int row = 0; row < maxRow; row++) {
      if (!rowHeights.containsKey(row)) {
        rowHeights[row] = 100.0;
      }
    }
    return rowHeights;
  }

  Alignment _getGridItemAlignment(String justifySelf, String alignSelf) {
    final x = _getAlignmentValueFromString(justifySelf);
    final y = _getAlignmentValueFromString(alignSelf);
    return Alignment(x, y);
  }

  double _getAlignmentValueFromString(String alignment) {
    switch (alignment.toLowerCase()) {
      case 'start':
      case 'flexstart':
      case 'left':
      case 'top':
        return -1.0;
      case 'center':
        return 0.0;
      case 'end':
      case 'flexend':
      case 'right':
      case 'bottom':
        return 1.0;
      case 'stretch':
      case 'baseline':
      default:
        return -1.0;
    }
  }

  GridItem? _createManualGridItem(QWidget child, int maxColumns, int maxRows) {
    final childGrid = child.pseudoState?.normal?.layout?.grid;
    int columnStart = (getInt(childGrid?.columnStart) ?? 1) - 1;
    int rowStart = (getInt(childGrid?.rowStart) ?? 1) - 1;
    int columnSpan, rowSpan;

    if (childGrid?.columnEnd != null) {
      final columnEnd = getInt(childGrid?.columnEnd)! - 1;
      columnSpan = math.max(1, columnEnd - columnStart + 1);
    } else {
      columnSpan = getInt(childGrid?.columnCount) ?? 1;
    }

    if (childGrid?.rowEnd != null) {
      final rowEnd = getInt(childGrid?.rowEnd)! - 1;
      rowSpan = math.max(1, rowEnd - rowStart + 1);
    } else {
      rowSpan = getInt(childGrid?.rowCount) ?? 1;
    }

    columnStart = columnStart.clamp(0, maxColumns - 1);
    rowStart = rowStart.clamp(0, maxRows - 1);

    return GridItem(
      child: child,
      columnStart: columnStart,
      rowStart: rowStart,
      columnSpan: columnSpan,
      rowSpan: rowSpan,
    );
  }

  bool _hasManualPosition(GridProp? childGrid) {
    return childGrid?.columnStart != null ||
        childGrid?.rowStart != null ||
        childGrid?.columnEnd != null ||
        childGrid?.rowEnd != null;
  }

  void _markCellsOccupied(GridItem gridItem, Set<String> occupiedCells) {
    for (int row = gridItem.rowStart; row <= gridItem.rowEnd; row++) {
      for (int col = gridItem.columnStart; col <= gridItem.columnEnd; col++) {
        occupiedCells.add('$row-$col');
      }
    }
  }

  void _autoPositionChildren(
      List<QWidget> children,
      List<GridItem> gridItems,
      Set<String> occupiedCells,
      int columnCount,
      int rowCount,
      bool isColumnFlow,
      ) {
    for (final child in children) {
      final childGrid = child.pseudoState?.normal?.layout?.grid;
      final columnSpan = getInt(childGrid?.columnCount) ?? 1;
      final rowSpan = getInt(childGrid?.rowCount) ?? 1;

      GridPosition? position;
      int maxRows = rowCount;
      int maxCols = columnCount;

      while (position == null) {
        position = _findNextAvailablePosition(
          occupiedCells,
          maxCols,
          maxRows,
          columnSpan,
          rowSpan,
          isColumnFlow,
        );
        if (position == null) {
          if (isColumnFlow) {
            maxCols++;
          } else {
            maxRows++;
          }
        }
      }

      final gridItem = GridItem(
        child: child,
        columnStart: position.column,
        rowStart: position.row,
        columnSpan: columnSpan,
        rowSpan: rowSpan,
      );
      gridItems.add(gridItem);
      _markCellsOccupied(gridItem, occupiedCells);
    }
  }

  GridPosition? _findNextAvailablePosition(
      Set<String> occupiedCells,
      int columnCount,
      int rowCount,
      int columnSpan,
      int rowSpan,
      bool isColumnFlow,
      ) {
    if (isColumnFlow) {
      for (int col = 0; col <= columnCount - columnSpan; col++) {
        for (int row = 0; row <= rowCount - rowSpan; row++) {
          if (_canPlaceAt(occupiedCells, row, col, rowSpan, columnSpan)) {
            return GridPosition(row: row, column: col);
          }
        }
      }
    } else {
      for (int row = 0; row <= rowCount - rowSpan; row++) {
        for (int col = 0; col <= columnCount - columnSpan; col++) {
          if (_canPlaceAt(occupiedCells, row, col, rowSpan, columnSpan)) {
            return GridPosition(row: row, column: col);
          }
        }
      }
    }
    return null;
  }

  bool _canPlaceAt(
      Set<String> occupiedCells,
      int startRow,
      int startCol,
      int rowSpan,
      int columnSpan,
      ) {
    for (int row = startRow; row < startRow + rowSpan; row++) {
      for (int col = startCol; col < startCol + columnSpan; col++) {
        if (occupiedCells.contains('$row-$col')) {
          return false;
        }
      }
    }
    return true;
  }
}

class GridItem {
  final QWidget child;
  final int columnStart;
  final int rowStart;
  final int columnSpan;
  final int rowSpan;
  final int columnEnd;
  final int rowEnd;

  GridItem({
    required this.child,
    required this.columnStart,
    required this.rowStart,
    required this.columnSpan,
    required this.rowSpan,
  }) : columnEnd = columnStart + columnSpan - 1,
        rowEnd = rowStart + rowSpan - 1;
}

class GridPosition {
  final int row;
  final int column;

  GridPosition({required this.row, required this.column});
}

class GridDimensions {
  final double cellWidth;
  final double? cellHeight;
  final Map<int, double> rowHeights;
  final double adjustedColumnGap;
  final double adjustedRowGap;
  final double horizontalOffset;
  final double verticalOffset;
  final double containerWidth;
  final double containerHeight;
  final double parentWidth;
  final Alignment gridAlignment;

  GridDimensions({
    required this.cellWidth,
    this.cellHeight,
    required this.rowHeights,
    required this.adjustedColumnGap,
    required this.adjustedRowGap,
    required this.horizontalOffset,
    required this.verticalOffset,
    required this.containerWidth,
    required this.containerHeight,
    required this.parentWidth,
    required this.gridAlignment,
  });
}
