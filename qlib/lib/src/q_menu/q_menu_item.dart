import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../reusable/q_animations.dart';
import '../utils/q_widget.dart';
import '../q_flex/q_flex.dart';
import '../q_drawer.dart';
import 'widgets/menu_widget.dart';
import 'utils/q_menu_controller.dart';

class QMenuItem extends QStatelessWidget {
  final String? widgetId;
  final List<QWidget> children;
  final List<QWidget> dropdownChildren; // Mapped from dChildren
  final String menuTrigger; // "hover" or "click"
  final String? menuWidth; // "fullwidth" or custom width e.g. "300"

  const QMenuItem({
    super.key,
    super.pseudoState,
    this.widgetId,
    required this.children,
    this.dropdownChildren = const [],
    this.menuTrigger = "hover",
    this.menuWidth,
    super.actions,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QAnimation(
      animation: activeState.animation,
      child: _QHMenuItemImpl(
        widgetId: widgetId,
        dropdownChildren: dropdownChildren,
        menuTrigger: menuTrigger,
        menuWidth: menuWidth,
        pseudoState: QPseudoState(
          normal: activeState,
        ),
        actions: actions,
        children: children,
      ),
    );
  }
}

class _QHMenuItemImpl extends QStatefulWidget {
  final String? widgetId;
  final List<QWidget> children;
  final List<QWidget> dropdownChildren;
  final String menuTrigger;
  final String? menuWidth;

  const _QHMenuItemImpl({
    super.key,
    this.widgetId,
    required this.children,
    required this.dropdownChildren,
    this.menuTrigger = "hover",
    this.menuWidth,
    super.pseudoState,
    super.actions,
  });

  @override
  State<_QHMenuItemImpl> createState() => _QHMenuItemImplState();
}

class _QHMenuItemImplState extends QState<_QHMenuItemImpl> implements QMenuController {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _isHovering = false;
  bool _isOpen = false;
  final ValueNotifier<bool> _isOpenNotifier = ValueNotifier<bool>(false);

  @override
  ValueListenable<bool> get isOpenListenable => _isOpenNotifier;

  @override
  bool isOpen() => _isOpenNotifier.value;

  @override
  void initState() {
    super.initState();
    final wid = widget.widgetId ?? "";
    QMenuControllerRegistry.instance.register(wid, this);
  }

  @override
  void didUpdateWidget(covariant _QHMenuItemImpl oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.widgetId != widget.widgetId) {
      if (oldWidget.widgetId != null) {
        QMenuControllerRegistry.instance.unregister(oldWidget.widgetId!, this);
      }
      final wid = widget.widgetId ?? "";
      QMenuControllerRegistry.instance.register(wid, this);
    }
  }

  @override
  void dispose() {
    final wid = widget.widgetId ?? "";
    QMenuControllerRegistry.instance.unregister(wid, this);
    _hideDropdown();
    _isOpenNotifier.dispose();
    super.dispose();
  }

  void _removeOverlay() {
    if (_overlayEntry != null) {
      try {
        _overlayEntry?.remove();
      } catch (_) {}
      _overlayEntry = null;
    }
  }

  @override
  void open() {
    _showDropdown();
  }

  @override
  void close() {
    _hideDropdown(immediate: true);
  }

  @override
  void toggle() {
    if (isOpen()) {
      close();
    } else {
      open();
    }
  }

  bool get _isClickTrigger =>
      widget.menuTrigger.trim().toLowerCase() == 'click';

  bool get _isFullWidth {
    if (widget.menuWidth == null) return false;
    final w = widget.menuWidth!.trim().toLowerCase();
    return w == 'fullwidth' ||
        w == 'full-width' ||
        w == 'full_width' ||
        w == '100vw' ||
        w == '100%';
  }

  double? _resolveMenuWidth(BuildContext context) {
    if (_isFullWidth) {
      return MediaQuery.of(context).size.width;
    }
    if (widget.menuWidth != null && widget.menuWidth!.trim().isNotEmpty) {
      final w = widget.menuWidth!.trim().toLowerCase();
      final cleaned = w.replaceAll('px', '').trim();
      final parsed = double.tryParse(cleaned);
      if (parsed != null && parsed > 0) {
        return parsed;
      }
    }
    return 300.0;
  }

