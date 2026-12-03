import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../utils/q_widget.dart';
import '../utils/q_widget_utils.dart';

/// Renders a `position: fixed` widget the way CSS does: pinned to the
/// VIEWPORT, not to whatever box its parent happens to be.
///
/// The child is moved into the ROOT overlay. A page that belongs to a layout
/// lives inside a go_router ShellRoute, i.e. inside a NESTED Navigator whose
/// Overlay only covers the layout's page slot. Because the layout's main
/// canvas scrolls, that nested Overlay gets unbounded height and sizes itself
/// to the page content (`OverlayEntry.canSizeOverlay`). Resolving against it
/// made `bottom: 70px` mean "70px above the bottom of the page content" — on
/// a page whose content is a 68vh map, the bottom sheet landed in the middle
/// of the screen instead of just above the bottom navigation. The layout's
/// own fixed bottom nav already resolved to the root overlay, so page-level
/// and layout-level fixed widgets now share one coordinate space.
class QFixed extends StatefulWidget {
  final QWidget child;

  const QFixed({super.key, required this.child});

  @override
  State<QFixed> createState() => _QFixedState();
}

class _QFixedState extends State<QFixed> {
  static final List<_QFixedState> _activeFixedWidgets = [];

  OverlayEntry? _overlayEntry;
  OverlayState? _targetOverlay;
  late ValueNotifier<QWidget> _childNotifier;
  // True while the page that owns this widget is covered by another opaque
  // route. The root overlay sits above every nested navigator, so without this
  // a page pushed on top of ours inside the same layout would still show our
  // fixed element floating over it — CSS never does that, the fixed element
  // leaves with its page.
  final ValueNotifier<bool> _coveredNotifier = ValueNotifier<bool>(false);
  bool _covered = false;
  TextDirection? _directionality;
  ThemeData? _theme;

