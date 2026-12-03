import 'package:flutter/material.dart' hide Decoration;
import 'package:qlib/qlib.dart';
import 'package:qlib/src/q_dropdown/widgets/kuick_dropdown_button.dart';

class QDropdown extends QStatefulWidget {
  final List<String> items;
  final List<String>? itemValues;
  final ValueChanged<String?>? onChanged;
  final QDropdownConfig? config;
  final SelectionValidationConfig? validationConfig;

  const QDropdown({
    super.key,
    required this.items,
    this.itemValues,
    this.onChanged,
    this.config,
    this.validationConfig,
    super.actions,
    super.pseudoState,
  });

  @override
  State<QDropdown> createState() => _QDropdownInternalState();
}

class _QDropdownInternalState extends QState<QDropdown> {
  late ValueNotifier<String?> _valueNotifier;
  String? _resolvedFieldName;
  bool _initialized = false;

  bool get _hasValueMap =>
      widget.itemValues != null &&
          widget.itemValues!.length == widget.items.length;

  // Display label -> stored value (id). Returns the label unchanged if no map.
  String? _toStored(String? label) {
    if (label == null || !_hasValueMap) return label;
    final i = widget.items.indexOf(label);
    return i >= 0 ? widget.itemValues![i] : label;
  }

  // Stored value (id) -> display label. Returns null if empty or unknown.
  String? _toDisplay(String? stored) {
    if (stored == null || stored.isEmpty) return null;
    if (_hasValueMap) {
      final i = widget.itemValues!.indexOf(stored);
      if (i >= 0) return widget.items[i];
    }
    if (widget.items.contains(stored)) return stored;
    return null;
  }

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
    final initialDisplay = _toDisplay(_config?.selectedValue) ?? (widget.items.isNotEmpty ? widget.items.first : null);
    _valueNotifier = ValueNotifier(initialDisplay);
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
      if (formValue != null) {
        _valueNotifier.value = _toDisplay(formValue.toString());
      } else if (_config?.selectedValue != null) {
        _valueNotifier.value = _toDisplay(_config?.selectedValue);
      } else if (widget.items.isNotEmpty) {
        _valueNotifier.value = widget.items.first;
      }
      if (_valueNotifier.value != null) {
        final stored = _toStored(_valueNotifier.value);
        if (_config?.formId != null && _resolvedFieldName != null) {
          QFormManager().updateField(
            _config!.formId!,
            _resolvedFieldName!,
            stored,
          );
          QFormManager().claimField(
            _config!.formId!,
            _resolvedFieldName!,
            this,
          );
        }
        if (widget.onChanged != null && stored != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              widget.onChanged!(stored);
            }
          });
        }
      }
    }
  }

  @override
  void didUpdateWidget(QDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldConfig = oldWidget.config ?? oldWidget.pseudoState?.normal?.qDropdownConfig;
    if (_config?.selectedValue != oldConfig?.selectedValue ||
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
      if (formValue != null) {
        _valueNotifier.value = _toDisplay(formValue.toString());
      } else if (_config?.selectedValue != null) {
        _valueNotifier.value = _toDisplay(_config?.selectedValue);
      } else if (widget.items.isNotEmpty) {
        _valueNotifier.value = widget.items.first;
      }
      if (_valueNotifier.value != null) {
        final stored = _toStored(_valueNotifier.value);
        if (_config?.formId != null && _resolvedFieldName != null) {
          QFormManager().updateField(
            _config!.formId!,
            _resolvedFieldName!,
            stored,
          );
          QFormManager().claimField(
            _config!.formId!,
            _resolvedFieldName!,
            this,
          );
        }
        if (widget.onChanged != null && stored != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              widget.onChanged!(stored);
            }
          });
        }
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
    _valueNotifier.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final mediaSize = MediaQuery.of(context).size;
        final parentWidth = constraints.maxWidth.isInfinite
            ? mediaSize.width
            : constraints.maxWidth;
        final parentHeight = constraints.maxHeight.isInfinite
            ? mediaSize.height
            : constraints.maxHeight;

        final currentDimension = activeState.dimension;
        final currentBackground = activeState.background;
        final currentDecoration = activeState.decoration;

        final width = getSizeValue(
          currentDimension?.width,
          context: context,
          parentSize: parentWidth,
        ) ?? (constraints.maxWidth.isFinite ? constraints.maxWidth : null);
        final height = getSizeValue(
          currentDimension?.height,
          context: context,
          parentSize: parentHeight,
        );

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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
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
                    valueListenable: _valueNotifier,
                    hint: config?.hintText != null
                        ? Text(
                      config!.hintText!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      softWrap: false,
                      style: parseTextStyle(
                        config?.hintStyle,
                        context,
                        includePseudoState: false,
                      ),
                    )
                        : null,
                    style: parseTextStyle(config?.style ?? activeState.textStyle, context),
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
                        final base = parseTextStyle(config?.style ?? activeState.textStyle, context, includePseudoState: false).color;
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
                      errorStyle: parseTextStyle(
                        widget.validationConfig?.validationStyle,
                        context,
                        includePseudoState: false,
                      ),
                    ),
                    validator: (value) {
                      String? error;
                      if (widget.validationConfig?.required == 'true') {
                        if (value == null || value.isEmpty) {
                          error = widget.validationConfig?.requiredError ?? "Required";
                        }
                      }
                      if (config?.formId != null && _resolvedFieldName != null) {
                        QFormManager().updateError(
                          config!.formId!,
                          _resolvedFieldName!,
                          error,
                        );
                      }
                      return null;
                    },
                    items: widget.items.map((String item) {
                      return DropdownItem<String>(
                        value: item,
                        child: Text(
                          item,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          softWrap: false,
                          style: parseTextStyle(config?.style ?? activeState.textStyle, context),
                        ),
                      );
                    }).toList(),
                    onChanged: (String? value) {
                      _valueNotifier.value = value;
                      final storedValue = _toStored(value);
                      widget.onChanged?.call(storedValue);
                      if (config?.formId != null && _resolvedFieldName != null) {
                        QFormManager().updateField(
                          config!.formId!,
                          _resolvedFieldName!,
                          storedValue,
                        );
                        QFormManager().claimField(
                          config!.formId!,
                          _resolvedFieldName!,
                          this,
                        );
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
