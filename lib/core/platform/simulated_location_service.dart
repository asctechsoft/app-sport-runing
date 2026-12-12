import 'dart:async';
import 'dart:math' as math;

import 'clock.dart';
import 'location_sample.dart';
import 'location_service.dart';

/// Endless made-up run for internal test builds: one reading per [period], walking a circle
/// of about 150 m radius at roughly 3 m/s around an arbitrary fictional point.
/// Everything it produces is flagged simulated, so the app never stores it in history.
class SimulatedLocationService implements LocationService {
  SimulatedLocationService({
    required this.clock,
    this.period = const Duration(seconds: 1),
  });

  final Clock clock;
  final Duration period;

  static const double _centerLat = 10.0;
  static const double _centerLon = 106.0;
  static const double _radiusM = 150;
  static const double _speedMps = 3;

  @override
  bool get isSimulated => true;

  @override
  Future<LocationAvailability> checkAvailability() async =>
      LocationAvailability.ready;

  @override
  Stream<LocationSample> get samples {
    late StreamController<LocationSample> controller;
    Timer? timer;
    var i = 0;
    controller = StreamController<LocationSample>(
      onListen: () {
        timer = Timer.periodic(period, (_) {
          final angle =
              (i * _speedMps * period.inMilliseconds / 1000) / _radiusM;
          i++;
          final dLat = _radiusM * math.sin(angle) / 111194.93;
          final dLon =
              _radiusM *
              math.cos(angle) /
              (111194.93 * math.cos(_centerLat * math.pi / 180));
          controller.add(
            LocationSample(
              tsUtc: clock.nowUtc(),
              monoMs: clock.monoMs(),
              lat: _centerLat + dLat,
              lon: _centerLon + dLon,
              horizontalAccuracyM: 5,
              speedMps: _speedMps,
            ),
          );
        });
      },
      onCancel: () => timer?.cancel(),
    );
    return controller.stream;
  }
}
