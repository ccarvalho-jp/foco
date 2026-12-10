import 'dart:ffi';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:foco/data/db/database.dart';
import 'package:sqlite3/open.dart';

bool _sqliteLoaderConfigured = false;

/// Host tests need a usable libsqlite3. Many Linux images ship only the
/// runtime soname (`libsqlite3.so.0`) without the `libsqlite3.so` dev symlink,
/// so we point the `sqlite3` loader at the runtime library. This only affects
/// `flutter test`; on Android the app uses the bundled libs from
/// `sqlite3_flutter_libs`.
void _configureSqliteLoaderForHost() {
  if (_sqliteLoaderConfigured) {
    return;
  }
  if (Platform.isLinux) {
    open.overrideFor(
      OperatingSystem.linux,
      () => DynamicLibrary.open('libsqlite3.so.0'),
    );
  }
  _sqliteLoaderConfigured = true;
}

/// Creates an isolated in-memory database for a single test.
///
/// Foreign keys are enabled by the database's `beforeOpen` hook, so
/// `ON DELETE SET NULL` behaves like production.
AppDatabase createTestDatabase() {
  _configureSqliteLoaderForHost();
  return AppDatabase(NativeDatabase.memory());
}