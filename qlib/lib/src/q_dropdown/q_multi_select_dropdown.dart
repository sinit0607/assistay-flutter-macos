import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' hide Decoration;
import 'package:qlib/qlib.dart';
import 'package:qlib/src/q_dropdown/widgets/kuick_dropdown_button.dart';

class QMultiSelectDropdown extends QStatefulWidget {
  final List<String> items;
  // Optional stored values (e.g. ids) parallel to [items] (display labels). When
  // provided, the chips show labels but the form stores their matching values.
  final List<String>? itemValues;
  final List<String>? selectedValues;
  final ValueChanged<List<String>?>? onChanged;
  final QDropdownConfig? config;
  final SelectionValidationConfig? validationConfig;

  const QMultiSelectDropdown({
    super.key,
    required this.items,
    this.itemValues,
    this.selectedValues,
    this.onChanged,
    this.config,
    this.validationConfig,
    super.actions,
    super.pseudoState,
  });

  @override
  State<QMultiSelectDropdown> createState() => _QMultiSelectDropdownImplState();
}

class _QMultiSelectDropdownImplState extends QState<QMultiSelectDropdown> {
  late List<String> _selectedItems;
  late ValueNotifier<Iterable<String>> _multiValueNotifier;
  String? _resolvedFieldName;
  bool _initialized = false;

  bool get _hasValueMap =>
      widget.itemValues != null &&
          widget.itemValues!.length == widget.items.length;

  // Display label -> stored value (id); identity when no map.
  String _toStored(String label) {
    if (!_hasValueMap) return label;
    final i = widget.items.indexOf(label);
    return i >= 0 ? widget.itemValues![i] : label;
  }

  // Stored value (id) -> display label; identity when it's not a known value.
  String _toDisplay(String stored) {
    if (!_hasValueMap) return stored;
    final i = widget.itemValues!.indexOf(stored);
    return i >= 0 ? widget.items[i] : stored;
  }

  // Builds the displayed (label) selection from a raw list that may hold ids.
  List<String> _displayList(Iterable raw) =>
      raw.map((v) => _toDisplay(v.toString())).toList();

  bool _isHovered = false;
  late FocusNode _focusNode;

  void _onFocusChanged() {
    if (mounted) setState(() {});
  }

