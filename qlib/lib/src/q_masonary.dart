import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart' hide max;
import 'package:qlib/src/q_slider/utils/carousel_controller.dart';
import 'package:qlib/src/reusable/image_popup_dialog.dart';
import 'q_masonary/utils/q_masonary_controller.dart';

class QMasonary extends QStatefulWidget {
  final String? widgetId;
  final List<QWidget> children;
  final List<QWidget>? dChildren;
  final String? columnCount;
  final String? horizontalGap;
  final String? verticalGap;
  final bool enablePreview;

  const QMasonary({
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
  State<QMasonary> createState() => _QMasonaryState();
}

typedef QMasonry = QMasonary;

class _QMasonaryState extends QState<QMasonary> implements QMasonryController {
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
    _columns = max(1, getInt(widget.columnCount ?? "4") ?? 4);
    _horizontalGap = widget.horizontalGap;
    _verticalGap = widget.verticalGap;
    _columnCountNotifier = ValueNotifier<int>(_columns);
    _registerController();
  }

  @override
  void didUpdateWidget(covariant QMasonary oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.widgetId != widget.widgetId) {
      if (oldWidget.widgetId != null) {
        QMasonryControllerRegistry.instance.unregister(oldWidget.widgetId!, this);
      }
      _registerController();
    }
    if (oldWidget.columnCount != widget.columnCount && widget.columnCount != null) {
      final parsed = max(1, getInt(widget.columnCount!) ?? 4);
      if (_columns != parsed) {
        _columns = parsed;
        _columnCountNotifier.value = _columns;
      }
    }
  }

  void _registerController() {
    final id = widget.widgetId?.trim();
    if (id != null && id.isNotEmpty) {
      QMasonryControllerRegistry.instance.register(id, this);
    }
  }

  @override
  void dispose() {
    final id = widget.widgetId?.trim();
    if (id != null && id.isNotEmpty) {
      QMasonryControllerRegistry.instance.unregister(id, this);
    }
    _columnCountNotifier.dispose();
    super.dispose();
  }

  // --- QMasonryController implementation ---
  @override
  ValueListenable<int> get columnCountListenable => _columnCountNotifier;

  @override
  int getColumnCount() => _columns;

  double _parseGapToDouble(String? val) {
    if (val == null) return 0.0;
    final cleaned = val.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? 0.0;
  }

  @override
  double getHorizontalGap() => _parseGapToDouble(_horizontalGap);

  @override
  double getVerticalGap() => _parseGapToDouble(_verticalGap);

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
    return LayoutBuilder(
      builder: (context, constraints) {
        final int cols = _columns.clamp(1, 100);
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
        final innerConstraints = getInnerConstraints(constraints, activeState.spacing, activeState.decoration, activeState.layout, widget.children.length, context);
        final (normalChildren, positionedChildren) = splitChildren(widget.children);

        final List<List<QWidget>> columns = List.generate(cols, (_) => []);
        for (int i = 0; i < normalChildren.length; i++) {
          final child = normalChildren[i];
          final int columnIndex = i % cols;

          if (widget.enablePreview) {
            columns[columnIndex].add(
              QWrapper(
                pseudoState: child.pseudoState,
                actions: child.actions,
                child: InkWell(
                  onTap: () {
                    openPreview(i);
                  },
                  child: child,
                ),
              ),
            );
          } else {
            columns[columnIndex].add(child);
          }
        }

        final base = buildStackLayout(
          context: context,
          baseLayout: QFlex(
            pseudoState: QPseudoState(
              normal: activeState.merge(
                QPseudoStateStyle(
                  layout: QLayout(
                    displayType: 'flex',
                    flex: FlexProp(
                      direction: 'horizontal',
                      crossAxisAlignment: 'start',
                    ),
                  ),
                )
              )
            ),
            children: List.generate(cols, (index) {
              return QFlex(
                pseudoState: QPseudoState(
                  normal: QPseudoStateStyle(
                    layout: QLayout(
                      displayType: 'flex',
                      flex: FlexProp(
                        direction: 'vertical',
                        crossAxisAlignment: 'start',
                        columnGap: "${vGap}px",
                        flexChildSizingType: 'grow',
                        flexChildGrow: "1",
                      ),
                    ),
                    spacing: QSpacing(
                      paddingLeft: "${hGap / 2}px",
                      paddingRight: "${hGap / 2}px",
                    ),
                  )
                ),
                children: columns[index],
              );
            }),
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
    );
  }
}
