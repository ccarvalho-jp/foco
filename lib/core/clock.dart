import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Injectable time source.
///
/// Business rules (overdue, week window, streak, Pomodoro) read the current
/// time through this instead of calling `DateTime.now()` directly, so tests can
/// pin it with `withClock(Clock.fixed(...))`.
class AppClock {
  const AppClock();

  DateTime now() => clock.now();
}

final Provider<AppClock> clockProvider = Provider<AppClock>(
  (Ref ref) => const AppClock(),
);
