import 'dart:async';
import 'package:flutter/foundation.dart' show ValueListenable, ValueNotifier;
import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';
import 'dart:ui';
import 'q_widget_utils.dart';

enum BackgroundType { solid, linear, radial, media }

/// Shared visibility state addressed by each widget's canonical CMS id.
class QWidgetVisibility {
  QWidgetVisibility._();

  static final Map<String, ValueNotifier<bool>> _values = {};

  static ValueListenable<bool> listenable(String widgetId) =>
      _values.putIfAbsent(widgetId, () => ValueNotifier<bool>(true));

  static void setVisible(String widgetId, bool visible) {
    final value =
        _values.putIfAbsent(widgetId, () => ValueNotifier<bool>(true));
    if (value.value != visible) value.value = visible;
  }
}

abstract class QWidget extends Widget {
  final QActions? actions;
  final QPseudoState? pseudoState;

  const QWidget({
    super.key,
    this.actions,
    this.pseudoState,
  });
}

abstract class QStatelessWidget extends QWidget implements StatelessWidget {
  const QStatelessWidget({
    super.key,
    super.actions,
    super.pseudoState,
  });

  @override
  StatelessElement createElement() => StatelessElement(this);

  /// override this instead of build()
  @protected
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState);

  Widget _wrap(BuildContext context, Widget built, QPseudoStateStyle activeState) {
    final staticVisible = activeState.layout?.visibility != false &&
        activeState.visibility != 'false' &&
        activeState.visibility != 'hidden';
    if (!staticVisible) return const SizedBox.shrink();
    final controlId = key is ValueKey
        ? (key as ValueKey).value.toString()
        : null;
    Widget child = controlId == null
        ? built
        : ValueListenableBuilder<bool>(
            valueListenable: QWidgetVisibility.listenable(controlId),
            builder: (context, controlledVisible, child) => Visibility(
              visible: controlledVisible,
              maintainState: true,
              maintainAnimation: true,
              child: child!,
            ),
            child: built,
          );

    // A QWrapper is handed the `actions` of the widget it wraps (flex, grid, wrap and menu layouts do this for
    // every child) and that widget runs its own On Load, so the wrapper must not run it as well. It did: every
    // flex child with an On Load fired it twice per mount, so each list page requested its data twice.
    if (actions?.onLoad != null && this is! QWrapper) {
      child = QOnLoadWrapper(
        key: key != null ? ValueKey('onLoad_${key}') : null,
        onLoad: actions!.onLoad!,
        child: child,
      );
    }

    if ((actions?.onClick != null || actions?.onDoubleClick != null || actions?.onHover != null) &&
        this is! QButton &&
        this is! QWrapper) {
      child = Material(
        color: Colors.transparent,
        child: InkWell(
          hoverColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          focusColor: Colors.transparent,
          onHighlightChanged: (highlighted) {
            QPseudoScope.maybeOf(context)?.setPressed(highlighted);
          },
          onTap: actions?.onClick != null
              ? () {
            QDrawerScope.maybeOf(context)?.onClose();
            actions!.onClick!();
          }
              : null,
          onDoubleTap: actions?.onDoubleClick,
          onHover: (hovered) {
            actions?.onHover?.call(hovered);
            QPseudoScope.maybeOf(context)?.setHovered(hovered);
          },
          child: child,
        ),
      );
    }

    // apply MouseRegion only if cursor exists
    if (activeState.layout?.cursor == null) return child;

    return MouseRegion(cursor: getMouseCursor(activeState.layout?.cursor), child: child);
  }

  bool get _isInteractiveHost =>
      this is! QWrapper &&
      ((pseudoState?.isInteractive == true) ||
          (actions?.onClick != null) ||
          (actions?.onDoubleClick != null) ||
          (actions?.onHover != null));

  @override
  Widget build(BuildContext context) {
    if (_isInteractiveHost) {
      return QPseudoHost(
        pseudo: pseudoState ?? const QPseudoState(),
        builder: (innerContext) {
          final activeState = QPseudoScope.resolveStyle(
            innerContext,
            pseudoState,
          );
          return _wrap(
            innerContext,
            buildWidget(innerContext, activeState),
            activeState,
          );
        },
      );
    }
    return Builder(
      builder: (innerContext) {
        final activeState = QPseudoScope.resolveStyle(
          innerContext,
          pseudoState,
        );
        return _wrap(
          innerContext,
          buildWidget(innerContext, activeState),
          activeState,
        );
      },
    );
  }
}

abstract class QStatefulWidget extends QWidget implements StatefulWidget {
  const QStatefulWidget({
    super.key,
    super.actions,
    super.pseudoState,
  });

  @override
  StatefulElement createElement() => StatefulElement(this);

  @override
  @protected
  State<QStatefulWidget> createState();
}

abstract class QState<T extends QStatefulWidget> extends State<T> {
  @protected
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState);

  Widget _wrap(BuildContext context, Widget built, QPseudoStateStyle activeState) {
    final staticVisible = activeState.layout?.visibility != false &&
        activeState.visibility != 'false' &&
        activeState.visibility != 'hidden';
    if (!staticVisible) return const SizedBox.shrink();
    final controlId = widget.key is ValueKey
        ? (widget.key as ValueKey).value.toString()
        : null;
    Widget child = controlId == null
        ? built
        : ValueListenableBuilder<bool>(
            valueListenable: QWidgetVisibility.listenable(controlId),
            builder: (context, controlledVisible, child) => Visibility(
              visible: controlledVisible,
              maintainState: true,
              maintainAnimation: true,
              child: child!,
            ),
            child: built,
          );

    if (widget.actions?.onLoad != null) {
      child = QOnLoadWrapper(
        key: widget.key != null ? ValueKey('onLoad_${widget.key}') : null,
        onLoad: widget.actions!.onLoad!,
        child: child,
      );
    }

    if ((widget.actions?.onClick != null ||
            widget.actions?.onDoubleClick != null ||
            widget.actions?.onHover != null) &&
        widget is! QWrapper) {
      child = Material(
        color: Colors.transparent,
        child: InkWell(
          hoverColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          focusColor: Colors.transparent,
          onHighlightChanged: (highlighted) {
            QPseudoScope.maybeOf(context)?.setPressed(highlighted);
          },
          onTap: widget.actions?.onClick != null
              ? () {
            QDrawerScope.maybeOf(context)?.onClose();
            widget.actions!.onClick!();
          }
              : null,
          onDoubleTap: widget.actions?.onDoubleClick,
          onHover: (hovered) {
            widget.actions?.onHover?.call(hovered);
            QPseudoScope.maybeOf(context)?.setHovered(hovered);
          },
          child: child,
        ),
      );
    }

    if (activeState.layout?.cursor == null) return child;
    return MouseRegion(
      cursor: getMouseCursor(activeState.layout?.cursor),
      child: child,
    );
  }

  bool get _isInteractiveHost =>
      widget is! QWrapper &&
      ((widget.pseudoState?.isInteractive == true) ||
          (widget.actions?.onClick != null) ||
          (widget.actions?.onDoubleClick != null) ||
          (widget.actions?.onHover != null));

  @override
  Widget build(BuildContext context) {
    if (_isInteractiveHost) {
      return QPseudoHost(
        pseudo: widget.pseudoState ?? const QPseudoState(),
        builder: (innerContext) {
          final activeState = QPseudoScope.resolveStyle(
            innerContext,
            widget.pseudoState,
          );
          return _wrap(
            innerContext,
            buildWidget(innerContext, activeState),
            activeState,
          );
        },
      );
    }
    return Builder(
      builder: (innerContext) {
        final activeState = QPseudoScope.resolveStyle(
          innerContext,
          widget.pseudoState,
        );
        return _wrap(
          innerContext,
          buildWidget(innerContext, activeState),
          activeState,
        );
      },
    );
  }
}

class QPseudoStateStyle {
  final QBackground? background;
  final QDecoration? decoration;
  final QSpacing? spacing;
  final QDimension? dimension;
  final QTextStyle? textStyle;
  final String? content;
  final String? fit;
  final QPosition? position;
  final String? displayType;
  final String? visibility;
  final String? cursor;
  final QLayout? layout;
  final QSliderStyle? specialStyle;
  final QVideoStyle? qVideoStyle;
  final QMarqueeStyle? qMarqueeStyle;
  final QPieChartStyle? qPieChartStyle;
  final QBarChartStyle? qBarChartStyle;
  final QColumnChartStyle? qColumnChartStyle;
  final QLineChartStyle? qLineChartStyle;
  final QAreaChartStyle? qAreaChartStyle;
  final QTabBarStyle? qTabBarStyle;
  final QDropdownConfig? qDropdownConfig;
  final QMultiSelectDropdownConfig? qMultiSelectDropdownConfig;
  final QCheckboxStyle? qCheckboxStyle;
  final QRadioButtonStyle? qRadioButtonStyle;
  final QMapConfig? qMapConfig;

  /// Transform applied while this pseudo state is active (rotate / scale / translate / opacity),
  /// animated using [transitionMs] + [transitionCurve].
  final QPseudoTransform? transform;

