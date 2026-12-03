import 'dart:async';

import 'package:flutter/widgets.dart';

import 'ui_effect.dart';

class QEffectListener extends StatefulWidget {
  final Stream<UiEffect> effects;

  final void Function(BuildContext context, UiEffect effect) onEffect;

  final Widget child;

  const QEffectListener({
    super.key,
    required this.effects,
    required this.onEffect,
    required this.child,
  });

  @override
  State<QEffectListener> createState() => _QEffectListenerState();
}

class _QEffectListenerState extends State<QEffectListener> {
  StreamSubscription<UiEffect>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = widget.effects.listen(_handleEffect);
  }

  @override
  void didUpdateWidget(QEffectListener oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.effects, widget.effects)) {
      _subscription?.cancel();
      _subscription = widget.effects.listen(_handleEffect);
    }
  }

  void _handleEffect(UiEffect effect) {
    if (mounted) {
      widget.onEffect(context, effect);
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