  void _showDropdown() {
    if (!mounted) return;
    if (_overlayEntry != null) return;
    if (widget.dropdownChildren.isEmpty) return;

    final overlay = Overlay.maybeOf(context);
    if (overlay == null) return;
    final isClick = _isClickTrigger;
    final isFullWidth = _isFullWidth;
    final resolvedWidth = _resolveMenuWidth(context);

    double topPosition = 0;
    if (isFullWidth) {
      final renderBox = context.findRenderObject() as RenderBox?;
      if (renderBox != null && renderBox.hasSize) {
        final offset = renderBox.localToGlobal(Offset.zero);
        topPosition = offset.dy + renderBox.size.height;
      }
    }

    _overlayEntry = OverlayEntry(
      builder: (context) {
        Widget dropdownContent = MouseRegion(
          onEnter: (_) {
            if (!isClick) _isHovering = true;
          },
          onExit: (_) {
            if (!isClick) {
              _isHovering = false;
              _scheduleHideDropdown();
            }
          },
          child: Material(
            color: Colors.transparent,
            child: isFullWidth
                ? SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: widget.dropdownChildren,
                    ),
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: widget.dropdownChildren,
                  ),
          ),
        );

        Widget positionedDropdown;
        if (isFullWidth) {
          positionedDropdown = Positioned(
            top: topPosition,
            left: 0,
            right: 0,
            child: dropdownContent,
          );
        } else {
          positionedDropdown = Positioned(
            width: resolvedWidth,
            child: CompositedTransformFollower(
              link: _layerLink,
              showWhenUnlinked: false,
              offset: Offset.zero,
              targetAnchor: Alignment.bottomLeft,
              followerAnchor: Alignment.topLeft,
              child: dropdownContent,
            ),
          );
        }

        if (isClick) {
          return Stack(
            children: [
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: _hideDropdown,
                ),
              ),
              positionedDropdown,
            ],
          );
        }

        return positionedDropdown;
      },
    );

    overlay.insert(_overlayEntry!);
    if (mounted) {
      setState(() {
        _isOpen = true;
      });
    } else {
      _isOpen = true;
    }
    _isOpenNotifier.value = true;
  }

  void _hideDropdown({bool immediate = false}) {
    if (immediate) {
      _removeOverlay();
      _isOpenNotifier.value = false;
      return;
    }
    if (_overlayEntry != null) {
      _overlayEntry?.remove();
      _overlayEntry = null;
      _isHovering = false;
      if (mounted) {
        setState(() {
          _isOpen = false;
        });
      } else {
        _isOpen = false;
      }
    }
  }

  void _scheduleHideDropdown() {
    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted && !_isHovering && !_isClickTrigger) {
        _hideDropdown();
      }
    });
  }

  bool get _hasDropdown {
    if (widget.dropdownChildren.isEmpty) return false;
    for (final child in widget.dropdownChildren) {
      if (_hasRealContent(child)) return true;
    }
    return false;
  }

  static bool _hasRealContent(Widget widget) {
    if (widget is QFlex) {
      return widget.children.any(_hasRealContent);
    }
    return true;
  }

  bool get _hasClickAction => widget.actions?.onClick != null;

  void _handleTap() {
    if (_hasDropdown && !_hasClickAction) {
      _toggleDropdown();
    } else {
      if (_isOpen) {
        _hideDropdown();
      }
      QDrawerScope.maybeOf(context)?.onClose();
      widget.actions?.onClick?.call();
    }
  }

  void _toggleDropdown() {
    if (_isOpen) {
      _hideDropdown();
    } else {
      _showDropdown();
    }
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    final isClick = _isClickTrigger;
    final hasDropdown = _hasDropdown;
    final hasClickAction = _hasClickAction;
    final isInteractive = hasDropdown || hasClickAction;

    Widget menuContent = MenuWidget(
      pseudoState: QPseudoState(
        normal: activeState,
      ),
      children: widget.children,
    );

    if (isInteractive) {
      if (hasDropdown && !isClick) {
        menuContent = MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) {
            _isHovering = true;
            _showDropdown();
          },
          onExit: (_) {
            _isHovering = false;
            _scheduleHideDropdown();
          },
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: (_) {
              QPseudoScope.maybeOf(context)?.setPressed(true);
            },
            onTapUp: (_) {
              QPseudoScope.maybeOf(context)?.setPressed(false);
            },
            onTapCancel: () {
              QPseudoScope.maybeOf(context)?.setPressed(false);
            },
            onTap: _handleTap,
            onDoubleTap: widget.actions?.onDoubleClick,
            child: menuContent,
          ),
        );
      } else {
        menuContent = MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: (_) {
              QPseudoScope.maybeOf(context)?.setPressed(true);
            },
            onTapUp: (_) {
              QPseudoScope.maybeOf(context)?.setPressed(false);
            },
            onTapCancel: () {
              QPseudoScope.maybeOf(context)?.setPressed(false);
            },
            onTap: _handleTap,
            onDoubleTap: widget.actions?.onDoubleClick,
            child: menuContent,
          ),
        );
      }
    }

    return CompositedTransformTarget(
      link: _layerLink,
      child: menuContent,
    );
  }
}