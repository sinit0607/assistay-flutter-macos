import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
import 'package:qlib/qlib.dart';
import 'package:qlib/src/reusable/q_animations.dart';
import 'q_marquee/utils/q_marquee_controller.dart';

class QMarquee extends QStatefulWidget {
  final String? widgetId;
  final List<Widget> children;

  const QMarquee({
    super.key,
    this.widgetId,
    this.children = const [],
    super.actions,
    super.pseudoState,
  });

  @override
  State<QMarquee> createState() => _QMarqueeState();
}

class _QMarqueeState extends QState<QMarquee> implements QMarqueeController {
  late final MarqueeControllerImpl _marqueeController;
  late final ValueNotifier<bool> _isScrollingNotifier;
  late final ValueNotifier<double> _velocityNotifier;
  double _currentVelocity = 50.0;
  bool _velocityInitialized = false;

  @override
  void initState() {
    super.initState();
    _marqueeController = MarqueeControllerImpl();
    _isScrollingNotifier = ValueNotifier<bool>(true);
    _velocityNotifier = ValueNotifier<double>(_currentVelocity);
    _registerController();
  }

  @override
  void didUpdateWidget(covariant QMarquee oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.widgetId != widget.widgetId) {
      if (oldWidget.widgetId != null) {
        QMarqueeControllerRegistry.instance.unregister(oldWidget.widgetId!, this);
      }
      _registerController();
    }
  }

  void _registerController() {
    final id = widget.widgetId?.trim();
    if (id != null && id.isNotEmpty) {
      QMarqueeControllerRegistry.instance.register(id, this);
    }
  }

  @override
  void dispose() {
    final id = widget.widgetId?.trim();
    if (id != null && id.isNotEmpty) {
      QMarqueeControllerRegistry.instance.unregister(id, this);
    }
    _isScrollingNotifier.dispose();
    _velocityNotifier.dispose();
    super.dispose();
  }

  // --- QMarqueeController implementation ---
  @override
  void play() {
    _marqueeController.play();
    _isScrollingNotifier.value = true;
  }

  @override
  void pause() {
    _marqueeController.pause();
    _isScrollingNotifier.value = false;
  }

  @override
  void restart() {
    _marqueeController.restart();
    _isScrollingNotifier.value = true;
  }

  @override
  void stop() {
    _marqueeController.stop();
    _isScrollingNotifier.value = false;
  }

  @override
  void setVelocity(double velocity) {
    _currentVelocity = velocity;
    _marqueeController.setVelocity(velocity);
    _velocityNotifier.value = velocity;
  }

  @override
  bool isScrolling() => _marqueeController.isScrolling;

  @override
  bool isPaused() => _marqueeController.isPaused;

  @override
  double getScrollVelocity() => _currentVelocity;

  @override
  ValueListenable<bool> get isScrollingListenable => _isScrollingNotifier;

  @override
  ValueListenable<double> get velocityListenable => _velocityNotifier;

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    final style = activeState.qMarqueeStyle;
    final autoScrollDurationMs = getInt(style?.autoScrollDuration);
    final autoScrollDuration = autoScrollDurationMs != null && autoScrollDurationMs > 0
        ? Duration(milliseconds: autoScrollDurationMs)
        : null;
    final initialVelocity = getDouble(style?.velocity);
    if (!_velocityInitialized) {
      _currentVelocity = initialVelocity ?? 50.0;
      _velocityNotifier.value = _currentVelocity;
      _velocityInitialized = true;
    }
    final startAfter = getInt(style?.startAfter);
    final pauseAfterRound = getInt(style?.pauseAfterRound);
    final numberOfRounds = getInt(style?.numberOfRounds);
    final accelerationDuration = getInt(style?.accelerationDuration);
    final decelerationDuration = getInt(style?.decelerationDuration);
    final startPadding = getDouble(style?.startPadding) ?? 0.0;
    final directionRaw = (style?.direction ?? style?.scrollAxis ?? "rtl").toLowerCase();
    final isVertical = directionRaw == "vertical" ||
        directionRaw == "column" ||
        directionRaw == "btt" ||
        directionRaw == "ttb" ||
        directionRaw == "bottomtotop" ||
        directionRaw == "toptobottom";
    final isHorizontal = !isVertical;
    final axis = isVertical ? Axis.vertical : Axis.horizontal;
    final crossAlign = getCrossAxisAlignment(style?.crossAxisAlignment);
    final countInt = int.tryParse(style?.count ?? '');

    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final innerConstraints = getInnerConstraints(constraints, activeState.spacing, activeState.decoration, activeState.layout, widget.children.length, context);
          final (normalChildren, positionedChildren) = _splitChildren(widget.children);
          final blankSpace = getSizeValue(style?.blankSpace, context: context, parentSize: constraints.maxWidth) ?? 0.0;
          final width = getSizeValue(
            activeState.dimension?.width,
            context: context,
            parentSize: constraints.maxWidth,
          );
          final height = getSizeValue(
            activeState.dimension?.height,
            context: context,
            parentSize: constraints.maxHeight,
          );

          return buildStackLayout(
            context: context,
            baseLayout: Container(
              width: width,
              height: height,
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
              child: Marquee(
                controller: _marqueeController,
                scrollAxis: axis,
                direction: directionRaw,
                crossAxisAlignment: crossAlign,
                blankSpace: blankSpace,
                velocity: _currentVelocity,
                autoScrollDuration: autoScrollDuration,
                pauseOnHover: style?.pauseOnHover ?? false,
                pauseAfterRound: Duration(milliseconds: pauseAfterRound ?? 0),
                startAfter: Duration(milliseconds: startAfter ?? 0),
                startPadding: startPadding,
                numberOfRounds: numberOfRounds,
                accelerationDuration: Duration(
                  milliseconds: accelerationDuration ?? 0,
                ),
                accelerationCurve: Curves.linear,
                decelerationDuration: Duration(
                  milliseconds: decelerationDuration ?? 0,
                ),
                decelerationCurve: Curves.easeOut,
                children: normalChildren.map((child) {
                  return ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: width ?? constraints.maxWidth,
                      maxHeight: height ?? constraints.maxHeight,
                    ),
                    child: child,
                  );
                }).toList(),
              ),
            ),
            positionedChildren: positionedChildren,
            innerConstraints: innerConstraints,
          );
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
