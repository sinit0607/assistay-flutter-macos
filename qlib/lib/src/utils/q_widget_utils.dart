import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart' hide Decoration;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qlib/qlib.dart' hide split;

EdgeInsets? getPadding({
  String? paddingLeft,
  String? paddingRight,
  String? paddingTop,
  String? paddingBottom,
  required BuildContext context,
}) {
  EdgeInsets? padding;

  if (paddingLeft != null ||
      paddingRight != null ||
      paddingTop != null ||
      paddingBottom != null) {
    padding = EdgeInsets.only(
      left: getSizeValue(paddingLeft, context: context) ?? 0.0,
      right: getSizeValue(paddingRight, context: context) ?? 0.0,
      top: getSizeValue(paddingTop, context: context) ?? 0.0,
      bottom: getSizeValue(paddingBottom, context: context) ?? 0.0,
    );
  }

  return padding;
}

(List<QWidget> normal, List<QWidget> absolute, List<QWidget> fixed)
splitChildrenByType(List<QWidget> children) {
  final normal = <QWidget>[];
  final absolute = <QWidget>[];
  final fixed = <QWidget>[];

  for (final child in children) {
    final pos = child.pseudoState?.normal?.position;
    final posType = pos?.positionType?.toLowerCase();
    final isFixed = posType == 'fixed';
    final isAbsolute = posType == 'absolute' ||
        (posType == null &&
            pos != null &&
            (pos.top != null ||
                pos.bottom != null ||
                pos.left != null ||
                pos.right != null));

    if (isFixed) {
      fixed.add(child);
    } else if (isAbsolute) {
      absolute.add(child);
    } else {
      normal.add(child);
    }
  }
  return (normal, absolute, fixed);
}

EdgeInsets? getMargin({
  String? marginLeft,
  String? marginRight,
  String? marginTop,
  String? marginBottom,
  required BuildContext context,
}) {
  EdgeInsets? margin;

  if (marginLeft != null ||
      marginRight != null ||
      marginTop != null ||
      marginBottom != null) {
    margin = EdgeInsets.only(
      left: getSizeValue(marginLeft, context: context) ?? 0.0,
      right: getSizeValue(marginRight, context: context) ?? 0.0,
      top: getSizeValue(marginTop, context: context) ?? 0.0,
      bottom: getSizeValue(marginBottom, context: context) ?? 0.0,
    );
  }

  return margin;
}

Alignment getAlignment(String? value) {
  if (value == null || value.isEmpty) {
    return Alignment.center;
  }

  switch (value.toLowerCase().replaceAll(' ', '')) {
    case 'center':
      return Alignment.center;

    case 'left':
    case 'centerleft':
      return Alignment.centerLeft;

    case 'right':
    case 'centerright':
      return Alignment.centerRight;

    case 'top':
    case 'topcenter':
      return Alignment.topCenter;

    case 'bottom':
    case 'bottomcenter':
      return Alignment.bottomCenter;

    case 'topleft':
    case 'start':
      return Alignment.topLeft;

    case 'topright':
      return Alignment.topRight;

    case 'bottomleft':
      return Alignment.bottomLeft;

    case 'bottomright':
    case 'end':
      return Alignment.bottomRight;

    default:
      return Alignment.center; // fallback
  }
}

BoxConstraints getConstraints({
  String? minHeight,
  String? maxHeight,
  String? minWidth,
  String? maxWidth,
  required BuildContext context,
  required BoxConstraints constraints,
}) {
  return BoxConstraints(
    minHeight:
        getSizeValue(
          minHeight,
          context: context,
          parentSize: constraints.maxHeight,
        ) ??
        0.0,
    maxHeight:
        getSizeValue(
          maxHeight,
          context: context,
          parentSize: constraints.maxHeight,
        ) ??
        double.infinity,
    minWidth:
        getSizeValue(
          minWidth,
          context: context,
          parentSize: constraints.maxWidth,
        ) ??
        0.0,
    maxWidth:
        getSizeValue(
          maxWidth,
          context: context,
          parentSize: constraints.maxWidth,
        ) ??
        double.infinity,
  );
}

BoxDecoration getDecoration({
  QDimension? dimension,
  QBackground? background,
  QDecoration? decoration,
  required BuildContext context,
  Color? imageColor,
  bool includePseudoState = true,
}) {
  final hover = includePseudoState ? QPseudoScope.activeOf(context) : null;
  if (hover != null) {
    background = background?.merge(hover.background) ?? hover.background;
    decoration = decoration?.merge(hover.decoration) ?? hover.decoration;
    dimension = dimension?.merge(hover.dimension) ?? hover.dimension;
  }
  
  bool isNone(String? s) {
    if (s == null) return false;
    final v = s.trim().toLowerCase();
    return v == 'none' || v == 'hidden';
  }

  final isTopNone = isNone(decoration?.borderStyleTop);
  final isBottomNone = isNone(decoration?.borderStyleBottom);
  final isLeftNone = isNone(decoration?.borderStyleLeft);
  final isRightNone = isNone(decoration?.borderStyleRight);

  QCustomBorder customBorder = QCustomBorder(
    topStyle: decoration?.borderStyleTop ?? 'solid',
    bottomStyle: decoration?.borderStyleBottom ?? 'solid',
    leftStyle: decoration?.borderStyleLeft ?? 'solid',
    rightStyle: decoration?.borderStyleRight ?? 'solid',
    top:
        isTopNone ||
            decoration?.borderWidthTop == null ||
            decoration?.borderWidthTop == "auto"
        ? BorderSide.none
        : BorderSide(
            color:
                getColor(decoration?.borderColorTop, context) ??
                const Color(0xFFFFFFFF),
            width:
                getSizeValue(decoration?.borderWidthTop, context: context) ??
                0.0,
            style:
                getBorderStyle(decoration?.borderStyleTop) ??
                BorderStyle.solid,
          ),
    bottom:
        isBottomNone ||
            decoration?.borderWidthBottom == null ||
            decoration?.borderWidthBottom == "auto"
        ? BorderSide.none
        : BorderSide(
            color:
                getColor(decoration?.borderColorBottom, context) ??
                const Color(0xFFFFFFFF),
            width:
                getSizeValue(
                  decoration?.borderWidthBottom,
                  context: context,
                ) ??
                0.0,
            style:
                getBorderStyle(decoration?.borderStyleBottom) ??
                BorderStyle.solid,
          ),
    left:
        isLeftNone ||
            decoration?.borderWidthLeft == null ||
            decoration?.borderWidthLeft == "auto"
        ? BorderSide.none
        : BorderSide(
            color:
                getColor(decoration?.borderColorLeft, context) ??
                const Color(0xFFFFFFFF),
            width:
                getSizeValue(decoration?.borderWidthLeft, context: context) ??
                0.0,
            style:
                getBorderStyle(decoration?.borderStyleLeft) ??
                BorderStyle.solid,
          ),
    right:
        isRightNone ||
            decoration?.borderWidthRight == null ||
            decoration?.borderWidthRight == "auto"
        ? BorderSide.none
        : BorderSide(
            color:
                getColor(decoration?.borderColorRight, context) ??
                const Color(0xFFFFFFFF),
            width:
                getSizeValue(
                  decoration?.borderWidthRight,
                  context: context,
                ) ??
                0.0,
            style:
                getBorderStyle(decoration?.borderStyleRight) ??
                BorderStyle.solid,
          ),
  );

  final bool hasNoBorder = customBorder.top == BorderSide.none &&
      customBorder.bottom == BorderSide.none &&
      customBorder.left == BorderSide.none &&
      customBorder.right == BorderSide.none;

  final dimW = getSizeValue(dimension?.width, context: context);
  final dimH = getSizeValue(dimension?.height, context: context);
  final parentDim = (dimW != null && dimH != null)
      ? math.min(dimW, dimH)
      : (dimW ?? dimH ?? 0.0);

  BoxDecoration boxDecoration = BoxDecoration(
    color: getColor(background?.bgColor, context),
    borderRadius: BorderRadius.only(
      topLeft: _cornerRadius(decoration?.borderRadiusTopLeft, context, parentDim),
      topRight: _cornerRadius(decoration?.borderRadiusTopRight, context, parentDim),
      bottomLeft: _cornerRadius(decoration?.borderRadiusBottomLeft, context, parentDim),
      bottomRight: _cornerRadius(decoration?.borderRadiusBottomRight, context, parentDim),
    ),
    border: hasNoBorder
        ? null
        : (customBorder.isUniform && customBorder.topStyle.trim().toLowerCase() == 'solid'
            ? Border.fromBorderSide(customBorder.top)
            : customBorder),
    gradient: background?.colors != null && background!.colors!.isNotEmpty
        ? getBackgroundType(background.backgroundType) == BackgroundType.linear
              ? LinearGradient(
                  colors: background.colors!
                      .map((c) => getColor(c, context) ?? Colors.transparent)
                      .toList(),
                  stops: background.stops
                      ?.map((s) => getDouble(s) ?? 0.0)
                      .toList(),
                  begin: getGradientAlignment(background.angle).$1,
                  end: getGradientAlignment(background.angle).$2,
                  tileMode: TileMode.clamp,
                )
              : RadialGradient(
                  colors: background.colors!
                      .map((c) => getColor(c, context) ?? Colors.transparent)
                      .toList(),
                  stops: background.stops
                      ?.map((s) => getDouble(s) ?? 0.0)
                      .toList(),
                  center: Alignment.center,
                  focal: null,
                  focalRadius: 10,
                  radius: 0.5,
                  tileMode: TileMode.clamp,
                  transform: GradientRotation(
                    getAngle(background.angle) ?? 0.0,
                  ),
                )
        : null,
    image: background?.bgUrl != null &&
            background!.bgUrl!.trim().isNotEmpty &&
            !(background.bgUrl!.split('?').first.split('#').first.toLowerCase().endsWith('.svg') ||
              background.bgUrl!.startsWith('data:image/svg+xml'))
        ? DecorationImage(
            fit: getBoxFit(background.boxfit),
            repeat:
                getImageRepeat(background.imageRepeat) ?? ImageRepeat.noRepeat,
            image: background.bgUrl!.startsWith('data:image/')
                ? MemoryImage(base64Decode(background.bgUrl!.split(',').last))
                      as ImageProvider
                : NetworkImage(background.bgUrl!),
            colorFilter: imageColor != null
                ? ColorFilter.mode(imageColor, BlendMode.srcIn)
                : null,
          )
        : null,
    boxShadow: _getBoxShadows(decoration, context),
  );

  return boxDecoration;
}

