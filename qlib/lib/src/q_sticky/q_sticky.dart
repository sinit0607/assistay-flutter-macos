import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Wraps any widget and provides complete CSS-compliant `position: sticky` behavior.
///
/// Features:
/// 1. Reserves placeholder space in normal document flow so following
///    siblings do not jump or twitch (prevents CLS).
/// 2. Uses an [OverlayEntry] when active so that sticky elements are guaranteed
///    to paint ON TOP of following siblings (matching CSS stacking context & z-index).
/// 3. Listens to ancestor [Scrollable] and evaluates real-time screen coordinates.
/// 4. Supports BOTH [topOffset] (sticky to viewport top) and [bottomOffset]
///    (sticky to viewport bottom) matching full CSS `position: sticky` specification.
/// 5. Automatically clamps against the containing block (enclosing section/container)
///    so it scrolls away when the containing block ends.
/// 6. Fully forwards mouse-wheel, trackpad, and touch-drag gestures to the ancestor
///    [Scrollable] so hovering/dragging over the sticky container scrolls the page
///    identically to React/CSS web behavior.
class QSticky extends StatefulWidget {
  final Widget child;
  final double? topOffset;
  final double? bottomOffset;
  final int zIndex;

  const QSticky({
    super.key,
    required this.child,
    this.topOffset,
    this.bottomOffset,
    this.zIndex = 999,
  });

  @override
  State<QSticky> createState() => _QStickyState();
}

class _QStickyState extends State<QSticky> {
  final GlobalKey _placeholderKey = GlobalKey();
  OverlayEntry? _overlayEntry;
  late final ValueNotifier<_StickyRenderData> _renderNotifier;
  late final ValueNotifier<Widget> _childNotifier;

  ScrollPosition? _scrollPosition;
  Drag? _drag;
  ScrollHoldController? _hold;
  double? _headerHeight;
  double? _headerWidth;
  TextDirection? _directionality;
  ThemeData? _theme;

  ScrollPosition? get _currentScrollPosition {
    if (_scrollPosition != null && _scrollPosition!.hasPixels) {
      return _scrollPosition;
    }
    final scrollable = Scrollable.maybeOf(context);
    if (scrollable != null && scrollable.position.hasPixels) {
      return scrollable.position;
    }
    return _scrollPosition;
  }

  @override
  void initState() {
    super.initState();
    _childNotifier = ValueNotifier<Widget>(widget.child);
    _renderNotifier =
        ValueNotifier<_StickyRenderData>(_StickyRenderData.hidden);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _insertOverlay();
        _handleScroll();
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateCapturedContext();
    _detachScrollListener();
    _attachScrollListener();
  }

