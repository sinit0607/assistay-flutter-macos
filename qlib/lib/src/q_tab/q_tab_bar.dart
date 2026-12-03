import 'package:flutter/gestures.dart' show kTouchSlop;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:qlib/qlib.dart';

/// Selects a tab when its header is tapped, whatever the header does with the tap itself.
///
/// A header with a CMS On Click action has its own tap recognizer. It sits inside the
/// TabBar's, so it wins the gesture arena and the TabBar's tap-to-select never runs: the
/// action fired and the tab did not change (847 Tax Configuration). The web export does
/// both. Raw pointer events are outside the arena, so listening to them gives both. A press
/// that travels more than the touch slop is a drag or scroll, not a tap.
class _SelectOnTap extends StatefulWidget {
  final VoidCallback onSelect;
  final Widget child;

  const _SelectOnTap({required this.onSelect, required this.child});

  @override
  State<_SelectOnTap> createState() => _SelectOnTapState();
}

class _SelectOnTapState extends State<_SelectOnTap> {
  Offset? _down;

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (event) => _down = event.position,
      onPointerUp: (event) {
        final down = _down;
        _down = null;
        if (down != null && (event.position - down).distance <= kTouchSlop) {
          widget.onSelect();
        }
      },
      onPointerCancel: (_) => _down = null,
      child: widget.child,
    );
  }
}

bool _isContainerIndicatorType(String? value) {
  final normalized =
      value?.trim().toLowerCase().replaceAll(RegExp(r'[^a-z]'), '') ?? '';
  return normalized == 'pill' ||
      normalized == 'capsule' ||
      normalized == 'rounded' ||
      normalized == 'roundedhighlight' ||
      normalized == 'container';
}

class QTabBar extends QStatelessWidget {
  final String? widgetId;
  final List<QTab> children;

  /// When set, tabs are generated per data item and rebuilt on every tab
  /// change, receiving the active tab index. This lets per-tab conditional
  /// content react to the selected tab (Current Tab). Takes precedence over
  /// [children] when non-null.
  final List<QTab> Function(int currentIndex)? childrenBuilder;
  final int initialIndex;
  final QPseudoStateStyle? headerStyle;

  const QTabBar({
    super.key,
    this.widgetId,
    this.children = const [],
    this.childrenBuilder,
    this.initialIndex = 0,
    this.headerStyle,
    super.actions,
    super.pseudoState,
  });

  /// The tab list for a given selected index (data-bound builder or static).
  List<QTab> _resolveTabs(int index) =>
      childrenBuilder != null ? childrenBuilder!(index) : children;

  /// Tab count is stable across selection changes (the data list length).
  int get _tabCount => childrenBuilder != null
      ? childrenBuilder!(initialIndex).length
      : children.length;

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    if (_tabCount == 0) return const SizedBox();

