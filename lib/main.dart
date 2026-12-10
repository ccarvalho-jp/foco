import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/timezone.dart' as tz;

import 'app/app.dart';
import 'core/time/tz.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initTimezones();

  final tz.Location location = await _resolveDeviceLocation();

  runApp(
    ProviderScope(
      overrides: <Override>[tzLocationProvider.overrideWithValue(location)],
      child: const FocoApp(),
    ),
  );
}

/// Resolves the device time zone (Gate 1 decision), falling back to the target
/// zone when the platform does not report a valid IANA identifier.
Future<tz.Location> _resolveDeviceLocation() async {
  try {
    final TimezoneInfo info = await FlutterTimezone.getLocalTimezone();
    return tz.getLocation(info.identifier);
  } on Object {
    return tz.getLocation(kTargetTimeZone);
  }
}