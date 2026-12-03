import 'package:flutter/material.dart';
import 'package:nested/nested.dart';
import 'package:qlib/qlib.dart';

class QMultiBlocProvider extends QStatelessWidget {
  final List<Widget> providers;
  final Widget child;

  const QMultiBlocProvider({
    super.key,
    required this.providers,
    required this.child,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return MultiBlocProvider(
      providers: providers.cast<SingleChildWidget>().toList(),
      child: child,
    );
  }
}
