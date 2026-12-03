import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../qlib.dart';

class QOtpView extends QStatefulWidget {
  final ValueChanged<String>? onChanged;
  final QOtpConfig? otpConfig;
  final InputValidationConfig? validationConfig;

  const QOtpView({
    super.key,
    this.onChanged,
    this.otpConfig,
    this.validationConfig,
    super.actions,
    super.pseudoState,
  });

  @override
  State<QOtpView> createState() => _QOtpViewInternalState();
}

class _QOtpViewInternalState extends QState<QOtpView> with TickerProviderStateMixin {
  final GlobalKey<FormFieldState> _fieldKey = GlobalKey<FormFieldState>();
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;
  String? _resolvedFieldName;
  bool _initialized = false;
  late List<bool> _hoveredStates;

  int get _otpLength => int.tryParse(widget.otpConfig?.otpLength ?? '4') ?? 4;
  String get _otpObscureValue => widget.otpConfig?.otpObscureValue ?? '*';
  bool get _autoDismissKeyboard => getBool(widget.otpConfig?.autoDismissKeyboard) ?? true;
  bool get _obscure => getBool(widget.otpConfig?.obscure) ?? false;

  late AnimationController _cursorController;
  late Animation<double> _cursorAnimation;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(_otpLength, (index) => TextEditingController());
    _focusNodes = List.generate(_otpLength, (index) {
      final node = FocusNode();
      node.addListener(() {
        if (mounted) setState(() {});
      });
      return node;
    });
    _hoveredStates = List.generate(_otpLength, (index) => false);

    int durationMs = int.tryParse(widget.otpConfig?.cursorAnimationDuration ?? '') ?? 1000;
    if (durationMs <= 0) durationMs = 1000;
    else if (durationMs < 100) durationMs *= 100;
    
    _cursorController = AnimationController(vsync: this, duration: Duration(milliseconds: durationMs));
    
    Curve curve = Curves.easeInOut;
    final curveStr = widget.otpConfig?.cursorAnimationCurve?.toLowerCase().replaceAll(' ', '').replaceAll('-', '') ?? '';
    switch (curveStr) {
      case 'linear': curve = Curves.linear; break;
      case 'easein': curve = Curves.easeIn; break;
      case 'easeout': curve = Curves.easeOut; break;
      case 'easeinout': curve = Curves.easeInOut; break;
      case 'bouncein': curve = Curves.bounceIn; break;
      case 'bounceout': curve = Curves.bounceOut; break;
      case 'elasticin': curve = Curves.elasticIn; break;
      case 'elasticout': curve = Curves.elasticOut; break;
    }