  /// Smooth transition duration in milliseconds for pseudo-state changes.
  /// Null -> default (250ms).
  final int? transitionMs;

  /// Transition curve name, e.g. 'easeInOut', 'easeOut', 'linear', 'bounceOut'.
  final String? transitionCurve;

  /// Keyframe animation(s) played while this pseudo state is active (animationType rotate / scale /
  /// slide / fade / blur ...). Same shape as the base widget `animation`.
  final List<QAnimationWidget>? animation;

  const QPseudoStateStyle({
    this.background,
    this.decoration,
    this.spacing,
    this.dimension,
    this.textStyle,
    this.content,
    this.fit,
    this.position,
    this.displayType,
    this.visibility,
    this.cursor,
    this.layout,
    this.specialStyle,
    this.qVideoStyle,
    this.qMarqueeStyle,
    this.qPieChartStyle,
    this.qBarChartStyle,
    this.qColumnChartStyle,
    this.qLineChartStyle,
    this.qAreaChartStyle,
    this.qTabBarStyle,
    this.qDropdownConfig,
    this.qMultiSelectDropdownConfig,
    this.qCheckboxStyle,
    this.qRadioButtonStyle,
    this.qMapConfig,
    this.transform,
    this.transitionMs,
    this.transitionCurve,
    this.animation,
  });

  QPseudoStateStyle merge(QPseudoStateStyle? other) {
    if (other == null) return this;
    return QPseudoStateStyle(
      background: background?.merge(other.background) ?? other.background ?? background,
      decoration: decoration?.merge(other.decoration) ?? other.decoration ?? decoration,
      spacing: spacing?.merge(other.spacing) ?? other.spacing ?? spacing,
      dimension: dimension?.merge(other.dimension) ?? other.dimension ?? dimension,
      textStyle: textStyle?.merge(other.textStyle) ?? other.textStyle ?? textStyle,
      content: other.content ?? content,
      fit: other.fit ?? fit,
      position: position?.merge(other.position) ?? other.position ?? position,
      displayType: other.displayType ?? displayType,
      visibility: other.visibility ?? visibility,
      cursor: other.cursor ?? cursor,
      layout: layout?.merge(other.layout) ?? other.layout ?? layout,
      specialStyle: other.specialStyle ?? specialStyle,
      qVideoStyle: other.qVideoStyle ?? qVideoStyle,
      qMarqueeStyle: other.qMarqueeStyle ?? qMarqueeStyle,
      qPieChartStyle: other.qPieChartStyle ?? qPieChartStyle,
      qBarChartStyle: other.qBarChartStyle ?? qBarChartStyle,
      qColumnChartStyle: other.qColumnChartStyle ?? qColumnChartStyle,
      qLineChartStyle: other.qLineChartStyle ?? qLineChartStyle,
      qAreaChartStyle: other.qAreaChartStyle ?? qAreaChartStyle,
      qTabBarStyle: other.qTabBarStyle ?? qTabBarStyle,
      qDropdownConfig: other.qDropdownConfig ?? qDropdownConfig,
      qMultiSelectDropdownConfig: other.qMultiSelectDropdownConfig ?? qMultiSelectDropdownConfig,
      qCheckboxStyle: other.qCheckboxStyle ?? qCheckboxStyle,
      qRadioButtonStyle: other.qRadioButtonStyle ?? qRadioButtonStyle,
      qMapConfig: other.qMapConfig ?? qMapConfig,
      transform: other.transform ?? transform,
      transitionMs: other.transitionMs ?? transitionMs,
      transitionCurve: other.transitionCurve ?? transitionCurve,
      animation: other.animation ?? animation,
    );
  }
}

/// Transform applied to a widget while a pseudo state is active. Values are relative to the
/// default (identity) state and animate smoothly via the pseudo-state transition.
class QPseudoTransform {
  /// Rotation in degrees (e.g. 15 = rotate 15°, 180 = half turn).
  final double? rotation;

  /// Uniform scale factor (1.0 = unchanged, 1.2 = 20% larger).
  final double? scale;

  /// Horizontal shift in logical pixels (positive = right).
  final double? translateX;

  /// Vertical shift in logical pixels (positive = down).
  final double? translateY;

  /// Opacity while hovered (0.0 transparent .. 1.0 opaque).
  final double? opacity;

  const QPseudoTransform({
    this.rotation,
    this.scale,
    this.translateX,
    this.translateY,
    this.opacity,
  });

  bool get hasValue =>
      rotation != null ||
          scale != null ||
          translateX != null ||
          translateY != null ||
          opacity != null;
}

/// Maps a CSS-ish curve name to a Flutter [Curve]. Defaults to easeInOut.
Curve qPseudoCurve(String? name) {
  switch (name?.trim().toLowerCase()) {
    case 'linear':
      return Curves.linear;
    case 'ease':
    case 'easeinout':
      return Curves.easeInOut;
    case 'easein':
      return Curves.easeIn;
    case 'easeout':
      return Curves.easeOut;
    case 'bounce':
    case 'bounceout':
      return Curves.bounceOut;
    case 'elastic':
    case 'elasticout':
      return Curves.elasticOut;
    case 'fastoutslowin':
      return Curves.fastOutSlowIn;
    default:
      return Curves.easeInOut;
  }
}

class QPseudoState {
  final QPseudoStateStyle? normal;
  final QPseudoStateStyle? hover;
  final QPseudoStateStyle? active;
  final QPseudoStateStyle? focus;

  const QPseudoState({this.normal, this.hover, this.active, this.focus});

  bool get isInteractive => hover != null || active != null || focus != null;
}

class QPseudoInteractionState {
  final bool hovered;
  final bool pressed;
  final bool focused;

  const QPseudoInteractionState({
    this.hovered = false,
    this.pressed = false,
    this.focused = false,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QPseudoInteractionState &&
          runtimeType == other.runtimeType &&
          hovered == other.hovered &&
          pressed == other.pressed &&
          focused == other.focused;

  @override
  int get hashCode => hovered.hashCode ^ pressed.hashCode ^ focused.hashCode;
}

class QPseudoHost extends StatefulWidget {
  final QPseudoState pseudo;
  final WidgetBuilder builder;

  const QPseudoHost({super.key, required this.pseudo, required this.builder});

  @override
  State<QPseudoHost> createState() => _QPseudoHostState();
}

class _QPseudoHostState extends State<QPseudoHost> {
  final ValueNotifier<QPseudoInteractionState> _interaction = ValueNotifier(
    const QPseudoInteractionState(),
  );
  final ValueNotifier<QPseudoInteractionState> _effectiveInteraction =
      ValueNotifier(const QPseudoInteractionState());
  Timer? _releaseTimer;
  DateTime? _pointerDownTime;
  static const int _minFeedbackMs = 250;
  ValueNotifier<QPseudoInteractionState>? _parentInteraction;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final parentScope = QPseudoScope.maybeOf(context);
    final parentNotifier = parentScope?.interaction;
    if (parentNotifier != _parentInteraction) {
      _parentInteraction?.removeListener(_onParentInteractionChanged);
      _parentInteraction = parentNotifier;
      _parentInteraction?.addListener(_onParentInteractionChanged);
    }
    _updateEffective();
  }

  void _onParentInteractionChanged() {
    _updateEffective();
  }

  void _updateEffective() {
    final parentVal = _parentInteraction?.value;
    final local = _interaction.value;
    final combined = QPseudoInteractionState(
      hovered: local.hovered || (parentVal?.hovered ?? false),
      pressed: local.pressed || (parentVal?.pressed ?? false),
      focused: local.focused || (parentVal?.focused ?? false),
    );
    if (_effectiveInteraction.value != combined) {
      _effectiveInteraction.value = combined;
    }
  }

  @override
  void dispose() {
    _releaseTimer?.cancel();
    _parentInteraction?.removeListener(_onParentInteractionChanged);
    _interaction.dispose();
    _effectiveInteraction.dispose();
    super.dispose();
  }

  void _setHovered(bool hovered) {
    final current = _interaction.value;
    _interaction.value = QPseudoInteractionState(
      hovered: hovered,
      pressed: current.pressed,
      focused: current.focused,
    );
    _updateEffective();
  }

  void _setPressed(bool pressed) {
    final current = _interaction.value;
    _interaction.value = QPseudoInteractionState(
      hovered: current.hovered,
      pressed: pressed,
      focused: current.focused,
    );
    _updateEffective();
  }

  void _handlePointerDown(PointerDownEvent _) {
    _releaseTimer?.cancel();
    _releaseTimer = null;
    _pointerDownTime = DateTime.now();
    _setPressed(true);
  }

  void _handlePointerUp(PointerUpEvent _) {
    final elapsed = _pointerDownTime != null
        ? DateTime.now().difference(_pointerDownTime!).inMilliseconds
        : _minFeedbackMs;
    final remaining = _minFeedbackMs - elapsed;
    if (remaining > 0) {
      _releaseTimer = Timer(Duration(milliseconds: remaining), () {
        if (mounted) _setPressed(false);
      });
    } else {
      _setPressed(false);
    }
  }

  void _handlePointerCancel(PointerCancelEvent _) {
    final elapsed = _pointerDownTime != null
        ? DateTime.now().difference(_pointerDownTime!).inMilliseconds
        : _minFeedbackMs;
    final remaining = _minFeedbackMs - elapsed;
    if (remaining > 0) {
      _releaseTimer = Timer(Duration(milliseconds: remaining), () {
        if (mounted) _setPressed(false);
      });
    } else {
      _setPressed(false);
    }
  }

  void _setFocused(bool focused) {
    final current = _interaction.value;
    _interaction.value = QPseudoInteractionState(
      hovered: current.hovered,
      pressed: current.pressed,
      focused: focused,
    );
    _updateEffective();
  }

  @override
  Widget build(BuildContext context) {
    _updateEffective();

    final hover = widget.pseudo.hover;
    final active = widget.pseudo.active;
    final focus = widget.pseudo.focus;
    final transform = hover?.transform ?? focus?.transform;
    final hoverAnim = hover?.animation ?? focus?.animation;
    final activeTransform = active?.transform;
    final activeAnim = active?.animation;
    final hasTransform = transform != null && transform.hasValue;
    final hasHoverAnim = hoverAnim != null && hoverAnim.isNotEmpty;
    final hasActiveTransform =
        activeTransform != null && activeTransform.hasValue;
    final hasActiveAnim = activeAnim != null && activeAnim.isNotEmpty;
    final hasAnimatedState =
        hasTransform || hasHoverAnim || hasActiveTransform || hasActiveAnim;

    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: _handlePointerDown,
      onPointerUp: _handlePointerUp,
      onPointerCancel: _handlePointerCancel,
      child: Focus(
        onFocusChange: (focused) => _setFocused(focused),
        child: MouseRegion(
          onEnter: (_) => _setHovered(true),
          onExit: (_) => _setHovered(false),
          child: QPseudoScope(
            pseudo: widget.pseudo,
            interaction: _effectiveInteraction,
            child: ValueListenableBuilder<QPseudoInteractionState>(
              valueListenable: _effectiveInteraction,
              builder: (innerContext, interaction, _) {
                Widget w = Builder(builder: widget.builder);
                if (hasAnimatedState) {
                  final useActive = interaction.pressed && active != null;
                  final useFocus = interaction.focused && focus != null;
                  final state = useActive
                      ? active
                      : (useFocus && !interaction.hovered
                            ? focus
                            : (hover ?? focus));
                  final applyState =
                      useActive ||
                      interaction.hovered ||
                      interaction.focused;
                  final activeTransform = state?.transform;
                  final activeAnim = state?.animation;
                  final hasTransform =
                      activeTransform != null && activeTransform.hasValue;
                  final duration = Duration(
                    milliseconds: state?.transitionMs ?? 250,
                  );
                  final curve = qPseudoCurve(state?.transitionCurve);
                  if (hasTransform) {
                    w = _applyTransform(
                      activeTransform,
                      applyState,
                      duration,
                      curve,
                      w,
                    );
                  }
                }
                return w;
              },
            ),
          ),
        ),
      ),
    );
  }