// A corner radius the CMS wrote as "auto" (or anything getSizeValue cannot read) is no radius.
// It used to be force-unwrapped, which threw "Unexpected null value" while building the box and
// replaced the whole subtree with Flutter's red error widget (847 Segments).
Radius _cornerRadius(String? value, BuildContext context, [double parentSize = 0.0]) {
  final size = value == null ? null : getSizeValue(value, context: context, parentSize: parentSize);
  return size == null ? Radius.zero : Radius.circular(size);
}

bool isSvgUrl(String url) =>
    url.split('?').first.split('#').first.toLowerCase().endsWith('.svg') ||
    url.startsWith('data:image/svg+xml');

/// An SVG used as a box's background image, to be laid under the box's children.
///
/// [getDecoration] can only paint a raster image (`DecorationImage`), so an SVG `bgUrl` was
/// skipped and the box showed nothing of it: every toast in the store builder lost its status
/// icon, a 20px box whose only content is `success-new.svg` / `warning-new.svg` / `cross-new.svg`.
/// Returns null when the background is not an SVG. The result is a [Positioned.fill] for a
/// [Stack], so it never changes the size of the box. It is clipped to the box's rounded corners.
Widget? buildSvgBackground(QBackground? background, BoxDecoration decoration) {
  final url = background?.bgUrl;
  if (url == null || url.isEmpty || !isSvgUrl(url)) return null;
  final fit = getBoxFit(background!.boxfit) ?? BoxFit.cover;
  const nothing = SizedBox.shrink();
  final Widget svg = url.startsWith('data:image/')
      ? SvgPicture.memory(
          base64Decode(url.split(',').last),
          width: double.infinity,
          height: double.infinity,
          fit: fit,
        )
      : SvgPicture.network(
          url,
          width: double.infinity,
          height: double.infinity,
          fit: fit,
          placeholderBuilder: (_) => nothing,
          errorBuilder: (_, __, ___) => nothing,
        );
  final radius = decoration.borderRadius;
  final Widget clipped = decoration.shape == BoxShape.circle
      ? ClipOval(child: svg)
      : radius == null
      ? svg
      : ClipRRect(borderRadius: radius.resolve(TextDirection.ltr), child: svg);
  return Positioned.fill(child: IgnorePointer(child: clipped));
}

List<BoxShadow>? _getBoxShadows(QDecoration? decoration, BuildContext context) {
  if (decoration?.shadowOffsetX == null && decoration?.shadowOffsetY == null) return null;
  final spread = getSizeValue(decoration?.shadowSpreadRadius, context: context) ?? 0.0;
  final blur = getSizeValue(decoration?.shadowBlurRadius, context: context) ?? 0.0;
  final dx = getSizeValue(decoration?.shadowOffsetX, context: context) ?? 0.0;
  final dy = getSizeValue(decoration?.shadowOffsetY, context: context) ?? 0.0;
  // A shadow with no offset, blur or spread shows nothing in CSS: box-shadow is clipped inside
  // the border box. Flutter paints it as a solid copy of the box UNDER the fill, so over a
  // transparent fill it shows. The CMS sends a shadow colour with "null" values for boxes that
  // have no shadow, which drew a black disc behind the store builder's toast status icon.
  if (dx == 0.0 && dy == 0.0 && blur == 0.0 && spread == 0.0) return null;
  return [
    BoxShadow(
      color: getColor(decoration?.shadowColor, context) ?? const Color(0xFFFFFFFF),
      spreadRadius: spread,
      blurRadius: blur,
      offset: Offset(dx, dy),
    ),
  ];
}

TextStyle? getTextStyle({
  QTextStyle? textStyle,
  required BuildContext context,
}) {
  if (textStyle == null) return null;

  return TextStyle(
    fontSize: getSizeValue(textStyle.fontSize, context: context),
    fontWeight: getFontWeight(textStyle.fontWeight),
    color: getColor(textStyle.color, context),
    decoration: getTextDecoration(textStyle.decoration),
    decorationStyle: getTextDecorationStyle(textStyle.decorationStyle),
    decorationColor: getColor(textStyle.decorationColor ?? textStyle.color, context),
    decorationThickness: getDouble(textStyle.decorationThickness),
    overflow: getTextOverflow(textStyle.overflow),
    fontStyle: getFontStyle(textStyle.fontStyle),
    fontFamily: getFontFamily(textStyle.fontFamily, context),
    letterSpacing: getSizeValue(textStyle.letterSpacing, context: context) ?? 0,
    wordSpacing: getSizeValue(textStyle.wordSpacing, context: context) ?? 0,
    height: getSizeValue(textStyle.height, context: context) ?? 1.5,
  );
}