    return LayoutBuilder(
      builder: (context, constraints) {
        final tabDirection = activeState.qTabBarStyle?.tabDirection?.trim().toLowerCase();
        final isVertical = tabDirection == 'left' || tabDirection == 'right';
        final isContainerIndicator = _isContainerIndicatorType(
          activeState.qTabBarStyle?.indicatorType,
        );
        final bool hasExplicitIndicatorType = activeState.qTabBarStyle?.indicatorType != null &&
            activeState.qTabBarStyle!.indicatorType!.trim().isNotEmpty &&
            activeState.qTabBarStyle!.indicatorType!.trim().toLowerCase() != 'none' &&
            activeState.qTabBarStyle!.indicatorType!.trim().toLowerCase() != 'default';
        final bool hasExplicitIndicatorColor = activeState.qTabBarStyle?.indicatorColor != null &&
            activeState.qTabBarStyle!.indicatorColor!.trim().isNotEmpty;
        final bool hasIndicator = hasExplicitIndicatorType || hasExplicitIndicatorColor;

        final indicatorColor = getColor(activeState.qTabBarStyle?.indicatorColor, context) ??
            (isContainerIndicator ? Colors.black54 : null) ??
            (hasIndicator ? (DefaultTextStyle.of(context).style.color ?? Colors.black) : Colors.transparent);

        final parentWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        final double? explicitWidth = getSizeValue(
          activeState.dimension?.width,
          context: context,
          parentSize: parentWidth,
        );
        final double? explicitHeight = getSizeValue(
          activeState.dimension?.height,
          context: context,
          parentSize: constraints.maxHeight.isFinite ? constraints.maxHeight : 0.0,
        );

        return Container(
          width: explicitWidth,
          height: explicitHeight,
          decoration: getDecoration(
            dimension: activeState.dimension,
            background: activeState.background,
            decoration: activeState.decoration,
            context: context,
          ),
          child: LayoutBuilder(
            builder: (context, innerConstraints) {
              final finalConstraints = getInnerConstraints(
                innerConstraints,
                activeState.spacing,
                activeState.decoration,
                activeState.layout,
                1,
                context,
              );

              final double? indicatorRadius = getSizeValue(
                activeState.qTabBarStyle?.indicatorRadius,
                context: context,
                parentSize: finalConstraints.maxHeight,
              );

              if (isVertical) {
                return _VerticalTabBar(
                  widgetId: widgetId,
                  resolveTabs: _resolveTabs,
                  tabCount: _tabCount,
                  initialIndex: initialIndex,
                  // Vertical: tabHeaderSize is the side-panel WIDTH, so resolve
                  // percentage values against the available width.
                  headerSize: getSizeValue(
                    activeState.qTabBarStyle?.tabHeaderSize,
                    context: context,
                    parentSize: finalConstraints.maxWidth,
                  ),
                  dividerColor: getColor(activeState.qTabBarStyle?.dividerColor, context) ??
                      Colors.transparent,
                  dividerThickness: getSizeValue(
                        activeState.qTabBarStyle?.dividerSize,
                        context: context,
                        parentSize: finalConstraints.maxWidth,
                      ) ??
                      1.0,
                  indicatorColor: indicatorColor,
                  indicatorWeight: getSizeValue(
                        activeState.qTabBarStyle?.indicatorWeight,
                        context: context,
                        parentSize: finalConstraints.maxHeight,
                      ) ??
                      2.0,
                  indicatorRadius: indicatorRadius,
                  indicatorType: activeState.qTabBarStyle?.indicatorType,
                  onRight: tabDirection == 'right',
                  sidePanelWidth: getSizeValue(
                    activeState.qTabBarStyle?.sidePanelWidth,
                    context: context,
                    parentSize: finalConstraints.maxWidth,
                  ),
                );
              } else {
                final bool isScrollable =
                    getBool(activeState.qTabBarStyle?.isScrollable) ??
                    (activeState.dimension?.overflowType == 'scroll' ||
                     activeState.dimension?.overflowType == 'auto' ||
                     (isContainerIndicator && _tabCount > 3));
                final TabAlignment tabAlignment =
                    getTabAlignment(activeState.qTabBarStyle?.tabAlignment) ??
                    (isScrollable ? TabAlignment.start : TabAlignment.fill);

                return _HorizontalTabBar(
                  widgetId: widgetId,
                  resolveTabs: _resolveTabs,
                  tabCount: _tabCount,
                  initialIndex: initialIndex,
                  hasIndicator: hasIndicator,
                  headerStyle: headerStyle,
                  onBottom: tabDirection == 'bottom',
                  headerSize: getSizeValue(
                    activeState.qTabBarStyle?.tabHeaderSize,
                    context: context,
                    parentSize: finalConstraints.maxHeight,
                  ),
                  dividerColor: getColor(activeState.qTabBarStyle?.dividerColor, context) ??
                      Colors.transparent,
                  dividerThickness: getSizeValue(
                        activeState.qTabBarStyle?.dividerSize,
                        context: context,
                        parentSize: finalConstraints.maxHeight,
                      ) ??
                      1.0,
                  indicatorColor: indicatorColor,
                  indicatorWeight: getSizeValue(
                        activeState.qTabBarStyle?.indicatorWeight,
                        context: context,
                        parentSize: finalConstraints.maxWidth.isFinite
                            ? finalConstraints.maxWidth
                            : parentWidth,
                      ) ??
                      2.0,
                  indicatorRadius: indicatorRadius,
                  indicatorType: activeState.qTabBarStyle?.indicatorType,
                  indicatorSize:
                      getIndicatorSize(activeState.qTabBarStyle?.indicatorType) ??
                          TabBarIndicatorSize.tab,
                  tabAlignment: tabAlignment,
                  isScrollable: isScrollable,
                  labelPadding: activeState.qTabBarStyle?.labelPadding != null
                      ? EdgeInsets.symmetric(
                          horizontal: getSizeValue(
                                activeState.qTabBarStyle?.labelPadding,
                                context: context,
                                parentSize: finalConstraints.maxWidth.isFinite
                                    ? finalConstraints.maxWidth
                                    : parentWidth,
                              ) ??
                              0.0,
                        )
                      : EdgeInsets.zero,
                );
              }
            },
          ),
        );
      },
    );
  }
}

