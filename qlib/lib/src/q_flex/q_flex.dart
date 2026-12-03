import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';
import '../utils/q_widget.dart';
import '../utils/q_widget_utils.dart';
import 'flex_layout.dart';
import 'grid_layout.dart';
import 'wrap_layout.dart';

class QFlex extends QStatelessWidget {
  final List<QWidget> children;

  const QFlex({
    super.key,
    required this.children,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isPercentWidth = activeState.dimension?.width?.trim().endsWith('%') ?? false;
          final isPercentHeight = activeState.dimension?.height?.trim().endsWith('%') ?? false;

          final effectiveParentWidth = constraints.maxWidth.isFinite && constraints.maxWidth > 0
              ? constraints.maxWidth
              : (constraints.minWidth.isFinite && constraints.minWidth > 0
                  ? constraints.minWidth
                  : (QScrollParentSizeScope.widthOf(context) ?? 0.0));

          final effectiveParentHeight = constraints.maxHeight.isFinite && constraints.maxHeight > 0
              ? constraints.maxHeight
              : (constraints.minHeight.isFinite && constraints.minHeight > 0
                  ? constraints.minHeight
                  : (QScrollParentSizeScope.heightOf(context) ?? 0.0));

          final width = isPercentWidth && constraints.hasTightWidth
              ? constraints.maxWidth
              : getSizeValue(
                  activeState.dimension?.width,
                  context: context,
                  parentSize: effectiveParentWidth,
                );
          final height = isPercentHeight && constraints.hasTightHeight
              ? constraints.maxHeight
              : getSizeValue(
                  activeState.dimension?.height,
                  context: context,
                  parentSize: effectiveParentHeight,
                );

          final (normal, absolute, fixed) = splitChildrenByType(children);

          final boxConstraints = getConstraints(
            minHeight: activeState.dimension?.minHeight,
            maxHeight: activeState.dimension?.maxHeight,
            minWidth: activeState.dimension?.minWidth,
            maxWidth: activeState.dimension?.maxWidth,
            context: context,
            constraints: constraints,
          );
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
          final boxDecoration = getDecoration(
            dimension: activeState.dimension,
            background: activeState.background,
            decoration: activeState.decoration,
            context: context,
          );

          // When absolute children are present, we must NOT apply padding on the
          // outer Container. If padding were on the Container, the inner Stack
          // would be offset inward and all Positioned children would be placed
          // relative to the padded area instead of the container edge.
          // Instead we pass the padding into buildScrollableLayout so it is
          // applied only around the normal (flow) children.
          final hasAbsolute = absolute.isNotEmpty;
          final outerPadding = hasAbsolute ? null : boxPadding;
          final innerPadding = hasAbsolute ? boxPadding : null;

          final hasExplicitW = _isExplicitSize(activeState.dimension?.width);
          final hasExplicitH = _isExplicitSize(activeState.dimension?.height);

          final explicitMinW = _isExplicitSize(activeState.dimension?.minWidth)
              ? getSizeValue(
                  activeState.dimension?.minWidth,
                  context: context,
                  parentSize: effectiveParentWidth,
                )
              : null;
          final explicitMinH = _isExplicitSize(activeState.dimension?.minHeight)
              ? getSizeValue(
                  activeState.dimension?.minHeight,
                  context: context,
                  parentSize: effectiveParentHeight,
                )
              : null;

          final double? resolvedWidth = hasExplicitW
              ? (width ?? (constraints.maxWidth.isFinite ? constraints.maxWidth : null))
              : null;
          final double? resolvedHeight = hasExplicitH
              ? (height ?? (constraints.maxHeight.isFinite ? constraints.maxHeight : null))
              : null;

          final double? contentWidth = resolvedWidth != null
              ? (resolvedWidth - (outerPadding?.horizontal ?? 0.0)).clamp(0.0, double.infinity)
              : (explicitMinW != null
                  ? (explicitMinW - (outerPadding?.horizontal ?? 0.0)).clamp(0.0, double.infinity)
                  : null);
          final double? contentHeight = resolvedHeight != null
              ? (resolvedHeight - (outerPadding?.vertical ?? 0.0)).clamp(0.0, double.infinity)
              : (explicitMinH != null
                  ? (explicitMinH - (outerPadding?.vertical ?? 0.0)).clamp(0.0, double.infinity)
                  : null);

          final sType = activeState.dimension?.scrollType?.toLowerCase();
          final isScrollX = sType == 'overflow-x' || sType == 'overflow-xy';
          final isScrollY = sType == 'overflow-y' || sType == 'overflow-xy' || activeState.dimension?.overflowType?.toLowerCase() == 'scroll';

          final rawBoxChild = applyOverflowScroll(
            overflowType: activeState.dimension?.overflowType,
            scrollType: activeState.dimension?.scrollType,
            minWidth: isScrollX ? contentWidth : null,
            minHeight: isScrollY ? contentHeight : null,
            child: LayoutBuilder(
              builder: (context, innerConstraints) {
                return buildScrollableLayout(
                  context,
                  innerConstraints,
                  normal,
                  absolute,
                  activeState.layout,
                  activeState.dimension,
                  innerPadding,
                  contentWidth,
                  contentHeight,
                );
              },
            ),
          );
          final scrollScopeWidth = isScrollX ? (contentWidth ?? (constraints.maxWidth.isFinite ? constraints.maxWidth : null)) : null;
          final scrollScopeHeight = isScrollY ? (contentHeight ?? (constraints.maxHeight.isFinite ? constraints.maxHeight : null)) : null;
          final boxChild = (scrollScopeWidth != null || scrollScopeHeight != null)
              ? QScrollParentSizeScope(
                  width: scrollScopeWidth,
                  height: scrollScopeHeight,
                  child: rawBoxChild,
                )
              : rawBoxChild;

          // An SVG background cannot be part of the decoration; it is laid under the children.
          final svgBackground = buildSvgBackground(activeState.background, boxDecoration);

          final overflow = activeState.dimension?.overflowType?.toLowerCase();
          final shouldClip = overflow == 'hidden' || overflow == 'clip';
          final clipBehavior = shouldClip ? Clip.hardEdge : Clip.none;

          Widget scrollableContent = Container(
            width: width,
            height: height,
            constraints: boxConstraints,
            // The background covers the padding too, so with an SVG one the padding moves inside.
            padding: svgBackground == null ? outerPadding : null,
            margin: boxMargin,
            decoration: boxDecoration,
            clipBehavior: clipBehavior,
            child: svgBackground == null
                ? boxChild
                : Stack(
                    fit: StackFit.passthrough,
                    clipBehavior: clipBehavior,
                    children: [
                      svgBackground,
                      outerPadding == null ? boxChild : Padding(padding: outerPadding, child: boxChild),
                    ],
                  ),
          );

          if (fixed.isEmpty) {
            return scrollableContent;
          }

          return Stack(
            clipBehavior: Clip.none,
            children: [
              scrollableContent,
              ...fixed.map((child) => QFixed(child: child)).toList(),
            ],
          );
        },
      ),
    );
  }

  Widget buildScrollableLayout(
    BuildContext context,
    BoxConstraints constraints,
    List<QWidget> normalChildren,
    List<QWidget> absoluteChildren,
    QLayout? layout,
    QDimension? dimension, [
    EdgeInsets? normalChildrenPadding,
    double? contentWidth,
    double? contentHeight,
  ]) {
    final effectiveConstraints = BoxConstraints(
      minWidth: contentWidth ??
          (constraints.hasTightWidth
              ? constraints.maxWidth
              : (constraints.minWidth.isFinite ? constraints.minWidth : 0.0)),
      maxWidth: constraints.maxWidth,
      minHeight: contentHeight ??
          (constraints.hasTightHeight
              ? constraints.maxHeight
              : (constraints.minHeight.isFinite ? constraints.minHeight : 0.0)),
      maxHeight: constraints.maxHeight,
    );

    Widget baseLayout = getDisplayType(layout?.displayType) == DisplayType.grid
        ? GridLayout(
            layout: layout,
            children: normalChildren,
            constraints: effectiveConstraints,
          )
        : layout?.flex?.flexWrap != null
        ? WrapLayout(
            layout: layout,
            constraints: effectiveConstraints,
            children: normalChildren,
          )
        : FlexLayout(
            layout: layout,
            constraints: effectiveConstraints,
            children: normalChildren,
            fillMainAxis: _hasExplicitMainAxisSize(layout, dimension),
            fillCrossAxis: _hasExplicitCrossAxisSize(layout, dimension, effectiveConstraints),
          );

    // When absolute children exist the outer Container has no padding, so we
    // apply it here -- wrapping only the normal-flow children -- so that
    // Positioned children are placed relative to the unpadded container edge.
    if (normalChildrenPadding != null) {
      baseLayout = Padding(padding: normalChildrenPadding, child: baseLayout);
    }

    return buildStackLayout(
      context: context,
      alignment: getAlignment(layout?.flex?.crossAxisAlignment),
      baseLayout: baseLayout,
      positionedChildren: absoluteChildren,
      innerConstraints: effectiveConstraints,
      hasNormalChildren: normalChildren.isNotEmpty,
    );
  }

  /// Whether this flex has an explicit (non-auto) size on its MAIN axis - height
  /// for a Column, width for a Row. Used so the inner Flex fills that space and
  /// `mainAxisAlignment` (start/center/end/space*) actually takes effect.
  static bool _isExplicitSize(String? size) {
    if (size == null) return false;
    final v = size.trim().toLowerCase();
    return v.isNotEmpty &&
        v != 'auto' &&
        v != 'fit-content' &&
        v != 'max-content' &&
        v != 'min-content';
  }

  /// Whether this flex has an explicit (non-auto) size on its MAIN axis - height
  /// for a Column, width for a Row. Used so the inner Flex fills that space and
  /// `mainAxisAlignment` (start/center/end/space*) actually takes effect.
  bool _hasExplicitMainAxisSize(QLayout? layout, QDimension? dimension) {
    final isVertical = getDirection(layout?.flex?.direction) == Axis.vertical;
    final mainSize = isVertical ? dimension?.height : dimension?.width;
    return _isExplicitSize(mainSize);
  }

  /// Whether this flex has an explicit (non-auto) cross-axis size, or has tight
  /// cross constraints from its parent.
  /// For vertical flex (cross axis = width), fillCrossAxis is true when width is
  /// explicit (100%, 500px, etc.) OR when incoming constraints have a tight width.
  /// When width is auto in a loose-width context (e.g. inside a Row), children must
  /// hug content rather than blowing up to constraints.maxWidth.
  /// For horizontal flex (cross axis = height), fillCrossAxis is true when height is
  /// explicit OR when incoming constraints have a tight height.
  bool _hasExplicitCrossAxisSize(
    QLayout? layout,
    QDimension? dimension,
    BoxConstraints constraints,
  ) {
    final isVertical = getDirection(layout?.flex?.direction) == Axis.vertical;
    final crossSize = isVertical ? dimension?.width : dimension?.height;
    if (_isExplicitSize(crossSize)) {
      return true;
    }
    return isVertical ? constraints.hasTightWidth : constraints.hasTightHeight;
  }
}

/// Provides the scroll container's bounded viewport size to descendants inside
/// an unbounded scroll axis (e.g. `width: "25%"` inside `overflow-x: scroll`).
class QScrollParentSizeScope extends InheritedWidget {
  final double? width;
  final double? height;

  const QScrollParentSizeScope({
    super.key,
    this.width,
    this.height,
    required super.child,
  });

  static double? widthOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<QScrollParentSizeScope>()?.width;

  static double? heightOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<QScrollParentSizeScope>()?.height;

  @override
  bool updateShouldNotify(QScrollParentSizeScope oldWidget) =>
      width != oldWidget.width || height != oldWidget.height;
}
