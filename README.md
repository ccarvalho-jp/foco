# Foco — study organizer

Android app to organize studying by subject: deadlines, priorities, focus
sessions (Pomodoro), and weekly progress. Works **100% offline**, with data on
the device itself — no backend, login, or cloud.

MVP delivery: `v0.1.0` (Android-only).

## Problem

Students with several subjects miss deadlines and don't know how much time they
actually studied in each one. There's no single place for deadlines, priorities,
and study time per subject — without depending on internet or a cloud account.

## What the MVP does

- **Subjects** with name, color, and teacher (optional).
- **Tasks** with optional deadline, priority, and status; overdue ones rise to
  the top on their own, and tasks without a deadline never become overdue.
- **Local reminders** 1 day and 1 hour before delivery (configurable; the
  notification is a backup, the list is the truth).
- **Pomodoro** (configurable 25/5) with foreground service; only **completed**
  focus records minutes for the subject.
- **Weekly goal** (hours/week) that resets every Monday at 00:00 local time.
- **Weekly statistics**: minutes per subject, completed tasks, and streak
  (consecutive days with completed focus).
- **Accessibility**: TalkBack labels on rows/rings, ≥48 dp targets, WCAG 2.2 AA
  contrast, and respect for the system's "remove animations" setting.

## Stack

| Layer | Choice |
|---|---|
| App | Flutter 3.38.5 / Dart 3.10 (Android-only in the MVP) |
| State | Riverpod 2.6 (explicit providers, no codegen) |
| Data | Drift 2.31 + SQLite (offline-first, versioned migrations) |
| UI | Material 3 with its own identity ("paper and ink") |
| Notifications | `flutter_local_notifications` + Android alarms |
| Pomodoro | `flutter_foreground_task` (counting survives background/kill) |
| Timezone | `America/Fortaleza` (Monday→Sunday week), injectable clock and timezone |

## Screenshots

| Today (tasks) | Progress |
|---|---|
| ![Today tab with tasks, overdue items, and reminders](docs/screenshots/home.png) | ![Progress tab with goal, minutes, and streak](docs/screenshots/progress.png) |

| Subjects | Study (Pomodoro) |
|---|---|
| ![Subject list with color and teacher](docs/screenshots/disciplines.png) | ![Pomodoro screen](docs/screenshots/pomodoro.png) |

## Running from scratch

Requirements: Flutter **3.38.5** (Dart 3.10), Android SDK, and an Android
emulator/device. The Flutter version is pinned on purpose: the SDK's
`flutter_localizations` requires `intl 0.20.2`, and a newer stable would ask for
`intl ^0.20.3`.

```bash
flutter --version          # confirm 3.38.5
flutter pub get
flutter devices            # select an Android device
flutter run                # debug build with demo data
```

The app is **Android-only** in the MVP. There is no web deploy; delivery is the
APK/AAB.

### Release build

```bash
flutter build apk --release      # build/app/outputs/flutter-apk/app-release.apk
flutter build appbundle --release # build/app/outputs/bundle/release/app-release.aab
```

The release build uses debug signing only as a local placeholder. To publish,
configure your own keystore in `android/key.properties` (outside version control)
and adjust `android/app/build.gradle.kts`; no secret or keystore lives in the
repository.

## Seeders (demo data)

In **debug** builds the app inserts a coherent set of subjects, tasks, and study
sessions (relative to the current date, idempotent). In **release** nothing is
inserted unless `--dart-define=SEED=true` is passed:

```bash
flutter run --dart-define=SEED=true
```

The guard is the pure function `resolveSeedEnabled`; fixtures live in
`test/fixtures/` and are never imported by `lib/`.

## Tests

```bash
flutter analyze                    # strict lints (strict-casts/inference/raw-types)
flutter test                       # unit + widget + a11y + golden
flutter test test/widget/a11y      # TalkBack semantics, AA contrast, 200% font, motion
flutter test integration_test      # E2E on the connected emulator/device
```

The E2E (`integration_test/main_flow_test.dart`) walks the main flow on an
in-memory database — create subject → create task → start focus → complete →
minutes in the subject and the goal → complete task → statistics and streak —
without network. It uses a controllable clock and a neutral foreground service to
run deterministically in seconds.

## Architecture

```
lib/
  app/        # MaterialApp, router, theme, providers, motion/a11y
  core/       # clock, timezone, week, formatting, ids
  data/       # Drift (tables, mappers), repositories, notifications, Pomodoro
  domain/     # immutable models and pure rules (ordering, streak, stats, Pomodoro machine)
  features/   # tasks, subjects, pomodoro, progress, settings, shared widgets
  dev/        # debug seeder
```

Decisions and trade-offs: [`.specs/project/STATE.md`](.specs/project/STATE.md).

## Known limitations (MVP)

- **Android-only.** No iOS/web in this version.
- **Foreground service and alarms vary by manufacturer (OEM).** Battery
  optimizations on some devices may delay/cut Pomodoro notifications and
  reminders; the MVP target is AOSP/Pixel behavior.
- **Timezone fixed to `America/Fortaleza`** for week, `local_date`, and streak.
  Changing timezone does not rewrite history; sessions store a local snapshot.
- **No public deploy** (project decision): delivery is the repository + APK/AAB.
- **No telemetry** and no cloud backup (data only on the device).
- **System fonts** (bundled IBM Plex is left for the design refinement).
- Release signing in CI/repo is a placeholder; publishing requires your own
  keystore.

## Specification

- [`.specs/project/PROJECT.md`](.specs/project/PROJECT.md) — vision, scope, and stack.
- [`.specs/project/ROADMAP.md`](.specs/project/ROADMAP.md) — milestones and delivery.
- [`.specs/project/STATE.md`](.specs/project/STATE.md) — decisions and blockers.
- [`.specs/features/mvp/spec.md`](.specs/features/mvp/spec.md) — requirements and RN3.1–RN3.9.
- [`.specs/features/mvp/design.md`](.specs/features/mvp/design.md) — architecture and data model.
- [`.specs/features/mvp/tasks.md`](.specs/features/mvp/tasks.md) — tasks with gates.

## Status

- [x] Gate 1 — Specification
- [x] Gate 2 — Scaffold/Foundation (M1)
- [x] Gate 3 — Vertical slices (M2–M5: subjects, tasks, reminders, Pomodoro, progress)
- [x] Gate 4 — Closing (M6: accessibility, E2E, README, `v0.1.0` release)