extension StringExtensions on String {
  String toCamelCase() {
    if (isEmpty) return "";
    return split(' ')
        .map(
          (word) => word.isEmpty
              ? ''
              : word[0].toUpperCase() + word.substring(1).toLowerCase(),
        )
        .join(' ');
  }
}

enum DisplayType { block, flex, grid }

DisplayType getDisplayType(String? data) {
  return switch (data?.toLowerCase()) {
    'block' => DisplayType.block,
    'flex' => DisplayType.flex,
    'grid' => DisplayType.grid,
    _ => DisplayType.block,
  };
}

Axis getDirection(String? data) {
  return switch (data?.toLowerCase()) {
    'horizontal' || 'ltr' || 'rtl' || 'lefttoright' || 'righttoleft' => Axis.horizontal,
    'vertical' || 'btt' || 'ttb' || 'bottomtotop' || 'toptobottom' => Axis.vertical,
    _ => Axis.horizontal,
  };
}

MainAxisAlignment getMainAxisAlignment(String? data) {
  final normalized = data?.trim().toLowerCase().replaceAll('align_', '');
  return switch (normalized) {
    'start' || 'left' || 'top' => MainAxisAlignment.start,
    'center' => MainAxisAlignment.center,
    'end' || 'right' || 'bottom' => MainAxisAlignment.end,
    'spacearound' || 'space-around' => MainAxisAlignment.spaceAround,
    'spacebetween' || 'space-between' => MainAxisAlignment.spaceBetween,
    'spaceevenly' || 'space-evenly' => MainAxisAlignment.spaceEvenly,
    _ => MainAxisAlignment.start,
  };
}

CrossAxisAlignment getCrossAxisAlignment(String? data) {
  final normalized = data?.trim().toLowerCase().replaceAll('align_', '');
  return switch (normalized) {
    'start' || 'left' || 'top' => CrossAxisAlignment.start,
    'center' => CrossAxisAlignment.center,
    'end' || 'right' || 'bottom' => CrossAxisAlignment.end,
    'stretch' => CrossAxisAlignment.stretch,
    'baseline' => CrossAxisAlignment.baseline,
    _ => CrossAxisAlignment.start,
  };
}

WrapAlignment getWrapAlignment(String? data) {
  return switch (data?.toLowerCase()) {
    'start' || 'top' || 'left' => WrapAlignment.start,
    'center' => WrapAlignment.center,
    'end' || 'bottom' || 'right' => WrapAlignment.end,
    'spacearound' => WrapAlignment.spaceAround,
    'spacebetween' => WrapAlignment.spaceBetween,
    'spaceevenly' => WrapAlignment.spaceEvenly,
    _ => WrapAlignment.start,
  };
}

WrapCrossAlignment getWrapCrossAlignment(String? data) {
  return switch (data?.toLowerCase()) {
    'start' => WrapCrossAlignment.start,
    'center' => WrapCrossAlignment.center,
    'end' => WrapCrossAlignment.end,
    _ => WrapCrossAlignment.start,
  };
}

Axis getWrapDirection(String? flexWrapTitle) {
  final clean = flexWrapTitle?.toLowerCase().replaceAll(' ', '') ?? '';
  return switch (clean) {
    'lefttoright' || 'righttoleft' => Axis.horizontal,
    'bottomtotop' || 'toptobottom' => Axis.vertical,
    _ => Axis.horizontal,
  };
}

TextDirection getTextDirection(String? data) {
  final clean = data?.toLowerCase().replaceAll(' ', '') ?? '';
  return switch (clean) {
    'lefttoright' || 'wrapright' => TextDirection.ltr,
    'righttoleft' || 'wrapleft' => TextDirection.rtl,
    _ => TextDirection.ltr,
  };
}

VerticalDirection getVerticalDirection(String? data) {
  final clean = data?.toLowerCase().replaceAll(' ', '') ?? '';
  return switch (clean) {
    'bottomtotop' || 'wrapup' => VerticalDirection.up,
    'toptobottom' || 'wrapdown' => VerticalDirection.down,
    _ => VerticalDirection.down,
  };
}

(TextDirection, VerticalDirection) getWrapTextVerticalDirection(
  String? flexWrapTitle,
  String? flexWrap,
) {
  final title = flexWrapTitle?.toLowerCase().replaceAll(' ', '') ?? '';
  return switch (title) {
    'lefttoright' => (TextDirection.ltr, getVerticalDirection(flexWrap)),
    'righttoleft' => (TextDirection.rtl, getVerticalDirection(flexWrap)),
    'toptobottom' => (getTextDirection(flexWrap), VerticalDirection.down),
    'bottomtotop' => (getTextDirection(flexWrap), VerticalDirection.up),
    _ => (TextDirection.ltr, getVerticalDirection(flexWrap)),
  };
}

int getFlexChildOrder(dynamic order) {
  if (order == null) return 0;

  if (order is int) return order;

  if (order is String && order != "customize order") {
    switch (order.toLowerCase()) {
      case 'make first':
        return -9999;
      case 'make last':
        return 9999;
      default:
        return int.tryParse(order) ?? 0;
    }
  }

  return 0;
}

double getFlexGap(double? rowGap, double? columnGap, Axis? direction) {
  return switch ((rowGap, columnGap, direction)) {
    (null, double c, _) => c,
    (double r, null, _) => r,
    (double r, _, Axis dir) when dir == Axis.horizontal => r,
    (_, double c, Axis dir) when dir == Axis.vertical => c,
    _ => 0.0,
  };
}

int? getInt(String? value) {
  if (value == null) return null;
  final text = value.trim();
  final parsed = int.tryParse(text);
  if (parsed != null) return parsed;
  // A whole number written as a double ("4.0") is still that number. The CMS math functions
  // (add, subtract, ...) return doubles, so `getInt("${add(page, 1)}")` was null for Next
  // on a pagination and the page fell back to 0.
  final asDouble = double.tryParse(text);
  if (asDouble != null && asDouble.isFinite && asDouble == asDouble.truncateToDouble()) {
    return asDouble.toInt();
  }
  return null;
}

double? getDouble(String? value) {
  if (value == null) return null;
  return double.tryParse(value.trim());
}

bool? getBool(String? value) {
  if (value == null) return null;

  final v = value.trim().toLowerCase();

  if (v == 'true' || v == '1') return true;
  if (v == 'false' || v == '0') return false;

  return null; // not a valid boolean
}

/// Reads [path] out of a decoded JSON value the way JavaScript's optional
/// chaining does in the React export: a missing key, an index past the end, or
/// a key/index applied to the wrong kind of value yields null.
///
/// A dynamic `?[...]` chain only guards null. `[]?['booking']` throws a
/// TypeError (List's operator [] takes an int), and APIs answer "nothing" with
/// `[]` constantly, so one empty list aborted the whole handler.
dynamic qJsonPath(Object? source, List<Object> path) {
  Object? value = source;
  if (value != null) {
    try {
      if (path.isNotEmpty && path.first == 'statusCode') {
        final sc = (value as dynamic).statusCode;
        if (sc != null) return sc;
      }
      final d = (value as dynamic).dataOrNull ?? (value as dynamic).errorOrNull;
      if (d != null) {
        value = d;
      }
    } catch (_) {}
    try {
      final msg = (value as dynamic).message;
      if (msg is Map) {
        value = msg;
      }
    } catch (_) {}
  }
  List<Object> effectivePath = path;
  if (value is Map &&
      effectivePath.length > 1 &&
      effectivePath.first == 'data' &&
      (value['data'] is! Map || !(value['data'] as Map).containsKey(effectivePath[1])) &&
      (value.containsKey(effectivePath[1]) || value.containsKey(effectivePath[1].toString()))) {
    effectivePath = effectivePath.sublist(1);
  } else if (value is Map &&
      effectivePath.isNotEmpty &&
      effectivePath.first != 'statusCode' &&
      effectivePath.first != 'data' &&
      !value.containsKey(effectivePath.first) &&
      !value.containsKey(effectivePath.first.toString()) &&
      value.containsKey('data')) {
    value = value['data'];
  }
  for (final segment in effectivePath) {
    if (value == null) return null;
    if (value is List) {
      final index = segment is int ? segment : int.tryParse(segment.toString());
      value = index != null && index >= 0 && index < value.length
          ? value[index]
          : null;
    } else if (value is Map) {
      // JSON object keys are strings; `obj[0]` in JS means `obj["0"]`.
      value = value[segment] ?? value[segment.toString()];
    } else {
      // Generated state models expose `operator []` by field name.
      try {
        value = (value as dynamic)[segment];
      } catch (_) {
        value = null;
      }
    }
  }
  return value;
}

