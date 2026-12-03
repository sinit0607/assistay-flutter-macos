import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../qlib.dart';
import 'utils/q_accordion_controller.dart';

class AccordionHeaderScope extends InheritedWidget {
  final bool isExpanded;

  const AccordionHeaderScope({
    super.key,
    required this.isExpanded,
    required super.child,
  });

  static AccordionHeaderScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<AccordionHeaderScope>();
  }

  @override
  bool updateShouldNotify(AccordionHeaderScope oldWidget) {
    return isExpanded != oldWidget.isExpanded;
  }
}

class QAccordionItem extends QStatelessWidget {
  final List<QWidget> headerChildren;
  final List<QWidget> bodyChildren;
  final bool isExpanded;
  final String? accordionId;
  final int? itemIndex;
  final String? itemId;

  const QAccordionItem({
    super.key,
    super.pseudoState,
    required this.headerChildren,
    this.bodyChildren = const [],
    this.isExpanded = false,
    this.accordionId,
    this.itemIndex,
    this.itemId,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return _QAccordionItemImpl(
      pseudoState: pseudoState,
      headerChildren: headerChildren,
      bodyChildren: bodyChildren,
      isExpanded: isExpanded,
      accordionId: accordionId,
      itemIndex: itemIndex,
      itemId: itemId,
    );
  }
}

class _QAccordionItemImpl extends QStatefulWidget {
  final List<QWidget> headerChildren;
  final List<QWidget> bodyChildren;
  final bool isExpanded;
  final String? accordionId;
  final int? itemIndex;
  final String? itemId;

  const _QAccordionItemImpl({
    super.key,
    super.pseudoState,
    required this.headerChildren,
    required this.bodyChildren,
    required this.isExpanded,
    this.accordionId,
    this.itemIndex,
    this.itemId,
  });

  @override
  State<_QAccordionItemImpl> createState() => _QAccordionItemState();
}

class _QAccordionItemState extends QState<_QAccordionItemImpl> implements QAccordionItemController {
  bool _expanded = false;
  late final ValueNotifier<bool> _expandedNotifier;

  @override
  bool isExpanded() => _expanded;

  @override
  ValueListenable<bool> get expandedListenable => _expandedNotifier;

  @override
  void setExpanded(bool expanded) {
    if (!mounted) return;
    setState(() {
      _expanded = expanded;
      _expandedNotifier.value = expanded;
    });
  }

  @override
  void initState() {
    super.initState();
    _expanded = widget.isExpanded;
    _expandedNotifier = ValueNotifier<bool>(_expanded);
    final accId = widget.accordionId ?? '';
    final idx = widget.itemIndex ?? 0;
    final itmId = widget.itemId ?? (widget.key is ValueKey ? (widget.key as ValueKey).value.toString() : null);
    QAccordionControllerRegistry.instance.registerItem(accId, idx, this, itmId);
  }

