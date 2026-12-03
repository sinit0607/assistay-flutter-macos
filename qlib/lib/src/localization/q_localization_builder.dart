import 'package:flutter/material.dart';
import 'q_localization.dart';

/// A reactive widget that listens to [QLocalization.instance] and rebuilds its child
/// whenever the current locale changes. Typically wraps [MaterialApp.router].
class QLocalizationBuilder extends StatelessWidget {
  /// Builder providing the active [BuildContext] and current [Locale].
  final Widget Function(BuildContext context, Locale currentLocale) builder;

  const QLocalizationBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: QLocalization.instance,
      builder: (context, _) {
        return builder(context, QLocalization.instance.currentLocale);
      },
    );
  }
}