// â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
// Horizontal tab bar (Top / Bottom)
// â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
class _HorizontalTabBar extends StatefulWidget {
  final String? widgetId;
  // Resolves the tab list for a given selected index. Re-invoked on every tab
  // change so per-tab conditional content reacts to the active tab.
  final List<QTab> Function(int currentIndex) resolveTabs;
  final int tabCount;
  final int initialIndex;
  final bool onBottom;
  final double? headerSize;
  final Color dividerColor;
  final double dividerThickness;
  final Color indicatorColor;
  final double indicatorWeight;
  final double? indicatorRadius;
  final TabBarIndicatorSize? indicatorSize;
  final TabAlignment? tabAlignment;
  final bool isScrollable;
  final EdgeInsets labelPadding;
  final String? indicatorType;
  final bool hasIndicator;
  final QPseudoStateStyle? headerStyle;

  const _HorizontalTabBar({
    this.widgetId,
    required this.resolveTabs,
    required this.tabCount,
    required this.initialIndex,
    required this.onBottom,
    required this.headerSize,
    required this.dividerColor,
    required this.dividerThickness,
    required this.indicatorColor,
    required this.indicatorWeight,
    this.indicatorRadius,
    required this.indicatorSize,
    required this.tabAlignment,
    required this.isScrollable,
    required this.labelPadding,
    this.indicatorType,
    this.hasIndicator = false,
    this.headerStyle,
  });

  @override
  State<_HorizontalTabBar> createState() => _HorizontalTabBarState();
}

