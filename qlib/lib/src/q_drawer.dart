import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qlib/qlib.dart';
import 'q_drawer/utils/q_drawer_controller.dart';

class QDrawer extends QStatelessWidget {
  final String? widgetId;
  final List<QWidget> children;
  final List<QWidget> dChildren;
  final String? drawerPosition;
  final bool? outsideTouchClose;
  final bool? swipeToClose;
  final bool? closeButton;
  final bool? escKey;

  const QDrawer({
    super.key,
    this.widgetId,
    required this.children,
    this.dChildren = const [],
    this.drawerPosition,
    this.outsideTouchClose,
    this.swipeToClose,
    this.closeButton,
    this.escKey,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final innerConstraints = getInnerConstraints(
          constraints,
          activeState.spacing,
          activeState.decoration,
          activeState.layout,
          children.length,
          context,
        );

        final (normalTrigger, positionedTrigger) = splitChildren(children);
        final (normalContent, positionedContent) = splitChildren(dChildren);

        Widget triggerBase = normalTrigger.isNotEmpty
            ? QFlex(
                pseudoState: QPseudoState(normal: activeState),
                children: normalTrigger,
              )
            : QContainer(
                pseudoState: QPseudoState(normal: activeState),
                children: const [],
              );

        // The panel is NOT constrained by innerConstraints the way the trigger
        // is. Those are the constraints where the trigger sits — inside a fixed
        // header, which is only as tall as the header itself — whereas the panel
        // is an overlay sized by the screen. Capping it here clamped the nav list
        // to the header's height and cut the rest off. _DrawerPanel does the
        // sizing instead, against the overlay.
        Widget? contentBase = normalContent.isNotEmpty
            ? QWrapper(
                pseudoState: normalContent.first.pseudoState,
                actions: normalContent.first.actions,
                child: normalContent.first,
              )
            : positionedContent.isNotEmpty
                ? const SizedBox.shrink()
                : null;

        return _QDrawerHandler(
          widgetId: widgetId,
          trigger: buildStackLayout(
            context: context,
            baseLayout: triggerBase,
            positionedChildren: positionedTrigger,
            innerConstraints: innerConstraints,
          ),
          content: contentBase != null
              ? buildStackLayout(
                  context: context,
                  baseLayout: contentBase,
                  positionedChildren: positionedContent,
                  innerConstraints: innerConstraints,
                )
              : null,
          drawerPosition: drawerPosition,
          outsideTouchClose: outsideTouchClose,
          swipeToClose: swipeToClose,
          closeButton: closeButton,
          escKey: escKey,
        );
      },
    );
  }
}

class _QDrawerHandler extends QStatefulWidget {
  final String? widgetId;
  final Widget trigger;
  final Widget? content;
  final String? drawerPosition;
  final bool? outsideTouchClose;
  final bool? swipeToClose;
  final bool? closeButton;
  final bool? escKey;

  const _QDrawerHandler({
    this.widgetId,
    required this.trigger,
    this.content,
    this.drawerPosition,
    this.outsideTouchClose,
    this.swipeToClose,
    this.closeButton,
    this.escKey,
  });

  @override
  State<_QDrawerHandler> createState() => _QDrawerHandlerState();
}

