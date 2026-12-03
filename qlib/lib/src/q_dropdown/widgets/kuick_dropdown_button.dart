import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

part 'dropdown_item.dart';
part 'dropdown_menu.dart';
part 'dropdown_menu_separators.dart';
part 'dropdown_route.dart';
part 'seperated_sliver_child_builder_delegate.dart';
part '../model/button_style_data.dart';
part '../model/dropdown_style_data.dart';
part '../model/enums.dart';
part '../model/menu_item_style_data.dart';
part '../utils/utils.dart';

typedef DropdownButton2Builder = Iterable<Widget> Function(BuildContext context);
typedef SelectedMenuItemBuilder = Widget Function(BuildContext context, Widget child);
typedef DropdownBuilder = Widget Function(BuildContext context, Widget child);
typedef OnMenuStateChangeFn = void Function(bool isOpen);
typedef SearchMatchFn<T> = bool Function(DropdownItem<T> item, String searchValue);

class KuickDropdownButton<T> extends StatefulWidget {
  const KuickDropdownButton({
    super.key,
    required this.items,
    this.selectedItemBuilder,
    this.valueListenable,
    this.multiValueListenable,
    this.hint,
    this.disabledHint,
    this.onChanged,
    this.onMenuStateChange,
    this.style,
    this.underline,
    this.isDense = false,
    this.isExpanded = false,
    this.focusNode,
    this.autofocus = false,
    this.enableFeedback,
    this.alignment = AlignmentDirectional.centerStart,
    this.buttonStyleData,
    this.iconStyleData = const IconStyleData(),
    this.dropdownStyleData = const DropdownStyleData(),
    this.menuItemStyleData = const MenuItemStyleData(),
    this.dropdownSearchData,
    this.dropdownSeparator,
    this.customButton,
    this.openWithLongPress = false,
    this.barrierDismissible = true,
    this.barrierCoversButton = true,
    this.barrierColor,
    this.barrierLabel,
    this.openDropdownListenable,
  }) : assert(
         valueListenable == null || multiValueListenable == null,
         'Only one of valueListenable or multiValueListenable can be used.',
       ),
       _inputDecoration = null,
       _isEmpty = false,
       _hasError = false;

  const KuickDropdownButton._formField({
    super.key,
    required this.items,
    required this.selectedItemBuilder,
    required this.valueListenable,
    required this.multiValueListenable,
    required this.hint,
    required this.disabledHint,
    required this.onChanged,
    required this.onMenuStateChange,
    required this.style,
    required this.isDense,
    required this.isExpanded,
    required this.focusNode,
    required this.autofocus,
    required this.enableFeedback,
    required this.alignment,
    required this.buttonStyleData,
    required this.iconStyleData,
    required this.dropdownStyleData,
    required this.menuItemStyleData,
    required this.dropdownSearchData,
    required this.dropdownSeparator,
    required this.customButton,
    required this.openWithLongPress,
    required this.barrierDismissible,
    required this.barrierCoversButton,
    required this.barrierColor,
    required this.barrierLabel,
    required this.openDropdownListenable,
    required InputDecoration inputDecoration,
    required bool isEmpty,
    required bool hasError,
  }) : underline = null,
       _inputDecoration = inputDecoration,
       _isEmpty = isEmpty,
       _hasError = hasError;

