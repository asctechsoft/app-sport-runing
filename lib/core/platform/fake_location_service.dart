import 'dart:async';

import 'location_sample.dart';
import 'location_service.dart';

/// One step of a simulated route: a sample, or a silent period (signal lost).
class FakeStep {
  const FakeStep.sample(this.sample) : silentFor = Duration.zero;

  const FakeStep.silence(this.silentFor) : sample = null;

  final LocationSample? sample;
  final Duration silentFor;
}

/// Replays a scripted route. For tests and the internal simulated mode only; data from it is
/// flagged simulated and never stored in the user's history.
class FakeLocationService implements LocationService {
  FakeLocationService({
    required this.route,
    this.interval = Duration.zero,
    this.availability = LocationAvailability.ready,
  });

  final List<FakeStep> route;

  /// Delay between emitted samples (zero = emit as fast as possible).
  final Duration interval;
  final LocationAvailability availability;

  @override
  bool get isSimulated => true;

  @override
  Future<LocationAvailability> checkAvailability() async => availability;

  @override
  Stream<LocationSample> get samples async* {
    for (final step in route) {
      if (step.sample != null) {
        yield step.sample!;
        if (interval > Duration.zero) await Future<void>.delayed(interval);
      } else if (step.silentFor > Duration.zero) {
        await Future<void>.delayed(step.silentFor);
      }
    }
  }
}
