import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// The target time zone for all local day/week calculations (R10).
///
/// The MVP pins the app to a single zone instead of trusting the device zone so
/// that week windows and local dates are deterministic across devices and in
/// tests. A future version may resolve the device zone via `flutter_timezone`.
const String kTargetTimeZone = 'America/Fortaleza';

/// Loads the bundled IANA time-zone database.
///
/// Must be called once during bootstrap before any [tz.getLocation] lookup.
void initTimezones() => tzdata.initializeTimeZones();

/// Provides the resolved target [tz.Location], injected wherever a local date
/// or week window is computed.
final tzLocationProvider = Provider<tz.Location>(
  (ref) => tz.getLocation(kTargetTimeZone),
);