  final List<DropdownItem<T>>? items;
  final DropdownButton2Builder? selectedItemBuilder;
  final ValueListenable<T?>? valueListenable;
  final ValueListenable<Iterable<T>>? multiValueListenable;
  final Widget? hint;
  final Widget? disabledHint;
  final ValueChanged<T?>? onChanged;
  final OnMenuStateChangeFn? onMenuStateChange;
  final TextStyle? style;
  final Widget? underline;
  final bool isDense;
  final bool isExpanded;
  final FocusNode? focusNode;
  final bool autofocus;
  final bool? enableFeedback;
  final AlignmentGeometry alignment;
  final ButtonStyleData? buttonStyleData;
  final IconStyleData iconStyleData;
  final DropdownStyleData dropdownStyleData;
  final MenuItemStyleData menuItemStyleData;
  final DropdownSearchData<T>? dropdownSearchData;
  final DropdownSeparator<T>? dropdownSeparator;
  final Widget? customButton;
  final bool openWithLongPress;
  final bool barrierDismissible;
  final bool barrierCoversButton;
  final Color? barrierColor;
  final String? barrierLabel;
  final Listenable? openDropdownListenable;
  final InputDecoration? _inputDecoration;
  final bool _isEmpty;
  final bool _hasError;

  @override
  State<KuickDropdownButton<T>> createState() => KuickDropdownButtonState<T>();
}

class KuickDropdownButtonState<T> extends State<KuickDropdownButton<T>> with WidgetsBindingObserver {
  int? _selectedIndex;
  _DropdownRoute<T>? _dropdownRoute;
  Orientation? _lastOrientation;
  FocusNode? _internalNode;

  ButtonStyleData? get _buttonStyle => widget.buttonStyleData;
  IconStyleData get _iconStyle => widget.iconStyleData;
  DropdownStyleData get _dropdownStyle => widget.dropdownStyleData;
  MenuItemStyleData get _menuItemStyle => widget.menuItemStyleData;
  DropdownSearchData<T>? get _searchData => widget.dropdownSearchData;
  FocusNode get _focusNode => widget.focusNode ?? _internalNode!;

  late Map<Type, Action<Intent>> _actionMap;
  bool _isHovering = false;
  bool _isFocused = false;
  final ValueNotifier<bool> _isMenuExpanded = ValueNotifier<bool>(false);
  final _buttonRectKey = GlobalKey();
  final ValueNotifier<Rect?> _buttonRect = ValueNotifier<Rect?>(null);

  FocusNode _createFocusNode() {
    return FocusNode(debugLabel: '${widget.runtimeType}');
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _updateSelectedIndex();
    widget.valueListenable?.addListener(_updateSelectedIndex);
    widget.multiValueListenable?.addListener(_updateSelectedIndex);
    widget.openDropdownListenable?.addListener(_programmaticallyOpenDropdown);
    if (widget.focusNode == null) {
      _internalNode ??= _createFocusNode();
    }
    _actionMap = <Type, Action<Intent>>{
      ActivateIntent: CallbackAction<ActivateIntent>(
        onInvoke: (ActivateIntent intent) => _handleTap(),
      ),
      ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(
        onInvoke: (ButtonActivateIntent intent) => _handleTap(),
      ),
    };
    _focusNode.addListener(_handleFocusChanged);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.valueListenable?.removeListener(_updateSelectedIndex);
    widget.multiValueListenable?.removeListener(_updateSelectedIndex);
    widget.openDropdownListenable?.removeListener(_programmaticallyOpenDropdown);
    _removeDropdownRoute();
    _focusNode.removeListener(_handleFocusChanged);
    _internalNode?.dispose();
    _isMenuExpanded.dispose();
    _buttonRect.dispose();
    super.dispose();
  }

  void _handleFocusChanged() {
    if (_isFocused != _focusNode.hasFocus) {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    }
  }

  T? get _currentValue {
    if (widget.valueListenable != null) {
      return widget.valueListenable!.value;
    }
    if (widget.multiValueListenable != null) {
      return widget.multiValueListenable!.value.lastOrNull;
    }
    return null;
  }

  void _removeDropdownRoute() {
    _dropdownRoute?.dismiss();
    _dropdownRoute = null;
    _lastOrientation = null;
  }

