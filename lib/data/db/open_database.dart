import 'connection.dart';
import 'database.dart';

/// Wires the app database to the on-device connection.
AppDatabase openAppDatabase() => AppDatabase(openConnection());
