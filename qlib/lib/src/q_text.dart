import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show OverflowBoxFit;
import 'package:qlib/src/reusable/q_animations.dart';

import 'utils/q_widget.dart';
import 'utils/q_widget_utils.dart';
import 'localization/q_localization.dart';

class QText extends QStatelessWidget {

  const QText({
    super.key,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    final textStyle = activeState.textStyle;
    final text = QLocalization.instance.localize(activeState.content ?? "", context: context);
    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final hasGradient = textStyle?.colors != null &&
              textStyle!.colors!.isNotEmpty &&
              (getBackgroundType(textStyle.backgroundType) == BackgroundType.linear ||
                  getBackgroundType(textStyle.backgroundType) == BackgroundType.radial);

          final parsedTextStyle = TextStyle(
            fontSize: getSizeValue(
              textStyle?.fontSize,
              context: context,
            ),
            fontWeight: getFontWeight(textStyle?.fontWeight),
            color: textStyle?.strokeColor != null
                ? Colors.transparent
                : (hasGradient ? Colors.white : getColor(textStyle?.color, context)),
            decoration: getTextDecoration(textStyle?.decoration),
            decorationStyle: getTextDecorationStyle(textStyle?.decorationStyle),
            decorationColor: getColor(textStyle?.decorationColor ?? textStyle?.color, context),
            decorationThickness: getDouble(textStyle?.decorationThickness),
            overflow: getTextOverflow(textStyle?.overflow),
            fontStyle: getFontStyle(textStyle?.fontStyle),
            fontFamily: getFontFamily(textStyle?.fontFamily, context),
            letterSpacing: getSizeValue(
              textStyle?.letterSpacing,
              context: context,
            ) ?? 0,
            wordSpacing: getSizeValue(
              textStyle?.wordSpacing,
              context: context,
            ) ?? 0,
            height: getSizeValue(
              textStyle?.height,
              context: context,
            ) ?? 1.5,
          );
          final containerWidth = getSizeValue(
            activeState.dimension?.width,
            context: context,
            parentSize: constraints.maxWidth,
          );
          final containerHeight = getSizeValue(
            activeState.dimension?.height,
            context: context,
            parentSize: constraints.maxHeight,
          ) ?? (activeState.dimension?.overflowType == 'scroll' && constraints.hasBoundedHeight ? constraints.maxHeight : null);

          final String processedText = _getFontVariantText(textStyle?.fontVariant, text);
          final TextStyle mergedStyle = _findClosestThemeStyle(
            context,
            parsedTextStyle,
          ).merge(parsedTextStyle);

          Widget textWidget;

          if (textStyle?.wordBreak == 'break-all') {
            textWidget = Wrap(
              spacing: 0,
              runSpacing: 0,
              alignment: getWrapAlignment(textStyle?.textAlign),
              children: processedText.characters.map((char) {
                return textStyle?.strokeColor != null ? StrokeText(
                  text: char,
                  textStyle: mergedStyle,
                  strokeWidth: getDouble(textStyle?.strokeWidth) ?? 1.0,
                  strokeColor: getColor(textStyle?.strokeColor, context) ?? Colors.black,
                  textAlign: textStyle?.textDirection == null ? getTextAlign(textStyle?.textAlign) : null,
                  textDirection: getTextDirection(textStyle?.textDirection),
                ) : Text(
                  char,
                  style: mergedStyle,
                  textAlign: textStyle?.textDirection == null ? getTextAlign(textStyle?.textAlign) : null,
                  textDirection: getTextDirection(textStyle?.textDirection),
                );
              }).toList(),
            );
          } else if (textStyle?.wordBreak == 'normal') {
            final words = processedText.split(' ');
            textWidget = Wrap(
              spacing: getSizeValue(textStyle?.wordSpacing, context: context) ?? 4.0,
              runSpacing: 0,
              alignment: getWrapAlignment(textStyle?.textAlign),
              children: words.map((word) {
                return textStyle?.strokeColor != null ? StrokeText(
                  text: word,
                  textStyle: mergedStyle,
                  strokeWidth: getDouble(textStyle?.strokeWidth) ?? 1.0,
                  strokeColor: getColor(textStyle?.strokeColor, context) ?? Colors.black,
                  textAlign: textStyle?.textDirection == null ? getTextAlign(textStyle?.textAlign) : null,
                  textDirection: getTextDirection(textStyle?.textDirection),
                  softWrap: false,
                  overflow: TextOverflow.visible,
                ) : Text(
                  word,
                  style: mergedStyle,
                  textAlign: textStyle?.textDirection == null ? getTextAlign(textStyle?.textAlign) : null,
                  textDirection: getTextDirection(textStyle?.textDirection),
                  softWrap: false,
                  overflow: TextOverflow.visible,
                );
              }).toList(),
            );
          } else if (textStyle?.wordBreak == 'keep-all') {
            textWidget = textStyle?.strokeColor != null ? StrokeText(
              text: processedText,
              textStyle: mergedStyle,
              strokeWidth: getDouble(textStyle?.strokeWidth) ?? 1.0,
              strokeColor: getColor(textStyle?.strokeColor, context) ?? Colors.black,
              textAlign: textStyle?.textDirection == null ? getTextAlign(textStyle?.textAlign) : null,
              textDirection: getTextDirection(textStyle?.textDirection),
              overflow: getTextOverflow(textStyle?.overflow),
              maxLines: getInt(textStyle?.maxLines),
              softWrap: true,
            ) : Text(
              processedText,
              style: mergedStyle,
              textAlign: textStyle?.textDirection == null ? getTextAlign(textStyle?.textAlign) : null,
              textDirection: getTextDirection(textStyle?.textDirection),
              overflow: getTextOverflow(textStyle?.overflow),
              maxLines: getInt(textStyle?.maxLines),
              softWrap: true,
            );
          } else {
            textWidget = textStyle?.strokeColor != null ? StrokeText(
              text: processedText,
              textStyle: mergedStyle,
              strokeWidth: getDouble(textStyle?.strokeWidth) ?? 1.0,
              strokeColor: getColor(textStyle?.strokeColor, context) ?? Colors.black,
              textAlign: textStyle?.textDirection == null ? getTextAlign(textStyle?.textAlign) : null,
              textDirection: getTextDirection(textStyle?.textDirection),
              overflow: getTextOverflow(textStyle?.overflow),
              maxLines: getInt(textStyle?.maxLines),
              softWrap: getBool(textStyle?.softWrap),
            ) : text.isEmpty? SizedBox.shrink():  Text(
              processedText,
              style: mergedStyle,
              textAlign: textStyle?.textDirection == null ? getTextAlign(textStyle?.textAlign) : null,
              textDirection: getTextDirection(textStyle?.textDirection),
              overflow: getTextOverflow(textStyle?.overflow),
              maxLines: getInt(textStyle?.maxLines),
              softWrap: getBool(textStyle?.softWrap),
            );
          }

          if (hasGradient) {
            final gradient = getTextGradient(textStyle, context);
            if (gradient != null) {
              textWidget = ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (bounds) =>
                    gradient.createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
                child: textWidget,
              );
            }
          }

          final boxPadding = getPadding(
            paddingLeft: activeState.spacing?.paddingLeft,
            paddingRight: activeState.spacing?.paddingRight,
            paddingTop: activeState.spacing?.paddingTop,
            paddingBottom: activeState.spacing?.paddingBottom,
            context: context,
          );
          final boxMargin = getMargin(
            marginLeft: activeState.spacing?.marginLeft,
            marginRight: activeState.spacing?.marginRight,
            marginTop: activeState.spacing?.marginTop,
            marginBottom: activeState.spacing?.marginBottom,
            context: context,
          );

          // CSS never breaks inside a word: one wider than its box overflows the box.
          // Flutter breaks it ("$2,40,1" / "20"), which is how a figure on a narrow
          // card ended up in two pieces. Keep the words whole where they would break.
          if (_breaksInsideWord(textStyle)) {
            final available = (containerWidth ??
                    (constraints.maxWidth - (boxMargin?.horizontal ?? 0))) -
                (boxPadding?.horizontal ?? 0);
            final wordWidth = _widestWord(context, processedText, mergedStyle, available);
            if (wordWidth != null) {
              textWidget = OverflowBox(
                fit: OverflowBoxFit.deferToChild,
                alignment: AlignmentDirectional.topStart,
                minWidth: 0,
                maxWidth: wordWidth,
                child: textWidget,
              );
            }
          }

          return Container(
            width: containerWidth,
            height: containerHeight,
            constraints: getConstraints(
              minHeight: activeState.dimension?.minHeight,
              maxHeight: activeState.dimension?.maxHeight,
              minWidth: activeState.dimension?.minWidth,
              maxWidth: activeState.dimension?.maxWidth,
              context: context,
              constraints: constraints,
            ),
            padding: boxPadding,
            margin: boxMargin,
            decoration: getDecoration(
              dimension: activeState.dimension,
              background: activeState.background,
              decoration: activeState.decoration,
              context: context,
              includePseudoState: pseudoState != null,
            ),
            clipBehavior: getClipBehavior(textStyle?.overflow ?? activeState.dimension?.overflowType),
            child: applyOverflowScroll(
              overflowType: textStyle?.overflow ?? activeState.dimension?.overflowType,
              scrollType: activeState.dimension?.scrollType,
              minWidth: containerWidth,
              minHeight: containerHeight,
              child: applyChildAlignment(
                alignment: textStyle?.alignment ,
                direction: activeState.layout?.flex?.direction,
                child: textWidget,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Is this text laid out by the plain [Text] path, whose lines Flutter breaks in the
/// middle of a word that does not fit? Explicit CMS choices are left alone: break-all
/// wants that, normal already lays each word out whole, keep-all and an ellipsis or
/// a no-wrap text have their own meaning.
bool _breaksInsideWord(QTextStyle? style) {
  final wordBreak = style?.wordBreak;
  if (wordBreak == 'break-all' || wordBreak == 'normal' || wordBreak == 'keep-all') {
    return false;
  }
  if (getTextOverflow(style?.overflow) == TextOverflow.ellipsis) return false;
  if (getBool(style?.softWrap) == false) return false;
  return true;
}

/// The width of the widest word of [text] when it is wider than the [available] width,
/// else null (nothing would break). Measured, but only for words that could possibly
/// not fit: the cheap length test skips almost every text.
double? _widestWord(BuildContext context, String text, TextStyle style, double available) {
  if (!available.isFinite || available <= 0) return null;
  var widest = '';
  for (final word in text.split(RegExp(r'\s+'))) {
    if (word.length > widest.length) widest = word;
  }
  final fontSize = style.fontSize ?? 14.0;
  // No glyph is much wider than 1em, so a word that fits at 1em per character fits.
  if (widest.isEmpty || widest.length * fontSize <= available) return null;
  final painter = TextPainter(
    text: TextSpan(text: widest, style: style),
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
  )..layout();
  final width = painter.width;
  painter.dispose();
  return width > available + 0.5 ? width : null;
}

/// Finds the theme text style that is the *closest match* to the input's
/// provided [inputStyle], based on fontSize
///
/// https://api.flutter.dev/flutter/material/TextTheme-class.html
///
TextStyle _findClosestThemeStyle(BuildContext context, TextStyle? inputStyle) {
  final TextTheme theme = Theme.of(context).textTheme;

  // If the input style is not provided,
  // just return the default body style.
  if (inputStyle == null || inputStyle.fontSize == null) {
    return theme.bodyMedium!;
  }

  final double inputFontSize = inputStyle.fontSize!;

  final List<TextStyle> themes = [
    theme.displayLarge!,
    theme.displayMedium!,
    theme.displaySmall!,
    theme.headlineLarge!, // H1
    theme.headlineMedium!, // H2
    theme.headlineSmall!, // H3
    theme.titleLarge!, // H4
    theme.titleMedium!, // H5
    theme.titleSmall!, // H6
    theme.bodyLarge!,
    theme.bodyMedium!,
    theme.bodySmall!,
  ];

  // Find the style with the smallest fontSize difference.
  final TextStyle closestStyle = themes.reduce((a, b) {
    final double diffA = (a.fontSize! - inputFontSize).abs();
    final double diffB = (b.fontSize! - inputFontSize).abs();

    // Return the one with the smaller difference
    return diffA < diffB ? a : b;
  });

  return closestStyle;
}

String _getFontVariantText(String? fontVariant, String text) {
  return switch (fontVariant) {
    'lowercase' => text.toLowerCase(),
    'uppercase' => text.toUpperCase(),
    'camelcase' => text.toCamelCase(),
    _ => text,
  };
}

class StrokeText extends StatelessWidget {
  final String text;
  final Color strokeColor;
  final double strokeWidth;
  final TextStyle? textStyle;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final TextScaler? textScaler;
  final TextOverflow? overflow;
  final int? maxLines;
  final bool? softWrap;

  const StrokeText({
    super.key,
    required this.text,
    this.strokeColor = Colors.amber, // Default stroke color
    this.strokeWidth = 3, // Default stroke width
    this.textStyle,
    this.textAlign,
    this.textDirection,
    this.textScaler,
    this.overflow,
    this.maxLines,
    this.softWrap,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(double.infinity, (textStyle?.fontSize ?? 24) * 1.5),
      painter: _TextPainterWithStroke(
        text: text,
        strokeColor: strokeColor,
        strokeWidth: strokeWidth,
        textStyle: textStyle,
        textAlign: textAlign,
        textDirection: textDirection,
        textScaler: textScaler,
        overflow: overflow,
        maxLines: maxLines,
        softWrap: softWrap,
      ),
    );
  }
}

class _TextPainterWithStroke extends CustomPainter {
  final String text;
  final Color strokeColor;
  final double strokeWidth;
  final TextStyle? textStyle;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final TextScaler? textScaler;
  final TextOverflow? overflow;
  final int? maxLines;
  final bool? softWrap;

  _TextPainterWithStroke({
    required this.text,
    required this.strokeColor,
    required this.strokeWidth,
    this.textStyle,
    this.textAlign,
    this.textDirection,
    this.textScaler,
    this.overflow,
    this.maxLines,
    this.softWrap,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const defaultTextStyle = TextStyle(
      fontSize: 24,
      color: Colors.black,
    );

    final mergedTextStyle = defaultTextStyle.merge(textStyle);

    final strokeTextStyle = mergedTextStyle.copyWith(
      foreground: Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..color = strokeColor,
    );

    final mainTextStyle = mergedTextStyle.copyWith(
      color: mergedTextStyle.color ?? Colors.black,
    );

    final strokePainter = TextPainter(
      text: TextSpan(text: text, style: strokeTextStyle),
      textAlign: textAlign ?? TextAlign.start,
      textDirection: textDirection ?? TextDirection.ltr,
      textScaler: textScaler ?? TextScaler.noScaling,
      maxLines: maxLines,
      ellipsis: overflow == TextOverflow.ellipsis ? '...' : null,
    );

    final mainTextPainter = TextPainter(
      text: TextSpan(text: text, style: mainTextStyle),
      textAlign: textAlign ?? TextAlign.start,
      textDirection: textDirection ?? TextDirection.ltr,
      textScaler: textScaler ?? TextScaler.noScaling,
      maxLines: maxLines,
      ellipsis: overflow == TextOverflow.ellipsis ? '...' : null,
    );

    strokePainter.layout(maxWidth: size.width);
    mainTextPainter.layout(maxWidth: size.width);

    final offset = _calculateOffset(strokePainter, size);

    // Draw the stroke first
    strokePainter.paint(canvas, offset);

    // Then draw the main text
    mainTextPainter.paint(canvas, offset);
  }

  // Helper method to calculate the offset based on text alignment
  Offset _calculateOffset(TextPainter painter, Size size) {
    switch (painter.textAlign) {
      case TextAlign.center:
        return Offset(
          (size.width - painter.width) / 2,
          (size.height - painter.height) / 2,
        );
      case TextAlign.end:
        return Offset(
          size.width - painter.width,
          (size.height - painter.height) / 2,
        );
      case TextAlign.left:
        return Offset(
          0,
          (size.height - painter.height) / 2,
        );
      case TextAlign.right:
        return Offset(
          size.width - painter.width,
          (size.height - painter.height) / 2,
        );
      case TextAlign.justify:
      case TextAlign.start:
      default:
        return Offset(
          0,
          (size.height - painter.height) / 2,
        );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