  @override
  void initState() {
    super.initState();
    _childNotifier = ValueNotifier<QWidget>(widget.child);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _insertOverlay();
    });
  }

  @override
  void didUpdateWidget(QFixed oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!mounted) return;

    _updateCapturedContext();

    // _childNotifier drives a builder that lives inside an OverlayEntry, which
    // is NOT a descendant of this widget. Assigning here notifies that builder
    // synchronously during the build/layout phase, and because Flutter can't
    // guarantee it will still visit a non-descendant in the current pass it
    // throws "setState() or markNeedsBuild() called during build". Deferring to
    // the end of the frame delivers the same update without reaching into a
    // foreign subtree mid-build.
    if (!identical(oldWidget.child, widget.child)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _childNotifier.value = widget.child;
      });
    }
  }

  @override
  void dispose() {
    _removeOverlay();
    _childNotifier.dispose();
    _coveredNotifier.dispose();
    super.dispose();
  }

  void _updateCapturedContext() {
    if (!mounted) return;
    _directionality = Directionality.maybeOf(context) ?? TextDirection.ltr;
    _theme = Theme.of(context);
  }

  void _removeOverlay() {
    _activeFixedWidgets.remove(this);
    _overlayEntry?.remove();
    _overlayEntry = null;
    _targetOverlay = null;
  }

  void _insertOverlay() {
    if (_overlayEntry != null) return;
    _updateCapturedContext();

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return ListenableBuilder(
          listenable: Listenable.merge([_childNotifier, _coveredNotifier]),
          builder: (context, _) {
            final currentChild = _childNotifier.value;
            final covered = _coveredNotifier.value;
            final position = currentChild.pseudoState?.normal?.position;

            // The CSS viewport is the area the app may draw in. The root
            // overlay spans the whole window, status bar and system navigation
            // included, so the insets the Layout's SafeArea keeps content out of
            // are taken off here too — otherwise a header pinned at `top: 0`
            // would slide under the status bar. The bottom inset is skipped on
            // iOS exactly like Layout's `SafeArea(bottom: !iOS)`.
            final window = MediaQuery.sizeOf(context);
            final insets = MediaQuery.paddingOf(context);
            final insetTop = insets.top;
            final insetBottom = defaultTargetPlatform == TargetPlatform.iOS
                ? 0.0
                : insets.bottom;
            final viewportWidth = window.width - insets.left - insets.right;
            final viewportHeight = window.height - insetTop - insetBottom;

            // CSS resolves percentage offsets of a fixed element against the
            // viewport, then measures them from the viewport's edge.
            double? edge(String? value, double viewportSize, double inset) {
              final offset = getSizeValue(value,
                  context: context, parentSize: viewportSize);
              return offset == null ? null : offset + inset;
            }

            var top = edge(position?.top, viewportHeight, insetTop);
            final bottom = edge(position?.bottom, viewportHeight, insetBottom);
            var left = edge(position?.left, viewportWidth, insets.left);
            final right = edge(position?.right, viewportWidth, insets.right);
            // With neither edge of an axis pinned the overlay would place the
            // child at the window origin; start it at the viewport origin.
            if (top == null && bottom == null) top = insetTop;
            if (left == null && right == null) left = insets.left;

            return Directionality(
              textDirection: _directionality ?? TextDirection.ltr,
              child: Theme(
                data: _theme ?? Theme.of(context),
                child: Positioned(
                  top: top,
                  bottom: bottom,
                  left: left,
                  right: right,
                  // Offstage rather than removing the child, so a fixed bar
                  // keeps its state (a toggle, a scroll offset) while another
                  // page covers it and shows it unchanged when that page pops.
                  child: Offstage(
                    offstage: covered,
                    child: TickerMode(
                      enabled: !covered,
                      child: Material(
                        type: MaterialType.transparency,
                        // RenderStack hands a positioned child UNBOUNDED
                        // constraints unless both left and right (or top and
                        // bottom) are set. The CMS usually pins a fixed header
                        // with `top` alone, so the child's `width: "100%"`
                        // resolved against infinity, came back null, and the
                        // header shrink-wrapped to its inner 1240px bar — which
                        // then sat against the left edge with its
                        // `mainAxisAlignment: center` having no room to act.
                        // Bounding by the viewport restores the CSS meaning
                        // without overriding whichever edges the CMS actually
                        // anchored.
                        //
                        // Only the WIDTH is bounded. Capping the height as well
                        // would turn any fixed element taller than the window (a
                        // mega-menu, a long dropdown) into a RenderFlex overflow,
                        // and nothing needs it: an unbounded height simply leaves
                        // a percentage height as `auto`, which is the safe
                        // reading.
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: viewportWidth),
                          child: currentChild,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
    final layoutOverlay = QLayoutOverlayScope.maybeOf(context);
    final targetOverlay =
        layoutOverlay ?? Overlay.of(context, rootOverlay: true);
    _targetOverlay = targetOverlay;

    final myZIndex = widget.child.pseudoState?.normal?.position?.zIndex ?? 0;

    // Find the first active widget in the same overlay that should be above
    // this one: either a higher z-index, or the same z-index but later in
    // widget-tree order (matching CSS DOM stacking order, even when nested
    // LayoutBuilders defer descendant initState calls).
    _QFixedState? nextAbove;
    for (final other in _activeFixedWidgets) {
      if (!identical(other._targetOverlay, targetOverlay) ||
          other._overlayEntry == null) {
        continue;
      }
      final otherZ = other.widget.child.pseudoState?.normal?.position?.zIndex ?? 0;
      final bool isAbove = otherZ > myZIndex ||
          (otherZ == myZIndex &&
              mounted &&
              other.mounted &&
              _compareTreeOrder(context, other.context) < 0);
      if (isAbove) {
        nextAbove = other;
        break;
      }
    }

    if (nextAbove != null) {
      targetOverlay.insert(_overlayEntry!, below: nextAbove._overlayEntry);
      final idx = _activeFixedWidgets.indexOf(nextAbove);
      _activeFixedWidgets.insert(idx, this);
    } else {
      targetOverlay.insert(_overlayEntry!);
      _activeFixedWidgets.add(this);
    }
  }

  @override
  Widget build(BuildContext context) {
    // An Overlay builds the entries beneath an opaque route offstage with
    // tickers disabled, so this flips to false exactly when another page fully
    // covers ours — and back when that page pops. Depending on it here makes
    // this widget rebuild on every such change.
    final covered = !TickerMode.valuesOf(context).enabled;
    if (covered != _covered) {
      _covered = covered;
      // Same reason as in didUpdateWidget: the listener lives in a foreign
      // subtree, so the change is delivered at the end of the frame.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _coveredNotifier.value = _covered;
      });
    }
    return const SizedBox.shrink();
  }

  /// Returns negative if [a] precedes [b] in pre-order widget-tree traversal,
  /// positive if [a] follows [b], or 0 if they cannot be compared.
  static int _compareTreeOrder(BuildContext a, BuildContext b) {
    if (identical(a, b)) return 0;
    if (a is! Element || b is! Element) return 0;

    final pathA = <Element>[a];
    a.visitAncestorElements((ancestor) {
      pathA.add(ancestor);
      return true;
    });

    final pathB = <Element>[b];
    b.visitAncestorElements((ancestor) {
      pathB.add(ancestor);
      return true;
    });

    int iA = pathA.length - 1;
    int iB = pathB.length - 1;

    Element? lca;
    while (iA >= 0 && iB >= 0 && identical(pathA[iA], pathB[iB])) {
      lca = pathA[iA];
      iA--;
      iB--;
    }

    if (lca == null) return 0;
    if (iA < 0) return -1;
    if (iB < 0) return 1;

    final childA = pathA[iA];
    final childB = pathB[iB];

    int result = 0;
    lca.visitChildren((child) {
      if (result != 0) return;
      if (identical(child, childA)) {
        result = -1;
      } else if (identical(child, childB)) {
        result = 1;
      }
    });
    return result;
  }
}

/// Scope provided by [Layout] so that [QFixed] widgets can resolve to the
/// layout's viewport-sized overlay rather than being trapped inside a nested
/// Navigator's scroll-sized overlay.
class QLayoutOverlayScope extends InheritedWidget {
  final OverlayState? Function()? _getOverlayState;
  final OverlayState? _directOverlayState;

  const QLayoutOverlayScope({
    super.key,
    OverlayState? Function()? getOverlayState,
    OverlayState? overlayState,
    required super.child,
  })  : _getOverlayState = getOverlayState,
        _directOverlayState = overlayState;

  OverlayState? get overlayState =>
      _directOverlayState ?? _getOverlayState?.call();

  static OverlayState? maybeOf(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<QLayoutOverlayScope>();
    return scope?.overlayState;
  }

  @override
  bool updateShouldNotify(QLayoutOverlayScope oldWidget) => true;
}
