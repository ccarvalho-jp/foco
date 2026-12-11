import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:timezone/timezone.dart' as tz;

import '../core/time/local_date.dart';
import '../data/db/database.dart';
import '../domain/models/enums.dart';

/// Decides whether demo seeding may run.
///
/// Split out as a pure function so the release guard is unit-testable without
/// depending on the build mode of the test runner itself.
bool resolveSeedEnabled({required bool debugMode, required bool dartDefine}) =>
    debugMode || dartDefine;

/// Whether demo seeding is enabled for this build.
///
/// Production release builds must never insert demo data: seeding is limited to
/// debug builds or an explicit `--dart-define=SEED=true`.
bool get seedEnabled => resolveSeedEnabled(
  debugMode: kDebugMode,
  dartDefine: const bool.fromEnvironment('SEED'),
);

/// Inserts a small, coherent demo data set (T23).
///
/// The seeder is idempotent: every row uses a stable id and is written with
/// `insertOnConflictUpdate`, so running it repeatedly never duplicates data.
/// Dates are relative to the injected [now], so the demo is always current.
class DevSeeder {
  DevSeeder(this._db, {required DateTime now, required tz.Location location})
    : _now = now.toUtc(),
      _location = location;

  final AppDatabase _db;
  final DateTime _now;
  final tz.Location _location;

  static const String mathId = '00000000-0000-4000-8000-000000000001';
  static const String biologyId = '00000000-0000-4000-8000-000000000002';

  Future<void> seed() async {
    await _seedDisciplines();
    await _seedTasks();
    await _seedSessions();
  }

  Future<void> _seedDisciplines() async {
    final DateTime createdAt = _now.subtract(const Duration(days: 30));
    await _db.batch((Batch batch) {
      batch.insertAllOnConflictUpdate(_db.disciplines, <DisciplinesCompanion>[
        DisciplinesCompanion.insert(
          id: mathId,
          name: 'Matemática',
          color: 0xFF2563EB,
          teacher: const Value<String?>('Prof. Ana'),
          createdAt: createdAt,
          updatedAt: _now,
        ),
        DisciplinesCompanion.insert(
          id: biologyId,
          name: 'Biologia',
          color: 0xFF16A34A,
          teacher: const Value<String?>('Prof. Bruno'),
          createdAt: createdAt,
          updatedAt: _now,
        ),
      ]);
    });
  }

  Future<void> _seedTasks() async {
    final DateTime createdAt = _now.subtract(const Duration(days: 7));
    final DateTime doneAt = _now.subtract(const Duration(hours: 3));
    await _db.batch((Batch batch) {
      batch.insertAllOnConflictUpdate(_db.tasks, <TasksCompanion>[
        TasksCompanion.insert(
          id: '10000000-0000-4000-8000-000000000001',
          disciplineId: const Value<String?>(mathId),
          title: 'Lista de exercícios — funções',
          dueAt: Value<DateTime?>(_now.add(const Duration(days: 1))),
          priority: Priority.high,
          status: TaskStatus.inProgress,
          createdAt: createdAt,
          updatedAt: _now,
        ),
        TasksCompanion.insert(
          id: '10000000-0000-4000-8000-000000000002',
          disciplineId: const Value<String?>(biologyId),
          title: 'Resumo de fotossíntese',
          dueAt: Value<DateTime?>(_now.subtract(const Duration(days: 1))),
          priority: Priority.medium,
          status: TaskStatus.pending,
          createdAt: createdAt,
          updatedAt: _now,
        ),
        TasksCompanion.insert(
          id: '10000000-0000-4000-8000-000000000003',
          disciplineId: const Value<String?>(mathId),
          title: 'Revisar prova de geometria',
          dueAt: const Value<DateTime?>(null),
          priority: Priority.low,
          status: TaskStatus.done,
          completedAt: Value<DateTime?>(doneAt),
          createdAt: createdAt,
          updatedAt: doneAt,
        ),
        TasksCompanion.insert(
          id: '10000000-0000-4000-8000-000000000004',
          disciplineId: const Value<String?>(null),
          title: 'Organizar material de estudo',
          dueAt: const Value<DateTime?>(null),
          priority: Priority.low,
          status: TaskStatus.pending,
          createdAt: createdAt,
          updatedAt: _now,
        ),
      ]);
    });
  }

  Future<void> _seedSessions() async {
    final List<_SeedSession> sessions = <_SeedSession>[
      _SeedSession(
        id: '20000000-0000-4000-8000-000000000001',
        disciplineId: mathId,
        endedAt: _now.subtract(const Duration(hours: 2)),
        minutes: 25,
      ),
      _SeedSession(
        id: '20000000-0000-4000-8000-000000000002',
        disciplineId: biologyId,
        endedAt: _now.subtract(const Duration(days: 1, hours: 2)),
        minutes: 50,
      ),
      _SeedSession(
        id: '20000000-0000-4000-8000-000000000003',
        disciplineId: mathId,
        endedAt: _now.subtract(const Duration(days: 2, hours: 2)),
        minutes: 25,
      ),
    ];
    await _db.batch((Batch batch) {
      batch.insertAllOnConflictUpdate(
        _db.studySessions,
        <StudySessionsCompanion>[
          for (final _SeedSession session in sessions)
            StudySessionsCompanion.insert(
              id: session.id,
              disciplineId: Value<String?>(session.disciplineId),
              startedAt: session.endedAt.subtract(
                Duration(minutes: session.minutes),
              ),
              endedAt: session.endedAt,
              minutes: session.minutes,
              localDate: LocalDate.from(session.endedAt, _location).iso,
              createdAt: session.endedAt,
            ),
        ],
      );
    });
  }
}

class _SeedSession {
  const _SeedSession({
    required this.id,
    required this.disciplineId,
    required this.endedAt,
    required this.minutes,
  });

  final String id;
  final String disciplineId;
  final DateTime endedAt;
  final int minutes;
}

/// Runs [DevSeeder] only when seeding is enabled. Returns whether anything was
/// inserted, which keeps the production guard observable in tests.
///
/// [enabled] is injectable so tests can assert the release path; callers in
/// production omit it and rely on [seedEnabled].
Future<bool> seedIfEnabled(
  AppDatabase db, {
  required DateTime now,
  required tz.Location location,
  bool? enabled,
}) async {
  if (!(enabled ?? seedEnabled)) {
    return false;
  }
  await DevSeeder(db, now: now, location: location).seed();
  return true;
}