class _QDrawerHandlerState extends State<_QDrawerHandler>
    with SingleTickerProviderStateMixin
    implements QDrawerController {
  OverlayEntry? _overlayEntry;
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  bool _isOpen = false;
  bool _isOpening = false;
  bool _isClosing = false;
  String? _detectedSide;
  late String _currentPosition;

  late final ValueNotifier<bool> _isOpenNotifier;
  late final ValueNotifier<String> _positionNotifier;

  @override
  ValueListenable<bool> get isOpenListenable => _isOpenNotifier;

  @override
  ValueListenable<String> get positionListenable => _positionNotifier;

  @override
  void initState() {
    super.initState();
    _currentPosition = _normalizePosition(widget.drawerPosition);
    _isOpenNotifier = ValueNotifier<bool>(false);
    _positionNotifier = ValueNotifier<String>(_currentPosition);

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _updateAnimation();

    _registerController();
  }

  void _registerController() {
    final wid = widget.widgetId ?? "";
    QDrawerControllerRegistry.instance.register(wid, this);
  }

  void _unregisterController(String? wid) {
    QDrawerControllerRegistry.instance.unregister(wid ?? "", this);
  }

  @override
  void didUpdateWidget(_QDrawerHandler oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.widgetId != widget.widgetId) {
      _unregisterController(oldWidget.widgetId);
      _registerController();
    }
    if (oldWidget.drawerPosition != widget.drawerPosition && widget.drawerPosition != null) {
      setPosition(widget.drawerPosition!);
    }
  }

  String _normalizePosition(String? raw) {
    final pos = raw?.toLowerCase().trim();
    if (pos == 'right' || pos == 'top' || pos == 'bottom' || pos == 'left') {
      return pos!;
    }
    return _detectedSide ?? 'left';
  }

  void _updateAnimation() {
    Offset beginOffset;
    switch (_currentPosition) {
      case 'left':
        beginOffset = const Offset(-1, 0);
        break;
      case 'top':
        beginOffset = const Offset(0, -1);
        break;
      case 'bottom':
        beginOffset = const Offset(0, 1);
        break;
      case 'right':
        beginOffset = const Offset(1, 0);
        break;
      default:
        beginOffset = const Offset(-1, 0);
        break;
    }

    _slideAnimation = Tween<Offset>(
      begin: beginOffset,
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  void _toggleDrawer() {
    if (_isOpen) {
      close();
    } else {
      _detectSideAndOpen();
    }
  }

  void _detectSideAndOpen() {
    if (widget.content == null) return;

    if (widget.drawerPosition == null || widget.drawerPosition == '') {
      _updateAnimation();
    }

    open();
  }

  // --- QDrawerController interface implementation ---

  @override
  bool isOpen() => _isOpen;

  @override
  String getPosition() => _currentPosition;

  @override
  void open() {
    if (widget.content == null || _isOpen || _isOpening) return;
    _isOpening = true;
    _isClosing = false;

    try {
      final overlay = Overlay.maybeOf(context);
      if (overlay == null) {
        _isOpening = false;
        return;
      }

      if (_overlayEntry != null && _overlayEntry!.mounted) {
        _overlayEntry?.remove();
      }

      _overlayEntry = _createOverlayEntry();
      overlay.insert(_overlayEntry!);
      _controller.forward().then((_) {
        _isOpening = false;
      });

      _isOpen = true;
      _isOpenNotifier.value = true;
      if (mounted) setState(() {});
    } catch (e) {
      _isOpening = false;
      debugPrint('[QDrawer] Error opening drawer: $e');
    }
  }

  @override
  void close() async {
    if (!_isOpen || _isClosing) return;
    _isClosing = true;
    _isOpening = false;

    try {
      await _controller.reverse();
      if (_overlayEntry != null && _overlayEntry!.mounted) {
        _overlayEntry?.remove();
      }
      _overlayEntry = null;
    } catch (e) {
      debugPrint('[QDrawer] Error closing drawer: $e');
    } finally {
      _isClosing = false;
      _isOpen = false;
      _isOpenNotifier.value = false;
      if (mounted) setState(() {});
    }
  }

  @override
  void toggle() {
    if (_isOpen) {
      close();
    } else {
      open();
    }
  }

  @override
  void setPosition(String position) {
    final normalized = _normalizePosition(position);
    if (_currentPosition != normalized) {
      _currentPosition = normalized;
      _positionNotifier.value = _currentPosition;
      _updateAnimation();
      if (_isOpen && _overlayEntry != null && _overlayEntry!.mounted) {
        _overlayEntry?.markNeedsBuild();
      }
      if (mounted) setState(() {});
    }
  }

  OverlayEntry _createOverlayEntry() {
    final position = _currentPosition;
    final isLeft = position == 'left';
    final isRight = position == 'right';
    final isTop = position == 'top';
    final isBottom = position == 'bottom';

    final outsideTouchClose = widget.outsideTouchClose ?? true;
    final escKeyClose = widget.escKey ?? true;
    final swipeToClose = widget.swipeToClose ?? true;
    final showCloseButton = widget.closeButton ?? false;

    return OverlayEntry(
      builder: (context) {
        Widget panelWidget = Material(
          color: Colors.transparent,
          child: SafeArea(
            child: Stack(
              children: [
                QDrawerScope(
                  onClose: close,
                  child: _DrawerPanel(content: widget.content),
                ),
                if (showCloseButton)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: IconButton(
                      icon: const Icon(Icons.close),
                      color: Theme.of(context).iconTheme.color ?? Colors.black87,
                      onPressed: close,
                    ),
                  ),
              ],
            ),
          ),
        );

        // Add swipe gesture handling when swipeToClose is enabled
        if (swipeToClose) {
          if (isLeft || isRight) {
            panelWidget = GestureDetector(
              onHorizontalDragEnd: (details) {
                final vx = details.primaryVelocity ?? 0;
                if (isLeft && vx < -200) {
                  close();
                } else if (isRight && vx > 200) {
                  close();
                }
              },
              child: panelWidget,
            );
          } else if (isTop || isBottom) {
            panelWidget = GestureDetector(
              onVerticalDragEnd: (details) {
                final vy = details.primaryVelocity ?? 0;
                if (isTop && vy < -200) {
                  close();
                } else if (isBottom && vy > 200) {
                  close();
                }
              },
              child: panelWidget,
            );
          }
        }

        final stackWidget = Stack(
          children: [
            // Semi-transparent backdrop
            GestureDetector(
              onTap: outsideTouchClose ? close : null,
              behavior: HitTestBehavior.opaque,
              child: FadeTransition(
                opacity: _controller,
                child: Container(color: Colors.black.withOpacity(0.35)),
              ),
            ),
            // Drawer Content Panel
            Positioned(
              left: isLeft ? 0 : (isTop || isBottom ? 0 : null),
              right: isRight ? 0 : (isTop || isBottom ? 0 : null),
              top: isBottom ? null : 0,
              bottom: isTop ? null : 0,
              width: (isLeft || isRight || isTop || isBottom)
                  ? null
                  : MediaQuery.of(context).size.width,
              height: (isLeft || isRight || isTop || isBottom)
                  ? null
                  : MediaQuery.of(context).size.height,
              child: SlideTransition(
                position: _slideAnimation,
                child: panelWidget,
              ),
            ),
          ],
        );

        if (escKeyClose) {
          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) {
              if (!didPop) {
                close();
              }
            },
            child: FocusScope(
              autofocus: true,
              child: Focus(
                onKeyEvent: (node, event) {
                  if (event is KeyDownEvent &&
                      event.logicalKey == LogicalKeyboardKey.escape) {
                    close();
                    return KeyEventResult.handled;
                  }
                  return KeyEventResult.ignored;
                },
                child: stackWidget,
              ),
            ),
          );
        }

        return stackWidget;
      },
    );
  }

  @override
  void dispose() {
    _unregisterController(widget.widgetId);
    if (_overlayEntry != null && _overlayEntry!.mounted) {
      _overlayEntry?.remove();
      _overlayEntry = null;
    }
    _controller.dispose();
    _isOpenNotifier.dispose();
    _positionNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleDrawer,
      behavior: HitTestBehavior.opaque,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        opaque: false,
        child: widget.trigger,
      ),
    );
  }
}

/// Sizes the sliding drawer panel and keeps its content reachable.
class _DrawerPanel extends StatelessWidget {
  const _DrawerPanel({required this.content});

  final Widget? content;

  @override
  Widget build(BuildContext context) {
    final child = content;
    if (child == null) return const SizedBox();
    final viewport = MediaQuery.sizeOf(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth =
            constraints.maxWidth.isFinite ? constraints.maxWidth : viewport.width;
        final minHeight =
            constraints.maxHeight.isFinite ? constraints.maxHeight : 0.0;
        return ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: minHeight),
              child: child,
            ),
          ),
        );
      },
    );
  }
}

class QDrawerScope extends InheritedWidget {
  final VoidCallback onClose;

  const QDrawerScope({
    super.key,
    required this.onClose,
    required super.child,
  });

  static QDrawerScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<QDrawerScope>();
  }

  @override
  bool updateShouldNotify(QDrawerScope oldWidget) => false;
}
