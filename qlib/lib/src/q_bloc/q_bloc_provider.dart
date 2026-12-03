import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nested/nested.dart';

class QBlocProvider<T extends StateStreamableSource<Object?>>
    extends SingleChildStatelessWidget {
  final T Function(BuildContext context)? create;
  final T? value;

  const QBlocProvider({
    super.key,
    required T Function(BuildContext context) this.create,
    super.child,
  }) : value = null;

  const QBlocProvider.value({
    super.key,
    required T this.value,
    super.child,
  }) : create = null;

  @override
  Widget buildWithChild(BuildContext context, Widget? child) {
    if (value != null) {
      return BlocProvider<T>.value(
        value: value!,
        child: child,
      );
    }
    try {
      context.read<T>();
      return child ?? const SizedBox.shrink();
    } catch (_) {
      return BlocProvider<T>(
        create: create!,
        child: child,
      );
    }
  }
}