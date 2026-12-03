import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';

/// The shape of a CMS function a generated handler calls (qlib's `add(a, b)`).
num add(dynamic a, dynamic b) => (a as num) + (b as num);

class _Ping {}

class _PingBloc extends Bloc<_Ping, int> with ClosedBlocGuard<_Ping, int> {
  _PingBloc() : super(0) {
    on<_Ping>((event, emit) => emit(state + 1));
  }

  // Compiles only while the class does not DECLARE its own `add`: a declared
  // method shadows the top-level function, an inherited (mixin) one does not.
  num nextPage(num page) => add(page, 1);
}

void main() {
  test('an event added after close is dropped instead of throwing', () async {
    final bloc = _PingBloc();
    await bloc.close();
    expect(() => bloc.add(_Ping()), returnsNormally);
  });

  test('an open bloc still handles its events', () async {
    final bloc = _PingBloc();
    bloc.add(_Ping());
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state, 1);
    await bloc.close();
  });

  test('the CMS add(a, b) function stays callable inside a guarded bloc', () async {
    final bloc = _PingBloc();
    expect(bloc.nextPage(2), 3);
    await bloc.close();
  });
}
