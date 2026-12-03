import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../utils/q_widget.dart';

class QBlocBuilder<B extends StateStreamable<S>, S> extends QStatelessWidget {
  final BlocWidgetBuilder<S> builder;

  const QBlocBuilder({
    super.key,
    required this.builder,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return BlocBuilder<B, S>(
      builder: builder,
    );
  }
}