/// The CMS's "Is unset/empty", matching React (`isSetExpr`) and Android:
/// not null, not empty string, not empty list, and not empty map.
/// Numbers (`0`) and booleans (`false`) are SET.
///
/// The one Flutter-specific case: a typed state cannot hold `undefined`. When
/// an assignment has nothing to give, the generated model's `fromJsonValue`
/// returns `Model.empty`, which the model reports through `qIsEmpty()`.
bool qIsUnset(Object? value) {
  if (value == null) return true;
  if (value is String) return value.isEmpty;
  if (value is Iterable) return value.isEmpty;
  if (value is Map) return value.isEmpty;
  if (value is num || value is bool) {
    return false;
  }
  try {
    final Object? empty = (value as dynamic).qIsEmpty();
    if (empty is bool) return empty;
  } on NoSuchMethodError catch (_) {
    // Not a generated model.
  }
  return value.toString().isEmpty;
}

/// The CMS's "Is set/not empty" — the exact negation of [qIsUnset].
bool qIsSet(Object? value) => !qIsUnset(value);

/// Evaluates a generated dynamic state read and answers null if it throws.
///
/// A binding such as `(pageState.list as dynamic)[0].total.cash.count` means
/// "undefined until the data arrives" in the React export, but in Dart `[0]`
/// on the initial empty list throws a RangeError and takes the whole widget
/// subtree down. Only dynamic reads are wrapped, so the null this yields is
/// exactly where JavaScript would have produced `undefined`.
dynamic qTry(dynamic Function() read) {
  try {
    return read();
  } catch (_) {
    return null;
  }
}

FontWeight? getFontWeight(String? value) {
  return switch (value?.trim()) {
    '100' => FontWeight.w100,
    '200' => FontWeight.w200,
    '300' => FontWeight.w300,
    '400' => FontWeight.w400,
    '500' => FontWeight.w500,
    '600' => FontWeight.w600,
    '700' => FontWeight.w700,
    '800' => FontWeight.w800,
    '900' => FontWeight.w900,
    _ => null,
  };
}

TextOverflow? getTextOverflow(String? value) {
  return switch (value?.trim().toLowerCase()) {
    'clip' => TextOverflow.clip,
    'ellipsis' => TextOverflow.ellipsis,
    'fade' => TextOverflow.fade,
    'visible' => TextOverflow.visible,
    _ => null,
  };
}

Clip getClipBehavior(String? value) {
  return switch (value?.trim().toLowerCase()) {
    'hidden' || 'clip' => Clip.hardEdge,
    'visible' => Clip.none,
    'scroll' => Clip.hardEdge,
    _ => Clip.none,
  };
}

TextDecoration? getTextDecoration(String? value) {
  return switch (value?.trim().toLowerCase()) {
    'underline' => TextDecoration.underline,
    'overline' => TextDecoration.overline,
    'linethrough' => TextDecoration.lineThrough,
    'none' => TextDecoration.none,
    _ => null,
  };
}

FontStyle? getFontStyle(String? value) {
  return switch (value?.trim().toLowerCase()) {
    'italic' => FontStyle.italic,
    'normal' => FontStyle.normal,
    _ => null,
  };
}

TextDecorationStyle? getTextDecorationStyle(String? value) {
  return switch (value?.trim().toLowerCase()) {
    'solid' => TextDecorationStyle.solid,
    'double' => TextDecorationStyle.double,
    'dotted' => TextDecorationStyle.dotted,
    'dashed' => TextDecorationStyle.dashed,
    'wavy' => TextDecorationStyle.wavy,
    _ => null,
  };
}

TextAlign? getTextAlign(String? value) {
  final normalized = value?.trim().toLowerCase().replaceAll('align_', '');
  return switch (normalized) {
    'left' => TextAlign.left,
    'right' => TextAlign.right,
    'center' => TextAlign.center,
    'justify' => TextAlign.justify,
    'start' => TextAlign.start,
    'end' => TextAlign.end,
    _ => null,
  };
}

String _toCamelCase(String input) {
  final parts = input.split(RegExp(r'[-_\s]+'));
  if (parts.isEmpty) return "";
  final first = parts.first.toLowerCase();
  final rest = parts.skip(1).map((word) {
    if (word.isEmpty) return "";
    return word[0].toUpperCase() + word.substring(1).toLowerCase();
  }).join('');
  return '$first$rest';
}

String? _resolveThemeString(
  BuildContext context,
  String value,
  List<Map<String, String Function(BuildContext)>> sources,
) {
  final camelKey = _toCamelCase(value);

  for (final source in sources) {
    if (source.containsKey(value)) {
      return source[value]!(context);
    }
    if (source.containsKey(camelKey)) {
      return source[camelKey]!(context);
    }
  }

  return null;
}

Iterable<QThemeExtension> _qThemeExtensions(BuildContext context) {
  return Theme.of(context).extensions.values.whereType<QThemeExtension>();
}

String? getFontFamily(String? fontFamily, [BuildContext? context]) {
  if (fontFamily == null) return null;
  String resolved = fontFamily.trim();

  if (context != null) {
    for (final qTheme in _qThemeExtensions(context)) {
      final themeValue = _resolveThemeString(context, resolved, [
        qTheme.customFontFamily,
        qTheme.customSizes,
      ]);
      if (themeValue != null) {
        resolved = themeValue;
        break;
      }
    }
  }

  // Normalize font family name to match pubspec.yaml exactly
  final lower = resolved.toLowerCase().replaceAll(RegExp(r'[-_]'), ' ').trim();
  switch (lower) {
    case 'arial':
      return 'Arial';
    case 'bebas neue':
    case 'bebasneue':
      return 'Bebas Neue';
    case 'besley':
      return 'Besley';
    case 'dm sans':
    case 'dmsans':
      return 'DM Sans';
    case 'inter':
      return 'Inter';
    case 'montserrat':
      return 'Montserrat';
    case 'noticia text':
    case 'noticiatext':
      return 'Noticia Text';
    case 'pacifico':
      return 'Pacifico';
    case 'playfair display':
    case 'playfairdisplay':
      return 'Playfair Display';
    case 'poppins':
      return 'Poppins';
    case 'raleway':
      return 'Raleway';
    case 'roboto':
      return 'Roboto';
    case 'times new roman':
    case 'timesnewroman':
      return 'Times New Roman';
    default:
      return resolved;
  }
}

