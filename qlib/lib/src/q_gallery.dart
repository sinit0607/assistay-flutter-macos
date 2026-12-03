import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:qlib/src/q_slider/utils/carousel_controller.dart';
import 'package:qlib/src/reusable/image_popup_dialog.dart';
import 'package:qlib/qlib.dart' hide max;
import 'q_gallery/utils/q_gallery_controller.dart';

class QGallery extends QStatefulWidget {
  final String? widgetId;
  final List<Widget> children;
  final List<Widget>? dChildren;
  final String? columnCount;
  final String? horizontalGap;
  final String? verticalGap;
  final bool enablePreview;

  const QGallery({
    super.key,
    this.widgetId,
    required this.children,
    this.dChildren,
    this.columnCount,
    this.horizontalGap,
    this.verticalGap,
    this.enablePreview = true,
    super.actions,
    super.pseudoState,
  });

  @override
  State<QGallery> createState() => _QGalleryState();
}

class _QGalleryState extends QState<QGallery> implements QGalleryController {
  late int _columns;
  String? _horizontalGap;
  String? _verticalGap;
  late final ValueNotifier<int> _columnCountNotifier;

  bool _isPreviewOpen = false;
  int _previewIndex = 0;
  CarouselControllerImpl? _activePreviewCarousel;
  BuildContext? _dialogContext;

  @override
  void initState() {
    super.initState();
    _columns = max(1, getInt(widget.columnCount ?? "1") ?? 1);
    _horizontalGap = widget.horizontalGap;
    _verticalGap = widget.verticalGap;
    _columnCountNotifier = ValueNotifier<int>(_columns);
    _registerController();
  }