  /// Wraps [child] with animated transform/opacity that engage while [hovered].
  Widget _applyTransform(
    QPseudoTransform t,
    bool hovered,
    Duration duration,
    Curve curve,
    Widget child,
  ) {
    Widget w = child;
    if (t.translateX != null || t.translateY != null) {
      w = AnimatedContainer(
        duration: duration,
        curve: curve,
        transform: hovered
            ? Matrix4.translationValues(t.translateX ?? 0, t.translateY ?? 0, 0)
            : Matrix4.identity(),
        transformAlignment: Alignment.center,
        child: w,
      );
    }
    if (t.scale != null) {
      w = AnimatedScale(
        scale: hovered ? t.scale! : 1.0,
        duration: duration,
        curve: curve,
        child: w,
      );
    }
    if (t.rotation != null) {
      w = AnimatedRotation(
        turns: hovered ? t.rotation! / 360.0 : 0.0,
        duration: duration,
        curve: curve,
        child: w,
      );
    }
    if (t.opacity != null) {
      w = AnimatedOpacity(
        opacity: hovered ? t.opacity! : 1.0,
        duration: duration,
        curve: curve,
        child: w,
      );
    }
    return w;
  }
}

class QPseudoScope
    extends InheritedNotifier<ValueNotifier<QPseudoInteractionState>> {
  final QPseudoState pseudo;
  final ValueNotifier<QPseudoInteractionState> interaction;

  const QPseudoScope({
    super.key,
    required this.pseudo,
    required this.interaction,
    required super.child,
  }) : super(notifier: interaction);

  static QPseudoScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<QPseudoScope>();
  }

  void setPressed(bool pressed) {
    if (interaction.value.pressed != pressed) {
      interaction.value = QPseudoInteractionState(
        hovered: interaction.value.hovered,
        pressed: pressed,
        focused: interaction.value.focused,
      );
    }
  }

  void setHovered(bool hovered) {
    if (interaction.value.hovered != hovered) {
      interaction.value = QPseudoInteractionState(
        hovered: hovered,
        pressed: interaction.value.pressed,
        focused: interaction.value.focused,
      );
    }
  }

  /// Resolves the effective QPseudoStateStyle for a widget.
  /// If the current interaction scope is pressed, hovered, or focused,
  /// this merges [ownPseudo]'s corresponding style (active, hover, focus)
  /// on top of [ownPseudo.normal].
  /// It also merges any style cascaded from the ancestor [QPseudoScope].
  static QPseudoStateStyle resolveStyle(
    BuildContext context,
    QPseudoState? ownPseudo,
  ) {
    final ownNormal = ownPseudo?.normal ?? const QPseudoStateStyle();
    final scope = maybeOf(context);
    if (scope == null) {
      return ownNormal;
    }

    final interaction = scope.interaction.value;
    final isPressed = interaction.pressed;
    final isHovered = interaction.hovered;
    final isFocused = interaction.focused;

    var style = ownNormal;

    if (isPressed) {
      if (ownPseudo?.active != null) {
        style = style.merge(ownPseudo!.active!);
      }
    } else if (isHovered) {
      if (ownPseudo?.hover != null) {
        style = style.merge(ownPseudo!.hover!);
      }
    } else if (isFocused) {
      if (ownPseudo?.focus != null) {
        style = style.merge(ownPseudo!.focus!);
      }
    }

    return style;
  }

  static QPseudoStateStyle? activeOf(BuildContext context) {
    return null;
  }
}

class QPseudoBlocker extends InheritedWidget {
  const QPseudoBlocker({
    super.key,
    required super.child,
  });

  @override
  bool updateShouldNotify(QPseudoBlocker oldWidget) => false;
}

class QBox extends QStatelessWidget {
  const QBox({super.key});

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return const SizedBox.shrink();
  }
}

class QDimension {
  final String? height;
  final String? width;
  final String? minWidth;
  final String? minHeight;
  final String? maxWidth;
  final String? maxHeight;
  final String? overflowType;
  final String? scrollType;

  QDimension({
    this.height,
    this.width,
    this.minWidth,
    this.minHeight,
    this.maxWidth,
    this.maxHeight,
    this.overflowType,
    this.scrollType,
  });

  QDimension merge(QDimension? other) {
    if (other == null) return this;
    return QDimension(
      height: other.height ?? height,
      width: other.width ?? width,
      minWidth: other.minWidth ?? minWidth,
      minHeight: other.minHeight ?? minHeight,
      maxWidth: other.maxWidth ?? maxWidth,
      maxHeight: other.maxHeight ?? maxHeight,
      overflowType: other.overflowType ?? overflowType,
      scrollType: other.scrollType ?? scrollType,
    );
  }

  QDimension copyWith({
    String? height,
    String? width,
    String? minWidth,
    String? minHeight,
    String? maxWidth,
    String? maxHeight,
    String? overflowType,
    String? scrollType,
  }) {
    return QDimension(
      height: height ?? this.height,
      width: width ?? this.width,
      minWidth: minWidth ?? this.minWidth,
      minHeight: minHeight ?? this.minHeight,
      maxWidth: maxWidth ?? this.maxWidth,
      maxHeight: maxHeight ?? this.maxHeight,
      overflowType: overflowType ?? this.overflowType,
      scrollType: scrollType ?? this.scrollType,
    );
  }
}

class QSpacing {
  final String? paddingLeft;
  final String? paddingTop;
  final String? paddingRight;
  final String? paddingBottom;
  final String? marginLeft;
  final String? marginTop;
  final String? marginRight;
  final String? marginBottom;

  QSpacing({
    this.paddingLeft,
    this.paddingRight,
    this.paddingTop,
    this.paddingBottom,
    this.marginLeft,
    this.marginRight,
    this.marginTop,
    this.marginBottom,
  });