class _HorizontalTabBarState extends State<_HorizontalTabBar>
    with SingleTickerProviderStateMixin
    implements QTabBarController {
  late TabController _controller;
  late final ValueNotifier<int> _currentTabNotifier;

  @override
  ValueListenable<int> get currentTabListenable => _currentTabNotifier;

  @override
  int getCurrentTab() => _controller.index;

  @override
  int getTotalTabs() => widget.tabCount;

  @override
  void nextTab() {
    if (!mounted || widget.tabCount <= 0) return;
    if (_controller.index < widget.tabCount - 1) {
      _controller.animateTo(_controller.index + 1);
    }
  }

  @override
  void previousTab() {
    if (!mounted || widget.tabCount <= 0) return;
    if (_controller.index > 0) {
      _controller.animateTo(_controller.index - 1);
    }
  }

  @override
  void setTab(int index) {
    if (!mounted || widget.tabCount <= 0) return;
    final clamped = index.clamp(0, widget.tabCount - 1);
    _controller.animateTo(clamped);
  }

  @override
  void initState() {
    super.initState();
    _controller = _buildController(widget.initialIndex);
    _currentTabNotifier = ValueNotifier<int>(_controller.index);
    if (widget.widgetId != null && widget.widgetId!.isNotEmpty) {
      QTabBarControllerRegistry.instance.register(widget.widgetId!, this);
    }
  }

  @override
  void didUpdateWidget(_HorizontalTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.widgetId != widget.widgetId) {
      if (oldWidget.widgetId != null && oldWidget.widgetId!.isNotEmpty) {
        QTabBarControllerRegistry.instance.unregister(oldWidget.widgetId!, this);
      }
      if (widget.widgetId != null && widget.widgetId!.isNotEmpty) {
        QTabBarControllerRegistry.instance.register(widget.widgetId!, this);
      }
    }
    // The tab list can load/change after the first frame; keep the controller's
    // length in sync so a grown/shrunk list never triggers a RangeError.
    if (oldWidget.tabCount != widget.tabCount) {
      final preserved = _controller.index;
      _controller.dispose();
      _controller = _buildController(preserved);
      _currentTabNotifier.value = _controller.index;
    }
  }

  TabController _buildController(int desiredIndex) {
    final controller = TabController(
      length: widget.tabCount,
      initialIndex: widget.tabCount > 0
          ? desiredIndex.clamp(0, widget.tabCount - 1)
          : 0,
      vsync: this,
    );
    int lastIndex = controller.index;
    controller.addListener(() {
      if (controller.index != lastIndex) {
        lastIndex = controller.index;
        _currentTabNotifier.value = controller.index;
        setState(() {});
      }
    });
    return controller;
  }

  @override
  void dispose() {
    if (widget.widgetId != null && widget.widgetId!.isNotEmpty) {
      QTabBarControllerRegistry.instance.unregister(widget.widgetId!, this);
    }
    _currentTabNotifier.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _select(int index) {
    if (index >= 0 && index < _controller.length && index != _controller.index) {
      _controller.animateTo(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isContainerIndicator = _isContainerIndicatorType(
      widget.indicatorType,
    );
    // Resolve tabs for the active index so conditional (Current Tab) content
    // rebuilds on selection change.
    final resolvedTabs = widget.resolveTabs(_controller.index);
    final tabWidgets = resolvedTabs
        .map((t) => t.headerChildren.isNotEmpty
            ? t.headerChildren.first
            : const SizedBox())
        .toList();
    final bodyWidgets = resolvedTabs
        .map((t) =>
            t.bodyChildren.isNotEmpty ? t.bodyChildren.first : const SizedBox())
        .toList();
    // Inspect the active tab header to detect whether this tab bar has pill/capsule
    // active background styling (matching React's `effectiveIndicatorColor = activeHeaderBg || indicatorColor`).
    final activeHeader = tabWidgets.isNotEmpty &&
            _controller.index >= 0 &&
            _controller.index < tabWidgets.length
        ? tabWidgets[_controller.index]
        : null;

    final String? activeBgStr = (activeHeader is QTabHeader)
        ? activeHeader.pseudoState?.normal?.background?.bgColor
        : null;
    final String? activeRadiusStr = (activeHeader is QTabHeader)
        ? (activeHeader.pseudoState?.normal?.decoration?.borderRadiusTopLeft ??
            activeHeader.pseudoState?.normal?.decoration?.borderRadiusTopRight)
        : null;

    final Color? activeHeaderBgColor = (activeBgStr != null && activeBgStr.isNotEmpty)
        ? getColor(activeBgStr, context)
        : null;

    final bool isPillMode = isContainerIndicator ||
        (activeHeaderBgColor != null &&
            activeHeaderBgColor != Colors.transparent &&
            widget.headerStyle != null);

    final Color effectiveIndicatorColor = isPillMode
        ? (activeHeaderBgColor ?? widget.indicatorColor)
        : widget.indicatorColor;

    final double effectiveIndicatorRadius = activeRadiusStr != null
        ? (getSizeValue(activeRadiusStr, context: context) ?? 12.0)
        : (widget.indicatorRadius ?? 12.0);

    // When isPillMode is active, the sliding indicator owns the active background.
    // Strip the background from QTabHeader so Flutter's TabBar smoothly animates
    // and slides the indicator between tabs without static background flash!
    // Each header is wrapped in _SelectOnTap: a header with its own CMS On Click action wins the gesture arena, so the
    // TabBar's tap-to-select never ran and the tab did not change (847 Tax Configuration). In pill mode the header's own
    // background is stripped (the sliding indicator draws it), exactly as before.
    final tabs = List<Widget>.generate(tabWidgets.length, (i) {
      final w = tabWidgets[i];
      final header = (isPillMode && w is QTabHeader) ? w.copyWithTransparentBackground() : w;
      return Tab(child: _SelectOnTap(onSelect: () => _select(i), child: header));
    });

    final double vPadding = (isContainerIndicator &&
            widget.headerSize != null &&
            widget.indicatorWeight > 4.0 &&
            widget.headerSize! > widget.indicatorWeight)
        ? (widget.headerSize! - widget.indicatorWeight) / 2
        : 0.0;
    final double hPadding = isContainerIndicator ? 4.0 : 0.0;

    final tabBar = SizedBox(
      width: double.infinity,
      height: widget.headerSize,
      child: TabBar(
        controller: _controller,
        tabs: tabs,
        onTap: (index) {
          if (index >= 0 && index < resolvedTabs.length) {
            for (final child in resolvedTabs[index].headerChildren) {
              if (child is QWidget && child.actions?.onClick != null) {
                child.actions!.onClick!();
              }
            }
          }
        },
        isScrollable: widget.isScrollable,
        tabAlignment: widget.tabAlignment,
        indicatorSize: isPillMode ? TabBarIndicatorSize.tab : widget.indicatorSize,
        dividerColor: widget.hasIndicator ? widget.dividerColor : Colors.transparent,
        dividerHeight: widget.hasIndicator ? widget.dividerThickness : 0.0,
        indicatorColor: effectiveIndicatorColor,
        indicatorWeight: (isPillMode || !widget.hasIndicator)
            ? 0.0
            : widget.indicatorWeight,
        indicatorPadding: isPillMode
            ? EdgeInsets.zero
            : EdgeInsets.symmetric(
                horizontal: hPadding,
                vertical: vPadding,
              ),
        indicator: isPillMode
            ? BoxDecoration(
                borderRadius:
                    BorderRadius.circular(effectiveIndicatorRadius),
                color: effectiveIndicatorColor,
              )
            // The CMS lets a designer set the weight to 0px to hide the
            // indicator, but TabBar asserts indicatorWeight > 0 unless it is
            // given an indicator. An empty decoration paints nothing.
            : (!widget.hasIndicator || widget.indicatorWeight <= 0
                ? const BoxDecoration()
                : null),
        labelPadding: widget.labelPadding,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
      ),
    );

    Widget wrappedTabBar = tabBar;
    if (widget.headerStyle != null) {
      final hs = widget.headerStyle!;
      final hDec = getDecoration(
        dimension: hs.dimension,
        background: hs.background,
        decoration: hs.decoration,
        context: context,
      );
      final hPad = getPadding(
        paddingLeft: hs.spacing?.paddingLeft,
        paddingRight: hs.spacing?.paddingRight,
        paddingTop: hs.spacing?.paddingTop,
        paddingBottom: hs.spacing?.paddingBottom,
        context: context,
      );
      final double? hHeight = getSizeValue(hs.dimension?.height, context: context);
      wrappedTabBar = Container(
        height: hHeight ?? widget.headerSize,
        decoration: hDec,
        padding: hPad,
        child: tabBar,
      );
    }

    final body = (bodyWidgets.isNotEmpty &&
            _controller.index >= 0 &&
            _controller.index < bodyWidgets.length)
        ? bodyWidgets[_controller.index]
        : const SizedBox.shrink();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: widget.onBottom ? [body, wrappedTabBar] : [wrappedTabBar, body],
    );
  }
}

// â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
// Vertical tab bar (Left / Right)
//
// KEY LAYOUT RULES to stay crash-free:
//  1. NO IntrinsicHeight â€” forbidden when a LayoutBuilder is above us.
//  2. NO Expanded inside the Row â€” would require intrinsic height from parent.
//  3. sidePanel uses fixed/configurable width (IntrinsicWidth is unsafe with LayoutBuilder).
//  4. body is a plain IndexedStack â€” sizes to its selected child naturally.
// â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
class _VerticalTabBar extends StatefulWidget {
  final String? widgetId;
  // Resolves the tab list for a given selected index (see _HorizontalTabBar).
  final List<QTab> Function(int currentIndex) resolveTabs;
  final int tabCount;
  final int initialIndex;
  final double? headerSize;
  final Color dividerColor;
  final double dividerThickness;
  final Color indicatorColor;
  final double indicatorWeight;
  final double? indicatorRadius;
  final String? indicatorType;
  final bool onRight;
  final double? sidePanelWidth;

  const _VerticalTabBar({
    this.widgetId,
    required this.resolveTabs,
    required this.tabCount,
    required this.initialIndex,
    required this.headerSize,
    required this.dividerColor,
    required this.dividerThickness,
    required this.indicatorColor,
    required this.indicatorWeight,
    this.indicatorRadius,
    this.indicatorType,
    required this.onRight,
    this.sidePanelWidth,
  });

  @override
  State<_VerticalTabBar> createState() => _VerticalTabBarState();
}

class _VerticalTabBarState extends State<_VerticalTabBar>
    implements QTabBarController {
  late int _selectedIndex;
  late final ValueNotifier<int> _currentTabNotifier;

  @override
  ValueListenable<int> get currentTabListenable => _currentTabNotifier;

  @override
  int getCurrentTab() => _selectedIndex;

  @override
  int getTotalTabs() => widget.tabCount;

  @override
  void nextTab() {
    if (!mounted || widget.tabCount <= 0) return;
    if (_selectedIndex < widget.tabCount - 1) {
      setState(() {
        _selectedIndex++;
        _currentTabNotifier.value = _selectedIndex;
      });
    }
  }

  @override
  void previousTab() {
    if (!mounted || widget.tabCount <= 0) return;
    if (_selectedIndex > 0) {
      setState(() {
        _selectedIndex--;
        _currentTabNotifier.value = _selectedIndex;
      });
    }
  }

  @override
  void setTab(int index) {
    if (!mounted || widget.tabCount <= 0) return;
    final clamped = index.clamp(0, widget.tabCount - 1);
    setState(() {
      _selectedIndex = clamped;
      _currentTabNotifier.value = _selectedIndex;
    });
  }

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.tabCount > 0
        ? widget.initialIndex.clamp(0, widget.tabCount - 1)
        : 0;
    _currentTabNotifier = ValueNotifier<int>(_selectedIndex);
    if (widget.widgetId != null && widget.widgetId!.isNotEmpty) {
      QTabBarControllerRegistry.instance.register(widget.widgetId!, this);
    }
  }

  @override
  void didUpdateWidget(_VerticalTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.widgetId != widget.widgetId) {
      if (oldWidget.widgetId != null && oldWidget.widgetId!.isNotEmpty) {
        QTabBarControllerRegistry.instance.unregister(oldWidget.widgetId!, this);
      }
      if (widget.widgetId != null && widget.widgetId!.isNotEmpty) {
        QTabBarControllerRegistry.instance.register(widget.widgetId!, this);
      }
    }
    if (widget.tabCount > 0 && _selectedIndex >= widget.tabCount) {
      _selectedIndex = widget.tabCount - 1;
      _currentTabNotifier.value = _selectedIndex;
    }
  }

  @override
  void dispose() {
    if (widget.widgetId != null && widget.widgetId!.isNotEmpty) {
      QTabBarControllerRegistry.instance.unregister(widget.widgetId!, this);
    }
    _currentTabNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isContainerIndicator = _isContainerIndicatorType(
      widget.indicatorType,
    );
    // Resolve tabs for the active index so conditional (Current Tab) content
    // rebuilds on selection change.
    final resolvedTabs = widget.resolveTabs(_selectedIndex);
    final tabWidgets = resolvedTabs
        .map((t) => t.headerChildren.isNotEmpty
            ? t.headerChildren.first
            : const SizedBox())
        .toList();
    final bodyWidgets = resolvedTabs
        .map((t) =>
            t.bodyChildren.isNotEmpty ? t.bodyChildren.first : const SizedBox())
        .toList();

    // IntrinsicWidth is removed because children (like QTabHeader) use LayoutBuilder,
    // border/margin, etc.
    final sidePanel = SizedBox(
      width: widget.sidePanelWidth ?? widget.headerSize ?? 160.0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: List.generate(tabWidgets.length, (i) {
          return _VerticalTabItem(
            tab: _SelectOnTap(
              onSelect: () => setState(() => _selectedIndex = i),
              child: tabWidgets[i],
            ),
            isSelected: i == _selectedIndex,
            onTap: () {
              setState(() {
                _selectedIndex = i;
                _currentTabNotifier.value = i;
              });
              if (i >= 0 && i < resolvedTabs.length) {
                for (final child in resolvedTabs[i].headerChildren) {
                  if (child is QWidget && child.actions?.onClick != null) {
                    child.actions!.onClick!();
                  }
                }
              }
            },
            indicatorColor: widget.indicatorColor,
            indicatorWeight: widget.indicatorWeight,
            indicatorRadius: widget.indicatorRadius,
            indicatorType: widget.indicatorType,
            onRight: widget.onRight,
            isContainerIndicator: isContainerIndicator,
          );
        }),
      ),
    );

    final divider = widget.dividerThickness > 0
        ? SizedBox(
            width: widget.dividerThickness,
            child: DecoratedBox(
              decoration: BoxDecoration(color: widget.dividerColor),
            ),
          )
        : const SizedBox.shrink();

    final currentBody = (bodyWidgets.isNotEmpty &&
            _selectedIndex >= 0 &&
            _selectedIndex < bodyWidgets.length)
        ? bodyWidgets[_selectedIndex]
        : const SizedBox.shrink();

    final body = Expanded(
      child: currentBody,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: widget.onRight
          ? [body, divider, Flexible(flex: 0, child: sidePanel)]
          : [Flexible(flex: 0, child: sidePanel), divider, body],
    );
  }
}