  @override
  void didUpdateWidget(covariant QGallery oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.widgetId != widget.widgetId) {
      if (oldWidget.widgetId != null) {
        QGalleryControllerRegistry.instance.unregister(oldWidget.widgetId!, this);
      }
      _registerController();
    }
    if (oldWidget.columnCount != widget.columnCount && widget.columnCount != null) {
      final parsed = max(1, getInt(widget.columnCount!) ?? 1);
      if (_columns != parsed) {
        _columns = parsed;
        _columnCountNotifier.value = _columns;
      }
    }
  }

  void _registerController() {
    final id = widget.widgetId?.trim();
    if (id != null && id.isNotEmpty) {
      QGalleryControllerRegistry.instance.register(id, this);
    }
  }

  @override
  void dispose() {
    final id = widget.widgetId?.trim();
    if (id != null && id.isNotEmpty) {
      QGalleryControllerRegistry.instance.unregister(id, this);
    }
    _columnCountNotifier.dispose();
    super.dispose();
  }

  // --- QGalleryController implementation ---
  @override
  ValueListenable<int> get columnCountListenable => _columnCountNotifier;

  @override
  int getColumnCount() => _columns;

  @override
  double getHorizontalGap() => getDouble(_horizontalGap) ?? 0.0;

  @override
  double getVerticalGap() => getDouble(_verticalGap) ?? 0.0;

  @override
  int getCurrentPreviewIndex() => _previewIndex;

  @override
  int getTotalItems() => widget.children.length;

  @override
  bool isPreviewOpen() => _isPreviewOpen;

  @override
  void setColumnCount(int count) {
    final newCount = max(1, count);
    if (_columns != newCount) {
      setState(() {
        _columns = newCount;
        _columnCountNotifier.value = newCount;
      });
    }
  }

  @override
  void setSpacing({dynamic horizontalGap, dynamic verticalGap}) {
    setState(() {
      if (horizontalGap != null) {
        final str = horizontalGap.toString().trim();
        _horizontalGap = str.endsWith('px') || str.endsWith('%') ? str : '${str}px';
      }
      if (verticalGap != null) {
        final str = verticalGap.toString().trim();
        _verticalGap = str.endsWith('px') || str.endsWith('%') ? str : '${str}px';
      }
    });
  }

  @override
  void openPreview([int index = 0]) {
    if (!mounted || widget.dChildren == null || widget.dChildren!.isEmpty) return;
    final total = widget.children.length;
    final safeIndex = total > 0 ? index.clamp(0, total - 1) : 0;

    if (_isPreviewOpen) {
      _previewIndex = safeIndex;
      _activePreviewCarousel?.jumpToPage(safeIndex);
      return;
    }

    _isPreviewOpen = true;
    _previewIndex = safeIndex;
    _activePreviewCarousel = CarouselControllerImpl();

    showDialog(
      context: context,
      useSafeArea: false,
      builder: (dialogCtx) {
        _dialogContext = dialogCtx;
        return CarouselControllerProvider(
          carouselController: _activePreviewCarousel!,
          child: CarouselIndexProvider(
            initialIndex: safeIndex,
            child: Dialog(
              backgroundColor: Colors.transparent,
              elevation: 0,
              insetPadding: EdgeInsets.zero,
              child: widget.dChildren!.first,
            ),
          ),
        );
      },
    ).then((_) {
      _isPreviewOpen = false;
      _dialogContext = null;
      _activePreviewCarousel = null;
    });
  }

  @override
  void nextPreviewItem() {
    if (_isPreviewOpen && _activePreviewCarousel != null) {
      _activePreviewCarousel!.nextPage();
    }
  }

  @override
  void previousPreviewItem() {
    if (_isPreviewOpen && _activePreviewCarousel != null) {
      _activePreviewCarousel!.previousPage();
    }
  }

  @override
  void closePreview() {
    if (_isPreviewOpen && _dialogContext != null) {
      final nav = Navigator.of(_dialogContext!, rootNavigator: true);
      if (nav.canPop()) {
        nav.pop();
      }
      _isPreviewOpen = false;
      _dialogContext = null;
      _activePreviewCarousel = null;
    }
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final int cols = _columns;
          final double hGap = getSizeValue(
                _horizontalGap,
                context: context,
                parentSize: constraints.maxWidth,
              ) ??
              0.0;
          final double vGap = getSizeValue(
                _verticalGap,
                context: context,
                parentSize: constraints.maxHeight,
              ) ??
              0.0;

          final innerConstraints = getInnerConstraints(
            constraints,
            activeState.spacing,
            activeState.decoration,
            activeState.layout,
            widget.children.length,
            context,
          );
          final (normalChildren, positionedChildren) = _splitChildren(widget.children);

          final double itemWidth =
              max(0, (innerConstraints.maxWidth - ((cols - 1) * hGap) - 0.5) / cols);

          final List<QWidget> gridItems = normalChildren.asMap().entries.map<QWidget>((entry) {
            final int index = entry.key;
            final Widget child = entry.value;

            final pseudoState = child is QWidget ? child.pseudoState : null;
            final actions = child is QWidget ? child.actions : null;

            return QWrapper(
              pseudoState: pseudoState,
              actions: actions,
              child: SizedBox(
                width: itemWidth,
                child: InkWell(
                  onTap: widget.enablePreview ? () => openPreview(index) : null,
                  child: widget.enablePreview ? AbsorbPointer(child: child) : child,
                ),
              ),
            );
          }).toList();

          final base = buildStackLayout(
            context: context,
            baseLayout: QFlex(
              pseudoState: QPseudoState(
                normal: activeState.merge(
                  QPseudoStateStyle(
                    layout: QLayout(
                      displayType: 'flex',
                      flex: FlexProp(
                        flexWrapTitle: 'wrapdown',
                        flexWrap: 'wrap',
                        rowGap: "${hGap}px",
                        columnGap: "${vGap}px",
                        mainAxisAlignment: 'start',
                        crossAxisAlignment: 'start',
                        alignContent: 'start',
                      ),
                    ),
                  ),
                ),
              ),
              children: gridItems,
            ),
            positionedChildren: positionedChildren,
            innerConstraints: innerConstraints,
          );

          if (constraints.maxHeight.isFinite && constraints.maxHeight > 0) {
            return SizedBox(
              height: constraints.maxHeight,
              child: ClipRect(child: base),
            );
          }
          return base;
        },
      ),
    );
  }

  (List<Widget> normal, List<QWidget> positioned) _splitChildren(List<Widget> children) {
    final positionedChildren = <QWidget>[];
    final normalChildren = <Widget>[];

    for (final child in children) {
      if (child is QWidget) {
        final pos = child.pseudoState?.normal?.position;
        if (pos != null && (pos.positionType?.toLowerCase() == "absolute" || pos.positionType?.toLowerCase() == "fixed")) {
          positionedChildren.add(child);
          continue;
        }
      }
      normalChildren.add(child);
    }
    return (normalChildren, positionedChildren);
  }
}
