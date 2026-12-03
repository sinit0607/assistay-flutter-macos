import 'package:flutter/material.dart' hide Decoration;
import 'package:qlib/qlib.dart';

class QCheckbox extends QStatefulWidget {
  final List<String> items;
  final List<String>? selectedValues;
  final ValueChanged<List<String>?>? onChanged;
  final String? formId;
  final String? fieldName;

  final SelectionValidationConfig? validationConfig;

  const QCheckbox({
    super.key,
    required this.items,
    this.selectedValues,
    this.onChanged,
    this.formId,
    this.fieldName,
    this.validationConfig,
    super.actions,
    super.pseudoState,
  });

  @override
  State<QCheckbox> createState() => _QCheckboxInternalState();
}

class _QCheckboxInternalState extends QState<QCheckbox> {
  late List<String> _currentSelections;
  final GlobalKey<FormFieldState> _fieldKey = GlobalKey<FormFieldState>();
  String? _resolvedFieldName;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _currentSelections = List<String>.from(widget.selectedValues ?? []);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final index = QRepeaterIndex.of(context);
    final newResolvedFieldName = (index != null && widget.fieldName != null)
        ? '${widget.fieldName}_${index.index}'
        : widget.fieldName;

    if (!_initialized || newResolvedFieldName != _resolvedFieldName) {
      _resolvedFieldName = newResolvedFieldName;
      _initialized = true;
      final formValue = (widget.formId != null && _resolvedFieldName != null)
          ? QFormManager().getFieldValue(widget.formId!, _resolvedFieldName!)
          : null;
      _currentSelections = formValue is List
          ? List<String>.from(formValue)
          : List<String>.from(widget.selectedValues ?? []);
      if (widget.formId != null && _resolvedFieldName != null) {
        QFormManager().updateField(
          widget.formId!,
          _resolvedFieldName!,
          _currentSelections,
        );
      }
    }
  }

  @override
  void didUpdateWidget(QCheckbox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedValues != oldWidget.selectedValues ||
        widget.formId != oldWidget.formId ||
        widget.fieldName != oldWidget.fieldName) {
      _initialized = false;
      final index = QRepeaterIndex.of(context);
      _resolvedFieldName = (index != null && widget.fieldName != null)
          ? '${widget.fieldName}_${index.index}'
          : widget.fieldName;
      final formValue = (widget.formId != null && _resolvedFieldName != null)
          ? QFormManager().getFieldValue(widget.formId!, _resolvedFieldName!)
          : null;
      _currentSelections = formValue is List
          ? List<String>.from(formValue)
          : List<String>.from(widget.selectedValues ?? []);
      if (widget.formId != null && _resolvedFieldName != null) {
        QFormManager().updateField(
          widget.formId!,
          _resolvedFieldName!,
          _currentSelections,
        );
      }
      _initialized = true;
    }
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return Container(
      decoration: getDecoration(
        dimension: activeState.dimension,
        background: activeState.background,
        decoration: activeState.decoration,
        context: context,
      ),
      padding: getPadding(
        paddingLeft: activeState.spacing?.paddingLeft,
        paddingRight: activeState.spacing?.paddingRight,
        paddingTop: activeState.spacing?.paddingTop,
        paddingBottom: activeState.spacing?.paddingBottom,
        context: context,
      ),
      child: FormField<List<String>>(
        key: _fieldKey,
        initialValue: _currentSelections,
        validator: (value) {
          String? error;
          if (widget.validationConfig?.required == 'true') {
            if (value == null || value.isEmpty) {
              error = widget.validationConfig?.requiredError ?? "Required";
            }
          }

          if (widget.formId != null && _resolvedFieldName != null) {
            QFormManager().updateError(
              widget.formId!,
              _resolvedFieldName!,
              error,
            );
          }
          return null;
        },
        builder: (FormFieldState<List<String>> field) {
          final direction = activeState.qCheckboxStyle?.shape == 'horizontal'
              ? Axis.horizontal
              : activeState.layout?.flex?.direction != null
              ? getDirection(activeState.layout?.flex?.direction)
              : Axis.vertical;

          return Flex(
            direction: direction,
            crossAxisAlignment: direction == Axis.horizontal
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: widget.items.map((item) {
              final isSelected = _currentSelections.contains(item);
              return GestureDetector(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      _currentSelections.remove(item);
                    } else {
                      _currentSelections.add(item);
                    }
                  });
                  field.didChange(_currentSelections);
                  widget.onChanged?.call(_currentSelections);
                  if (widget.formId != null && _resolvedFieldName != null) {
                    QFormManager().updateField(
                      widget.formId!,
                      _resolvedFieldName!,
                      _currentSelections,
                    );
                  }
                },
                child: Padding(
                  padding: direction == Axis.horizontal
                      ? const EdgeInsets.only(right: 16.0)
                      : const EdgeInsets.only(bottom: 16.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: getSizeValue(activeState.qCheckboxStyle?.size, context: context) ?? 50,
                        height: getSizeValue(activeState.qCheckboxStyle?.size, context: context) ?? 50,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? getColor(activeState.qCheckboxStyle?.activeColor, context)
                              : getColor(activeState.qCheckboxStyle?.fillColor, context),
                          border: Border.all(
                            color: isSelected
                                ? getColor(activeState.qCheckboxStyle?.activeColor, context) ?? Theme.of(context).primaryColor
                                : getColor(activeState.qCheckboxStyle?.inactiveColor, context) ?? Colors.grey,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(
                            getSizeValue(activeState.qCheckboxStyle?.radius,context: context) ?? 10,
                          ),
                        ),
                        child: isSelected
                            ? Icon(
                          Icons.check,
                          size: (getSizeValue(activeState.qCheckboxStyle?.size, context: context) ?? 50) * 0.7,
                          color: Colors.white,
                        )
                            : null,
                      ),
                      const SizedBox(width: 8),
                      QText(
                        pseudoState: QPseudoState(
                          normal: QPseudoStateStyle(
                            content: item,
                            textStyle: activeState.textStyle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