  QSpacing merge(QSpacing? other) {
    if (other == null) return this;
    return QSpacing(
      paddingLeft: other.paddingLeft ?? paddingLeft,
      paddingRight: other.paddingRight ?? paddingRight,
      paddingTop: other.paddingTop ?? paddingTop,
      paddingBottom: other.paddingBottom ?? paddingBottom,
      marginLeft: other.marginLeft ?? marginLeft,
      marginRight: other.marginRight ?? marginRight,
      marginTop: other.marginTop ?? marginTop,
      marginBottom: other.marginBottom ?? marginBottom,
    );
  }

  QSpacing copyWith({
    String? paddingLeft,
    String? paddingTop,
    String? paddingRight,
    String? paddingBottom,
    String? marginLeft,
    String? marginTop,
    String? marginRight,
    String? marginBottom,
  }) {
    return QSpacing(
      paddingLeft: paddingLeft ?? this.paddingLeft,
      paddingTop: paddingTop ?? this.paddingTop,
      paddingRight: paddingRight ?? this.paddingRight,
      paddingBottom: paddingBottom ?? this.paddingBottom,
      marginLeft: marginLeft ?? this.marginLeft,
      marginTop: marginTop ?? this.marginTop,
      marginRight: marginRight ?? this.marginRight,
      marginBottom: marginBottom ?? this.marginBottom,
    );
  }
}

class QPosition {
  final String? positionType;
  final String? top;
  final String? right;
  final String? bottom;
  final String? left;

  /// How the CMS anchors an absolutely positioned widget when it gives no
  /// offsets: "topLeft", "topCenter", "centerRight", "bottomLeft", ...
  final String? positionAlignment;
  final int? zIndex;

  QPosition({
    this.positionType,
    this.top,
    this.right,
    this.bottom,
    this.left,
    this.positionAlignment,
    this.zIndex,
  });

  QPosition merge(QPosition? other) {
    if (other == null) return this;
    return QPosition(
      positionType: other.positionType ?? positionType,
      top: other.top ?? top,
      right: other.right ?? right,
      bottom: other.bottom ?? bottom,
      left: other.left ?? left,
      positionAlignment: other.positionAlignment ?? positionAlignment,
      zIndex: other.zIndex ?? zIndex,
    );
  }

  QPosition copyWith({
    String? positionType,
    String? top,
    String? right,
    String? bottom,
    String? left,
    String? positionAlignment,
    int? zIndex,
  }) {
    return QPosition(
      positionType: positionType ?? this.positionType,
      top: top ?? this.top,
      right: right ?? this.right,
      bottom: bottom ?? this.bottom,
      left: left ?? this.left,
      positionAlignment: positionAlignment ?? this.positionAlignment,
      zIndex: zIndex ?? this.zIndex,
    );
  }
}

class QBackground {
  final String? bgColor;
  final String? bgUrl;
  final List<String>? colors;
  final List<String>? stops;
  final String? angle;
  final String? boxfit;
  final String? imageRepeat;
  final String backgroundType;
  final String? shape;

  QBackground({
    this.bgColor,
    this.bgUrl,
    this.shape,
    this.colors,
    this.stops,
    this.angle,
    this.boxfit,
    this.imageRepeat,
    this.backgroundType = 'solid',
  });

  QBackground merge(QBackground? other) {
    if (other == null) return this;
    return QBackground(
      bgColor: other.bgColor ?? bgColor,
      bgUrl: other.bgUrl ?? bgUrl,
      shape: other.shape ?? shape,
      colors: other.colors ?? colors,
      stops: other.stops ?? stops,
      angle: other.angle ?? angle,
      boxfit: other.boxfit ?? boxfit,
      imageRepeat: other.imageRepeat ?? imageRepeat,
      backgroundType: other.backgroundType ?? backgroundType,
    );
  }

  QBackground copyWith({
    String? bgColor,
    String? shape,
    String? bgUrl,
    List<String>? colors,
    List<String>? stops,
    String? angle,
    String? boxfit,
    String? imageRepeat,
    String? backgroundType,
  }) {
    return QBackground(
      bgColor: bgColor ?? this.bgColor,
      bgUrl: bgUrl ?? this.bgUrl,
      shape: shape ?? this.shape,
      colors: colors ?? this.colors,
      stops: stops ?? this.stops,
      angle: angle ?? this.angle,
      boxfit: boxfit ?? this.boxfit,
      imageRepeat: imageRepeat ?? this.imageRepeat,
      backgroundType: backgroundType ?? this.backgroundType,
    );
  }
}

class QDecoration {
  final String? borderColorLeft;
  final String? borderColorRight;
  final String? borderColorTop;
  final String? borderColorBottom;
  final String? borderStyleLeft;
  final String? borderStyleRight;
  final String? borderStyleTop;
  final String? borderStyleBottom;
  final String? borderRadiusTopLeft;
  final String? borderRadiusTopRight;
  final String? borderRadiusBottomLeft;
  final String? borderRadiusBottomRight;
  final String? borderWidthLeft;
  final String? borderWidthRight;
  final String? borderWidthTop;
  final String? borderWidthBottom;
  final String? shadowSpreadRadius;
  final String? shadowBlurRadius;
  final String? shadowOffsetX;
  final String? shadowOffsetY;
  final String? shadowColor;

  QDecoration({
    this.borderColorLeft,
    this.borderColorRight,
    this.borderColorTop,
    this.borderColorBottom,
    this.borderStyleLeft,
    this.borderStyleRight,
    this.borderStyleTop,
    this.borderStyleBottom,
    this.borderRadiusTopLeft,
    this.borderRadiusTopRight,
    this.borderRadiusBottomLeft,
    this.borderRadiusBottomRight,
    this.borderWidthLeft,
    this.borderWidthRight,
    this.borderWidthTop,
    this.borderWidthBottom,
    this.shadowSpreadRadius,
    this.shadowBlurRadius,
    this.shadowOffsetX,
    this.shadowOffsetY,
    this.shadowColor,
  });

  QDecoration merge(QDecoration? other) {
    if (other == null) return this;
    return QDecoration(
      borderColorLeft: other.borderColorLeft ?? borderColorLeft,
      borderColorRight: other.borderColorRight ?? borderColorRight,
      borderColorTop: other.borderColorTop ?? borderColorTop,
      borderColorBottom: other.borderColorBottom ?? borderColorBottom,
      borderStyleLeft: other.borderStyleLeft ?? borderStyleLeft,
      borderStyleRight: other.borderStyleRight ?? borderStyleRight,
      borderStyleTop: other.borderStyleTop ?? borderStyleTop,
      borderStyleBottom: other.borderStyleBottom ?? borderStyleBottom,
      borderRadiusTopLeft: other.borderRadiusTopLeft ?? borderRadiusTopLeft,
      borderRadiusTopRight: other.borderRadiusTopRight ?? borderRadiusTopRight,
      borderRadiusBottomLeft: other.borderRadiusBottomLeft ?? borderRadiusBottomLeft,
      borderRadiusBottomRight: other.borderRadiusBottomRight ?? borderRadiusBottomRight,
      borderWidthLeft: other.borderWidthLeft ?? borderWidthLeft,
      borderWidthRight: other.borderWidthRight ?? borderWidthRight,
      borderWidthTop: other.borderWidthTop ?? borderWidthTop,
      borderWidthBottom: other.borderWidthBottom ?? borderWidthBottom,
      shadowSpreadRadius: other.shadowSpreadRadius ?? shadowSpreadRadius,
      shadowBlurRadius: other.shadowBlurRadius ?? shadowBlurRadius,
      shadowOffsetX: other.shadowOffsetX ?? shadowOffsetX,
      shadowOffsetY: other.shadowOffsetY ?? shadowOffsetY,
      shadowColor: other.shadowColor ?? shadowColor,
    );
  }
}

class QLayout {
  final String? displayType;
  final bool? visibility;
  final FlexProp? flex;
  final GridProp? grid;
  final String? cursor;
  final VoidCallback? onTap;

  QLayout({
    this.displayType,
    this.visibility,
    this.flex,
    this.grid,
    this.cursor,
    this.onTap,
  });

  QLayout merge(QLayout? other) {
    if (other == null) return this;
    return QLayout(
      displayType: other.displayType ?? displayType,
      visibility: other.visibility ?? visibility,
      flex: other.flex ?? flex,
      grid: other.grid ?? grid,
      cursor: other.cursor ?? cursor,
      onTap: other.onTap ?? onTap,
    );
  }
}

class QActions {
  final VoidCallback? onClick;
  final VoidCallback? onDoubleClick;
  final ValueChanged<bool>? onHover;
  final VoidCallback? onLoad;
  final ValueChanged<dynamic>? onComplete;

  const QActions({
    this.onClick,
    this.onDoubleClick,
    this.onHover,
    this.onLoad,
    this.onComplete,
  });
}

class QOnLoadWrapper extends StatefulWidget {
  final Widget child;
  final VoidCallback onLoad;

  const QOnLoadWrapper({
    super.key,
    required this.child,
    required this.onLoad,
  });

