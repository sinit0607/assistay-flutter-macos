import 'package:flutter/material.dart';
import '../../../qlib.dart';

class QTablePagination extends QStatelessWidget {
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final int itemsPerPage;
  final Function(int) onPageChanged;
  final Function(int)? onItemsPerPageChanged;
  final List<int> itemsPerPageOptions;

  const QTablePagination({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.itemsPerPage,
    required this.onPageChanged,
    this.onItemsPerPageChanged,
    this.itemsPerPageOptions = const [10, 25, 50, 100],
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            width: getSizeValue(activeState.dimension?.width, context: context, parentSize: constraints.maxWidth),
            height: getSizeValue(activeState.dimension?.height, context: context, parentSize: constraints.maxHeight),
            padding: getPadding(
              paddingLeft: activeState.spacing?.paddingLeft,
              paddingRight: activeState.spacing?.paddingRight,
              paddingTop: activeState.spacing?.paddingTop,
              paddingBottom: activeState.spacing?.paddingBottom,
              context: context,
            ),
            decoration: getDecoration(
              dimension: activeState.dimension,
              background: activeState.background,
              decoration: activeState.decoration,
              context: context,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoText(),
                Row(
                  children: [
                    _buildItemsPerPageDropdown(),
                    const SizedBox(width: 20),
                    _buildPageNavigation(),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoText() {
    int start = (currentPage - 1) * itemsPerPage + 1;
    int end = currentPage * itemsPerPage;
    if (end > totalItems) end = totalItems;

    return Text(
      'Showing $start to $end of $totalItems',
      style: const TextStyle(fontSize: 14),
    );
  }

  Widget _buildItemsPerPageDropdown() {
    if (onItemsPerPageChanged == null) return const SizedBox.shrink();

    return Row(
      children: [
        const Text('Rows per page: ', style: TextStyle(fontSize: 14)),
        DropdownButton<int>(
          value: itemsPerPage,
          items: itemsPerPageOptions.map((opt) {
            return DropdownMenuItem(
              value: opt,
              child: Text('$opt'),
            );
          }).toList(),
          onChanged: (val) {
            if (val != null) onItemsPerPageChanged!(val);
          },
        ),
      ],
    );
  }

  Widget _buildPageNavigation() {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: currentPage > 1 ? () => onPageChanged(currentPage - 1) : null,
        ),
        Text('$currentPage / $totalPages'),
        IconButton(
          icon: const Icon(Icons.chevron_right),
          onPressed: currentPage < totalPages ? () => onPageChanged(currentPage + 1) : null,
        ),
      ],
    );
  }
}