Color? getColor(String? colorStr, [BuildContext? context]) {
  if (colorStr == null) return null;

  final trimmed = colorStr.trim();
  if (trimmed.isEmpty) return null;
  if (trimmed.toLowerCase() == 'transparent') return Colors.transparent;

  if (trimmed.startsWith('rgba') || trimmed.startsWith('rgb')) {
    final rgb = RegExp(r'^rgba?\(([^)]+)\)$', caseSensitive: false).firstMatch(trimmed);
    if (rgb != null) {
      final p = rgb.group(1)!.split(',').map((e) => e.trim()).toList();
      if (p.length >= 3) {
        int ch(String v) => (double.tryParse(v) ?? 0).round().clamp(0, 255);
        final a = p.length > 3 ? ((double.tryParse(p[3]) ?? 1) * 255).round() : 255;
        return Color.fromARGB(a.clamp(0, 255), ch(p[0]), ch(p[1]), ch(p[2]));
      }
    }
  }

  if (context != null) {
    // 1. Check QThemeExtension for custom brand colors
    for (final qTheme in _qThemeExtensions(context)) {
      if (qTheme.customColors.containsKey(trimmed)) {
        return qTheme.customColors[trimmed];
      }
      final camelKey = _toCamelCase(trimmed);
      if (qTheme.customColors.containsKey(camelKey)) {
        return qTheme.customColors[camelKey];
      }
      for (final entry in qTheme.customColors.entries) {
        if (entry.key.toLowerCase() == trimmed.toLowerCase() ||
            entry.key.toLowerCase() == camelKey.toLowerCase()) {
          return entry.value;
        }
      }
    }

    // 2. Fallback to standard color scheme roles
    final colorScheme = Theme.of(context).colorScheme;
    final themeColor = switch (trimmed.toLowerCase()) {
      'primary' => colorScheme.primary,
      'onprimary' => colorScheme.onPrimary,
      'primarycontainer' => colorScheme.primaryContainer,
      'onprimarycontainer' => colorScheme.onPrimaryContainer,
      'secondary' => colorScheme.secondary,
      'onsecondary' => colorScheme.onSecondary,
      'secondarycontainer' => colorScheme.secondaryContainer,
      'onsecondarycontainer' => colorScheme.onSecondaryContainer,
      'tertiary' => colorScheme.tertiary,
      'ontertiary' => colorScheme.onTertiary,
      'tertiarycontainer' => colorScheme.tertiaryContainer,
      'ontertiarycontainer' => colorScheme.onTertiaryContainer,
      'error' => colorScheme.error,
      'onerror' => colorScheme.onError,
      'errorcontainer' => colorScheme.errorContainer,
      'onerrorcontainer' => colorScheme.onErrorContainer,
      'surface' => colorScheme.surface,
      'onsurface' => colorScheme.onSurface,
      'outline' => colorScheme.outline,
      'shadow' => colorScheme.shadow,
      'inverseprimary' => colorScheme.inversePrimary,
      'inversesurface' => colorScheme.inverseSurface,
      'oninversesurface' => colorScheme.onInverseSurface,
      'scaffoldbackground' => Theme.of(context).scaffoldBackgroundColor,
      'canvasbg' => colorScheme.primaryContainer,
      'color1' => colorScheme.surfaceContainerLow,
      'color2' => colorScheme.onPrimaryFixed,
      'color3' => colorScheme.onPrimaryContainer,
      'color4' => colorScheme.onTertiaryContainer,
      'color5' => colorScheme.surfaceContainerLowest,
      'color6' => colorScheme.surfaceContainerHighest,
      'color7' => colorScheme.surfaceContainerHigh,
      'color8' => colorScheme.secondaryContainer,
      'color9' => colorScheme.tertiaryContainer,
      _ => null,
    };
    if (themeColor != null) return themeColor;
  }

  String value = trimmed.replaceAll('#', '');
  if (value.toLowerCase().startsWith('0x')) {
    value = value.substring(2);
  }

  // If format is RRGGBB → convert to AARRGGBB by adding FF
  if (value.length == 6) {
    value = 'FF$value';
  }

  // Must be exactly 8 characters (AARRGGBB)
  if (value.length != 8) return null;

  try {
    return Color(int.parse(value, radix: 16));
  } catch (_) {
    return null;
  }
}

BoxFit? getBoxFit(String? value) {
  return switch (value?.trim().toLowerCase()) {
    'fill' => BoxFit.fill,
    'contain' => BoxFit.contain,
    'cover' => BoxFit.cover,
    'fitwidth' => BoxFit.fitWidth,
    'fitheight' => BoxFit.fitHeight,
    'scaledown' => BoxFit.scaleDown,
    'none' => BoxFit.contain,
    _ => null,
  };
}

ImageRepeat? getImageRepeat(String? value) {
  return switch (value?.trim().toLowerCase()) {
    'repeat' => ImageRepeat.repeat,
    'repeatx' => ImageRepeat.repeatX,
    'repeaty' => ImageRepeat.repeatY,
    'norepeat' || 'none' || 'no-repeat' => ImageRepeat.noRepeat,
    _ => null,
  };
}

BackgroundType? getBackgroundType(String? value) {
  return switch (value?.trim().toLowerCase()) {
    'solid' => BackgroundType.solid,
    'linear' => BackgroundType.linear,
    'radial' => BackgroundType.radial,
    'media' => BackgroundType.media,
    _ => null,
  };
}

MouseCursor getMouseCursor(String? cursorType) {
  return switch (cursorType?.toLowerCase().trim()) {
    'click' || 'pointer' => SystemMouseCursors.click,
    'arrow' || 'default' || 'curser' => SystemMouseCursors.basic,
    'text' => SystemMouseCursors.text,
    'copy' => SystemMouseCursors.copy,
    'none' => SystemMouseCursors.none,
    'wait' => SystemMouseCursors.wait,
    'progress' => SystemMouseCursors.progress,
    'help' => SystemMouseCursors.help,
    'not-allowed' => SystemMouseCursors.forbidden,
    'zoom-in' || 'zoom in' => SystemMouseCursors.zoomIn,
    'zoom-out' || 'zoom out' => SystemMouseCursors.zoomOut,
    'grabbing' || 'grabbed' => SystemMouseCursors.grabbing,
    'grab' => SystemMouseCursors.grab,
    'move' => SystemMouseCursors.move,
    'col-resize' => SystemMouseCursors.resizeColumn,
    'row-resize' => SystemMouseCursors.resizeRow,
    _ => MouseCursor.defer,
  };
}

BorderStyle? getBorderStyle(String? value) {
  return switch (value?.trim().toLowerCase()) {
    'solid' => BorderStyle.solid,
    'none' => BorderStyle.none,
    'hidden' => BorderStyle.none,
    _ => null,
  };
}