  @override
  State<QOnLoadWrapper> createState() => _QOnLoadWrapperState();
}

class _QOnLoadWrapperState extends State<QOnLoadWrapper> {
  bool _hasLoaded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_hasLoaded) {
        _hasLoaded = true;
        widget.onLoad();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

class FlexProp {
  final String? direction;
  final String? mainAxisAlignment;
  final String? crossAxisAlignment;
  final String? alignContent;
  final String? columnGap;
  final String? rowGap;
  final String? flexWrap;
  final String? flexWrapTitle;
  final String? flexChildSizingType;
  final int? flexChildGrow;
  final int? flexChildShrink;
  final String? flexChildAlign;
  final int? flexChildOrder;
  final String? flexChildBasis;

  FlexProp._({
    this.direction,
    this.mainAxisAlignment,
    this.crossAxisAlignment,
    this.alignContent,
    this.columnGap,
    this.rowGap,
    this.flexWrap,
    this.flexWrapTitle,
    this.flexChildSizingType,
    this.flexChildGrow,
    this.flexChildShrink,
    this.flexChildAlign,
    this.flexChildOrder,
    this.flexChildBasis,
  });

  factory FlexProp({
    String? direction,
    String? mainAxisAlignment,
    String? crossAxisAlignment,
    String? alignContent,
    String? columnGap,
    String? rowGap,
    String? flexWrap,
    String? flexWrapTitle,
    String? flexChildSizingType,
    String? flexChildGrow,
    String? flexChildShrink,
    String? flexChildAlign,
    dynamic flexChildOrder,
    String? flexChildBasis,
  }) {
    return FlexProp._(
      direction: direction,
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      alignContent: alignContent,
      columnGap: columnGap,
      rowGap: rowGap,
      flexWrap: flexWrap,
      flexWrapTitle: flexWrapTitle,
      flexChildSizingType: flexChildSizingType,
      flexChildGrow: getInt(flexChildGrow),
      flexChildShrink: getInt(flexChildShrink),
      flexChildAlign: flexChildAlign,
      flexChildOrder: getFlexChildOrder(flexChildOrder),
      flexChildBasis: flexChildBasis,
    );
  }
}

class GridProp {
  final String? rowCount;
  final String? columnCount;
  final String? gridDirection;
  final String? justifyContent;
  final String? alignItems;

  // Note: JSON has "vSpace" and "hSpace" which are typically mapped to columnGap/rowGap.
  // We will store them as Strings here to be processed later or mapped directly.
  final String? vSpace;
  final String? hSpace;
  final String? gridColumnAlignment;
  final String? gridRowAlignment;
  final String? columnStart;
  final String? rowStart;
  final String? columnEnd;
  final String? rowEnd;
  final String? justifySelf;
  final String? alignSelf;
  final String? alignContent;
  final String? justifyItems;

  GridProp({
    this.rowCount,
    this.columnCount,
    this.gridDirection,
    this.justifyContent,
    this.alignItems,
    this.vSpace,
    this.hSpace,
    this.gridColumnAlignment,
    this.gridRowAlignment,
    this.columnStart,
    this.rowStart,
    this.columnEnd,
    this.rowEnd,
    this.justifySelf,
    this.alignSelf,
    this.alignContent,
    this.justifyItems,
  });
}

class QTextStyle {
  final String? fontSize;
  final String? fontWeight;
  final String? color;
  final String? decoration;
  final String? decorationStyle;
  final String? decorationColor;
  final String? decorationThickness;
  final String? overflow;
  final String? fontStyle;
  final String? fontFamily;
  final String? package;
  final String? letterSpacing;
  final String? wordSpacing;
  final String? strokeColor;
  final String? strokeWidth;
  final String? height;
  final String? textAlign;
  final String? textDirection;
  final String? maxLines;
  final String? alignment;
  final String? softWrap;
  final String? wordBreak;
  final String? fontVariant;
  final String? backgroundType;
  final List<String>? colors;
  final List<String>? stops;
  final String? angle;
  final String? shape;

  const QTextStyle({
    this.fontSize,
    this.fontWeight,
    this.color,
    this.decoration,
    this.decorationStyle,
    this.decorationColor,
    this.decorationThickness,
    this.overflow,
    this.fontStyle,
    this.fontFamily,
    this.package,
    this.letterSpacing,
    this.wordSpacing,
    this.strokeColor,
    this.strokeWidth,
    this.height,
    this.textAlign,
    this.textDirection,
    this.maxLines,
    this.alignment,
    this.softWrap,
    this.wordBreak,
    this.fontVariant,
    this.backgroundType,
    this.colors,
    this.stops,
    this.angle,
    this.shape,
  });

  QTextStyle merge(QTextStyle? other) {
    if (other == null) return this;
    return QTextStyle(
      fontSize: other.fontSize ?? fontSize,
      fontWeight: other.fontWeight ?? fontWeight,
      color: other.color ?? color,
      decoration: other.decoration ?? decoration,
      decorationStyle: other.decorationStyle ?? decorationStyle,
      decorationColor: other.decorationColor ?? decorationColor,
      decorationThickness: other.decorationThickness ?? decorationThickness,
      overflow: other.overflow ?? overflow,
      fontStyle: other.fontStyle ?? fontStyle,
      fontFamily: other.fontFamily ?? fontFamily,
      package: other.package ?? package,
      letterSpacing: other.letterSpacing ?? letterSpacing,
      wordSpacing: other.wordSpacing ?? wordSpacing,
      strokeColor: other.strokeColor ?? strokeColor,
      strokeWidth: other.strokeWidth ?? strokeWidth,
      height: other.height ?? height,
      textAlign: other.textAlign ?? textAlign,
      textDirection: other.textDirection ?? textDirection,
      maxLines: other.maxLines ?? maxLines,
      alignment: other.alignment ?? alignment,
      softWrap: other.softWrap ?? softWrap,
      wordBreak: other.wordBreak ?? wordBreak,
      fontVariant: other.fontVariant ?? fontVariant,
      backgroundType: other.backgroundType ?? backgroundType,
      colors: other.colors ?? colors,
      stops: other.stops ?? stops,
      angle: other.angle ?? angle,
      shape: other.shape ?? shape,
    );
  }
}

class QIconStyle {
  final String? icon;
  final String? color;
  final String? size;

  QIconStyle({this.icon, this.color, this.size});
}

class QMenuItemStyle {
  final String? paddingLeft;
  final String? paddingRight;
  final String? paddingTop;
  final String? paddingBottom;
  final QTextStyle? textStyle;

  QMenuItemStyle({
    this.paddingLeft,
    this.paddingRight,
    this.paddingTop,
    this.paddingBottom,
    this.textStyle,
  });
}

class QButtonStyle {
  final String? height;
  final String? width;
  final String? paddingLeft;
  final String? paddingRight;
  final String? paddingTop;
  final String? paddingBottom;
  final String? elevation;

  QButtonStyle({
    this.height,
    this.width,
    this.paddingLeft,
    this.paddingRight,
    this.paddingTop,
    this.paddingBottom,
    this.elevation,
  });
}

class QInputConfig {
  final String? shadowSpreadRadius;
  final String? shadowBlurRadius;
  final String? shadowOffsetX;
  final String? shadowOffsetY;
  final String? shadowColor;
  final String? readOnly;
  final String? hintText;
  final String? autoValidate;
  final QTextStyle? style;
  final QTextStyle? hintStyle;
  final TextEditingController? controller;
  final String? obscureText;
  final String? enabled;
  final FieldIconConstraints? prefixIconConstraints;
  final String? bgColor;
  final String? contentPadding;
  final String? textInputType;
  final String? Function(String?)? validator;
  final String? maskFormat;
  final String? maxLength;
  final String? maxLines;
  final String? showCounter;
  final String? formId;
  final String? fieldName;
  final String? initialValue;

  QInputConfig({
    this.initialValue,
    this.textInputType,
    this.shadowSpreadRadius,
    this.shadowBlurRadius,
    this.shadowOffsetX,
    this.shadowOffsetY,
    this.shadowColor,
    this.autoValidate,
    this.hintText,
    this.readOnly,
    this.style,
    this.hintStyle,
    this.controller,
    this.obscureText,
    this.enabled,
    this.prefixIconConstraints,
    this.bgColor,
    this.contentPadding,
    this.validator,
    this.maskFormat,
    this.maxLength,
    this.maxLines,
    this.showCounter,
    this.formId,
    this.fieldName,
  });
}

class QDropdownConfig {
  final String? selectedValue;
  final String? hintText;
  final QTextStyle? style;
  final QTextStyle? hintStyle;
  final String? Function(String?)? validator;
  final AutovalidateMode? autovalidateMode;
  final QButtonStyle? buttonStyle;
  final QIconStyle? iconStyle;
  final QDecoration? menuDecoration;
  final QBackground? menuBackground;
  final QMenuItemStyle? menuItemStyle;
  final String? menuMaxHeight;
  final String? menuWidth;
  final QWidget? header;
  final String? formId;
  final String? fieldName;

  QDropdownConfig({
    this.selectedValue,
    this.hintText,
    this.style,
    this.hintStyle,
    this.validator,
    this.autovalidateMode,
    this.buttonStyle,
    this.iconStyle,
    this.menuDecoration,
    this.menuBackground,
    this.menuItemStyle,
    this.menuMaxHeight,
    this.menuWidth,
    this.header,
    this.formId,
    this.fieldName,
  });
}

class FieldIconConstraints {
  final String? height;
  final String? width;
  final String? minWidth;
  final String? minHeight;
  final String? maxWidth;
  final String? maxHeight;

  FieldIconConstraints({
    this.height,
    this.width,
    this.minWidth,
    this.minHeight,
    this.maxWidth,
    this.maxHeight,
  });
}

class InputValidationConfig {
  final QTextStyle? validationStyle;

  // Validation Rules
  final String? required;
  final String? requiredError;
  final String? minLength;
  final String? minLengthError;
  final String? maxLength;
  final String? maxLengthError;
  final String? regex;
  final String? regexError;

  InputValidationConfig({
    this.validationStyle,
    this.required,
    this.requiredError,
    this.minLength,
    this.minLengthError,
    this.maxLength,
    this.maxLengthError,
    this.regex,
    this.regexError,
  });
}

class SelectionValidationConfig {
  final QTextStyle? validationStyle;

  // Validation Rules
  final String? required;
  final String? requiredError;

  SelectionValidationConfig({
    this.validationStyle,
    this.required,
    this.requiredError,
  });
}

class QMultiSelectDropdownConfig {
  final List<String> items;
  final List<String>? selectedValues;
  final String? hintText;
  final ValueChanged<List<String>?>? onChanged;
  final String? Function(List<String>?)? validator;
  final AutovalidateMode? autovalidateMode;
  final QDecoration? decoration;
  final QButtonStyle? buttonStyle;
  final QIconStyle? iconStyle;
  final QDecoration? menuDecoration;
  final QBackground? menuBackground;
  final QMenuItemStyle? menuItemStyle;
  final String? menuMaxHeight;
  final String? menuWidth;
  final QWidget? header;
  // final FieldValidationConfig? validationConfig;

  QMultiSelectDropdownConfig({
    required this.items,
    this.selectedValues,
    this.hintText,
    this.onChanged,
    this.validator,
    this.autovalidateMode,
    this.decoration,
    this.buttonStyle,
    this.iconStyle,
    this.menuDecoration,
    this.menuBackground,
    this.menuItemStyle,
    this.menuMaxHeight,
    this.menuWidth,
    this.header,
    // this.validationConfig,
  });
}

class QCheckboxStyle {
  final String? activeColor;
  final String? fillColor;
  final String? inactiveColor;
  final String? radius;
  final String? size;
  final String? tristate;
  final String? shape;

  QCheckboxStyle({
    this.activeColor,
    this.fillColor,
    this.inactiveColor,
    this.radius,
    this.size,
    this.tristate,
    this.shape,
  });
}

class QRadioButtonStyle {
  final String? activeColor;
  final String? fillColor;
  final String? inactiveColor;
  final String? radius;
  final String? size;
  final String? shape;

  QRadioButtonStyle({
    this.activeColor,
    this.fillColor,
    this.inactiveColor,
    this.radius,
    this.size,
    this.shape,
  });
}

class QSliderStyle {
  final String? sliderAutoPlay;
  final String? sliderDirection;
  final String? autoPlayInterval;
  final String? sliderLoop;
  final QSliderIndicatorConfig? indicatorConfig;
  final QSliderArrowConfig? arrowConfig;

  QSliderStyle({
    this.sliderAutoPlay,
    this.sliderDirection,
    this.indicatorConfig,
    this.arrowConfig,
    this.autoPlayInterval,
    this.sliderLoop,
  });
}

class QSliderIndicatorConfig {
  final String? indicatorType;
  final String? indicatorPosition;
  final String? indicatorActiveColor;
  final String? indicatorDeactivatedColor;
  final String? indicatorWidth;
  final String? indicatorHeight;
  final String? indicatorBorderRadius;
  final String? indicatorActiveWidth;
  final String? indicatorActiveHeight;
  final String? indicatorActiveBorderRadius;
  final String? indicatorDeactivatedWidth;
  final String? indicatorDeactivatedHeight;
  final String? indicatorDeactivatedBorderRadius;
  final String? indicatorMargin;
  final String? indicatorPadding;
  final String? indicatorOpacity;
  final String? indicatorActiveBorderWidth;
  final String? indicatorDeactivatedBorderWidth;

  QSliderIndicatorConfig({
    this.indicatorType,
    this.indicatorPosition,
    this.indicatorActiveColor,
    this.indicatorDeactivatedColor,
    String? indicatorWidth,
    String? indicatorHeight,
    this.indicatorBorderRadius,
    this.indicatorActiveWidth,
    this.indicatorActiveHeight,
    this.indicatorActiveBorderRadius,
    this.indicatorDeactivatedWidth,
    this.indicatorDeactivatedHeight,
    this.indicatorDeactivatedBorderRadius,
    this.indicatorMargin,
    this.indicatorPadding,
    this.indicatorOpacity,
    this.indicatorActiveBorderWidth,
    this.indicatorDeactivatedBorderWidth,
  }) : indicatorHeight = indicatorType == "thumbnail"
      ? (indicatorHeight ?? "50")
      : indicatorHeight,
        indicatorWidth = indicatorType == "thumbnail"
            ? (indicatorWidth ?? "50")
            : indicatorWidth;
}

class QSliderArrowConfig {
  final String? sliderArrowVisible;
  final String? arrowActiveColor;
  final String? arrowDeactivatedColor;

  QSliderArrowConfig({
    this.sliderArrowVisible,
    this.arrowActiveColor,
    this.arrowDeactivatedColor,
  });
}

class QVideoStyle {
  final String? aspectRatio;
  final String? url;
  final String? layout;
  final String? height;
  final String? width;
  final String? playerTool;
  final String? autoPlayOrRender;
  final String? loop;
  final String? popup;

  /// Whether the video plays silently.
  ///
  /// Browsers refuse to autoplay a video that has audio, so an autoplaying
  /// background video has to be muted or it silently never starts. When this is
  /// null, [QVideo] mutes automatically for an autoplaying video.
  final String? muted;

  QVideoStyle({
    this.url,
    this.aspectRatio,
    this.layout,
    this.height,
    this.width,
    this.playerTool,
    this.autoPlayOrRender,
    this.loop,
    this.popup,
    this.muted,
  });
}

class QMarqueeStyle {
  final String? velocity;
  final String? autoScrollDuration;
  final bool? pauseOnHover;
  final String? blankSpace;
  final String? startAfter;
  final String? pauseAfterRound;
  final String? numberOfRounds;
  final String? accelerationDuration;
  final String? decelerationDuration;
  final String? startPadding;
  final String? scrollAxis;
  final String? crossAxisAlignment;
  final String? direction;
  final String? count;

  QMarqueeStyle({
    this.velocity,
    this.autoScrollDuration,
    this.pauseOnHover,
    this.blankSpace,
    this.startAfter,
    this.pauseAfterRound,
    this.numberOfRounds,
    this.accelerationDuration,
    this.decelerationDuration,
    this.startPadding,
    this.scrollAxis,
    this.crossAxisAlignment,
    this.direction,
    this.count,
  });
}

class QPieChartStyle {
  final String? showLegend;
  final String? showTooltip;
  final String? pieChartType; // 'disc' or 'ring'
  final String? pieborderType; // likely stroke width
  final String? legendPosition;
  final String? showTooltipShadow;
  final String? pieTooltipborderRadius;

  QPieChartStyle({
    this.showLegend,
    this.showTooltip,
    this.pieChartType,
    this.pieborderType,
    this.legendPosition,
    this.showTooltipShadow,
    this.pieTooltipborderRadius,
  });
}

class QBarChartStyle {
  final String? showLegend;
  final String? showTooltip;
  final String? legendPosition;
  final String? showXAxis;
  final String? showYAxis;
  final String? showGrid;
  final String? barColor;
  final String? barWidth;
  final String? showTooltipShadow;
  final String? tooltipBorderRadius;
  final String? xTitle;
  final String? yTitle;
  final String? xMin;
  final String? xMax;
  final String? yMin;
  final String? yMax;

  QBarChartStyle({
    this.showLegend,
    this.showTooltip,
    this.legendPosition,
    this.showXAxis,
    this.showYAxis,
    this.showGrid,
    this.barColor,
    this.barWidth,
    this.showTooltipShadow,
    this.tooltipBorderRadius,
    this.xTitle,
    this.yTitle,
    this.xMin,
    this.xMax,
    this.yMin,
    this.yMax,
  });
}

class QColumnChartStyle {
  final String? showLegend;
  final String? showTooltip;
  final String? legendPosition;
  final String? showXAxis;
  final String? showYAxis;
  final String? showGrid;
  final String? columnColor;
  final String? columnWidth;
  final String? showTooltipShadow;
  final String? tooltipBorderRadius;
  final String? xTitle;
  final String? yTitle;
  final String? xMin;
  final String? xMax;
  final String? yMin;
  final String? yMax;

  QColumnChartStyle({
    this.showLegend,
    this.showTooltip,
    this.legendPosition,
    this.showXAxis,
    this.showYAxis,
    this.showGrid,
    this.columnColor,
    this.columnWidth,
    this.showTooltipShadow,
    this.tooltipBorderRadius,
    this.xTitle,
    this.yTitle,
    this.xMin,
    this.xMax,
    this.yMin,
    this.yMax,
  });
}

class QLineChartStyle {
  final String? showLegend;
  final String? showTooltip;
  final String? showMarker;
  final String? markerSize;
  final String? xAxisGridLines;
  final String? yAxisGridLines;
  final String? xAxisLabel;
  final String? yAxisLabel;
  final String? xAxisGridLineColor;
  final String? yAxisGridLineColor;
  final String? xAxisGridLineWidth;
  final String? yAxisGridLineWidth;
  final String? xMin;
  final String? xMax;
  final String? yMin;
  final String? yMax;

  QLineChartStyle({
    this.showLegend,
    this.showTooltip,
    this.showMarker,
    this.markerSize,
    this.xAxisGridLines,
    this.yAxisGridLines,
    this.xAxisLabel,
    this.yAxisLabel,
    this.xAxisGridLineColor,
    this.yAxisGridLineColor,
    this.xAxisGridLineWidth,
    this.yAxisGridLineWidth,
    this.xMin,
    this.xMax,
    this.yMin,
    this.yMax,
  });
}

class QAreaChartStyle {
  final String? showLegend;
  final String? showTooltip;
  final String? showMarker;
  final String? markerSize;
  final String? xAxisGridLines;
  final String? yAxisGridLines;
  final String? xAxisLabel;
  final String? yAxisLabel;
  final String? xAxisGridLineColor;
  final String? yAxisGridLineColor;
  final String? xAxisGridLineWidth;
  final String? yAxisGridLineWidth;
  final String? xMin;
  final String? xMax;
  final String? yMin;
  final String? yMax;

  QAreaChartStyle({
    this.showLegend,
    this.showTooltip,
    this.showMarker,
    this.markerSize,
    this.xAxisGridLines,
    this.yAxisGridLines,
    this.xAxisLabel,
    this.yAxisLabel,
    this.xAxisGridLineColor,
    this.yAxisGridLineColor,
    this.xAxisGridLineWidth,
    this.yAxisGridLineWidth,
    this.xMin,
    this.xMax,
    this.yMin,
    this.yMax,
  });
}

class QAnimationWidget {
  final String? animationType;
  final String? duration;
  final String? durationUnit;
  final String? delay;
  final String? delayUnit;
  final String? iterationCount;
  final String? direction;
  final String? fillMode;
  final bool? isReversed;
  final String? minValue;
  final String? maxValue;
  final String? midValue;
  final String? curve;

  const QAnimationWidget({
    this.animationType,
    this.duration,
    this.durationUnit,
    this.delay,
    this.delayUnit,
    this.iterationCount,
    this.direction,
    this.fillMode,
    this.isReversed,
    this.minValue,
    this.maxValue,
    this.midValue,
    this.curve,
  });

  // Value equality, so a rebuild that produces an identical animation config is
  // recognised as unchanged. Generated scenes construct a fresh
  // `QAnimationWidget(...)` on every build; without this, QAnimation compared by
  // identity, decided the config had changed every time, and restarted every
  // animation on every rebuild.
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is QAnimationWidget &&
        other.animationType == animationType &&
        other.duration == duration &&
        other.durationUnit == durationUnit &&
        other.delay == delay &&
        other.delayUnit == delayUnit &&
        other.iterationCount == iterationCount &&
        other.direction == direction &&
        other.fillMode == fillMode &&
        other.isReversed == isReversed &&
        other.minValue == minValue &&
        other.maxValue == maxValue &&
        other.midValue == midValue &&
        other.curve == curve;
  }

  @override
  int get hashCode => Object.hash(
        animationType,
        duration,
        durationUnit,
        delay,
        delayUnit,
        iterationCount,
        direction,
        fillMode,
        isReversed,
        minValue,
        maxValue,
        midValue,
        curve,
      );
}

