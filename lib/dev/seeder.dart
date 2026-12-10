import 'package:flutter/foundation.dart';

/// Whether demo/demo seeding is enabled.
///
/// Seeding runs only in debug builds or when built with
/// `--dart-define=SEED=true`. Production never inserts demo data.
bool get seedEnabled => kDebugMode || const bool.fromEnvironment('SEED');

/// Placeholder for the explicit dev seeder (expanded in T23).
///
/// Kept here so the guard has a single, testable home.
void seedIfEnabled() {
  if (!seedEnabled) {
    return;
  }
  // Implemented in T23 (disciplines, tasks, sessions).
}