/// Parses values like: "20px", "50%", "10vw", "40vh", "auto"
///
/// When [input] contains '%' then ensure [parentSize] is also provided.
///
/// Returns a double ready to use in width/height/TextStyle.
/// Returns null when the unit is "auto".
double? getSizeValue(
  String? input, {
  required BuildContext context,
  double parentSize = 0.0,
}) {
  if (input == null) return null;

  final trimmed = input.trim();

  // 1. Check QThemeExtension for custom sizes (case-sensitive like colors)
  for (final qTheme in _qThemeExtensions(context)) {
    final resolvedValue = _resolveThemeString(context, trimmed, [
      qTheme.customSizes,
      qTheme.customPercentage,
      qTheme.customNumber,
    ]);
    if (resolvedValue != null && resolvedValue != trimmed) {
      return getSizeValue(
        resolvedValue,
        context: context,
        parentSize: parentSize,
      );
    }
  }

  final raw = trimmed.toLowerCase();

  // auto → let layout decide
  if (raw == 'auto') return null;

  // Check for Aspect Ratio (W:H)
  if (raw.contains(':')) {
    final parts = raw.split(':');
    if (parts.length == 2) {
      final w = double.tryParse(parts[0]);
      final h = double.tryParse(parts[1]);
      if (w != null && h != null && h != 0) {
        return w / h;
      }
    }
  }

  // RegExp to extract number + unit
  final reg = RegExp(r'^([0-9]*\.?[0-9]+)\s*(px|%|vw|vh)?$');
  final match = reg.firstMatch(raw);
  if (match == null) return null;

  final value = double.tryParse(match.group(1)!);
  if (value == null) return null;

  final unit = match.group(2) ?? 'px'; // default px
  final size = MediaQuery.of(context).size;

  return switch (unit) {
    'px' => value,
    '%' => (parentSize.isFinite && parentSize > 0)
        ? parentSize * (value / 100.0)
        : null,
    'vw' => size.width * (value / 100.0),
    'vh' => size.height * (value / 100.0),
    _ => null,
  };
}

double? getChartWidth(
  QDimension? dimension, {
  required BuildContext context,
  double parentSize = 0.0,
}) {
  String? widthStr = dimension?.width;
  if (widthStr == 'auto' && dimension?.minWidth != null) {
    widthStr = dimension?.minWidth;
  }
  return getSizeValue(widthStr, context: context, parentSize: parentSize);
}

TabBarIndicatorSize? getIndicatorSize(String? value) {
  return switch (value?.trim().toLowerCase()) {
    'label' => TabBarIndicatorSize.label,
    'tab' => TabBarIndicatorSize.tab,
    _ => null,
  };
}

TabAlignment? getTabAlignment(String? value) {
  return switch (value?.trim().toLowerCase()) {
    'start' => TabAlignment.start,
    'center' => TabAlignment.center,
    'fill' => TabAlignment.fill,
    'startoffset' => TabAlignment.startOffset,
    _ => null,
  };
}

double? getAngle(String? value) {
  if (value == null) return null;

  final reg = RegExp(r'([-+]?[0-9]*\.?[0-9]+)');
  final match = reg.firstMatch(value.trim());

  if (match != null) {
    final degrees = double.tryParse(match.group(1)!);
    if (degrees != null) {
      return (degrees * math.pi) / 180.0;
    }
  }
  return null;
}

Widget applyChildAlignment({
  required Widget child,
  required String? alignment,
  required String? direction,
}) {
  final align = alignment?.toLowerCase();
  final dir = direction?.toLowerCase();

  return switch ((dir, align)) {
    ('vertical', 'left' || 'start' || 'flex-start') => Align(
      alignment: Alignment.centerLeft,
      child: child,
    ),
    ('vertical', 'right' || 'end' || 'flex-end') => Align(
      alignment: Alignment.centerRight,
      child: child,
    ),
    ('horizontal', 'top' || 'start' || 'flex-start') => Align(
      alignment: Alignment.topCenter,
      child: child,
    ),
    (_, 'center') => Align(alignment: Alignment.center, child: child),
    ('horizontal', 'bottom' || 'end' || 'flex-end') => Align(
      alignment: Alignment.bottomCenter,
      child: child,
    ),
    ('vertical', 'stretch') => SizedBox(width: double.infinity, child: child),
    ('horizontal', 'stretch') => SizedBox(
      height: double.infinity,
      child: child,
    ),
    ('horizontal', 'baseline') => Align(
      alignment: Alignment.topCenter,
      child: child,
    ),
    ('vertical', 'baseline') => Align(
      alignment: Alignment.centerLeft,
      child: child,
    ),
    (_, 'auto' || 'more' || null) => child,
    _ => child,
  };
}

Widget applyChildSizing({
  required Widget child,
  required String? sizingType,
  required int? flex,
}) {
  final flexValue = (flex ?? 1);
  return switch (sizingType?.toLowerCase()) {
    'grow_vertical' ||
    'grow' => Expanded(flex: flexValue > 0 ? flexValue : 1, child: child),
    'shrink_vertical' ||
    'shrink' => Flexible(flex: flexValue > 0 ? flexValue : 1, child: child),
    null when flex != null && flex > 0 => Expanded(flex: flexValue > 0 ? flexValue : 1, child: child),
    'nothing' || _ => child,
  };
}

Widget applyChildBasis({
  required Widget child,
  required String? direction,
  required double? basisValue,
}) {
  return switch ((direction, basisValue)) {
    ('vertical', double? bv) when bv != null => SizedBox(
      height: basisValue,
      child: child,
    ),
    ('horizontal', double? bv) when bv != null => SizedBox(
      width: basisValue,
      child: child,
    ),
    _ => child,
  };
}

Widget applyOverflowScroll({
  String? overflowType,
  String? scrollType,
  ScrollController? verticalScrollController,
  ScrollController? horizontalScrollController,
  double? minWidth,
  double? minHeight,
  required Widget child,
}) {
  final overType = overflowType?.toLowerCase();
  final sType =
      scrollType?.toLowerCase() ?? (overType == 'scroll' ? 'overflow-y' : null);

  final hasExplicitScroll =
      sType == 'overflow-y' ||
      sType == 'overflow-x' ||
      sType == 'overflow-xy' ||
      sType == 'scroll';

  if (overType == 'hidden' || overType == 'none') {
    return child;
  }

  // If overflowType is 'visible', allow vertical scrolling ('overflow-y' or 'overflow-xy'),
  // but suppress horizontal scrolling ('overflow-x') to avoid unconstrained infinite width.
  if (overType == 'visible' && sType == 'overflow-x') {
    return child;
  }

  final shouldScroll =
      hasExplicitScroll || overType == 'scroll' || overType == 'auto';

  if (!shouldScroll) return child;

  Widget wrappedChild = child;
  if (minWidth != null || minHeight != null) {
    wrappedChild = ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: minWidth ?? 0.0,
        minHeight: minHeight ?? 0.0,
      ),
      child: child,
    );
  }

  return switch (sType) {
    'overflow-x' => SingleChildScrollView(
      controller: horizontalScrollController,
      primary: false,
      scrollDirection: Axis.horizontal,
      child: wrappedChild,
    ),
    'overflow-y' || 'scroll' => SingleChildScrollView(
      controller: verticalScrollController,
      primary: false,
      scrollDirection: Axis.vertical,
      child: wrappedChild,
    ),
    'overflow-xy' => SingleChildScrollView(
      controller: verticalScrollController,
      primary: false,
      scrollDirection: Axis.vertical,
      child: SingleChildScrollView(
        controller: horizontalScrollController,
        primary: false,
        scrollDirection: Axis.horizontal,
        child: wrappedChild,
      ),
    ),
    _ => SingleChildScrollView(
      controller: verticalScrollController,
      primary: false,
      scrollDirection: Axis.vertical,
      child: wrappedChild,
    ),
  };
}

Duration? getDuration(String? value, String? unit) {
  final val = getDouble(value);
  if (val == null) return null;

  return switch (unit?.toLowerCase()) {
    'ms' => Duration(milliseconds: val.toInt()),
    's' => Duration(milliseconds: (val * 1000).toInt()),
    'm' => Duration(milliseconds: (val * 60 * 1000).toInt()),
    _ => Duration(milliseconds: val.toInt()),
  };
}