    _cursorAnimation = CurvedAnimation(parent: _cursorController, curve: curve);
    _cursorController.repeat(reverse: true);
  }

  void _onOtpChanged() {
    if (mounted) setState(() {});
    String currentValue = _controllers.map((c) => c.text).join('');
    widget.onChanged?.call(currentValue);

    if (currentValue.length == _otpLength) {
      widget.actions?.onComplete?.call(currentValue);
    }

    if (widget.otpConfig?.formId != null && _resolvedFieldName != null) {
      QFormManager().updateField(
        widget.otpConfig!.formId!,
        _resolvedFieldName!,
        currentValue,
      );
    }
    
    if (widget.otpConfig?.autoValidate == 'true') {
      _fieldKey.currentState?.validate();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final index = QRepeaterIndex.of(context);
    final newResolvedFieldName = (index != null && widget.otpConfig?.fieldName != null)
        ? '${widget.otpConfig!.fieldName}_${index.index}'
        : widget.otpConfig?.fieldName;

    if (!_initialized || newResolvedFieldName != _resolvedFieldName) {
      _resolvedFieldName = newResolvedFieldName;
      _initialized = true;
      final formValue = (widget.otpConfig?.formId != null && _resolvedFieldName != null)
          ? QFormManager().getFieldValue(widget.otpConfig!.formId!, _resolvedFieldName!)
          : null;
      final textValue = formValue?.toString() ?? widget.otpConfig?.initialValue ?? "";
      
      _updateControllersText(textValue);

      if (widget.otpConfig?.formId != null && _resolvedFieldName != null) {
        QFormManager().updateField(
          widget.otpConfig!.formId!,
          _resolvedFieldName!,
          textValue,
        );
        QFormManager().claimField(
          widget.otpConfig!.formId!,
          _resolvedFieldName!,
          this,
        );
      }
    }
  }

  void _updateControllersText(String value) {
    for (int i = 0; i < _otpLength; i++) {
      if (i < value.length) {
        if (_controllers[i].text != value[i]) {
          _controllers[i].text = value[i];
        }
      } else {
        if (_controllers[i].text.isNotEmpty) {
          _controllers[i].clear();
        }
      }
    }
  }

  void _handlePaste(String text, int startIndex) {
    for (int i = 0; i < text.length && (startIndex + i) < _otpLength; i++) {
      _controllers[startIndex + i].text = text[i];
    }
    final finalIndex = (startIndex + text.length - 1).clamp(0, _otpLength - 1);
    if (finalIndex < _otpLength - 1) {
      _focusNodes[finalIndex + 1].requestFocus();
    } else {
      if (_autoDismissKeyboard) {
        FocusManager.instance.primaryFocus?.unfocus();
      } else {
        _focusNodes[finalIndex].requestFocus();
        Future.delayed(Duration.zero, () {
          _controllers[finalIndex].selection = const TextSelection.collapsed(offset: 1);
        });
      }
    }
    _onOtpChanged();
  }

  @override
  void didUpdateWidget(QOtpView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.otpConfig?.formId != oldWidget.otpConfig?.formId ||
        widget.otpConfig?.fieldName != oldWidget.otpConfig?.fieldName) {
      _initialized = false;
      final index = QRepeaterIndex.of(context);
      _resolvedFieldName = (index != null && widget.otpConfig?.fieldName != null)
          ? '${widget.otpConfig!.fieldName}_${index.index}'
          : widget.otpConfig?.fieldName;
      final formValue = (widget.otpConfig?.formId != null && _resolvedFieldName != null)
          ? QFormManager().getFieldValue(widget.otpConfig!.formId!, _resolvedFieldName!)
          : null;
      final textValue = formValue?.toString() ?? widget.otpConfig?.initialValue ?? "";
      
      _updateControllersText(textValue);

      if (widget.otpConfig?.formId != null && _resolvedFieldName != null) {
        QFormManager().updateField(
          widget.otpConfig!.formId!,
          _resolvedFieldName!,
          textValue,
        );
        QFormManager().claimField(
          widget.otpConfig!.formId!,
          _resolvedFieldName!,
          this,
        );
      }
      _initialized = true;
    }
  }

  @override
  void dispose() {
    if (widget.otpConfig?.formId != null && _resolvedFieldName != null) {
      QFormManager().releaseField(
        widget.otpConfig!.formId!,
        _resolvedFieldName!,
        this,
      );
    }
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    _cursorController.dispose();
    super.dispose();
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return FormField<String>(
      key: _fieldKey,
      validator: (val) {
        final currentValue = _controllers.map((c) => c.text).join('');
        String? error;
        if (widget.validationConfig?.required == 'true') {
          if (currentValue.isEmpty || currentValue.length < _otpLength) {
            error = widget.validationConfig?.requiredError ?? "Required";
          }
        }
        
        error ??= widget.otpConfig?.validator?.call(currentValue);
        
        if (widget.otpConfig?.formId != null && _resolvedFieldName != null) {
          QFormManager().updateError(
            widget.otpConfig!.formId!,
            _resolvedFieldName!,
            error,
          );
        }
        return error;
      },
      builder: (formFieldState) {
        return QWrapper(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final mediaSize = MediaQuery.of(context).size;
              final parentWidth = constraints.maxWidth.isInfinite ? mediaSize.width : constraints.maxWidth;
              
              final containerWidth = getSizeValue(
                activeState.dimension?.width,
                context: context,
                parentSize: parentWidth,
              );

              final effectiveParentWidth = containerWidth ?? parentWidth;

              final itemWidth = getSizeValue(
                widget.otpConfig?.otpFieldWidth ?? '100%',
                context: context,
                parentSize: effectiveParentWidth / _otpLength,
              ) ?? (effectiveParentWidth / _otpLength);

              final itemHeight = getSizeValue(
                widget.otpConfig?.otpFieldHeight ?? '100%',
                context: context,
                parentSize: constraints.maxHeight.isInfinite ? 50.0 : constraints.maxHeight,
              ) ?? 50.0;

              return SizedBox(
                width: containerWidth,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(_otpLength, (index) {
                    final bool isFilled = _controllers[index].text.isNotEmpty;
                    final bool isFocused = _focusNodes[index].hasFocus;
                    final bool isHovered = _hoveredStates[index];
                    
                    QPseudoStateStyle? activeStyle;
                    if (isFocused && widget.pseudoState?.focus != null) {
                      activeStyle = widget.pseudoState?.focus;
                    } else if (isFilled && widget.pseudoState?.active != null) {
                      activeStyle = widget.pseudoState?.active;
                    } else if (isHovered && widget.pseudoState?.hover != null) {
                      activeStyle = widget.pseudoState?.hover;
                    }

                      final baseState = widget.pseudoState?.normal ?? const QPseudoStateStyle();
                      final currentBackground = activeStyle?.background ?? baseState.background;
                      final currentDecoration = activeStyle?.decoration ?? baseState.decoration;
                      final currentTextStyle = activeStyle?.textStyle ?? widget.otpConfig?.style ?? baseState.textStyle;
                      final parsedTextStyle = parseTextStyle(currentTextStyle, context);

                      final cursorColorStr = widget.otpConfig?.cursorColor;
                      final cursorColor = cursorColorStr != null && cursorColorStr.isNotEmpty && cursorColorStr.startsWith('#')
                          ? Color(int.parse(cursorColorStr.replaceFirst('#', '0x')))
                          : null;
                      final cursorWidth = double.tryParse(widget.otpConfig?.cursorWidth ?? '') ?? 2.0;

                      return MouseRegion(
                      onEnter: (_) { if (mounted) setState(() { _hoveredStates[index] = true; }); },
                      onExit: (_) { if (mounted) setState(() { _hoveredStates[index] = false; }); },
                      child: Container(
                          width: itemWidth,
                          height: itemHeight,
                          alignment: Alignment.center,
                          decoration: getDecoration(
                            background: currentBackground,
                            decoration: currentDecoration,
                            context: context,
                            includePseudoState: false,
                          ),
                        child: Focus(
                          onKey: (node, event) {
                            if (event is RawKeyDownEvent && event.logicalKey == LogicalKeyboardKey.backspace) {
                              if (_controllers[index].text.isEmpty && index > 0) {
                                _focusNodes[index - 1].requestFocus();
                                _controllers[index - 1].clear();
                                _onOtpChanged();
                                return KeyEventResult.handled;
                              }
                            }
                            return KeyEventResult.ignored;
                          },
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              TextField(
                                controller: _controllers[index],
                                focusNode: _focusNodes[index],
                                textAlign: TextAlign.center,
                                textAlignVertical: TextAlignVertical.center,
                                keyboardType: TextInputType.number,
                                obscureText: _obscure,
                                obscuringCharacter: _otpObscureValue.isNotEmpty ? _otpObscureValue : '*',
                                maxLength: 1,
                                enabled: getBool(widget.otpConfig?.enabled) ?? true,
                                readOnly: getBool(widget.otpConfig?.readOnly) ?? false,
                                style: parsedTextStyle,
                                showCursor: false, // Using custom cursor
                                cursorColor: cursorColor,
                                cursorWidth: 0.0,
                                inputFormatters: [
                                  TextInputFormatter.withFunction((oldValue, newValue) {
                                    if (newValue.text.length > 1) {
                                      WidgetsBinding.instance.addPostFrameCallback((_) {
                                        _handlePaste(newValue.text, index);
                                      });
                                      return oldValue;
                                    }
                                    return newValue;
                                  }),
                                ],
                                decoration: InputDecoration(
                                  counterText: "",
                                  border: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  errorBorder: InputBorder.none,
                                  disabledBorder: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                  hintText: widget.otpConfig?.hintText,
                                  hintStyle: parseTextStyle(widget.otpConfig?.hintStyle, context, includePseudoState: false),
                                ),
                                onTap: () {
                                  String fullOtp = _controllers.map((c) => c.text).join('');
                                  if (fullOtp.length == _otpLength) {
                                    if (!_focusNodes.last.hasFocus) {
                                      _focusNodes.last.requestFocus();
                                    }
                                  } else if (fullOtp.isEmpty) {
                                    if (!_focusNodes.first.hasFocus) {
                                      _focusNodes.first.requestFocus();
                                    }
                                  } else {
                                    int firstEmptyIndex = _controllers.indexWhere((c) => c.text.isEmpty);
                                    if (firstEmptyIndex != -1 && !_focusNodes[firstEmptyIndex].hasFocus) {
                                      _focusNodes[firstEmptyIndex].requestFocus();
                                    }
                                  }
                                },
                                onChanged: (value) {
                                  if (value.isNotEmpty) {
                                    if (index < _otpLength - 1) {
                                      _focusNodes[index + 1].requestFocus();
                                    } else {
                                      if (_autoDismissKeyboard) {
                                        _focusNodes[index].unfocus();
                                      }
                                    }
                                  }
                                  _onOtpChanged();
                                },
                              ),
                              if (isFocused && _controllers[index].text.isEmpty)
                                AnimatedBuilder(
                                  animation: _cursorAnimation,
                                  builder: (context, child) {
                                    final animType = widget.otpConfig?.cursorAnimationType?.toLowerCase();
                                    
                                    // IgnorePointer: the cursor is drawn over the TextField at the box's exact centre, and
                                    // without it a tap on that bar hit the cursor instead of the field, so a dead-centre tap
                                    // on the focused box did not reopen a dismissed keyboard.
                                    Widget cursorWidget = IgnorePointer(
                                      child: Container(
                                        width: cursorWidth,
                                        height: itemHeight * 0.5,
                                        color: cursorColor ?? Colors.black,
                                      ),
                                    );

                                    if (animType == 'scale') {
                                      return Transform.scale(
                                        scaleY: _cursorAnimation.value,
                                        alignment: Alignment.center,
                                        child: cursorWidget,
                                      );
                                    } else if (animType == 'slide') {
                                      return FractionalTranslation(
                                        translation: Offset(0, 0.5 - _cursorAnimation.value),
                                        child: cursorWidget,
                                      );
                                    } else {
                                      return Opacity(
                                        opacity: _cursorAnimation.value,
                                        child: cursorWidget,
                                      );
                                    }
                                  },
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