  @override
  void dispose() {
    final accId = widget.accordionId ?? '';
    final idx = widget.itemIndex ?? 0;
    final itmId = widget.itemId ?? (widget.key is ValueKey ? (widget.key as ValueKey).value.toString() : null);
    QAccordionControllerRegistry.instance.unregisterItem(accId, idx, itmId);
    _expandedNotifier.dispose();
    super.dispose();
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(builder: (context, constraints) {
        return Container(
          width: getSizeValue(
            activeState.dimension?.width,
            context: context,
            parentSize: constraints.maxWidth,
          ),
          height: getSizeValue(
            activeState.dimension?.height,
            context: context,
            parentSize: constraints.maxHeight,
          ),
          constraints: getConstraints(
            minHeight: activeState.dimension?.minHeight,
            maxHeight: activeState.dimension?.maxHeight,
            minWidth: activeState.dimension?.minWidth,
            maxWidth: activeState.dimension?.maxWidth,
            context: context,
            constraints: constraints,
          ),
          padding: getPadding(
            paddingLeft: activeState.spacing?.paddingLeft,
            paddingRight: activeState.spacing?.paddingRight,
            paddingTop: activeState.spacing?.paddingTop,
            paddingBottom: activeState.spacing?.paddingBottom,
            context: context,
          ),
          margin: getMargin(
            marginLeft: activeState.spacing?.marginLeft,
            marginRight: activeState.spacing?.marginRight,
            marginTop: activeState.spacing?.marginTop,
            marginBottom: activeState.spacing?.marginBottom,
            context: context,
          ),
          decoration: getDecoration(
            dimension: activeState.dimension,
            background: activeState.background,
            decoration: activeState.decoration,
            context: context,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final innerConstraints = getInnerConstraints(constraints, activeState.spacing, activeState.decoration, activeState.layout, widget.headerChildren.length, context);
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    splashFactory: NoSplash.splashFactory,
                    onTap: () {
                      setExpanded(!_expanded);
                    },
                    child: AccordionHeaderScope(
                      isExpanded: _expanded,
                      child: _buildHeader(innerConstraints),
                    ),
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: _expanded ? _buildBody(innerConstraints) : Container(),
                  ),
                ],
              );
            }
          ),
        );
      }),
    );
  }

  Widget _buildHeader(BoxConstraints innerConstraints) {
    if (widget.headerChildren.isEmpty) return const SizedBox.shrink();

    final (normalChildren, positionedChildren) = splitChildren(widget.headerChildren);

    bool containsIcon(dynamic item) {
      if (item is QImage) return true;
      if (item is QFlex) {
        return item.children.any(containsIcon);
      }
      return false;
    }

    final hasAnyIcon = normalChildren.any(containsIcon);

    Widget mainContent;
    if (normalChildren.length == 1) {
      mainContent = normalChildren[0];
    } else if (normalChildren.length > 1) {
      QImage? iconChild;
      QFlex? flexChild;
      final otherChildren = <QWidget>[];

      for (final child in normalChildren) {
        if (child is QImage && iconChild == null) {
          iconChild = child;
        } else if (child is QFlex && flexChild == null) {
          flexChild = child;
        } else {
          otherChildren.add(child);
        }
      }

      final flexDir = flexChild?.pseudoState?.normal?.layout?.flex?.direction?.toLowerCase();
      final isHorizontal = flexDir == 'horizontal';

      if (flexChild != null && iconChild != null && otherChildren.isEmpty && isHorizontal) {
        mainContent = QFlex(
          key: flexChild.key,
          actions: flexChild.actions,
          pseudoState: flexChild.pseudoState,
          children: [...flexChild.children, iconChild],
        );
      } else {
        final orderedChildren = <QWidget>[
          if (flexChild != null) flexChild,
          ...otherChildren,
          if (iconChild != null) iconChild,
        ];
        mainContent = Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: orderedChildren,
        );
      }
    } else {
      mainContent = const SizedBox.shrink();
    }

    Widget headerLayout = Stack(
      alignment: Alignment.center,
      children: [
        mainContent,
        if (!hasAnyIcon)
          Positioned(
            top: 0,
            right: 15,
            bottom: 0,
            child: Center(
              child: AnimatedRotation(
                turns: _expanded ? 0.5 : 0.0,
                duration: const Duration(milliseconds: 250),
                child: const Icon(
                  Icons.keyboard_arrow_down,
                  size: 24,
                  color: Colors.black,
                ),
              ),
            ),
          ),
      ],
    );

    return buildStackLayout(
      context: context,
      baseLayout: headerLayout,
      positionedChildren: positionedChildren,
      innerConstraints: innerConstraints,
    );
  }

  Widget _buildBody(BoxConstraints innerConstraints) {
    if (widget.bodyChildren.isEmpty) return const SizedBox.shrink();

    final (normalChildren, positionedChildren) = splitChildren(widget.bodyChildren);

    return buildStackLayout(
      context: context,
      baseLayout: normalChildren.isNotEmpty ? normalChildren.first : const SizedBox.shrink(),
      positionedChildren: positionedChildren,
      innerConstraints: innerConstraints,
    );
  }
}
