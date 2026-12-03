import 'package:flutter/material.dart' hide Decoration;
import 'package:qlib/qlib.dart';

class QRadioButton<T> extends QStatefulWidget {
  final List<T> items;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final List<String>? itemsLabels;
  final String? formId;
  final String? fieldName;

  final SelectionValidationConfig? validationConfig;

  const QRadioButton({
    super.key,
    required this.items,
    required this.groupValue,
    this.onChanged,
    this.itemsLabels,
    this.formId,
    this.fieldName,
    this.validationConfig,
    super.actions,
    super.pseudoState,
  });

  @override
  State<QRadioButton<T>> createState() => _QRadioButtonInternalState<T>();
}

class _QRadioButtonInternalState<T> extends QState<QRadioButton<T>> {
  T? _currentValue;
  final GlobalKey<FormFieldState> _fieldKey = GlobalKey<FormFieldState>();
  String? _resolvedFieldName;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.groupValue;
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
      _currentValue = (formValue as T?) ?? widget.groupValue;
      if (widget.formId != null && _resolvedFieldName != null && _currentValue != null) {
        QFormManager().updateField(
          widget.formId!,
          _resolvedFieldName!,
          _currentValue,
        );
      }
    }
  }

  @override
  void didUpdateWidget(QRadioButton<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.groupValue != oldWidget.groupValue ||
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
      _currentValue = (formValue as T?) ?? widget.groupValue;
      if (widget.formId != null && _resolvedFieldName != null && _currentValue != null) {
        QFormManager().updateField(
          widget.formId!,
          _resolvedFieldName!,
          _currentValue,
        );
      }
      _initialized = true;
    }
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    final direction = activeState.qRadioButtonStyle?.shape == 'horizontal'
        ? Axis.horizontal
        : activeState.layout?.flex?.direction != null
        ? getDirection(activeState.layout?.flex?.direction)
        : Axis.vertical;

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
      child: FormField<T>(
        key: _fieldKey,
        initialValue: _currentValue,
        validator: (value) {
          String? error;
          if (widget.validationConfig?.required == 'true') {
            if (value == null) {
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
          return null; // We report error to QFormManager, return null to avoid duplicate UI
        },
        builder: (FormFieldState<T> field) {
          return Flex(
            direction: direction,
            crossAxisAlignment: direction == Axis.horizontal
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            children: List.generate(widget.items.length, (index) {
              final item = widget.items[index];
              final label =
              widget.itemsLabels != null && widget.itemsLabels!.length > index
                  ? widget.itemsLabels![index]
                  : item.toString();

              return InkWell(
                onTap: widget.onChanged != null
                    ? () {
                  setState(() {
                    _currentValue = item;
                  });
                  field.didChange(item);
                  widget.onChanged!(item);
                  if (widget.formId != null && _resolvedFieldName != null) {
                    QFormManager().updateField(
                      widget.formId!,
                      _resolvedFieldName!,
                      item,
                    );
                  }
                }
                    : null,
                child: Padding(
                  padding: direction == Axis.horizontal
                      ? const EdgeInsets.only(right: 16.0)
                      : const EdgeInsets.only(bottom: 16.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: getSizeValue(activeState.qRadioButtonStyle?.size, context: context) ?? 50,
                        height: getSizeValue(activeState.qRadioButtonStyle?.size, context: context) ?? 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            getSizeValue(activeState.qRadioButtonStyle?.radius,context: context) ?? 50,
                          ),
                          color: getColor(activeState.qRadioButtonStyle?.fillColor, context),
                          border: Border.all(
                            color: _currentValue == item
                                ? getColor(activeState.qRadioButtonStyle?.activeColor, context) ?? Theme.of(context).primaryColor
                                : getColor(activeState.qRadioButtonStyle?.inactiveColor, context) ?? Colors.grey,
                            width: 2,
                          ),
                        ),
                        padding: EdgeInsets.all((getSizeValue(activeState.qRadioButtonStyle?.size, context: context) ?? 50) * 0.25),
                        child: _currentValue == item
                            ? Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              getSizeValue(activeState.qRadioButtonStyle?.radius,context: context) ?? 50,
                            ),
                            color: getColor(activeState.qRadioButtonStyle?.activeColor, context) ?? Theme.of(context).primaryColor,
                          ),
                        )
                            : null,
                      ),
                      const SizedBox(width: 8),
                      QText(
                        pseudoState: QPseudoState(
                          normal: QPseudoStateStyle(
                            content: label,
                            textStyle: activeState.textStyle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}
