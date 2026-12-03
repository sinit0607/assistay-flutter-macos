import 'package:flutter/material.dart';
import '../../../qlib.dart';

/// Pagination control mirroring the CMS `QTablePaginationButton` widget.
///
/// Renders a "previous" affordance (the first child), a windowed list of
/// numbered page buttons (1 … N, like the web version), and a "next" affordance
/// (the last child). [currentPage]/[totalPages] come from the bound CMS states;
/// tapping a page (or prev/next) calls [onPageChanged] with the new page.
class QTablePaginationButton extends QStatelessWidget {
  final int currentPage;
  final int totalPages;
  final void Function(int page)? onPageChanged;

  /// Children from the CMS design: [first] = previous icon, [last] = next icon.
  /// Any middle child is treated as the page-number template and is not rendered
  /// directly (page buttons are generated from [totalPages]).
  final List<Widget> children;
  final int maxPagesToShow;

  /// Page-button colors from the CMS `paginationProperties` (hex strings, may be
  /// null -> sensible defaults). active = the current page button.
  final String? activeColor;
  final String? inactiveColor;
  final String? activeTextColor;
  final String? inactiveTextColor;

  const QTablePaginationButton({
    super.key,
    super.pseudoState,
    this.currentPage = 1,
    this.totalPages = 1,
    this.onPageChanged,
    this.children = const [],
    this.maxPagesToShow = 8,
    this.activeColor,
    this.inactiveColor,
    this.activeTextColor,
    this.inactiveTextColor,
    super.actions,
  });

  /// Page numbers to render. A `0` marks an ellipsis (…).
  /// Matches the web implementation: keeps 1, total, current, and fills outward up to maxPagesToShow.
  List<int> _window() {
    final total = totalPages;
    if (total <= 1) return const [1];
    final maxBox = maxPagesToShow > 0 ? maxPagesToShow : 8;
    if (total <= maxBox) {
      return [for (var i = 1; i <= total; i++) i];
    }
    final pages = <int>{};
    void addIfRoom(int p) {
      if (p < 1 || p > total || pages.contains(p)) return;
      if (pages.length >= maxBox) return;
      pages.add(p);
    }

    addIfRoom(1);
    addIfRoom(total);
    addIfRoom(currentPage);

    for (var offset = 1; offset < total && pages.length < maxBox; offset++) {
      addIfRoom(currentPage - offset);
      addIfRoom(currentPage + offset);
    }

    final sorted = pages.toList()..sort();
    final items = <int>[];
    for (var i = 0; i < sorted.length; i++) {
      if (i > 0 && sorted[i] - sorted[i - 1] > 1) {
        items.add(0);
      }
      items.add(sorted[i]);
    }
    return items;
  }

  Widget _ellipsis(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Container(
        constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
        height: 30,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        alignment: Alignment.center,
        child: Text(
          '…',
          style: TextStyle(
            color: getColor(inactiveTextColor, context) ?? const Color(0xFF888888),
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  void _go(int page) {
    if (onPageChanged == null) return;
    var p = page < 1 ? 1 : page;
    if (totalPages > 0 && p > totalPages) p = totalPages;
    if (p != currentPage) onPageChanged!(p);
  }

  Widget _tap(Widget child, {required bool enabled, required VoidCallback onTap}) {
    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: enabled ? onTap : null,
        child: Opacity(opacity: enabled ? 1.0 : 0.4, child: child),
      ),
    );
  }

  Widget _pageButton(int page, BuildContext context) {
    final active = page == currentPage;
    final bg = active
        ? (getColor(activeColor, context) ?? const Color(0xFF0000FF))
        : (getColor(inactiveColor, context) ?? const Color(0xFFEFF1F5));
    final fg = active
        ? (getColor(activeTextColor, context) ?? Colors.white)
        : (getColor(inactiveTextColor, context) ?? const Color(0xFF333333));
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: _tap(
        Container(
          constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
          height: 30,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            '$page',
            style: TextStyle(
              color: fg,
              fontSize: 12,
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
        enabled: true,
        onTap: () => _go(page),
      ),
    );
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    if (children.isEmpty) return const SizedBox.shrink();

    // From the CMS, first child is Prev, last child is Next. If length < 2, gracefully handle.
    final hasPrev = children.isNotEmpty;
    final hasNext = children.length > 1;

    // Use CMS layout / dimension if present
    final isHorizontal = activeState.layout?.flex?.direction != 'vertical';

    Widget wrapWrap(List<Widget> w) {
      if (isHorizontal) {
        return QAnimation(
          animation: activeState.animation,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: w,
          ),
        );
      }
      return QAnimation(
        animation: activeState.animation,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: w,
        ),
      );
    }

    final row = <Widget>[
      if (hasPrev)
        _tap(children.first, enabled: currentPage > 1, onTap: () => _go(currentPage - 1)),
      for (final p in _window())
        if (p == 0) _ellipsis(context) else _pageButton(p, context),
      if (hasNext)
        _tap(children.last,
            enabled: totalPages <= 0 || currentPage < totalPages,
            onTap: () => _go(currentPage + 1)),
    ];

    return wrapWrap(row);
  }
}
