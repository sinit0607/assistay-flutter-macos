import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../utils/q_widget.dart';

class QBlocSelector<B extends StateStreamable<S>, S, T> extends QStatelessWidget {
  final B? bloc;
  final BlocWidgetSelector<S, T> selector;
  final BlocWidgetBuilder<T> builder;

  const QBlocSelector({
    super.key,
    this.bloc,
    required this.selector,
    required this.builder,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return BlocSelector<B, S, T>(
      bloc: bloc,
      selector: selector,
      builder: builder,
    );
  }
}
