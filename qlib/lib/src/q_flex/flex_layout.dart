import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';
import 'shrink_flex.dart';

class FlexLayout extends StatelessWidget {
  const FlexLayout({
    super.key,
    required this.layout,
    required this.children,
    required this.constraints,
    this.fillMainAxis = false,
    this.fillCrossAxis = false,
  });

  final QLayout? layout;
  final List<QWidget> children;
  final BoxConstraints constraints;
  // True when the flex has an EXPLICIT main-axis size (e.g. a Column with
  // height: 100vh / 500px, or a Row with an explicit width). In that case the
  // Flex should fill that space so mainAxisAlignment (start/center/end/space*)
  // has room to act — matching CSS, where a sized flex container distributes
  // its children along the main axis. For an auto main-axis size it stays
  // content-sized (MainAxisSize.min).
  final bool fillMainAxis;
  // True when the cross axis has an explicit size (or for a vertical flex where
  // cross axis is width, which fills the container by default in CSS).
  // For a horizontal flex with height: auto, children should hug their content
  // instead of stretching to the parent's maxHeight.
  final bool fillCrossAxis;

  @override
  Widget build(BuildContext context) {
    final sortedChildren = List<QWidget>.from(children);
    sortedChildren.sort(
          (prev, next) =>
      prev.pseudoState?.normal?.layout?.flex?.flexChildOrder?.compareTo(
        next.pseudoState?.normal?.layout?.flex?.flexChildOrder ?? 0,
      ) ??
          0,
    );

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
    final totalGapSpace =
    (children.length > 1) ? (children.length - 1) * gap : 0.0;

    // The cross-axis size the children can use: the incoming maximum, or - when that is
    // unbounded (a flex inside a scroll view) - the incoming minimum, or 0 when there is none.
    final double crossExtent = direction == Axis.horizontal
        ? (constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : (constraints.minHeight.isFinite && constraints.minHeight > 0
                ? constraints.minHeight
                : 0.0))
        : (constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : (constraints.minWidth.isFinite && constraints.minWidth > 0
                ? constraints.minWidth
                : 0.0));

    final childConstraints = BoxConstraints(
      minWidth: direction == Axis.horizontal
          ? 0.0
          : (constraints.minWidth.isFinite ? constraints.minWidth : 0.0),
      maxWidth: direction == Axis.horizontal
          ? (constraints.maxWidth - totalGapSpace).clamp(0, double.infinity)
          : (constraints.maxWidth.isFinite
              ? constraints.maxWidth
              : (crossExtent > 0 ? crossExtent : double.infinity)),
      minHeight: direction == Axis.vertical
          ? 0.0
          : (constraints.minHeight.isFinite ? constraints.minHeight : 0.0),
      maxHeight: direction == Axis.vertical
          ? (constraints.maxHeight - totalGapSpace).clamp(0, double.infinity)
          : (constraints.maxHeight.isFinite
              ? constraints.maxHeight
              : double.infinity),
    );

    /// Does this child's own main-axis alignment need free space to show?
    ///
    /// start is the only value that looks identical whether the box hugs its
    /// children or not; every other value needs room inside the box.
    bool needsMainAxisRoom(QWidget child) {
      final value = child.pseudoState?.normal?.layout?.flex?.mainAxisAlignment
          ?.trim()
          .toLowerCase()
          .replaceAll('align_', '');
      return value != null &&
          value != 'start' &&
          value != 'left' &&
          value != 'top';
    }

    bool needsMainAxisRoomForLayout(String? alignment) {
      final value = alignment?.trim().toLowerCase().replaceAll('align_', '');
      return value != null &&
          value.isNotEmpty &&
          value != 'start' &&
          value != 'left' &&
          value != 'top';
    }

    // A parent that declares a main-axis MINIMUM (a Section with
    // `minHeight: 400px`) really does make that space available — but children
    // were handed max-only constraints, so an auto-sized child hugged its
    // content and its own `center`/`end`/`space*` had nothing to act on. The CMS
    // shows such a child centred in the parent's 400px; here it sat at the top of
    // it with the slack left empty below.
    //
    // Pass the parent's minimum down, but only in the unambiguous case: a single
    // child, sized `auto` on the main axis, that actually asked for an alignment
    // needing room, AND when the parent itself is not actively centering or
    // distributing space along its own main axis (e.g. parent has
    // mainAxisAlignment: center/spaceBetween/etc.). If the parent itself distributes
    // or centers, handing its full height to the child forces the child to expand
    // to full height and destroys the parent's alignment.
    final parentNeedsMainRoom = needsMainAxisRoomForLayout(layout?.flex?.mainAxisAlignment);
    final double inheritedMainMin;
    if (!parentNeedsMainRoom && direction == Axis.vertical && sortedChildren.length == 1) {
      final only = sortedChildren.first;
      final childDirection = getDirection(only.pseudoState?.normal?.layout?.flex?.direction);
      final ownMain = only.pseudoState?.normal?.dimension?.height;
      final isAutoMain =
          ownMain == null || ownMain.trim().toLowerCase() == 'auto';
      final incomingMin = constraints.minHeight;
      inheritedMainMin =
          (childDirection == direction && isAutoMain && needsMainAxisRoom(only) && incomingMin.isFinite)
              ? incomingMin
              : 0.0;
    } else {
      inheritedMainMin = 0.0;
    }

    // CSS `align-items` defaults to `stretch`, so a child sized `auto` on the
    // cross axis fills the line. Flutter's CrossAxisAlignment defaults to start,
    // and getCrossAxisAlignment() maps a missing value to start as well, so such
    // a child hugged its content instead — which then left the child's OWN
    // cross-axis centring with nothing to centre. On the home page the 1320px
    // card row sat against the left edge of a 1440px section for this reason.
    //
    // CrossAxisAlignment.stretch is not usable here: it stretches EVERY child and
    // overrides declared sizes, so a 299px card would be blown up to full width.
    // CSS only stretches items whose cross size is `auto`, so it is decided per
    // child. An explicit cross-axis alignment from the CMS (center/end/...) means
    // the author does not want stretching, so it is left alone.
    final bool crossStretchByDefault = layout?.flex?.crossAxisAlignment == null;

    bool stretchesCrossAxis(QWidget child) {
      if (!crossStretchByDefault || crossExtent <= 0 || !fillCrossAxis) return false;
      // A vertical flex only fills its width when that width is DEFINITE: set by its
      // own size or forced by its parent (tight constraints). A block with
      // `width: auto` that is itself an item of a row is sized by its content, as in
      // CSS; here a merely LOOSE maximum was taken as the width, so every such block
      // grew to the row's full width, two buttons side by side were each ~1100px, and
      // the second one was pushed off the screen (project 517: ~40 content pages).
      if (direction == Axis.vertical && !constraints.hasTightWidth) return false;
      final ownCross = direction == Axis.horizontal
          ? child.pseudoState?.normal?.dimension?.height
          : child.pseudoState?.normal?.dimension?.width;
      // Only `auto` stretches; anything declared keeps the size it asked for.
      return ownCross == null || ownCross.trim().toLowerCase() == 'auto';
    }

    var childList = sortedChildren.map((e) {
      final crossMin = stretchesCrossAxis(e) ? crossExtent : 0.0;
      final isVertical = direction == Axis.vertical;
      Widget wrapped = QWrapper(
        pseudoState: e.pseudoState,
        actions: e.actions,
        child: ConstrainedBox(
          constraints: BoxConstraints(
              minHeight: isVertical ? inheritedMainMin : crossMin,
              minWidth: isVertical ? crossMin : inheritedMainMin,
              maxHeight: childConstraints.maxHeight,
              maxWidth: childConstraints.maxWidth),
          child: e,
        ),
      );

      final pos = e.pseudoState?.normal?.position;
      if (pos?.positionType?.toLowerCase() == 'sticky') {
        final top = getSizeValue(pos?.top, context: context);
        final bottom = getSizeValue(pos?.bottom, context: context);
        wrapped = QSticky(
          topOffset: top,
          bottomOffset: bottom,
          child: wrapped,
        );
      }

      return wrapped;
    }).toList();

    final bool mainAxisBounded = direction == Axis.horizontal
        ? constraints.maxWidth.isFinite
        : constraints.maxHeight.isFinite;

    // CSS flex items default to `flex-shrink: 1`, so several children sized in
    // % of the container shrink to share the main axis. Flutter's Flex never
    // shrinks: each child took the FULL parent size and the row overflowed by
    // roughly one parent width (the sidebar + content split, and every
    // icon+label nav row). So a percentage child gets its real percentage of the
    // container, capped at a proportional share so it still gives way when the
    // percentages ask for more than the axis has. See the wrapping below.
    double? mainAxisPercent(QWidget child) {
      final raw = direction == Axis.horizontal
          ? child.pseudoState?.normal?.dimension?.width
          : child.pseudoState?.normal?.dimension?.height;
      if (raw == null) return null;
      final match = RegExp(r'^\s*([0-9]+(?:\.[0-9]+)?)\s*%\s*$').firstMatch(raw);
      if (match == null) return null;
      final value = double.tryParse(match.group(1)!);
      if (value == null || value <= 0) return null;
      return value;
    }

    // Gaps are laid out by Flex.spacing, so the share left for the children is
    // the axis minus the gaps — resolving percentages against this keeps
    // children + gaps from overflowing when the percentages sum to exactly 100.
    final double availableMainAxis = direction == Axis.horizontal
        ? (childConstraints.maxWidth.isFinite
            ? childConstraints.maxWidth
            : (childConstraints.minWidth.isFinite && childConstraints.minWidth > 0
                ? childConstraints.minWidth
                : 0.0))
        : (childConstraints.maxHeight.isFinite
            ? childConstraints.maxHeight
            : (childConstraints.minHeight.isFinite && childConstraints.minHeight > 0
                ? childConstraints.minHeight
                : 0.0));

    final hasGrowChild = sortedChildren.any((c) {
      final st = c.pseudoState?.normal?.layout?.flex?.flexChildSizingType?.toLowerCase();
      final fg = c.pseudoState?.normal?.layout?.flex?.flexChildGrow;
      return st == 'grow' || st == 'grow_vertical' || (st == null && fg != null && fg > 0);
    });

    // A child that scrolls along this flex's main axis. Handed to a bounded Flex as-is it
    // asks for unbounded space, so it is capped to the room left instead (see below).
    bool isScrollChild(QWidget child) {
      final dim = child.pseudoState?.normal?.dimension;
      final overType = dim?.overflowType?.toLowerCase();
      final sType = dim?.scrollType?.toLowerCase();
      if (direction == Axis.vertical) {
        return overType == 'scroll' ||
            overType == 'auto' ||
            sType == 'overflow-y' ||
            sType == 'overflow-xy' ||
            sType == 'scroll';
      }
      return overType == 'scroll' ||
          overType == 'auto' ||
          sType == 'overflow-x' ||
          sType == 'overflow-xy' ||
          sType == 'scroll';
    }

    final updatedChildren = <Widget>[];
    final shrinkable = <bool>[];
    for (int i = 0; i < childList.length; i++) {
      Widget updatedChild = childList[i];

      updatedChild = applyChildBasis(
        child: updatedChild,
        direction: layout?.flex?.direction,
        basisValue: getSizeValue(
          (sortedChildren[i]).pseudoState?.normal?.layout?.flex?.flexChildBasis,
          context: context,
          parentSize: direction == Axis.horizontal
              ? childConstraints.maxWidth
              : childConstraints.maxHeight,
        ),
      );

      updatedChild = applyChildAlignment(
        child: updatedChild,
        alignment: (sortedChildren[i]).pseudoState?.normal?.layout?.flex?.flexChildAlign,
        direction: layout?.flex?.direction,
      );

      final sizingType =
          (sortedChildren[i]).pseudoState?.normal?.layout?.flex?.flexChildSizingType;

      // Expanded/Flexible need a bounded main axis. In an auto-height page (inside the
      // layout's scroll view) grow/shrink has no free space to hand out, as in CSS, so
      // the child just keeps its size instead of tripping Flutter's unbounded-flex assert.
      if (mainAxisBounded) {
        updatedChild = applyChildSizing(
          child: updatedChild,
          sizingType: sizingType,
          flex: (sortedChildren[i]).pseudoState?.normal?.layout?.flex?.flexChildGrow,
        );
      }

      // Only when the CMS gave no explicit grow/shrink: an explicit one already
      // wrapped the child above, and a lone child needs no share of anything.
      if (sizingType == null && mainAxisBounded) {
        final percent = mainAxisPercent(sortedChildren[i]);
        if (percent != null && availableMainAxis.isFinite && childList.length > 1) {
          // Two things have to be true at once, which is why this is a SizedBox
          // INSIDE a loose Flexible rather than either one alone:
          //
          //  * SizedBox pins the child to its real percentage of the container,
          //    so the leftover stays free for mainAxisAlignment and nested
          //    percentages resolve against the true width. (A tight Flexible
          //    share instead handed the child ALL the free space, which is what
          //    made every spaceBetween/Around/Evenly silently render as `start`.)
          //  * Flexible(fit: loose) caps the child at its proportional share, so
          //    when the percentages over-subscribe the axis — N children at 100%,
          //    or a percentage next to a wide `auto` sibling — the child shrinks
          //    to fit instead of overflowing, which is what CSS `flex-shrink: 1`
          //    does. A bare SizedBox overflowed by ~2 parent widths there.
          //
          // Loose fit is the key: unlike tight it does not force the child to
          // consume its whole share, so free space survives for the alignment.
          final double size = availableMainAxis * percent / 100.0;
          updatedChild = direction == Axis.horizontal
              ? SizedBox(width: size, child: updatedChild)
              : SizedBox(height: size, child: updatedChild);
          if (!hasGrowChild) {
            updatedChild = Flexible(
              flex: percent.round().clamp(1, 1 << 30).toInt(),
              fit: FlexFit.loose,
              child: updatedChild,
            );
          }
        } else if (isScrollChild(sortedChildren[i])) {
          // An unconstrained scrollable child inside a bounded Flex overflows or hits
          // unbounded-height errors. A loose Flexible caps it at the space left, so it
          // scrolls inside the parent instead.
          updatedChild = Flexible(
            flex: 1,
            fit: FlexFit.loose,
            child: updatedChild,
          );
        }
      }

      shrinkable.add(
        direction == Axis.horizontal &&
            sizingType == null &&
            _canShrink(sortedChildren[i]),
      );
      updatedChildren.add(updatedChild);
    }

    final bool isInfinite =
        (direction == Axis.vertical && constraints.maxHeight.isInfinite) ||
        (direction == Axis.horizontal && constraints.maxWidth.isInfinite);

    var resolvedCrossAxis = getCrossAxisAlignment(
      layout?.flex?.crossAxisAlignment,
    );
    if (resolvedCrossAxis == CrossAxisAlignment.stretch) {
      final crossAxisInfinite = direction == Axis.horizontal
          ? constraints.maxHeight.isInfinite
          : constraints.maxWidth.isInfinite;
      if (crossAxisInfinite) {
        resolvedCrossAxis = CrossAxisAlignment.start;
      }
    }

    return ShrinkFlex(
      shrinkable: shrinkable,
      direction: direction,
      // Fill the main axis only when there is a bounded, explicit main-axis
      // size; otherwise stay content-sized (avoids unbounded-axis errors and
      // does not over-expand auto-sized flexes).
      mainAxisSize: (!isInfinite && fillMainAxis)
          ? MainAxisSize.max
          : MainAxisSize.min,
      crossAxisAlignment: resolvedCrossAxis,
      mainAxisAlignment: getMainAxisAlignment(layout?.flex?.mainAxisAlignment),
      spacing: gap,
      clipBehavior: Clip.none,
      children: updatedChildren,
    );
  }

