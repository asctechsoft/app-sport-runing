/// Pure measurement of continuity, so the numbers in a spike report can be unit-tested.
class RunStats {
  const RunStats({
    required this.points,
    required this.durationMs,
    required this.expectedPoints,
    required this.maxGapMs,
    required this.gapsOverThreshold,
  });

  final int points;
  final int durationMs;

  /// durationMs / interval. A reference, not a promise: devices may deliver fewer fixes.
  final int expectedPoints;
  final int maxGapMs;

  /// Gaps longer than [thresholdFactor] x the configured interval.
  final int gapsOverThreshold;

  /// Received / expected, 0..1+ (null when nothing was expected).
  double? get coverage => expectedPoints == 0 ? null : points / expectedPoints;

  Map<String, Object?> toJson() => {
    'points': points,
    'duration_ms': durationMs,
    'expected_points': expectedPoints,
    'coverage': coverage,
    'max_gap_ms': maxGapMs,
    'gaps_over_threshold': gapsOverThreshold,
  };
}

/// [timestampsMs] are fix times (epoch ms), ascending. The run is measured from [startMs] to
/// [endMs], so a silent start or silent end counts as a gap too.
RunStats computeStats({
  required List<int> timestampsMs,
  required int startMs,
  required int endMs,
  required int intervalMs,
  double thresholdFactor = 3,
}) {
  final duration = endMs - startMs;
  var maxGap = 0;
  var over = 0;
  var prev = startMs;
  final limit = intervalMs * thresholdFactor;
  void note(int gap) {
    if (gap > maxGap) maxGap = gap;
    if (gap > limit) over++;
  }

  for (final t in timestampsMs) {
    note(t - prev);
    prev = t;
  }
  note(endMs - prev);
  return RunStats(
    points: timestampsMs.length,
    durationMs: duration,
    expectedPoints: intervalMs <= 0 ? 0 : duration ~/ intervalMs,
    maxGapMs: maxGap,
    gapsOverThreshold: over,
  );
}
