import 'location_sample.dart';

/// Why a location source cannot deliver readings right now.
enum LocationAvailability {
  ready,
  permissionMissing,
  serviceDisabled,
  unavailableInThisBuild,
}

/// Platform boundary for GPS (ADR-008). The product implementation (background recording with a
/// foreground service) waits for spikes S-01/S-02; until then only [FakeLocationService] and
/// [UnavailableLocationService] exist. Recording must never depend on network, maps or Firebase.
abstract interface class LocationService {
  /// True for sources that produce made-up data. Such sessions are never saved to history.
  bool get isSimulated;

  Future<LocationAvailability> checkAvailability();

  /// Readings while someone listens. Cancelling the subscription stops the source.
  Stream<LocationSample> get samples;
}

/// Used in builds that have no real location source yet. Honest: reports unavailable.
class UnavailableLocationService implements LocationService {
  const UnavailableLocationService();

  @override
  bool get isSimulated => false;

  @override
  Future<LocationAvailability> checkAvailability() async =>
      LocationAvailability.unavailableInThisBuild;

  @override
  Stream<LocationSample> get samples => const Stream.empty();
}