  QDropdownConfig? get _config => widget.config ?? widget.pseudoState?.normal?.qDropdownConfig;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChanged);
    _selectedItems = List<String>.from(widget.selectedValues ?? []);
    _multiValueNotifier = ValueNotifier<Iterable<String>>(_selectedItems);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final index = QRepeaterIndex.of(context);
    final newResolvedFieldName = (index != null && _config?.fieldName != null)
        ? '${_config!.fieldName}_${index.index}'
        : _config?.fieldName;

    if (!_initialized || newResolvedFieldName != _resolvedFieldName) {
      _resolvedFieldName = newResolvedFieldName;
      _initialized = true;
      final formValue = (_config?.formId != null && _resolvedFieldName != null)
          ? QFormManager().getFieldValue(_config!.formId!, _resolvedFieldName!)
          : null;
      _selectedItems = formValue is List
          ? _displayList(formValue)
          : _displayList(widget.selectedValues ?? []);
      _multiValueNotifier.value = List<String>.from(_selectedItems);
      // Seed the form so a preselected default is submitted even if untouched.
      if (_config?.formId != null && _resolvedFieldName != null) {
        QFormManager().updateField(
          _config!.formId!,
          _resolvedFieldName!,
          _selectedItems.map((l) => _toStored(l)).toList(),
        );
        QFormManager().claimField(_config!.formId!, _resolvedFieldName!, this);
      }
    }
  }

  @override
  void didUpdateWidget(QMultiSelectDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldConfig = oldWidget.config ?? oldWidget.pseudoState?.normal?.qDropdownConfig;
    if (!listEquals(widget.selectedValues, oldWidget.selectedValues) ||
        _config?.formId != oldConfig?.formId ||
        _config?.fieldName != oldConfig?.fieldName) {
      _initialized = false;
      final index = QRepeaterIndex.of(context);
      _resolvedFieldName = (index != null && _config?.fieldName != null)
          ? '${_config!.fieldName}_${index.index}'
          : _config?.fieldName;
      final formValue = (_config?.formId != null && _resolvedFieldName != null)
          ? QFormManager().getFieldValue(_config!.formId!, _resolvedFieldName!)
          : null;
      _selectedItems = formValue is List
          ? _displayList(formValue)
          : _displayList(widget.selectedValues ?? []);
      scheduleMicrotask(() {
        if (mounted) {
          _multiValueNotifier.value = List<String>.from(_selectedItems);
        }
      });
      if (_config?.formId != null && _resolvedFieldName != null) {
        QFormManager().updateField(
          _config!.formId!,
          _resolvedFieldName!,
          _selectedItems.map((l) => _toStored(l)).toList(),
        );
        QFormManager().claimField(_config!.formId!, _resolvedFieldName!, this);
      }
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChanged);
    if (_config?.formId != null && _resolvedFieldName != null) {
      QFormManager().releaseField(
        _config!.formId!,
        _resolvedFieldName!,
        this,
      );
    }
    _multiValueNotifier.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final mediaSize = MediaQuery.of(context).size;
        final parentWidth = constraints.maxWidth.isInfinite ? mediaSize.width : constraints.maxWidth;
        final parentHeight = constraints.maxHeight.isInfinite ? mediaSize.height : constraints.maxHeight;

        final currentDimension = activeState.dimension;
        final currentBackground = activeState.background;
        final currentDecoration = activeState.decoration;
        final currentTextStyle = activeState.textStyle;

        final width = getSizeValue(currentDimension?.width, context: context, parentSize: parentWidth);
        final height = getSizeValue(currentDimension?.height, context: context, parentSize: parentHeight);
        final config = activeState.qDropdownConfig ?? _config;
        final double padLeft = getSizeValue(activeState.spacing?.paddingLeft, context: context) ?? 0.0;
        final double padRight = getSizeValue(activeState.spacing?.paddingRight, context: context) ?? 0.0;
        final double hPadLeft = padLeft > 10.0 ? 10.0 : (padLeft > 0 ? padLeft : 10.0);
        final double hPadRight = padRight > 10.0 ? 10.0 : (padRight > 0 ? padRight : 10.0);

        return MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) {
              if (mounted) setState(() { _isHovered = true; });
            },
            onExit: (_) {
              if (mounted) setState(() { _isHovered = false; });
            },
            child: Container(
              width: width,
              height: height,
              alignment: Alignment.center,
              decoration: getDecoration(
                dimension: currentDimension,
                background: currentBackground,
                decoration: currentDecoration,
                context: context,
                includePseudoState: false,
              ),
              child: DropdownButtonHideUnderline(
                child: KuickDropdownButtonFormField<String>(
                  focusNode: _focusNode,
                  isExpanded: true,
                  multiValueListenable: _multiValueNotifier,
                  hint: config?.hintText != null ? Text(config!.hintText!, maxLines: 1, overflow: TextOverflow.ellipsis, softWrap: false, style: parseTextStyle(config?.hintStyle, context, includePseudoState: false)) : null,
                  style: parseTextStyle(currentTextStyle, context),
                  buttonStyleData: FormFieldButtonStyleData(
                    width: width,
                    height: height,
                    padding: EdgeInsets.only(left: hPadLeft, right: hPadRight),
                  ),
                  iconStyleData: const IconStyleData(
                    iconSize: 16.0,
                    icon: Icon(Icons.keyboard_arrow_down, size: 16),
                  ),
                  menuItemStyleData: MenuItemStyleData(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    // The item ink had no colour of its own, so hover, press and the focus ring
                    // on the autofocused selected row all came from the app's Material theme -
                    // the stock light one - and painted a pale wash onto a dark menu. Derive it
                    // from the dropdown's own text colour instead, so the highlight reads on
                    // whatever background the CMS set, light or dark.
                    overlayColor: WidgetStateProperty.resolveWith((states) {
                      final base = parseTextStyle(currentTextStyle, context, includePseudoState: false)?.color;
                      if (base == null) return null;
                      if (states.contains(WidgetState.pressed)) return base.withValues(alpha: 0.24);
                      if (states.contains(WidgetState.hovered) ||
                          states.contains(WidgetState.focused)) {
                        return base.withValues(alpha: 0.12);
                      }
                      return null;
                    }),
                  ),
                  // The menu is painted into an overlay that never sees this
                  // widget's styling, so with no decoration it fell back to
                  // Theme.canvasColor - white - while the item labels kept the
                  // dropdown's own white text, leaving the open list unreadable.
                  // Reuse the control's decoration so the menu matches it.
                  dropdownStyleData: DropdownStyleData(
                    useRootNavigator: true,
                    decoration: getDecoration(
                      background: currentBackground,
                      decoration: currentDecoration,
                      context: context,
                      includePseudoState: false,
                    ),
                  ),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    isDense: true,
                    errorStyle: parseTextStyle(widget.validationConfig?.validationStyle, context, includePseudoState: false),
                  ),
                  validator: (value) {
                    String? error;
                    if (widget.validationConfig?.required == 'true') {
                      if (_selectedItems.isEmpty) {
                        error = widget.validationConfig?.requiredError ?? "Required";
                      }
                    }

                    if (config?.formId != null && _resolvedFieldName != null) {
                      QFormManager().updateError(config!.formId!, _resolvedFieldName!, error);
                    }
                    return null;
                  },
                  items: widget.items.map((String item) {
                    return DropdownItem<String>(
                      value: item,
                      closeOnTap: false,
                      child: ValueListenableBuilder<Iterable<String>>(
                        valueListenable: _multiValueNotifier,
                        builder: (context, selected, _) {
                          final isSelected = selected.contains(item);
                          return Row(
                            children: [
                              Checkbox(
                                value: isSelected,
                                onChanged: (bool? val) {},
                              ),
                              const SizedBox(width: 8),
                              Expanded(child: Text(item)),
                            ],
                          );
                        },
                      ),
                    );
                  }).toList(),
                  onChanged: (String? value) {
                    if (value == null) return;
                    setState(() {
                      if (_selectedItems.contains(value)) {
                        _selectedItems.remove(value);
                      } else {
                        _selectedItems.add(value);
                      }
                      _multiValueNotifier.value = List<String>.from(_selectedItems);
                    });
                    widget.onChanged?.call(_selectedItems);
                    if (config?.formId != null && _resolvedFieldName != null) {
                      QFormManager().updateField(
                        config!.formId!,
                        _resolvedFieldName!,
                        _selectedItems.map((l) => _toStored(l)).toList(),
                      );
                      QFormManager().claimField(config!.formId!, _resolvedFieldName!, this);
                    }
                  },
                ),
              ),
            ));
        },
    );
  }
}
