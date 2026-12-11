import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

/// Opens the on-device SQLite database (offline-first, no server).
QueryExecutor openConnection() => driftDatabase(name: 'foco');
