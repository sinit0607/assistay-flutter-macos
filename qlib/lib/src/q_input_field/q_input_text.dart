import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../qlib.dart';

class QInputText extends QStatefulWidget {
  final ValueChanged<String>? onChanged;
  final QImage? prefixIcon;
  final QWidget? suffixIcon;
  final QInputConfig? fieldConfig;
  final InputValidationConfig? validationConfig;

  const QInputText({
    super.key,
    this.onChanged,
    this.prefixIcon,
    this.suffixIcon,
    this.fieldConfig,
    this.validationConfig,
    super.actions,
    super.pseudoState,
  });

  @override
  State<QInputText> createState() => _QInputTextInternalState();
}

class _QInputTextInternalState extends QState<QInputText> {
  final GlobalKey<FormFieldState> _fieldKey = GlobalKey<FormFieldState>();
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _isObscure = false;
  String? _resolvedFieldName;
  bool _initialized = false;

  bool _isHovered = false;

  void _onFocusChanged() {
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChanged);
    _isObscure =
        getBool(widget.fieldConfig?.obscureText) ??
            (widget.fieldConfig?.textInputType?.toLowerCase() == 'password');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final index = QRepeaterIndex.of(context);
    final newResolvedFieldName = (index != null && widget.fieldConfig?.fieldName != null)
        ? '${widget.fieldConfig!.fieldName}_${index.index}'
        : widget.fieldConfig?.fieldName;