class QTabBarStyle {
  final String? tabHeaderSize;
  final String? indicatorType;
  final String? tabDirection;
  final String? dividerColor;
  final String? dividerSize;
  final String? indicatorColor;
  final String? indicatorWeight;
  final String? indicatorRadius;
  final String? isScrollable;
  final String? labelPadding;
  final String? tabAlignment;
  final String? sidePanelWidth;

  QTabBarStyle({
    this.tabHeaderSize,
    this.indicatorType,
    this.tabDirection,
    this.dividerColor,
    this.dividerSize,
    this.indicatorColor,
    this.indicatorWeight,
    this.indicatorRadius,
    this.isScrollable,
    this.labelPadding,
    this.tabAlignment,
    this.sidePanelWidth,
  });
}

class QCustomBorder extends BoxBorder {
  @override
  final BorderSide top;
  final BorderSide right;
  @override
  final BorderSide bottom;
  final BorderSide left;
  final String topStyle;
  final String bottomStyle;
  final String leftStyle;
  final String rightStyle;

  const QCustomBorder({
    this.top = BorderSide.none,
    this.right = BorderSide.none,
    this.bottom = BorderSide.none,
    this.left = BorderSide.none,
    this.topStyle = 'solid',
    this.bottomStyle = 'solid',
    this.leftStyle = 'solid',
    this.rightStyle = 'solid',
  });

