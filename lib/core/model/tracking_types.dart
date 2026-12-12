import '../platform/location_sample.dart';

export '../platform/location_sample.dart';

/// Activity kind (FR-M03-01). Walking and running prefer pace, cycling prefers speed (BR-DM-03).
enum ActivityType {
  run,
  walk,
  cycle;

  bool get prefersPace => this != ActivityType.cycle;
}

/// Outdoor uses GPS; indoor never does (BR-IN-*).
enum ActivityEnvironment { outdoor, indoor }

/// Lifecycle states (BR-AL-01, Proposed). `idle` and `ready` happen before recording.
enum SessionStatus {
  idle,
  ready,
  recording,
  paused,
  saving,
  completed,
  cancelled;

  bool get isActive =>
      this == SessionStatus.recording || this == SessionStatus.paused;
}

/// Flags stored with a recorded point (data-model.md: rejected|gap_start|paused).
class PointFlags {
  const PointFlags._();

  static const int none = 0;
  static const int rejected = 1;
  static const int gapStart = 2;
  static const int paused = 4;
}

/// A point accepted into (or rejected from) the route, with the segment it belongs to.
class TrackPoint {
  const TrackPoint({
    required this.seq,
    required this.sample,
    required this.segmentId,
    this.flags = PointFlags.none,
  });

  final int seq;
  final LocationSample sample;
  final int segmentId;
  final int flags;

  bool get isRejected => flags & PointFlags.rejected != 0;
  bool get startsAfterGap => flags & PointFlags.gapStart != 0;
}