    if (!_initialized || newResolvedFieldName != _resolvedFieldName) {
      _resolvedFieldName = newResolvedFieldName;
      _initialized = true;
      final formValue = (widget.fieldConfig?.formId != null && _resolvedFieldName != null)
          ? QFormManager().getFieldValue(widget.fieldConfig!.formId!, _resolvedFieldName!)
          : null;
      final textValue = formValue?.toString() ?? widget.fieldConfig?.initialValue ?? "";
      if (_controller.text != textValue) {
        _controller.text = textValue;
      }
      if (widget.fieldConfig?.formId != null && _resolvedFieldName != null) {
        QFormManager().updateField(
          widget.fieldConfig!.formId!,
          _resolvedFieldName!,
          _controller.text,
        );
        QFormManager().claimField(
          widget.fieldConfig!.formId!,
          _resolvedFieldName!,
          this,
        );
      }
      if (textValue.isNotEmpty && widget.onChanged != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            widget.onChanged?.call(textValue);
          }
        });
      }
    }
  }

  @override
  void didUpdateWidget(QInputText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.fieldConfig?.formId != oldWidget.fieldConfig?.formId ||
        widget.fieldConfig?.fieldName != oldWidget.fieldConfig?.fieldName) {
      _initialized = false;
      final index = QRepeaterIndex.of(context);
      _resolvedFieldName = (index != null && widget.fieldConfig?.fieldName != null)
          ? '${widget.fieldConfig!.fieldName}_${index.index}'
          : widget.fieldConfig?.fieldName;
      final formValue = (widget.fieldConfig?.formId != null && _resolvedFieldName != null)
          ? QFormManager().getFieldValue(widget.fieldConfig!.formId!, _resolvedFieldName!)
          : null;
      final textValue = formValue?.toString() ?? widget.fieldConfig?.initialValue ?? "";
      if (_controller.text != textValue) {
        _controller.text = textValue;
      }
      if (widget.fieldConfig?.formId != null && _resolvedFieldName != null) {
        QFormManager().updateField(
          widget.fieldConfig!.formId!,
          _resolvedFieldName!,
          _controller.text,
        );
        QFormManager().claimField(
          widget.fieldConfig!.formId!,
          _resolvedFieldName!,
          this,
        );
      }
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChanged);
    if (widget.fieldConfig?.formId != null && _resolvedFieldName != null) {
      QFormManager().releaseField(
        widget.fieldConfig!.formId!,
        _resolvedFieldName!,
        this,
      );
    }
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    DateTime? current = QDateTimePicker.parseDate(_controller.text);
    final hadTime = _controller.text.contains('T');
    final result = await QDateTimePicker.show(
      context: context,
      pickerMode: 'date',
      initialValue: current ?? DateTime.now(),
      dateFormat: hadTime ? 'YYYY-MM-DDTHH:mm:ss.000' : 'YYYY-MM-DD',
      accentColor: '#FF2D55',
    );
    if (result != null && mounted) {
      setState(() {
        _controller.text = result;
      });
      widget.onChanged?.call(result);
      if (widget.fieldConfig?.formId != null && _resolvedFieldName != null) {
        QFormManager().updateField(
          widget.fieldConfig!.formId!,
          _resolvedFieldName!,
          result,
        );
      }
    }
  }

  Future<void> _pickTime() async {
    DateTime? current = QDateTimePicker.parseDate(_controller.text);
    final result = await QDateTimePicker.show(
      context: context,
      pickerMode: 'time',
      initialValue: current ?? DateTime.now(),
      dateFormat: 'hh:mm A',
      accentColor: '#FF2D55',
    );
    if (result != null && mounted) {
      setState(() {
        _controller.text = result;
      });
      widget.onChanged?.call(result);
      if (widget.fieldConfig?.formId != null && _resolvedFieldName != null) {
        QFormManager().updateField(
          widget.fieldConfig!.formId!,
          _resolvedFieldName!,
          result,
        );
      }
    }
  }

  bool get _isDateField =>
      widget.fieldConfig?.textInputType?.toLowerCase() == 'date';
  bool get _isTimeField =>
      widget.fieldConfig?.textInputType?.toLowerCase() == 'time';

  bool get _isNumericType {
    final type = widget.fieldConfig?.textInputType?.toLowerCase() ?? '';
    return type == 'number' ||
        type == 'numeric' ||
        type == 'integer' ||
        type == 'int' ||
        type == 'digit' ||
        type == 'digits' ||
        type == 'decimal' ||
        type == 'float' ||
        type == 'double' ||
        type == 'currency' ||
        type == 'price';
  }

  bool get _isDecimalType {
    final type = widget.fieldConfig?.textInputType?.toLowerCase() ?? '';
    return type == 'decimal' ||
        type == 'float' ||
        type == 'double' ||
        type == 'currency' ||
        type == 'price';
  }

  List<TextInputFormatter>? _getInputFormatters() {
    if (_isDecimalType) {
      return [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
      ];
    }
    if (_isNumericType) {
      return [FilteringTextInputFormatter.digitsOnly];
    }
    return null;
  }

  TextInputType _getTextInputType(String? type) {
    switch (type?.toLowerCase()) {
      case 'number':
      case 'numeric':
      case 'integer':
      case 'int':
      case 'digit':
      case 'digits':
        return TextInputType.number;
      case 'decimal':
      case 'float':
      case 'double':
      case 'currency':
      case 'price':
        return const TextInputType.numberWithOptions(decimal: true, signed: true);
      case 'email':
        return TextInputType.emailAddress;
      case 'phone':
      case 'tel':
        return TextInputType.phone;
      case 'password':
        return TextInputType.visiblePassword;
      case 'url':
        return TextInputType.url;
      case 'multiline':
      case 'textarea':
        return TextInputType.multiline;
      case 'text':
      default:
        return TextInputType.text;
    }
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QWrapper(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final mediaSize = MediaQuery.of(context).size;
          final parentWidth = constraints.maxWidth.isInfinite
              ? mediaSize.width
              : constraints.maxWidth;
          final parentHeight = constraints.maxHeight.isInfinite
              ? mediaSize.height
              : constraints.maxHeight;

          final width = getSizeValue(
            activeState.dimension?.width,
            context: context,
            parentSize: parentWidth,
          );
          final height = getSizeValue(
            activeState.dimension?.height,
            context: context,
            parentSize: parentHeight,
          );

          final parsedMaxLines = int.tryParse(
            widget.fieldConfig?.maxLines ?? "",
          );
          final isMultiline = (widget.fieldConfig?.maxLines) == null;

          QPseudoStateStyle? activeStyle;
          if (_focusNode.hasFocus && widget.pseudoState?.focus != null) {
            activeStyle = widget.pseudoState?.focus;
          } else if (_isHovered && widget.pseudoState?.hover != null) {
            activeStyle = widget.pseudoState?.hover;
          }

          final currentDimension = activeStyle?.dimension ?? activeState.dimension;
          final currentBackground = activeStyle?.background ?? activeState.background;
          final currentDecoration = activeStyle?.decoration ?? activeState.decoration;
          final currentSpacing = activeStyle?.spacing ?? activeState.spacing;
          final currentTextStyle = activeStyle?.textStyle ?? widget.fieldConfig?.style ?? activeState.textStyle;

          return MouseRegion(
            cursor: SystemMouseCursors.text,
            onEnter: (_) {
              if (mounted) setState(() { _isHovered = true; });
            },
            onExit: (_) {
              if (mounted) setState(() { _isHovered = false; });
            },
            child: GestureDetector(
              onTap: () {
                if (_isDateField) {
                  _pickDate();
                } else if (_isTimeField) {
                  _pickTime();
                } else if (!_focusNode.hasFocus) {
                  _focusNode.requestFocus();
                }
              },
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: width,
                    height: height,
                    alignment: isMultiline
                        ? Alignment.topLeft
                        : Alignment.center,
                    decoration: getDecoration(
                      dimension: currentDimension,
                      background: currentBackground,
                      decoration: currentDecoration,
                      context: context,
                      includePseudoState: false,
                    ),
                    padding: getPadding(
                      paddingLeft: currentSpacing?.paddingLeft,
                      paddingRight: currentSpacing?.paddingRight,
                      paddingTop: currentSpacing?.paddingTop,
                      paddingBottom: currentSpacing?.paddingBottom,
                      context: context,
                    ),
                    child: TextFormField(
                      key: _fieldKey,
                      controller: _controller,
                      focusNode: _focusNode,
                      maxLines: parsedMaxLines,
                      textAlignVertical: isMultiline
                          ? TextAlignVertical.top
                          : TextAlignVertical.center,
                      keyboardType: _getTextInputType(
                        widget.fieldConfig?.textInputType,
                      ),
                      inputFormatters: _getInputFormatters(),
                      obscureText: _isObscure,
                      enabled: getBool(widget.fieldConfig?.enabled) ?? true,
                      readOnly: (_isDateField || _isTimeField)
                          ? true
                          : (getBool(widget.fieldConfig?.readOnly) ?? false),
                      onTap: _isDateField
                          ? () => _pickDate()
                          : (_isTimeField ? () => _pickTime() : null),
                      style: parseTextStyle(currentTextStyle, context),
                      onChanged: (value) {
                        widget.onChanged?.call(value);
                        if (widget.fieldConfig?.formId != null &&
                            _resolvedFieldName != null) {
                          QFormManager().updateField(
                            widget.fieldConfig!.formId!,
                            _resolvedFieldName!,
                            value,
                          );
                        }
                        if (widget.fieldConfig?.autoValidate == 'true') {
                          _fieldKey.currentState?.validate();
                        }
                      },
                      validator: (value) {
                        String? error;
                        if (widget.validationConfig?.required == 'true') {
                          if (value == null || value.isEmpty) {
                            error =
                                widget.validationConfig?.requiredError ??
                                "Required";
                          }
                        }
                        if (error == null &&
                            widget.validationConfig?.minLength != null) {
                          final min = int.tryParse(
                            widget.validationConfig!.minLength!,
                          );
                          if (min != null && (value?.length ?? 0) < min) {
                            error =
                                widget.validationConfig?.minLengthError ??
                                "Too short";
                          }
                        }
                        if (error == null &&
                            widget.validationConfig?.maxLength != null) {
                          final max = int.tryParse(
                            widget.validationConfig!.maxLength!,
                          );
                          if (max != null && (value?.length ?? 0) > max) {
                            error =
                                widget.validationConfig?.maxLengthError ??
                                "Too long";
                          }
                        }
                        if (error == null &&
                            widget.validationConfig?.regex != null) {
                          if (!RegExp(
                            widget.validationConfig!.regex!,
                          ).hasMatch(value ?? "")) {
                            error =
                                widget.validationConfig?.regexError ??
                                    "Invalid format";
                          }
                        }

                        error ??= widget.fieldConfig?.validator?.call(value);

                        if (widget.fieldConfig?.formId != null &&
                            _resolvedFieldName != null) {
                          debugPrint(
                            'QInputText [${widget.fieldConfig!.formId}:$_resolvedFieldName]: reporting error -> $error',
                          );
                          QFormManager().updateError(
                            widget.fieldConfig!.formId!,
                            _resolvedFieldName!,
                            error,
                          );
                        }

                        return null;
                      },
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        focusedErrorBorder: InputBorder.none,
                        isDense: true,
                        hintText: widget.fieldConfig?.hintText,
                        hintStyle: parseTextStyle(
                          widget.fieldConfig?.hintStyle,
                          context,
                          includePseudoState: false,
                        )?.copyWith(
                          color: () {
                            final rawColor = widget.fieldConfig?.hintStyle?.color;
                            final c = getColor(rawColor, context);
                            if (c == null || rawColor == "#000000" || rawColor == "#FF000000" || c.value == 0xFF000000) {
                              return getColor("secondaryText", context) ?? const Color(0xFFA8A4A0);
                            }
                            return c;
                          }(),
                        ),
                        prefixIcon: widget.prefixIcon,
                        suffixIcon: widget.suffixIcon,
                        errorStyle: parseTextStyle(
                          widget.validationConfig?.validationStyle,
                          context,
                          includePseudoState: false,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