Curve getCurve(String? curveStr) {
  return switch (curveStr?.toLowerCase()) {
    'easeinout' => Curves.easeInOut,
    'easein' => Curves.easeIn,
    'easeout' => Curves.easeOut,
    'ease' => Curves.ease,
    'linear' => Curves.linear,
    'bounce' => Curves.bounceOut,
    'back' => Curves.easeOutBack,
    'smooth' => Curves.linearToEaseOut,
    // Keep old ones just in case
    'easing-out' => Curves.easeOut,
    'easing-in' => Curves.easeIn,
    'easing-in-out' => Curves.easeInOut,
    'bounce-in' => Curves.bounceIn,
    'bounce-out' => Curves.bounceOut,
    'bounce-in-out' => Curves.bounceInOut,
    'elastic-in' => Curves.elasticIn,
    'elastic-out' => Curves.elasticOut,
    'elastic-in-out' => Curves.elasticInOut,
    _ => Curves.linear,
  };
}

(List<QWidget> normal, List<QWidget> positioned) splitChildren(
  List<QWidget> children,
) {
  final positionedChildren = <QWidget>[];
  final normalChildren = <QWidget>[];

  for (final child in children) {
    final pos = child.pseudoState?.normal?.position;
    if (pos != null && (pos.positionType?.toLowerCase() == "absolute" || pos.positionType?.toLowerCase() == "fixed")) {
      positionedChildren.add(child);
    } else {
      normalChildren.add(child);
    }
  }
  return (normalChildren, positionedChildren);
}

Widget buildStackLayout({
  required BuildContext context,
  required Widget baseLayout,
  required List<QWidget> positionedChildren,
  required BoxConstraints innerConstraints,
  Alignment? alignment,
  bool hasNormalChildren = true,
}) {
  if (positionedChildren.isEmpty) {
    return baseLayout;
  }

  final boundedW = hasNormalChildren
      ? (innerConstraints.hasTightWidth
          ? innerConstraints.maxWidth
          : (innerConstraints.minWidth.isFinite && innerConstraints.minWidth > 0
              ? innerConstraints.minWidth
              : null))
      : (innerConstraints.maxWidth.isFinite
          ? innerConstraints.maxWidth
          : (innerConstraints.minWidth.isFinite && innerConstraints.minWidth > 0
              ? innerConstraints.minWidth
              : null));
  final boundedH = hasNormalChildren
      ? (innerConstraints.hasTightHeight
          ? innerConstraints.maxHeight
          : (innerConstraints.minHeight.isFinite && innerConstraints.minHeight > 0
              ? innerConstraints.minHeight
              : null))
      : (innerConstraints.maxHeight.isFinite
          ? innerConstraints.maxHeight
          : (innerConstraints.minHeight.isFinite && innerConstraints.minHeight > 0
              ? innerConstraints.minHeight
              : null));

  Widget effectiveBase = baseLayout;
  if (boundedW != null || boundedH != null) {
    effectiveBase = ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: boundedW ?? 0.0,
        minHeight: boundedH ?? 0.0,
      ),
      child: baseLayout,
    );
  }

  return Stack(
    clipBehavior: Clip.none,
    alignment: alignment ?? Alignment.topLeft,
    children: [
      effectiveBase,
      ...positionedPositionedChildren(
        context: context,
        positionedChildren: positionedChildren,
        innerConstraints: innerConstraints,
      ),
    ],
  );
}


/// Maps the CMS anchor for an absolutely positioned widget onto an [Alignment].
/// Returns null for an unknown or missing anchor, so the caller keeps its
/// previous offset-based behaviour.
Alignment? getPositionAlignment(String? data) {
  return switch (data?.toLowerCase().replaceAll(RegExp(r'[^a-z]'), '')) {
    'topleft' => Alignment.topLeft,
    'topcenter' || 'topcentre' || 'top' => Alignment.topCenter,
    'topright' => Alignment.topRight,
    'centerleft' || 'centreleft' || 'left' => Alignment.centerLeft,
    'center' || 'centre' || 'centercenter' => Alignment.center,
    'centerright' || 'centreright' || 'right' => Alignment.centerRight,
    'bottomleft' => Alignment.bottomLeft,
    'bottomcenter' || 'bottomcentre' || 'bottom' => Alignment.bottomCenter,
    'bottomright' => Alignment.bottomRight,
    _ => null,
  };
}

List<Widget> positionedPositionedChildren({
  required BuildContext context,
  required List<QWidget> positionedChildren,
  required BoxConstraints innerConstraints,
}) {
  return positionedChildren
      .map(
        (child) {
          final pos = child.pseudoState?.normal?.position;
          final top = getSizeValue(pos?.top, context: context);
          final right = getSizeValue(pos?.right, context: context);
          final bottom = getSizeValue(pos?.bottom, context: context);
          final left = getSizeValue(pos?.left, context: context);

          final content = QWrapper(
            pseudoState: child.pseudoState,
            actions: child.actions,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: innerConstraints.maxHeight,
                maxWidth: innerConstraints.maxWidth,
              ),
              child: child,
            ),
          );

          // The CMS positions most absolute widgets by anchor and sends no
          // offsets at all. Without this they became a Positioned with every
          // side null, which pins nothing and lets the widget fall back to the
          // stack's corner - the sidebar icons ended up above their labels
          // instead of beside them.
          final hasOffset =
              top != null || right != null || bottom != null || left != null;
          if (!hasOffset) {
            final anchor = getPositionAlignment(pos?.positionAlignment);
            if (anchor != null) {
              return Positioned.fill(
                child: Align(alignment: anchor, child: content),
              );
            }
          }

          final isPercentWidth = child.pseudoState?.normal?.dimension?.width?.trim() == '100%';
          final resolvedRight = (right == null && left != null && isPercentWidth) ? left : right;

          return Positioned(
            top: top,
            right: resolvedRight,
            bottom: bottom,
            left: left,
            child: content,
          );
        },
      )
      .toList();
}

BoxConstraints getInnerConstraints(
  BoxConstraints constraints,
  QSpacing? spacing,
  QDecoration? decoration,
  QLayout? layout,
  int childrenCount,
  BuildContext context,
) {
  final padding =
      getPadding(
        paddingLeft: spacing?.paddingLeft,
        paddingRight: spacing?.paddingRight,
        paddingTop: spacing?.paddingTop,
        paddingBottom: spacing?.paddingBottom,
        context: context,
      ) ??
          EdgeInsets.zero;

  final margin =
      getMargin(
        marginLeft: spacing?.marginLeft,
        marginRight: spacing?.marginRight,
        marginTop: spacing?.marginTop,
        marginBottom: spacing?.marginBottom,
        context: context,
      ) ??
      EdgeInsets.zero;

  final double borderLeft =
      getSizeValue(decoration?.borderWidthLeft, context: context) ?? 0.0;
  final double borderRight =
      getSizeValue(decoration?.borderWidthRight, context: context) ?? 0.0;
  final double borderTop =
      getSizeValue(decoration?.borderWidthTop, context: context) ?? 0.0;
  final double borderBottom =
      getSizeValue(decoration?.borderWidthBottom, context: context) ?? 0.0;

  final displayType = getDisplayType(layout?.displayType);
  final direction = getDirection(layout?.flex?.direction);
  final rowGap = getSizeValue(
    layout?.flex?.rowGap,
    context: context,
    parentSize: constraints.maxWidth,
  );
  final columnGap = getSizeValue(
    layout?.flex?.columnGap,
    context: context,
    parentSize: constraints.maxHeight,
  );

  final gap = getFlexGap(rowGap, columnGap, direction);
  final totalGapSpace = (childrenCount > 1 && displayType != DisplayType.grid)
      ? (childrenCount - 1) * gap
      : 0.0;

  double horizontalReduction =
      padding.horizontal + margin.horizontal + borderLeft + borderRight;
  double verticalReduction =
      padding.vertical + margin.vertical + borderTop + borderBottom;

  if (direction == Axis.horizontal) {
    horizontalReduction += totalGapSpace;
  } else {
    verticalReduction += totalGapSpace;
  }

  return BoxConstraints(
    minWidth: (constraints.minWidth - horizontalReduction).clamp(
      0,
      double.infinity,
    ),
    maxWidth: (constraints.maxWidth - horizontalReduction).clamp(
      0,
      double.infinity,
    ),
    minHeight: (constraints.minHeight - verticalReduction).clamp(
      0,
      double.infinity,
    ),
    maxHeight: (constraints.maxHeight - verticalReduction).clamp(
      0,
      double.infinity,
    ),
  );
}