  @override
  void didUpdateWidget(covariant QSticky oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.child != widget.child) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _childNotifier.value = widget.child;
          _handleScroll();
        }
      });
    }
  }

  @override
  void dispose() {
    _handleDragCancel();
    _detachScrollListener();
    _removeOverlay();
    _renderNotifier.dispose();
    _childNotifier.dispose();
    super.dispose();
  }

  void _handlePointerSignal(PointerSignalEvent event) {
    final pos = _currentScrollPosition;
    if (pos == null || !pos.hasPixels) return;

    if (event is PointerScrollEvent) {
      final double rawDelta = pos.axis == Axis.horizontal
          ? event.scrollDelta.dx
          : event.scrollDelta.dy;
      if (rawDelta != 0.0) {
        final double delta = axisDirectionIsReversed(pos.axisDirection)
            ? -rawDelta
            : rawDelta;
        try {
          pos.pointerScroll(delta);
        } catch (_) {
          final target = (pos.pixels + delta)
              .clamp(pos.minScrollExtent, pos.maxScrollExtent);
          if (target != pos.pixels) {
            pos.jumpTo(target);
          }
        }
      }
    } else if (event is PointerScrollInertiaCancelEvent) {
      try {
        pos.pointerScroll(0.0);
      } catch (_) {}
    }
  }

  void _handleDragDown(DragDownDetails details) {
    final pos = _currentScrollPosition;
    if (pos == null || !pos.hasPixels) return;
    _hold = pos.hold(() {
      _hold = null;
    });
  }

  void _handleDragStart(DragStartDetails details) {
    final pos = _currentScrollPosition;
    if (pos == null || !pos.hasPixels) return;
    _drag = pos.drag(details, () {
      _drag = null;
    });
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    _drag?.update(details);
  }

  void _handleDragEnd(DragEndDetails details) {
    _drag?.end(details);
  }

  void _handleDragCancel() {
    _hold?.cancel();
    _drag?.cancel();
    _hold = null;
    _drag = null;
  }

  void _insertOverlay() {
    if (_overlayEntry != null) return;
    _updateCapturedContext();
    final overlay = Overlay.maybeOf(context);
    if (overlay == null) return;

    _overlayEntry = OverlayEntry(
      builder: (overlayContext) {
        return ValueListenableBuilder<_StickyRenderData>(
          valueListenable: _renderNotifier,
          builder: (context, data, _) {
            if (!data.visible) return const SizedBox.shrink();

            final pos = _currentScrollPosition;
            final isHorizontal = pos?.axis == Axis.horizontal;

            return Positioned(
              left: data.left,
              top: data.top,
              width: data.width,
              child: ValueListenableBuilder<Widget>(
                valueListenable: _childNotifier,
                builder: (context, currentChild, _) {
                  Widget content = currentChild;

                  // Desktop mouse wheel / trackpad scrolling forwarding
                  content = Listener(
                    onPointerSignal: _handlePointerSignal,
                    child: content,
                  );

                  // Touch drag scrolling forwarding matching native Scrollable
                  content = GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onVerticalDragDown: isHorizontal ? null : _handleDragDown,
                    onVerticalDragStart: isHorizontal ? null : _handleDragStart,
                    onVerticalDragUpdate: isHorizontal ? null : _handleDragUpdate,
                    onVerticalDragEnd: isHorizontal ? null : _handleDragEnd,
                    onVerticalDragCancel: isHorizontal ? null : _handleDragCancel,
                    onHorizontalDragDown: isHorizontal ? _handleDragDown : null,
                    onHorizontalDragStart: isHorizontal ? _handleDragStart : null,
                    onHorizontalDragUpdate: isHorizontal ? _handleDragUpdate : null,
                    onHorizontalDragEnd: isHorizontal ? _handleDragEnd : null,
                    onHorizontalDragCancel: isHorizontal ? _handleDragCancel : null,
                    child: content,
                  );

                  return Directionality(
                    textDirection: _directionality ?? TextDirection.ltr,
                    child: Theme(
                      data: _theme ?? Theme.of(context),
                      child: Material(
                        type: MaterialType.transparency,
                        child: content,
                      ),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
    overlay.insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _handleDragCancel();
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _updateCapturedContext() {
    if (!mounted) return;
    _directionality = Directionality.maybeOf(context) ?? TextDirection.ltr;
    _theme = Theme.of(context);
  }

  void _attachScrollListener() {
    final scrollable = Scrollable.maybeOf(context);
    if (scrollable != null) {
      _scrollPosition = scrollable.position;
      _scrollPosition?.addListener(_handleScroll);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _handleScroll();
      });
    }
  }

  void _detachScrollListener() {
    _scrollPosition?.removeListener(_handleScroll);
    _scrollPosition = null;
  }

  void _handleScroll() {
    if (!mounted) return;

    final placeholderContext = _placeholderKey.currentContext;
    if (placeholderContext == null) return;

    final renderPlaceholder =
        placeholderContext.findRenderObject() as RenderBox?;
    if (renderPlaceholder == null || !renderPlaceholder.attached) return;

    if (renderPlaceholder.hasSize) {
      final h = renderPlaceholder.size.height;
      final w = renderPlaceholder.size.width;
      if (h > 0 && (_headerHeight != h || _headerWidth != w)) {
        _headerHeight = h;
        _headerWidth = w;
      }
    }

    final Offset globalPos;
    try {
      globalPos = renderPlaceholder.localToGlobal(Offset.zero);
    } catch (_) {
      return;
    }

    final double naturalTop = globalPos.dy;
    final double naturalLeft = globalPos.dx;
    final double childHeight = _headerHeight ?? renderPlaceholder.size.height;
    final double childWidth = _headerWidth ?? renderPlaceholder.size.width;
    final double naturalBottom = naturalTop + childHeight;

    // Viewport bounds in global coordinates
    final scrollable = Scrollable.maybeOf(context);
    final scrollRenderBox =
        scrollable?.context.findRenderObject() as RenderBox?;

    double scrollViewportTop = 0.0;
    double scrollViewportHeight = MediaQuery.sizeOf(context).height;
    if (scrollRenderBox != null && scrollRenderBox.attached) {
      try {
        scrollViewportTop = scrollRenderBox.localToGlobal(Offset.zero).dy;
        scrollViewportHeight = scrollRenderBox.size.height;
      } catch (_) {}
    }
    final double scrollViewportBottom = scrollViewportTop + scrollViewportHeight;

    // Supports both topOffset and bottomOffset simultaneously matching React/CSS:
    // When at the top of the page, elements below the viewport stick to the bottom.
    // When scrolled past their top threshold, elements stick to the top.
    final double? effectiveTopOffset =
        widget.topOffset ?? (widget.bottomOffset == null ? 0.0 : null);
    final double? effectiveBottomOffset = widget.bottomOffset;

    // Target sticky positions
    final double? targetGlobalTop = effectiveTopOffset != null
        ? (scrollViewportTop + effectiveTopOffset)
        : null;
    final double? targetGlobalBottom = effectiveBottomOffset != null
        ? (scrollViewportBottom - effectiveBottomOffset)
        : null;
    final double? targetTopFromBottom = targetGlobalBottom != null
        ? (targetGlobalBottom - childHeight)
        : null;

    // Containing block boundary detection (parent section/container)
    double containerGlobalTop = -double.infinity;
    double containerGlobalBottom = double.infinity;
    RenderObject? curr = renderPlaceholder.parent;
    while (curr != null) {
      if (curr is RenderBox && curr.hasSize) {
        if (curr.size.height > childHeight + 1.0) {
          try {
            final containerOrigin = curr.localToGlobal(Offset.zero);
            containerGlobalTop = containerOrigin.dy;
            containerGlobalBottom = containerOrigin.dy + curr.size.height;
          } catch (_) {}
          break;
        }
      }
      if (curr is RenderAbstractViewport) {
        break;
      }
      curr = curr.parent;
    }

    double finalTop = naturalTop;
    bool isStuck = false;

    // CSS Sticky algorithm matching W3C specification:
    if (targetGlobalTop != null && naturalTop < targetGlobalTop) {
      isStuck = true;
      finalTop = targetGlobalTop;
    } else if (targetTopFromBottom != null &&
        targetGlobalBottom != null &&
        naturalBottom > targetGlobalBottom) {
      isStuck = true;
      finalTop = targetTopFromBottom;
    } else {
      isStuck = false;
      finalTop = naturalTop;
    }

    // Containing block clamping: sticky elements cannot escape their container
    final double minAllowedTop = containerGlobalTop;
    final double maxAllowedTop = containerGlobalBottom - childHeight;
    if (maxAllowedTop >= minAllowedTop) {
      finalTop = finalTop.clamp(minAllowedTop, maxAllowedTop);
    }

    final bool isVisible =
        finalTop + childHeight > scrollViewportTop &&
        finalTop < scrollViewportBottom + 100.0 &&
        containerGlobalBottom > scrollViewportTop;

    _renderNotifier.value = _StickyRenderData(
      visible: isVisible,
      isStuck: isStuck,
      top: finalTop,
      left: naturalLeft,
      width: childWidth,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      key: _placeholderKey,
      child: Opacity(
        opacity: 0.0,
        child: IgnorePointer(
          child: widget.child,
        ),
      ),
    );
  }
}

class _StickyRenderData {
  final bool visible;
  final bool isStuck;
  final double top;
  final double left;
  final double? width;

  const _StickyRenderData({
    required this.visible,
    required this.isStuck,
    required this.top,
    required this.left,
    this.width,
  });

  static const hidden = _StickyRenderData(
    visible: false,
    isStuck: false,
    top: 0.0,
    left: 0.0,
  );
}
