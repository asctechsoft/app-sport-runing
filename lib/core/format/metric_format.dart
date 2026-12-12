import '../units/unit_preferences.dart';

/// Shown for any value that was not measured (BR-DM-06). Never 0.
const String noValue = '--';

const double metersPerMile = 1609.344;

/// `H:MM:SS` for one hour or more, `MM:SS` below.
String formatDuration(int ms) {
  final totalSec = ms < 0 ? 0 : ms ~/ 1000;
  final h = totalSec ~/ 3600;
  final m = (totalSec % 3600) ~/ 60;
  final s = totalSec % 60;
  String two(int v) => v.toString().padLeft(2, '0');
  return h > 0 ? '$h:${two(m)}:${two(s)}' : '${two(m)}:${two(s)}';
}

/// Distance in the user's unit with two decimals, e.g. `5.00 km`. Null shows `--`.
/// Conversion is display only; stored data stays in metres (BR-DM-05).
String formatDistance(double? meters, DistanceUnit unit) {
  if (meters == null) return noValue;
  final value = unit == DistanceUnit.km
      ? meters / 1000
      : meters / metersPerMile;
  return '${value.toStringAsFixed(2)} ${unit.name}';
}

/// Pace as `M:SS /km` or `M:SS /mi`. Null or non-positive shows `--`.
String formatPace(double? secPerKm, DistanceUnit unit) {
  if (secPerKm == null || secPerKm <= 0 || !secPerKm.isFinite) return noValue;
  final perUnit = unit == DistanceUnit.km
      ? secPerKm
      : secPerKm * metersPerMile / 1000;
  final total = perUnit.round();
  final m = total ~/ 60;
  final s = total % 60;
  return '$m:${s.toString().padLeft(2, '0')} /${unit.name}';
}

/// Speed as `12.3 km/h` or `7.6 mph`. Null shows `--`.
String formatSpeed(double? mps, DistanceUnit unit) {
  if (mps == null || mps <= 0 || !mps.isFinite) return noValue;
  final value = unit == DistanceUnit.km
      ? mps * 3.6
      : mps * 3600 / metersPerMile;
  return '${value.toStringAsFixed(1)} ${unit == DistanceUnit.km ? 'km/h' : 'mph'}';
}