  @override
  void didUpdateWidget(KuickDropdownButton<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.focusNode != oldWidget.focusNode) {
      oldWidget.focusNode?.removeListener(_handleFocusChanged);
      if (_internalNode != null && widget.focusNode != null) {
        _internalNode!.removeListener(_handleFocusChanged);
      }
      if (widget.focusNode == null) {
        _internalNode ??= _createFocusNode();
      }
      _isFocused = _focusNode.hasFocus;
      _focusNode.addListener(_handleFocusChanged);
    }
    if (widget.valueListenable != oldWidget.valueListenable ||
        widget.multiValueListenable != oldWidget.multiValueListenable) {
      oldWidget.valueListenable?.removeListener(_updateSelectedIndex);
      oldWidget.multiValueListenable?.removeListener(_updateSelectedIndex);
      widget.valueListenable?.addListener(_updateSelectedIndex);
      widget.multiValueListenable?.addListener(_updateSelectedIndex);
    }
    if (widget.openDropdownListenable != oldWidget.openDropdownListenable) {
      oldWidget.openDropdownListenable?.removeListener(_programmaticallyOpenDropdown);
      widget.openDropdownListenable?.addListener(_programmaticallyOpenDropdown);
    }
    _updateSelectedIndex();
  }

  void _updateSelectedIndex() {
    if (widget.items == null ||
        widget.items!.isEmpty ||
        (_currentValue == null &&
            widget.items!
                .where((DropdownItem<T> item) => item.enabled && item.value == _currentValue)
                .isEmpty)) {
      _selectedIndex = null;
      return;
    }
    for (int itemIndex = 0; itemIndex < widget.items!.length; itemIndex++) {
      if (widget.items![itemIndex].value == _currentValue) {
        _selectedIndex = itemIndex;
        return;
      }
    }
  }

  void _programmaticallyOpenDropdown() {
    if (_enabled && !_isMenuExpanded.value) {
      _handleTap();
    }
  }

  @override
  void didChangeMetrics() {
    if (_buttonRect.value == null) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _buttonRectKey.currentContext != null) {
        _buttonRect.value = _getButtonRect();
      }
    });
  }

  TextStyle? get _textStyle => widget.style ?? Theme.of(context).textTheme.titleMedium;

  Rect _getButtonRect() {
    final EdgeInsets contentPadding = _getInputDecorationPadding() ?? EdgeInsets.zero;
    final NavigatorState navigator = Navigator.of(
      context,
      rootNavigator: _dropdownStyle.isFullScreen ?? _dropdownStyle.useRootNavigator,
    );
    final RenderBox itemBox = _buttonRectKey.currentContext!.findRenderObject()! as RenderBox;
    final Rect itemRect =
        itemBox.localToGlobal(Offset.zero, ancestor: navigator.context.findRenderObject()) &
        itemBox.size;
    final denseRect = contentPadding.inflateRect(itemRect);
    if (widget._inputDecoration?.isDense == false) {
      final extraHeight = kMinInteractiveDimension - denseRect.height;
      if (extraHeight > 0) {
        return (contentPadding + EdgeInsets.symmetric(vertical: extraHeight / 2)).inflateRect(
          itemRect,
        );
      }
    }
    return denseRect;
  }

  EdgeInsets? _getInputDecorationPadding() {
    if (widget._inputDecoration case final decoration?) {
      final ThemeData theme = Theme.of(context);
      final TextDirection? textDirection = Directionality.maybeOf(context);
      final EdgeInsets? contentPadding =
          (decoration.contentPadding ?? theme.inputDecorationTheme.contentPadding)?.resolve(
            textDirection,
          );
      final border = decoration.border ?? theme.inputDecorationTheme.border;
      final double gapPadding = switch (border) {
        OutlineInputBorder(:final gapPadding) => gapPadding,
        _ => 0.0,
      };
      final Offset densityOffset = theme.visualDensity.baseSizeAdjustment;
      return contentPadding?.copyWith(
        left: contentPadding.left + gapPadding,
        top: math.max(0, contentPadding.top + densityOffset.dy / 2),
        right: contentPadding.right + gapPadding,
        bottom: math.max(0, contentPadding.bottom + densityOffset.dy / 2),
      );
    } else {
      return null;
    }
  }

  Set<WidgetState> _materialState(InputDecoration decoration) => <WidgetState>{
    if (!decoration.enabled) WidgetState.disabled,
    if (_isFocused) WidgetState.focused,
    if (_isHovering) WidgetState.hovered,
    if (widget._hasError) WidgetState.error,
  };

  BorderRadius? _getInputDecorationBorderRadius(InputDecoration decoration) {
    InputBorder? border;
    if (!decoration.enabled) {
      border = widget._hasError ? decoration.errorBorder : decoration.disabledBorder;
    } else if (_isFocused) {
      border = widget._hasError ? decoration.focusedErrorBorder : decoration.focusedBorder;
    } else {
      border = widget._hasError ? decoration.errorBorder : decoration.enabledBorder;
    }
    border ??= WidgetStateProperty.resolveAs(decoration.border, _materialState(decoration));
    if (border is OutlineInputBorder) {
      return border.borderRadius;
    }
    return null;
  }

  EdgeInsetsGeometry _buttonAdditionalHPadding() {
    final TextDirection? textDirection = Directionality.maybeOf(context);
    final menuItemPadding = _menuItemStyle.padding?.resolve(textDirection) ?? const EdgeInsets.symmetric(horizontal: 16.0);
    final removeItemHPadding =
        _menuItemStyle.useDecorationHorizontalPadding && _getInputDecorationPadding() != null;
    final effectiveMenuItemPadding = menuItemPadding.copyWith(
      left: removeItemHPadding ? 0 : null,
      right: removeItemHPadding ? 0 : null,
    );
    return effectiveMenuItemPadding
        .add(_dropdownStyle.padding ?? EdgeInsets.zero)
        .add(_dropdownStyle.scrollPadding ?? EdgeInsets.zero)
        .resolve(textDirection)
        .copyWith(top: 0, bottom: 0);
  }

  void _handleTap() {
    if (_dropdownRoute != null) {
      return;
    }
    final NavigatorState navigator = Navigator.of(
      context,
      rootNavigator: _dropdownStyle.isFullScreen ?? _dropdownStyle.useRootNavigator,
    );
    final TextDirection? textDirection = Directionality.maybeOf(context);
    final items = widget.items!;
    final separator = widget.dropdownSeparator;
    _buttonRect.value = _getButtonRect();
    _dropdownRoute = _DropdownRoute<T>(
      items: items,
      buttonRect: _buttonRect,
      buttonBorderRadius: widget._inputDecoration != null
          ? _getInputDecorationBorderRadius(widget._inputDecoration!)
          : _getButtonBorderRadius(context),
      selectedIndex: _selectedIndex ?? 0,
      isNoSelectedItem: _selectedIndex == null,
      onChanged: widget.onChanged,
      capturedThemes: InheritedTheme.capture(from: context, to: navigator.context),
      style: _textStyle!,
      barrierDismissible: widget.barrierDismissible,
      barrierColor: widget.barrierColor,
      barrierLabel:
          widget.barrierLabel ?? MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierCoversButton: widget.barrierCoversButton,
      parentFocusNode: _focusNode,
      enableFeedback: widget.enableFeedback ?? true,
      textDirection: textDirection,
      dropdownStyle: _dropdownStyle,
      menuItemStyle: _menuItemStyle,
      inputDecorationPadding: _getInputDecorationPadding(),
      searchData: _searchData,
      isMultiSelect: widget.multiValueListenable != null,
      dropdownSeparator: separator,
    );
    _focusNode.requestFocus();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _dropdownRoute?.childNode.requestFocus();
    });
    final route = _dropdownRoute!;
    navigator.push(route).then<void>((newValue) {
      _removeDropdownRoute();
      if (mounted) {
        _isMenuExpanded.value = false;
      }
      widget.onMenuStateChange?.call(false);
    });
    final rootOverlay = Overlay.maybeOf(context, rootOverlay: true);
    if (rootOverlay != null) {
      for (final entry in route.overlayEntries) {
        if (entry.mounted) {
          entry.remove();
          rootOverlay.insert(entry);
        }
      }
    }
    _isMenuExpanded.value = true;
    widget.onMenuStateChange?.call(true);
  }

  double get _denseButtonHeight {
    final double fontSize =
        _textStyle!.fontSize ?? Theme.of(context).textTheme.titleMedium!.fontSize!;
    final double lineHeight =
        _textStyle!.height ?? Theme.of(context).textTheme.titleMedium!.height ?? 1.0;
    final double scaledFontSize = MediaQuery.textScalerOf(context).scale(fontSize * lineHeight);
    return math.max(scaledFontSize, math.max(_iconStyle.iconSize, 24.0));
  }

  Color get _iconColor {
    final Brightness brightness = Theme.of(context).brightness;
    if (_enabled) {
      return _iconStyle.iconEnabledColor ??
          switch (brightness) {
            Brightness.light => Colors.grey.shade700,
            Brightness.dark => Colors.white70,
          };
    } else {
      return _iconStyle.iconDisabledColor ??
          switch (brightness) {
            Brightness.light => Colors.grey.shade400,
            Brightness.dark => Colors.white10,
          };
    }
  }

  bool get _enabled => widget.items != null && widget.items!.isNotEmpty && widget.onChanged != null;

  Orientation _getOrientation(BuildContext context) {
    Orientation? result = MediaQuery.maybeOrientationOf(context);
    if (result == null) {
      final Size size = View.of(context).physicalSize;
      result = size.width > size.height ? Orientation.landscape : Orientation.portrait;
    }
    return result;
  }

  BorderRadius? _getButtonBorderRadius(BuildContext context) {
    final buttonRadius =
        _buttonStyle?.decoration?.borderRadius ?? _buttonStyle?.foregroundDecoration?.borderRadius;
    if (buttonRadius != null) {
      return buttonRadius.resolve(Directionality.maybeOf(context));
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final Orientation newOrientation = _getOrientation(context);
    _lastOrientation ??= newOrientation;
    if (newOrientation != _lastOrientation) {
      _removeDropdownRoute();
      _lastOrientation = newOrientation;
    }
    final List<Widget> buttonItems = widget.selectedItemBuilder == null
        ? (widget.items != null ? List<Widget>.of(widget.items!) : <Widget>[])
        : List<Widget>.of(widget.selectedItemBuilder!(context));
    int? hintIndex;
    if (widget.hint != null || (!_enabled && widget.disabledHint != null)) {
      final Widget displayedHint = _enabled ? widget.hint! : widget.disabledHint ?? widget.hint!;
      hintIndex = buttonItems.length;
      buttonItems.add(
        DefaultTextStyle(
          style: _textStyle!.copyWith(color: Theme.of(context).hintColor),
          child: IgnorePointer(
            child: displayedHint,
          ),
        ),
      );
    }
    final EdgeInsetsGeometry padding =
        ButtonTheme.of(context).alignedDropdown && widget._inputDecoration == null
        ? const EdgeInsetsDirectional.only(start: 16.0, end: 4.0)
        : EdgeInsets.zero;
    final buttonHeight = _buttonStyle?.height ?? (widget.isDense ? _denseButtonHeight : null);
    final Widget innerItemsWidget = buttonItems.isEmpty
        ? const SizedBox.shrink()
        : ValueListenableBuilder(
            valueListenable:
                widget.valueListenable ?? widget.multiValueListenable ?? ValueNotifier(null),
            builder: (context, _, __) {
              _uniqueValueAssert(
                widget.items,
                widget.valueListenable,
                widget.multiValueListenable,
              );
              Widget item = buttonItems[_selectedIndex ?? hintIndex ?? 0];
              if (item is DropdownItem) {
                item = item.copyWith(
                  alignment: widget.alignment,
                  height: buttonHeight,
                  intrinsicHeight: buttonHeight == null,
                );
              }
              return (buttonHeight != null || widget.isExpanded)
                  ? Align(
                      alignment: widget.alignment,
                      child: item,
                    )
                  : IndexedStack(
                      index: _selectedIndex ?? hintIndex,
                      alignment: widget.alignment,
                      children: buttonHeight != null
                          ? buttonItems
                          : buttonItems.map((item) {
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[item],
                              );
                            }).toList(),
                    );
            },
          );
    Widget result = DefaultTextStyle(
      style: _enabled ? _textStyle! : _textStyle!.copyWith(color: Theme.of(context).disabledColor),
      child:
          widget.customButton ??
          _ConditionalDecoratedBox(
            decoration: _buttonStyle?.decoration?.copyWith(
              boxShadow:
                  _buttonStyle!.decoration!.boxShadow ??
                  kElevationToShadow[_buttonStyle!.elevation ?? 0],
            ),
            foregroundDecoration: _buttonStyle?.foregroundDecoration?.copyWith(
              boxShadow:
                  _buttonStyle!.foregroundDecoration!.boxShadow ??
                  kElevationToShadow[_buttonStyle!.elevation ?? 0],
            ),
            height: buttonHeight,
            width: _buttonStyle?.width,
            child: Padding(
              padding: _buttonStyle?.padding ??
                  padding.add(
                    _buttonStyle?.width == null && _dropdownStyle.width == null
                        ? _buttonAdditionalHPadding()
                        : EdgeInsets.zero,
                  ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (widget.isExpanded) Expanded(child: innerItemsWidget) else innerItemsWidget,
                  IconTheme(
                    data: IconThemeData(
                      color: _iconColor,
                      size: _iconStyle.iconSize,
                    ),
                    child: ValueListenableBuilder<bool>(
                      valueListenable: _isMenuExpanded,
                      builder: (BuildContext context, bool isExpanded, _) {
                        return _iconStyle.openMenuIcon != null
                            ? isExpanded
                                  ? _iconStyle.openMenuIcon!
                                  : _iconStyle.icon
                            : _iconStyle.icon;
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
    if (!DropdownButtonHideUnderline.at(context)) {
      final double bottom = widget.isDense ? 0.0 : 8.0;
      result = Stack(
        children: <Widget>[
          result,
          Positioned(
            left: 0.0,
            right: 0.0,
            bottom: bottom,
            child:
                widget.underline ??
                Container(
                  height: 1.0,
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Color(0xFFBDBDBD),
                        width: 0.0,
                      ),
                    ),
                  ),
                ),
          ),
        ],
      );
    }
    final MouseCursor effectiveMouseCursor = WidgetStateProperty.resolveAs<MouseCursor>(
      WidgetStateMouseCursor.clickable,
      <WidgetState>{
        if (!_enabled) WidgetState.disabled,
      },
    );
    result = KeyedSubtree(key: _buttonRectKey, child: result);
    if (widget._inputDecoration != null) {
      InputDecoration effectiveDecoration = widget._inputDecoration!;
      if (_isFocused) {
        final focusColor = effectiveDecoration.focusColor;
        if (focusColor != null) {
          effectiveDecoration = effectiveDecoration.copyWith(fillColor: focusColor);
        }
      }
      result = Focus(
        canRequestFocus: _enabled,
        focusNode: _focusNode,
        autofocus: widget.autofocus,
        child: MouseRegion(
          onEnter: (PointerEnterEvent event) {
            if (!_isHovering) {
              setState(() {
                _isHovering = true;
              });
            }
          },
          onExit: (PointerExitEvent event) {
            if (_isHovering) {
              setState(() {
                _isHovering = false;
              });
            }
          },
          cursor: effectiveMouseCursor,
          child: GestureDetector(
            onTap: _enabled && !widget.openWithLongPress ? _handleTap : null,
            onLongPress: _enabled && widget.openWithLongPress ? _handleTap : null,
            behavior: HitTestBehavior.opaque,
            child: InputDecorator(
              decoration: effectiveDecoration,
              isEmpty: widget._isEmpty,
              isFocused: _isFocused,
              isHovering: _isHovering,
              child: result,
            ),
          ),
        ),
      );
    } else {
      result = InkWell(
        mouseCursor: effectiveMouseCursor,
        onTap: _enabled && !widget.openWithLongPress ? _handleTap : null,
        onLongPress: _enabled && widget.openWithLongPress ? _handleTap : null,
        canRequestFocus: _enabled,
        focusNode: _focusNode,
        autofocus: widget.autofocus,
        overlayColor: _buttonStyle?.overlayColor,
        enableFeedback: false,
        borderRadius: _getButtonBorderRadius(context),
        child: result,
      );
    }
    final bool childHasButtonSemantic =
        hintIndex != null || (_selectedIndex != null && widget.selectedItemBuilder == null);
    return ValueListenableBuilder<bool>(
      valueListenable: _isMenuExpanded,
      builder: (BuildContext context, bool isExpanded, Widget? child) {
        return Semantics(
          button: !childHasButtonSemantic,
          expanded: isExpanded,
          child: child,
        );
      },
      child: Actions(
        actions: _actionMap,
        child: result,
      ),
    );
  }
}

class KuickDropdownButtonFormField<T> extends FormField<T> {
  KuickDropdownButtonFormField({
    super.key,
    required List<DropdownItem<T>>? items,
    DropdownButton2Builder? selectedItemBuilder,
    ValueListenable<T?>? valueListenable,
    ValueListenable<Iterable<T>>? multiValueListenable,
    Widget? hint,
    Widget? disabledHint,
    this.onChanged,
    OnMenuStateChangeFn? onMenuStateChange,
    TextStyle? style,
    bool isDense = true,
    bool isExpanded = false,
    FocusNode? focusNode,
    bool autofocus = false,
    InputDecoration? decoration,
    super.onSaved,
    super.validator,
    super.errorBuilder,
    super.forceErrorText,
    AutovalidateMode? autovalidateMode,
    bool? enableFeedback,
    AlignmentGeometry alignment = AlignmentDirectional.centerStart,
    FormFieldButtonStyleData? buttonStyleData,
    IconStyleData iconStyleData = const IconStyleData(),
    DropdownStyleData dropdownStyleData = const DropdownStyleData(),
    MenuItemStyleData menuItemStyleData = const MenuItemStyleData(),
    DropdownSearchData<T>? dropdownSearchData,
    DropdownSeparator<T>? dropdownSeparator,
    Widget? customButton,
    bool openWithLongPress = false,
    bool barrierDismissible = true,
    bool barrierCoversButton = true,
    Color? barrierColor,
    String? barrierLabel,
    Listenable? openDropdownListenable,
  }) : assert(
         valueListenable == null || multiValueListenable == null,
         'Only one of valueListenable or multiValueListenable can be used.',
       ),
       decoration = decoration ?? const InputDecoration(),
       super(
         initialValue: valueListenable != null
             ? valueListenable.value
             : multiValueListenable?.value.lastOrNull,
         autovalidateMode: autovalidateMode ?? AutovalidateMode.disabled,
         builder: (FormFieldState<T> field) {
           final DropdownButtonFormField2State<T> state =
               field as DropdownButtonFormField2State<T>;
           InputDecoration effectiveDecoration = (decoration ?? const InputDecoration())
               .applyDefaults(Theme.of(field.context).inputDecorationTheme);
           final bool showSelectedItem =
               items != null &&
               items.where((DropdownItem<T> item) => item.value == state.value).isNotEmpty;
           final bool isDropdownEnabled = onChanged != null && items != null && items.isNotEmpty;
           final Widget? decorationHint = effectiveDecoration.hintText != null
               ? Text(
                    effectiveDecoration.hintText!,
                    style: effectiveDecoration.hintStyle,
                    textDirection: effectiveDecoration.hintTextDirection,
                    maxLines: effectiveDecoration.hintMaxLines,
                  )
               : null;
           final Widget? effectiveHint = hint ?? decorationHint;
           final Widget? effectiveDisabledHint = disabledHint ?? effectiveHint;
           final bool isHintOrDisabledHintAvailable = isDropdownEnabled
               ? effectiveHint != null
               : effectiveHint != null || effectiveDisabledHint != null;
           final bool isEmpty = !showSelectedItem && !isHintOrDisabledHintAvailable;
           if (field.errorText != null || effectiveDecoration.hintText != null) {
             final Widget? error = field.errorText != null && errorBuilder != null
                 ? errorBuilder(state.context, field.errorText!)
                 : null;
             final String? errorText = error == null ? field.errorText : null;
             final String? hintText = effectiveDecoration.hintText != null ? '' : null;
             effectiveDecoration = effectiveDecoration.copyWith(
               error: error,
               errorText: errorText,
               hintText: hintText,
             );
           }
           final bool hasError =
               field.hasError ||
               effectiveDecoration.errorText != null ||
               effectiveDecoration.error != null;
           return Focus(
             canRequestFocus: false,
             skipTraversal: true,
             child: DropdownButtonHideUnderline(
               child: KuickDropdownButton<T>._formField(
                 items: items,
                 selectedItemBuilder: selectedItemBuilder,
                 valueListenable: valueListenable,
                 multiValueListenable: multiValueListenable,
                 hint: effectiveHint,
                 disabledHint: effectiveDisabledHint,
                 onChanged: onChanged == null ? null : state.didChange,
                 onMenuStateChange: onMenuStateChange,
                 style: style,
                 isDense: isDense,
                 isExpanded: isExpanded,
                 focusNode: focusNode,
                 autofocus: autofocus,
                 enableFeedback: enableFeedback,
                 alignment: alignment,
                 buttonStyleData: buttonStyleData?._toButtonStyleData,
                 iconStyleData: iconStyleData,
                 dropdownStyleData: dropdownStyleData,
                 menuItemStyleData: menuItemStyleData,
                 dropdownSearchData: dropdownSearchData,
                 dropdownSeparator: dropdownSeparator,
                 customButton: customButton,
                 openWithLongPress: openWithLongPress,
                 barrierDismissible: barrierDismissible,
                 barrierCoversButton: barrierCoversButton,
                 barrierColor: barrierColor,
                 barrierLabel: barrierLabel,
                 openDropdownListenable: openDropdownListenable,
                 inputDecoration: effectiveDecoration,
                 isEmpty: isEmpty,
                 hasError: hasError,
               ),
             ),
           );
         },
       );

  final ValueChanged<T?>? onChanged;
  final InputDecoration decoration;

  @override
  FormFieldState<T> createState() => DropdownButtonFormField2State<T>();
}

class DropdownButtonFormField2State<T> extends FormFieldState<T> {
  KuickDropdownButtonFormField<T> get _dropdownButtonFormField => widget as KuickDropdownButtonFormField<T>;

  @override
  void didChange(T? value) {
    super.didChange(value);
    _dropdownButtonFormField.onChanged?.call(value);
  }

  @override
  void didUpdateWidget(KuickDropdownButtonFormField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      setValue(widget.initialValue);
    }
  }

  @override
  void reset() {
    super.reset();
    _dropdownButtonFormField.onChanged?.call(value);
  }
}