  /// Can this row item give up width when the row is too wide? (CSS `flex-shrink`.)
  ///
  /// CSS only lets an item shrink down to its content's minimum width, which Flutter
  /// cannot measure ahead of layout, so this is limited to the cases that have an
  /// obvious minimum: an auto-width item (nothing declared to hold it open) that
  /// holds text with a space in it, which can wrap between words, and a fixed-width
  /// item that holds a text field or dropdown, which is only as wide as the box around
  /// it. Buttons, images and other fixed-size boxes keep their size, as does an item
  /// the CMS marked `flex-shrink: 0`.
  static bool _canShrink(QWidget child) {
    final normal = child.pseudoState?.normal;
    if ((normal?.layout?.flex?.flexChildShrink ?? 1) <= 0) return false;
    final width = normal?.dimension?.width?.trim().toLowerCase();
    final autoWidth = width == null ||
        width.isEmpty ||
        width == 'auto' ||
        width == 'fit-content' ||
        width == 'max-content';
    return autoWidth ? _hasWrappableText(child) : _hasFormField(child);
  }

  // A text field or dropdown has no content width of its own: it fills the box it sits in
  // (store builder Audit Log: a 325px search box and two 120px filters in a row 18px too
  // narrow at 1024px; CSS shrinks all three, Flutter overflowed the last one).
  static bool _hasFormField(QWidget widget) {
    if (widget is QInputText || widget is QDropdown) return true;
    if (widget is QFlex) return widget.children.any(_hasFormField);
    return false;
  }

  static bool _hasWrappableText(QWidget widget) {
    if (widget is QText) {
      final style = widget.pseudoState?.normal;
      final softWrap = style?.textStyle?.softWrap?.trim().toLowerCase();
      // Only text with a place to break can give up width. A single token
      // ("$2,40,120", "Orders") has none: CSS lets it overflow instead of breaking it,
      // but Flutter breaks a word that does not fit in the middle of the word.
      return softWrap != 'false' && (style?.content ?? '').trim().contains(RegExp(r'\s'));
    }
    if (widget is QFlex) return widget.children.any(_hasWrappableText);
    return false;
  }
}
