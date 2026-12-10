import 'package:uuid/uuid.dart';

const Uuid _uuid = Uuid();

/// Generates a new UUID v4 identifier.
///
/// Ids are UUIDs (not auto-increment) so that a future cloud sync (v2) can
/// merge rows from different devices without collisions.
String newId() => _uuid.v4();
