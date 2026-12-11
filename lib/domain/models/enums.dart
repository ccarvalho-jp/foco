/// Core domain vocabulary shared by the data and presentation layers.
///
/// These enums are the Dart-facing types. Their database representation is
/// fixed by converters in `lib/data/db/converters/enum_converters.dart`
/// (e.g. `IN_PROGRESS`, `BREAK`) so it stays stable if enum members are added.
enum Priority { low, medium, high }

enum TaskStatus { pending, inProgress, done }

/// Pomodoro phase. `rest` is stored as `BREAK` (`break` is a Dart keyword).
enum PomodoroPhase { focus, rest }

/// A Pomodoro session is either counting down or paused.
enum PomodoroStatus { running, paused }
