import '../../core/model/tracking_types.dart';

/// A saved activity as stored locally. Durations in ms, distance in metres (SI).
class ActivityRecord {
  const ActivityRecord({
    required this.id,
    required this.type,
    required this.environment,
    required this.startedAtUtc,
    required this.endedAtUtc,
    required this.tzOffsetMin,
    required this.totalTimeMs,
    required this.movingTimeMs,
    required this.pausedTimeMs,
    required this.distanceM,
    this.name,
    this.note,
  });

  final String id;
  final ActivityType type;
  final ActivityEnvironment environment;
  final DateTime startedAtUtc;
  final DateTime endedAtUtc;
  final int tzOffsetMin;
  final int totalTimeMs;
  final int movingTimeMs;
  final int pausedTimeMs;

  /// Null = not measured (indoor, or no valid GPS distance). Shown as `--`.
  final double? distanceM;
  final String? name;
  final String? note;

  /// Start time as the user's local wall-clock time when it was recorded.
  DateTime get startedLocal => startedAtUtc.add(Duration(minutes: tzOffsetMin));

  double? get avgPaceSecPerKm {
    final d = distanceM;
    if (d == null || d <= 0 || movingTimeMs <= 0) return null;
    return (movingTimeMs / 1000) / (d / 1000);
  }

  double? get avgSpeedMps {
    final d = distanceM;
    if (d == null || d <= 0 || movingTimeMs <= 0) return null;
    return d / (movingTimeMs / 1000);
  }
}

/// Totals over a period (FR-M04-12/13). Activities without distance add no distance.
class ActivityStats {
  const ActivityStats({
    required this.count,
    required this.totalDistanceM,
    required this.totalMovingTimeMs,
  });

  final int count;

  /// Null when no activity in range has a measured distance (shown as `--`, never 0).
  final double? totalDistanceM;
  final int totalMovingTimeMs;
}
