import 'dart:async';

/// Utility to run interval/countdown timers matching the CMS `timer` action.
///
/// Supports:
/// - `initialVal`: start integer
/// - `finalVal`: target integer to stop at
/// - `intervalMs`: duration per tick in milliseconds
/// - `apply`: "Increment" or "Decrement"
/// - `repeat`: loop indefinitely or stop at `finalVal`
/// - `onTick`: callback invoked on each tick with current value
/// - `onFinish`: callback when timer completes (if not repeated)
class QTimerUtils {
  static final Map<String, Timer> _activeTimers = {};

  static void start({
    String id = 'default',
    required int initialVal,
    required int finalVal,
    required int intervalMs,
    required String apply,
    required bool repeat,
    required void Function(int value) onTick,
    void Function()? onFinish,
  }) {
    stop(id);

    final isIncrement = apply.toLowerCase() == 'increment';
    final step = isIncrement ? 1 : -1;
    bool reachedEnd(int v) => isIncrement ? v >= finalVal : v <= finalVal;

    int current = initialVal;
    onTick(current);

    if (reachedEnd(current) && !repeat) {
      onFinish?.call();
      return;
    }

    _activeTimers[id] = Timer.periodic(
      Duration(milliseconds: intervalMs > 0 ? intervalMs : 1000),
      (timer) {
        if (reachedEnd(current)) {
          if (repeat) {
            current = initialVal;
            onTick(current);
          } else {
            timer.cancel();
            _activeTimers.remove(id);
            onFinish?.call();
          }
        } else {
          current += step;
          onTick(current);
          if (reachedEnd(current) && !repeat) {
            timer.cancel();
            _activeTimers.remove(id);
            onFinish?.call();
          }
        }
      },
    );
  }

  static void stop([String id = 'default']) {
    _activeTimers[id]?.cancel();
    _activeTimers.remove(id);
  }

  static void stopAll() {
    for (final timer in _activeTimers.values) {
      timer.cancel();
    }
    _activeTimers.clear();
  }
}

