import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';

/// Mixin to facilitate child BLoCs listening to parent BLoCs.
mixin ParentStateListener<P, S> on BlocBase<S> {
  StreamSubscription<P>? _parentSubscription;

  void listenToParent(BlocBase<P> parentBloc, void Function(P state) onParentStateChanged) {
    _parentSubscription?.cancel();
    _parentSubscription = parentBloc.stream.listen(onParentStateChanged);
  }

  @override
  Future<void> close() {
    _parentSubscription?.cancel();
    return super.close();
  }
}