  @override
  EdgeInsetsGeometry get dimensions {
    return EdgeInsets.fromLTRB(
      left == BorderSide.none || left.style == BorderStyle.none || leftStyle.trim().toLowerCase() == 'none' || leftStyle.trim().toLowerCase() == 'hidden' ? 0.0 : left.width,
      top == BorderSide.none || top.style == BorderStyle.none || topStyle.trim().toLowerCase() == 'none' || topStyle.trim().toLowerCase() == 'hidden' ? 0.0 : top.width,
      right == BorderSide.none || right.style == BorderStyle.none || rightStyle.trim().toLowerCase() == 'none' || rightStyle.trim().toLowerCase() == 'hidden' ? 0.0 : right.width,
      bottom == BorderSide.none || bottom.style == BorderStyle.none || bottomStyle.trim().toLowerCase() == 'none' || bottomStyle.trim().toLowerCase() == 'hidden' ? 0.0 : bottom.width,
    );
  }

  @override
  bool get isUniform =>
      top == right &&
          right == bottom &&
          bottom == left &&
          topStyle == rightStyle &&
          rightStyle == bottomStyle &&
          bottomStyle == leftStyle;

  @override
  void paint(
      Canvas canvas,
      Rect rect, {
        TextDirection? textDirection,
        BoxShape shape = BoxShape.rectangle,
        BorderRadius? borderRadius,
      }) {
    final lowerTop = topStyle.trim().toLowerCase();
    final lowerBottom = bottomStyle.trim().toLowerCase();
    final lowerLeft = leftStyle.trim().toLowerCase();
    final lowerRight = rightStyle.trim().toLowerCase();

    if (isUniform && (top == BorderSide.none || top.style == BorderStyle.none || lowerTop == 'none' || lowerTop == 'hidden')) {
      return;
    }

    if (isUniform && top != BorderSide.none && top.style != BorderStyle.none && top.width > 0 && lowerTop != 'solid' && lowerTop != 'none' && lowerTop != 'hidden') {
      final double halfWidth = top.width > 0 ? top.width / 2 : 0.5;
      final Rect adjustedRect = rect.deflate(halfWidth);
      final Paint paint = top.toPaint()
        ..strokeWidth = top.width > 0 ? top.width : 1.0
        ..style = PaintingStyle.stroke;

      final Path path = shape == BoxShape.circle
          ? (Path()..addOval(adjustedRect))
          : (borderRadius != null
          ? (Path()..addRRect(
        borderRadius.resolve(textDirection).toRRect(adjustedRect),
      ))
          : (Path()..addRect(adjustedRect)));

      final double strokeW = top.width > 0 ? top.width : 1.0;
      final double dash = lowerTop == 'dashed'
          ? (strokeW * 3.0).clamp(1.5, double.infinity)
          : (strokeW * 1.0).clamp(1.0, double.infinity);
      final double space = lowerTop == 'dashed'
          ? (strokeW * 3.0).clamp(1.5, double.infinity)
          : (strokeW * 2.0).clamp(2.0, double.infinity);
      canvas.drawPath(_dashPath(path, dash, space), paint);
      return;
    }

    if (isUniform && lowerTop == 'solid') {
      if (top == BorderSide.none || top.style == BorderStyle.none || top.width == 0) {
        return;
      }
      Border.fromBorderSide(top).paint(
        canvas,
        rect,
        shape: shape,
        borderRadius: borderRadius,
        textDirection: textDirection,
      );
      return;
    }

    // Paint individual sides
    if (top != BorderSide.none && top.style != BorderStyle.none && top.width > 0 && lowerTop != 'none' && lowerTop != 'hidden') {
      _paintSide(canvas, rect, top, topStyle, 'top', borderRadius, textDirection);
    }
    if (right != BorderSide.none && right.style != BorderStyle.none && right.width > 0 && lowerRight != 'none' && lowerRight != 'hidden') {
      _paintSide(canvas, rect, right, rightStyle, 'right', borderRadius, textDirection);
    }
    if (bottom != BorderSide.none && bottom.style != BorderStyle.none && bottom.width > 0 && lowerBottom != 'none' && lowerBottom != 'hidden') {
      _paintSide(canvas, rect, bottom, bottomStyle, 'bottom', borderRadius, textDirection);
    }
    if (left != BorderSide.none && left.style != BorderStyle.none && left.width > 0 && lowerLeft != 'none' && lowerLeft != 'hidden') {
      _paintSide(canvas, rect, left, leftStyle, 'left', borderRadius, textDirection);
    }
  }

