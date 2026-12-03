import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';

class QErrorMessage extends QStatelessWidget {
  final String formId;
  final String fieldName;
  final String? text;
  final String? fontVariant;
  final String? textAlign;
  final QTextStyle? textStyle;
  final String? textDirection;
  final String? overflow;
  final String? maxLines;
  final String? alignment;
  final String? softWrap;
  final String? wordBreak;

  const QErrorMessage({
    super.key,
    required this.formId,
    required this.fieldName,
    this.text,
    this.fontVariant,
    this.textAlign,
    this.textStyle,
    this.textDirection,
    this.overflow,
    this.maxLines,
    this.alignment,
    this.softWrap,
    this.wordBreak,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    final index = QRepeaterIndex.of(context);
    final effectiveFieldName = index != null ? '${fieldName}_${index.index}' : fieldName;

    return ValueListenableBuilder<String?>(
      valueListenable: QFormManager().getErrorNotifier(formId, effectiveFieldName),
      builder: (context, error, child) {
        final hasError = error != null && error.isNotEmpty;
        debugPrint("QErrorMessage [$formId:$effectiveFieldName]: hasError=$hasError, error=$error");

        return Visibility(
          visible: hasError,
          maintainState: true,
          child: QText(
            pseudoState: QPseudoState(
              normal: activeState.merge(QPseudoStateStyle(
                textStyle: textStyle?.merge(QTextStyle(
                  textAlign: textAlign,
                  alignment: alignment,
                  overflow: overflow,
                  textDirection: textDirection,
                  fontVariant: fontVariant,
                  maxLines: maxLines,
                  softWrap: softWrap,
                  wordBreak: wordBreak,
                )) ?? QTextStyle(
                  textAlign: textAlign,
                  alignment: alignment,
                  overflow: overflow,
                  textDirection: textDirection,
                  fontVariant: fontVariant,
                  maxLines: maxLines,
                  softWrap: softWrap,
                  wordBreak: wordBreak,
                ),
                content: error ?? "",
              ))
            ),
            key: key,
          ),
        );
      },
    );
  }
}