(Alignment, Alignment) getGradientAlignment(String? angleStr) {
  if (angleStr == null || angleStr.trim().isEmpty) {
    return (Alignment.bottomCenter, Alignment.topCenter);
  }
  final reg = RegExp(r'([-+]?[0-9]*\.?[0-9]+)');
  final match = reg.firstMatch(angleStr.trim());
  if (match == null) {
    return (Alignment.bottomCenter, Alignment.topCenter);
  }
  final deg = double.tryParse(match.group(1)!);
  if (deg == null) {
    return (Alignment.bottomCenter, Alignment.topCenter);
  }
  // CSS linear-gradient angle convention:
  // 0deg = to top (starts at bottom, ends at top)
  // 90deg = to right (starts at left, ends at right)
  // 180deg = to bottom (starts at top, ends at bottom)
  // 270deg = to left (starts at right, ends at left)
  final rad = (deg * math.pi) / 180.0;
  double sinVal = math.sin(rad);
  double cosVal = math.cos(rad);
  if (sinVal.abs() < 1e-10) sinVal = 0.0;
  if (cosVal.abs() < 1e-10) cosVal = 0.0;
  return (
    Alignment(-sinVal, cosVal),
    Alignment(sinVal, -cosVal),
  );
}

Gradient? getTextGradient(QTextStyle? textStyle, BuildContext context) {
  if (textStyle?.colors == null || textStyle!.colors!.isEmpty) {
    return null;
  }
  final bgType = getBackgroundType(textStyle.backgroundType);
  if (bgType != BackgroundType.linear && bgType != BackgroundType.radial) {
    return null;
  }

  final colors = textStyle.colors!
      .map((c) => getColor(c, context) ?? Colors.transparent)
      .toList();
  if (colors.length < 2) {
    if (colors.isNotEmpty) colors.add(colors.first);
  }

  final stops = textStyle.stops?.map((s) => getDouble(s) ?? 0.0).toList();

  if (bgType == BackgroundType.linear) {
    final (begin, end) = getGradientAlignment(textStyle.angle);
    return LinearGradient(
      colors: colors,
      stops: stops,
      begin: begin,
      end: end,
      tileMode: TileMode.clamp,
    );
  } else {
    return RadialGradient(
      colors: colors,
      stops: stops,
      center: Alignment.center,
      focal: null,
      focalRadius: 10,
      radius: 0.5,
      tileMode: TileMode.clamp,
      transform: GradientRotation(
        getAngle(textStyle.angle) ?? 0.0,
      ),
    );
  }
}

TextStyle parseTextStyle(QTextStyle? style, BuildContext context, {bool includePseudoState = true}) {
  final active = includePseudoState ? QPseudoScope.activeOf(context) : null;
  if (active != null) {
    style = style?.merge(active.textStyle) ?? active.textStyle;
  }
  final hasGradient = style?.colors != null &&
      style!.colors!.isNotEmpty &&
      (getBackgroundType(style.backgroundType) == BackgroundType.linear ||
          getBackgroundType(style.backgroundType) == BackgroundType.radial);

  return TextStyle(
    fontSize: getSizeValue(style?.fontSize, context: context),
    fontWeight: getFontWeight(style?.fontWeight),
    color: hasGradient ? Colors.white : (getColor(style?.color, context) ?? Theme.of(context).colorScheme.onSurface),
    decoration: getTextDecoration(style?.decoration),
    decorationStyle: getTextDecorationStyle(style?.decorationStyle),
    decorationColor: getColor(style?.decorationColor ?? style?.color, context),
    decorationThickness: getDouble(style?.decorationThickness),
    overflow: getTextOverflow(style?.overflow),
    fontStyle: getFontStyle(style?.fontStyle),
    fontFamily: getFontFamily(style?.fontFamily, context),
    package: style?.package,
    letterSpacing: getDouble(style?.letterSpacing),
    wordSpacing: getDouble(style?.wordSpacing),
  );
}

IconData? getIconData(String? name) {
  return switch (name?.trim().toLowerCase()) {
    'arrow_drop_down' => Icons.arrow_drop_down,
    'arrow_drop_up' => Icons.arrow_drop_up,
    'settings' => Icons.settings,
    'check' => Icons.check,
    'close' => Icons.close,
    'delete' => Icons.delete,
    'edit' => Icons.edit,
    'add' => Icons.add,
    'search' => Icons.search,
    'more_vert' => Icons.more_vert,
    'more_horiz' => Icons.more_horiz,
    'error' => Icons.error_outline,
    _ => null,
  };
}

int getTimeInMs(String? value, String? unit, {int defaultValue = 0}) {
  if (value == null) return defaultValue;
  final val = double.tryParse(value);
  if (val == null) return defaultValue;

  if (unit == 's') {
    return (val * 1000).toInt();
  }
  return val.toInt();
}

InputBorder getOutlineInputBorder(QDecoration? decoration, BuildContext context) {
  if (decoration == null) return InputBorder.none;

  final borderRadius = BorderRadius.only(
    topLeft: decoration.borderRadiusTopLeft != null
        ? Radius.circular(getSizeValue(decoration.borderRadiusTopLeft, context: context) ?? 0.0)
        : Radius.zero,
    topRight: decoration.borderRadiusTopRight != null
        ? Radius.circular(getSizeValue(decoration.borderRadiusTopRight, context: context) ?? 0.0)
        : Radius.zero,
    bottomLeft: decoration.borderRadiusBottomLeft != null
        ? Radius.circular(getSizeValue(decoration.borderRadiusBottomLeft, context: context) ?? 0.0)
        : Radius.zero,
    bottomRight: decoration.borderRadiusBottomRight != null
        ? Radius.circular(getSizeValue(decoration.borderRadiusBottomRight, context: context) ?? 0.0)
        : Radius.zero,
  );

  final isNone = decoration.borderStyleTop != null &&
      (decoration.borderStyleTop!.trim().toLowerCase() == 'none' ||
          decoration.borderStyleTop!.trim().toLowerCase() == 'hidden');
  final borderSide = isNone
      ? BorderSide.none
      : BorderSide(
          color: getColor(decoration.borderColorTop, context) ?? Colors.transparent,
          width: getSizeValue(decoration.borderWidthTop, context: context) ?? 0.0,
          style: getBorderStyle(decoration.borderStyleTop) ?? BorderStyle.none,
        );

  if (isNone || borderSide.style == BorderStyle.none || borderSide.width == 0) {
    return OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide.none,
    );
  }

  return OutlineInputBorder(
    borderRadius: borderRadius,
    borderSide: borderSide,
  );
}

Widget getAnimatedWidget({
  required Widget child,
  required String? type,
  required AnimationController controller,
}) {
  if (type == 'slide') {
    final animation = Tween<Offset>(
      begin: const Offset(0.0, 1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut));
    return SlideTransition(position: animation, child: child);
  }
  return child;
}