  void _paintSide(
      Canvas canvas,
      Rect rect,
      BorderSide side,
      String style,
      String position,
      BorderRadius? borderRadius,
      TextDirection? textDirection,
      ) {
    final double halfWidth = side.width > 0 ? side.width / 2 : 0.5;
    final Rect adjustedRect = rect.deflate(halfWidth);
    Path path = Path();
    if (borderRadius != null && borderRadius != BorderRadius.zero) {
      final RRect rrect = borderRadius.resolve(textDirection).toRRect(adjustedRect).scaleRadii();
      switch (position) {
        case 'top':
          path.moveTo(rrect.left, rrect.top + rrect.tlRadiusY);
          path.arcToPoint(
            Offset(rrect.left + rrect.tlRadiusX, rrect.top),
            radius: Radius.elliptical(rrect.tlRadiusX, rrect.tlRadiusY),
            clockwise: true,
          );
          path.lineTo(rrect.right - rrect.trRadiusX, rrect.top);
          path.arcToPoint(
            Offset(rrect.right, rrect.top + rrect.trRadiusY),
            radius: Radius.elliptical(rrect.trRadiusX, rrect.trRadiusY),
            clockwise: true,
          );
          break;
        case 'bottom':
          path.moveTo(rrect.left, rrect.bottom - rrect.blRadiusY);
          path.arcToPoint(
            Offset(rrect.left + rrect.blRadiusX, rrect.bottom),
            radius: Radius.elliptical(rrect.blRadiusX, rrect.blRadiusY),
            clockwise: false,
          );
          path.lineTo(rrect.right - rrect.brRadiusX, rrect.bottom);
          path.arcToPoint(
            Offset(rrect.right, rrect.bottom - rrect.brRadiusY),
            radius: Radius.elliptical(rrect.brRadiusX, rrect.brRadiusY),
            clockwise: false,
          );
          break;
        case 'left':
          path.moveTo(rrect.left + rrect.blRadiusX, rrect.bottom);
          path.arcToPoint(
            Offset(rrect.left, rrect.bottom - rrect.blRadiusY),
            radius: Radius.elliptical(rrect.blRadiusX, rrect.blRadiusY),
            clockwise: true,
          );
          path.lineTo(rrect.left, rrect.top + rrect.tlRadiusY);
          path.arcToPoint(
            Offset(rrect.left + rrect.tlRadiusX, rrect.top),
            radius: Radius.elliptical(rrect.tlRadiusX, rrect.tlRadiusY),
            clockwise: true,
          );
          break;
        case 'right':
          path.moveTo(rrect.right - rrect.trRadiusX, rrect.top);
          path.arcToPoint(
            Offset(rrect.right, rrect.top + rrect.trRadiusY),
            radius: Radius.elliptical(rrect.trRadiusX, rrect.trRadiusY),
            clockwise: true,
          );
          path.lineTo(rrect.right, rrect.bottom - rrect.brRadiusY);
          path.arcToPoint(
            Offset(rrect.right - rrect.brRadiusX, rrect.bottom),
            radius: Radius.elliptical(rrect.brRadiusX, rrect.brRadiusY),
            clockwise: true,
          );
          break;
      }
    } else {
      switch (position) {
        case 'top':
          path.moveTo(rect.topLeft.dx, rect.topLeft.dy + side.width / 2);
          path.lineTo(rect.topRight.dx, rect.topRight.dy + side.width / 2);
          break;
        case 'bottom':
          path.moveTo(rect.bottomLeft.dx, rect.bottomLeft.dy - side.width / 2);
          path.lineTo(rect.bottomRight.dx, rect.bottomRight.dy - side.width / 2);
          break;
        case 'left':
          path.moveTo(rect.topLeft.dx + side.width / 2, rect.topLeft.dy);
          path.lineTo(rect.bottomLeft.dx + side.width / 2, rect.bottomLeft.dy);
          break;
        case 'right':
          path.moveTo(rect.topRight.dx - side.width / 2, rect.topRight.dy);
          path.lineTo(rect.bottomRight.dx - side.width / 2, rect.bottomRight.dy);
          break;
      }
    }

    final Paint paint = side.toPaint()
      ..strokeWidth = side.width > 0 ? side.width : 1.0
      ..style = PaintingStyle.stroke;
    final lowerStyle = style.trim().toLowerCase();
    if (lowerStyle == 'dashed' || lowerStyle == 'dotted') {
      final double strokeW = side.width > 0 ? side.width : 1.0;
      final double dash = lowerStyle == 'dashed'
          ? (strokeW * 3.0).clamp(1.5, double.infinity)
          : (strokeW * 1.0).clamp(1.0, double.infinity);
      final double space = lowerStyle == 'dashed'
          ? (strokeW * 3.0).clamp(1.5, double.infinity)
          : (strokeW * 2.0).clamp(2.0, double.infinity);
      canvas.drawPath(_dashPath(path, dash, space), paint);
    } else {
      canvas.drawPath(path, paint);
    }
  }

  Path _dashPath(Path source, double length, double space) {
    final Path dest = Path();
    if (length <= 0 || space <= 0) {
      return source;
    }
    for (final PathMetric metric in source.computeMetrics()) {
      final double totalLen = metric.length;
      if (totalLen <= 0) continue;

      double actualLength = length;
      double actualSpace = space;

      if (metric.isClosed) {
        final double cycle = length + space;
        if (cycle > 0) {
          int count = (totalLen / cycle).round();
          if (count < 1) count = 1;
          final double adjustedCycle = totalLen / count;
          final double ratio = length / cycle;
          actualLength = adjustedCycle * ratio;
          actualSpace = adjustedCycle * (1.0 - ratio);
        }
      } else {
        final double cycle = length + space;
        if (cycle > 0 && totalLen > length) {
          int count = ((totalLen + space) / cycle).round();
          if (count < 1) count = 1;
          final double ratio = space / length;
          actualLength = totalLen / (count + (count - 1) * ratio);
          actualSpace = actualLength * ratio;
        }
      }

      double distance = 0.0;
      while (distance < totalLen) {
        final double end = (distance + actualLength).clamp(0.0, totalLen);
        dest.addPath(
          metric.extractPath(distance, end),
          Offset.zero,
        );
        distance += actualLength + actualSpace;
      }
    }
    return dest;
  }

  @override
  ShapeBorder scale(double t) {
    return QCustomBorder(
      top: top.copyWith(width: top.width * t),
      right: right.copyWith(width: right.width * t),
      bottom: bottom.copyWith(width: bottom.width * t),
      left: left.copyWith(width: left.width * t),
      topStyle: topStyle,
      bottomStyle: bottomStyle,
      leftStyle: leftStyle,
      rightStyle: rightStyle,
    );
  }
}

class QOtpConfig {
  final String? otpLength;
  final String? otpObscureValue;
  final String? otpFieldHeight;
  final String? otpFieldWidth;
  final String? autoDismissKeyboard;
  final String? obscure;
  
  final String? formId;
  final String? fieldName;
  final String? initialValue;
  final String? autoValidate;
  final String? Function(String?)? validator;
  final String? enabled;
  final String? readOnly;
  final QTextStyle? style;
  final String? hintText;
  final QTextStyle? hintStyle;

  final String? cursorColor;
  final String? cursorWidth;
  final String? cursorAnimationDuration;
  final String? cursorAnimationCurve;
  final String? cursorAnimationType;

  QOtpConfig({
    this.otpLength,
    this.otpObscureValue,
    this.otpFieldHeight,
    this.otpFieldWidth,
    this.autoDismissKeyboard,
    this.obscure,
    this.formId,
    this.fieldName,
    this.initialValue,
    this.autoValidate,
    this.validator,
    this.enabled,
    this.readOnly,
    this.style,
    this.hintText,
    this.hintStyle,
    this.cursorColor,
    this.cursorWidth,
    this.cursorAnimationDuration,
    this.cursorAnimationCurve,
    this.cursorAnimationType,
  });
}