class _VerticalTabItem extends StatefulWidget {
  final Widget tab;
  final bool isSelected;
  final VoidCallback onTap;
  final Color indicatorColor;
  final double indicatorWeight;
  final double? indicatorRadius;
  final String? indicatorType;
  final bool onRight;
  final bool isContainerIndicator;

  const _VerticalTabItem({
    required this.tab,
    required this.isSelected,
    required this.onTap,
    required this.indicatorColor,
    required this.indicatorWeight,
    this.indicatorRadius,
    this.indicatorType,
    required this.onRight,
    required this.isContainerIndicator,
  });

  @override
  State<_VerticalTabItem> createState() => _VerticalTabItemState();
}

class _VerticalTabItemState extends State<_VerticalTabItem> {
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        // No fixed height: the item shrinks to the header's natural height. A
        // Column hands its children an unbounded main-axis (height) constraint,
        // so a QTabHeader with `height: auto` stays auto and collapses to content
        // instead of expanding to fill a fixed slot.
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: widget.isContainerIndicator && widget.isSelected
                ? widget.indicatorColor
                : null,
            borderRadius: widget.isContainerIndicator && widget.isSelected
                ? BorderRadius.circular(widget.indicatorRadius ?? 8.0)
                : null,
            border: widget.isContainerIndicator
                ? null
                : Border(
                    left: !widget.onRight
                        ? BorderSide(
                            color: widget.isSelected
                                ? widget.indicatorColor
                                : Colors.transparent,
                            width: widget.indicatorWeight,
                          )
                        : BorderSide.none,
                    right: widget.onRight
                        ? BorderSide(
                            color: widget.isSelected
                                ? widget.indicatorColor
                                : Colors.transparent,
                            width: widget.indicatorWeight,
                          )
                        : BorderSide.none,
                  ),
          ),
          child: IgnorePointer(
            child: widget.tab,
          ),
        ),
      ),
    );
  }
}

