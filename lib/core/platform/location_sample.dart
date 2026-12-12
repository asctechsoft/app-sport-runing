/// One reading from the location source. Time uses a UTC wall clock for storage and a
/// monotonic clock (`monoMs`) for every duration calculation.
class LocationSample {
  const LocationSample({
    required this.tsUtc,
    required this.monoMs,
    required this.lat,
    required this.lon,
    required this.horizontalAccuracyM,
    this.speedMps,
    this.altitudeM,
  });

  final DateTime tsUtc;
  final int monoMs;
  final double lat;
  final double lon;
  final double horizontalAccuracyM;
  final double? speedMps;
  final double? altitudeM;
}
