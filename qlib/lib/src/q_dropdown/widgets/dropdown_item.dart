part of 'kuick_dropdown_button.dart';

class DropdownItem<T> extends _DropdownMenuItemContainer {
  const DropdownItem({
    required super.child,
    super.height,
    super.intrinsicHeight,
    super.alignment,
    this.onTap,
    this.value,
    this.enabled = true,
    this.closeOnTap = true,
    super.key,
  });

  final VoidCallback? onTap;
  final T? value;
  final bool enabled;
  final bool closeOnTap;

  DropdownItem<T> copyWith({
    Widget? child,
    double? height,
    bool? intrinsicHeight,
    void Function()? onTap,
    T? value,
    bool? enabled,
    AlignmentGeometry? alignment,
    bool? closeOnTap,
  }) {
    return DropdownItem<T>(
      height: height ?? this.height,
      intrinsicHeight: intrinsicHeight ?? this.intrinsicHeight,
      onTap: onTap ?? this.onTap,
      value: value ?? this.value,
      enabled: enabled ?? this.enabled,
      alignment: alignment ?? this.alignment,
      closeOnTap: closeOnTap ?? this.closeOnTap,
      child: child ?? this.child,
    );
  }
}

class _DropdownMenuItemContainer extends StatelessWidget {
  const _DropdownMenuItemContainer({
    super.key,
    this.alignment = AlignmentDirectional.centerStart,
    required this.child,
    this.height = kMinInteractiveDimension,
    this.intrinsicHeight = false,
  });

  final Widget child;
  final AlignmentGeometry alignment;
  final double height;
  final bool intrinsicHeight;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: SizedBox(
        height: intrinsicHeight ? null : height,
        child: Align(alignment: alignment, child: child),
      ),
    );
  }
}

class _DropdownItemButton<T> extends StatefulWidget {
  const _DropdownItemButton({
    super.key,
    required this.route,
    required this.scrollController,
    required this.textDirection,
    required this.buttonRect,
    required this.constraints,
    required this.mediaQueryPadding,
    required this.itemIndex,
    required this.enableFeedback,
  });

  final _DropdownRoute<T> route;
  final ScrollController scrollController;
  final TextDirection? textDirection;
  final Rect buttonRect;
  final BoxConstraints constraints;
  final EdgeInsets mediaQueryPadding;
  final int itemIndex;
  final bool enableFeedback;

  @override
  _DropdownItemButtonState<T> createState() => _DropdownItemButtonState<T>();
}

class _DropdownItemButtonState<T> extends State<_DropdownItemButton<T>> {
  late CurvedAnimation _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _setOpacityAnimation();
  }

  @override
  void didUpdateWidget(_DropdownItemButton<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.itemIndex != widget.itemIndex ||
        oldWidget.route.animation != widget.route.animation ||
        oldWidget.route.selectedIndex != widget.route.selectedIndex ||
        widget.route.items.length != oldWidget.route.items.length ||
        widget.route.dropdownStyle.openInterval.end !=
            oldWidget.route.dropdownStyle.openInterval.end) {
      _opacityAnimation.dispose();
      _setOpacityAnimation();
    }
  }

  @override
  void dispose() {
    _opacityAnimation.dispose();
    super.dispose();
  }

  void _setOpacityAnimation() {
    final double menuCurveEnd = widget.route.dropdownStyle.openInterval.end;
    final double unit = 0.5 / (widget.route.items.length + 1.5);
    final double start = clampDouble(menuCurveEnd + (widget.itemIndex + 1) * unit, 0.0, 1.0);
    final double end = clampDouble(start + 1.5 * unit, 0.0, 1.0);
    _opacityAnimation = CurvedAnimation(
      parent: widget.route.animation!,
      curve: Interval(start, end),
    );
  }

  void _handleFocusChange(bool focused) {
    final bool inTraditionalMode = switch (FocusManager.instance.highlightMode) {
      FocusHighlightMode.touch => false,
      FocusHighlightMode.traditional => true,
    };

    if (focused && inTraditionalMode) {
      final menuLimits = widget.route.getMenuLimits(
        widget.buttonRect,
        widget.constraints.maxHeight,
        widget.mediaQueryPadding,
        widget.itemIndex,
      );
      widget.scrollController.animateTo(
        menuLimits.scrollOffset,
        curve: Curves.easeInOut,
        duration: const Duration(milliseconds: 100),
      );
    }
  }

  void _handleOnTap() {
    final DropdownItem<T> dropdownItem = widget.route.items[widget.itemIndex];
    dropdownItem.onTap?.call();
    widget.route.onChanged?.call(dropdownItem.value);
    if (dropdownItem.closeOnTap) {
      Navigator.pop(
        context,
        _DropdownRouteResult<T>(dropdownItem.value),
      );
    }
  }

  static const Map<ShortcutActivator, Intent> _webShortcuts = <ShortcutActivator, Intent>{
    SingleActivator(LogicalKeyboardKey.arrowDown): DirectionalFocusIntent(TraversalDirection.down),
    SingleActivator(LogicalKeyboardKey.arrowUp): DirectionalFocusIntent(TraversalDirection.up),
  };

  MenuItemStyleData get _menuItemStyle => widget.route.menuItemStyle;
  EdgeInsets? get _inputDecorationPadding => widget.route.inputDecorationPadding;
  bool get _useDecorationHPadding => _menuItemStyle.useDecorationHorizontalPadding;

  @override
  Widget build(BuildContext context) {
    final DropdownItem<T> dropdownItem = widget.route.items[widget.itemIndex];
    final menuItemPadding =
        _menuItemStyle.padding?.resolve(widget.textDirection) ?? const EdgeInsets.symmetric(horizontal: 16.0);
    Widget child = Padding(
      padding: menuItemPadding.copyWith(
        left: _useDecorationHPadding ? _inputDecorationPadding?.left : null,
        right: _useDecorationHPadding ? _inputDecorationPadding?.right : null,
      ),
      child: dropdownItem,
    );
    if (dropdownItem.enabled) {
      final bool isSelectedItem = !widget.route.isMultiSelect &&
          !widget.route.isNoSelectedItem && widget.itemIndex == widget.route.selectedIndex;
      child = InkWell(
        autofocus: isSelectedItem,
        enableFeedback: widget.enableFeedback,
        onTap: _handleOnTap,
        onFocusChange: _handleFocusChange,
        borderRadius: _menuItemStyle.borderRadius,
        overlayColor: _menuItemStyle.overlayColor,
        child: isSelectedItem
            ? _menuItemStyle.selectedMenuItemBuilder?.call(context, child) ?? child
            : child,
      );
    }
    child = FadeTransition(opacity: _opacityAnimation, child: child);
    if (kIsWeb && dropdownItem.enabled) {
      child = Shortcuts(
        shortcuts: _webShortcuts,
        child: child,
      );
    }
    return Semantics(role: SemanticsRole.menuItem, child: child);
  }
}
