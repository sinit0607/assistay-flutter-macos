import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// A horizontal [Flex] whose shrinkable items (auto-width text, fixed-width boxes holding a
/// text field or dropdown; see `FlexLayout._canShrink`) shrink when the row is too wide,
/// the way CSS `flex-shrink: 1` does.
///
/// Flutter's [Flex] never shrinks a child: it hands every non-flex child the
/// whole row as its maximum, so a row of `[title block, button]` where the title
/// holds a long sentence lays the sentence out on one line, takes the entire row
/// and pushes the button off the right edge. CSS would wrap the sentence instead.
///
/// [shrinkable] is parallel to [children]. A row that fits is laid out exactly as
/// a plain [Flex] (one pass, nothing changes). Only a row that overflows gets a
/// second pass in which the shrinkable children become loose [Flexible]s weighted
/// by the width they took in the first pass, so they give up space in proportion
/// to their size while the other children keep theirs.
class ShrinkFlex extends Flex {
  const ShrinkFlex({
    super.key,
    required super.direction,
    super.mainAxisAlignment,
    super.mainAxisSize,
    super.crossAxisAlignment,
    super.textDirection,
    super.verticalDirection,
    super.textBaseline,
    super.clipBehavior,
    super.spacing,
    super.children,
    required this.shrinkable,
  });

  final List<bool> shrinkable;

  @override
  RenderFlex createRenderObject(BuildContext context) {
    return RenderShrinkFlex(
      direction: direction,
      mainAxisAlignment: mainAxisAlignment,
      mainAxisSize: mainAxisSize,
      crossAxisAlignment: crossAxisAlignment,
      textDirection: getEffectiveTextDirection(context),
      verticalDirection: verticalDirection,
      textBaseline: textBaseline,
      clipBehavior: clipBehavior,
      spacing: spacing,
      shrinkable: shrinkable,
    );
  }

  @override
  void updateRenderObject(BuildContext context, covariant RenderShrinkFlex renderObject) {
    super.updateRenderObject(context, renderObject);
    renderObject.shrinkable = shrinkable;
  }
}

class RenderShrinkFlex extends RenderFlex {
  RenderShrinkFlex({
    required List<bool> shrinkable,
    super.direction,
    super.mainAxisSize,
    super.mainAxisAlignment,
    super.crossAxisAlignment,
    super.textDirection,
    super.verticalDirection,
    super.textBaseline,
    super.clipBehavior,
    super.spacing,
  }) : _shrinkable = shrinkable;

  List<bool> _shrinkable;

  set shrinkable(List<bool> value) {
    if (listEquals(value, _shrinkable)) return;
    _shrinkable = value;
    markNeedsLayout();
  }

  /// CSS lets content spill out of a fixed-size box without a word. Flutter's debug build
  /// reports every overflow and paints a striped bar over the edge, and a box fitted to the CMS
  /// designer's browser often differs by a couple of pixels here: the store builder's sidebar
  /// (a fixed 86vh column) needs 2.5px more than it is given, and showed the bar on every page.
  /// Up to this much the children are painted as they are, like CSS `overflow: visible`.
  static const double overflowTolerance = 4.0;

  @override
  void paint(PaintingContext context, Offset offset) {
    if (_mainAxisOverflow() <= overflowTolerance) {
      defaultPaint(context, offset);
      return;
    }
    super.paint(context, offset);
  }

  // How far the children run past the end of the main axis (negative when they fit).
  double _mainAxisOverflow() {
    var used = spacing * (childCount > 0 ? childCount - 1 : 0);
    for (var c = firstChild; c != null; c = childAfter(c)) {
      used += direction == Axis.horizontal ? c.size.width : c.size.height;
    }
    return used - (direction == Axis.horizontal ? size.width : size.height);
  }

  @override
  void performLayout() {
    super.performLayout();
    if (direction != Axis.horizontal || !constraints.maxWidth.isFinite) return;

    var used = spacing * (childCount > 0 ? childCount - 1 : 0);
    for (var c = firstChild; c != null; c = childAfter(c)) {
      used += c.size.width;
    }
    if (used <= constraints.maxWidth + precisionErrorTolerance) return;

    // Overflowing: let the shrinkable children share what the others leave.
    final shrinking = <(FlexParentData, int?, FlexFit?)>[];
    var index = 0;
    for (var c = firstChild; c != null; c = childAfter(c), index++) {
      final data = c.parentData! as FlexParentData;
      // A child that already has a flex factor was sized by the CMS (grow/shrink).
      if (index >= _shrinkable.length || !_shrinkable[index] || (data.flex ?? 0) > 0) continue;
      shrinking.add((data, data.flex, data.fit));
      data.flex = c.size.width.round().clamp(1, 1 << 30);
      data.fit = FlexFit.loose;
    }
    if (shrinking.isEmpty) return;

    super.performLayout();

    // parentData outlives this layout; the next pass must start from the first-pass setup.
    for (final (data, flex, fit) in shrinking) {
      data
        ..flex = flex
        ..fit = fit;
    }
  }
}
