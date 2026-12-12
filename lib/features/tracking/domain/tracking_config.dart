/// Tunable thresholds. Every value is a **Proposed** default (spike S-07 and the Product Owner
/// decide the final numbers), so they are injected instead of hard-coded in logic.
class TrackingConfig {
  const TrackingConfig({
    this.maxAcceptableAccuracyM = 50,
    this.maxPlausibleSpeedMps = 12,
    this.gapThresholdMs = 10000,
    this.shortDurationMs = 60000,
    this.shortOutdoorDistanceM = 100,
  });

  /// Samples less accurate than this are kept but flagged `rejected` (not used for distance).
  final double maxAcceptableAccuracyM;

  /// Implied speed above this between two accepted samples marks the later one rejected.
  final double maxPlausibleSpeedMps;

  /// Silence longer than this while recording starts a new segment (no interpolation).
  final int gapThresholdMs;

  /// Warning thresholds from the confirmed business rule: under 60 s, or outdoor under 100 m.
  final int shortDurationMs;
  final double shortOutdoorDistanceM;
}
