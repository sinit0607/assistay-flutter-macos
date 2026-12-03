import 'package:flutter_bloc/flutter_bloc.dart';

/// Drops an event added after the bloc was closed.
///
/// A request that finishes after its page was left dispatches to a bloc that is
/// already closed, which throws "Cannot add new events after calling close" out of
/// the handler. There is nobody left to show that event to, so it is ignored.
///
/// This is a mixin, not an `add` override written into every generated bloc, on
/// purpose: a method DECLARED by a class shadows the top-level `add(a, b)` function
/// that CMS expressions call (the pagination "next page" handlers), so every such
/// call stopped compiling ("Too many positional arguments"). A method that is only
/// INHERITED, as one from a mixin is, does not shadow it.
mixin ClosedBlocGuard<E, S> on Bloc<E, S> {
  @override
  void add(E event) {
    if (!isClosed) super.add(event);
  }
}
