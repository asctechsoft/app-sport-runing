import 'package:sport_running/features/tracking/domain/tracking_types.dart';

/// Hand-built route: due north along a meridian, 0.0001 degree latitude per step.
/// One degree of latitude is 111194.93 m on the 6371008.8 m sphere, so each step is
/// 11.1195 m (expected value calculated by hand, not by the code under test).
/// At 4 s per step that is 2.78 m/s, a plausible running speed.
const double metersPerStep = 11.11949;

final DateTime _t0 = DateTime.utc(2026, 1, 1, 6);

/// [count] samples, one every [everyMs], first at [startMono].
List<LocationSample> northRoute({
  required int count,
  int everyMs = 4000,
  int startMono = 0,
  double accuracy = 5,
  double startLat = 10.0,
}) {
  return [
    for (var i = 0; i < count; i++)
      LocationSample(
        tsUtc: _t0.add(Duration(milliseconds: startMono + i * everyMs)),
        monoMs: startMono + i * everyMs,
        lat: startLat + i * 0.0001,
        lon: 106.0,
        horizontalAccuracyM: accuracy,
      ),
  ];
}
