import 'geo.dart';
import 'tracking_config.dart';
import 'tracking_types.dart';

/// Thrown when a command is not allowed in the current state (BR-AL-01).
class InvalidSessionTransition implements Exception {
  InvalidSessionTransition(this.command, this.from);

  final String command;
  final SessionStatus from;

  @override
  String toString() => 'Cannot $command while $from';
}

/// Immutable view of the numbers shown to the user. `null` means "not measured" (shown as `--`),
/// never 0 (BR-DM-06).
class SessionMetrics {
  const SessionMetrics({
    required this.totalMs,
    required this.movingMs,
    required this.pausedMs,
    required this.distanceM,
  });

  /// Total workout time: from start to now/stop, paused time included.
  final int totalMs;

  /// Moving time: total minus paused time (BR-DM-02).
  final int movingMs;
  final int pausedMs;

  /// Null for indoor sessions and for outdoor sessions that have no valid distance yet.
  final double? distanceM;

  /// Average pace in seconds per km, from moving time. Null when distance is unknown or zero
  /// (BR-DM-04).
  double? get avgPaceSecPerKm {
    final d = distanceM;
    if (d == null || d <= 0 || movingMs <= 0) return null;
    return (movingMs / 1000) / (d / 1000);
  }

  /// Average speed in m/s from moving time; null when unknown (BR-DM-04).
  double? get avgSpeedMps {
    final d = distanceM;
    if (d == null || d <= 0 || movingMs <= 0) return null;
    return d / (movingMs / 1000);
  }
}

/// Pure-Dart recording state machine for one session (single instance = one session at a time
/// is enforced by the owner, see [SessionController]).
///
/// All durations come from monotonic timestamps given by the caller, so wall-clock changes
/// cannot corrupt them. GPS loss never stops the clock: a long silence starts a new segment and
/// no distance is interpolated across it.
class ActivitySession {
  ActivitySession({
    required this.type,
    required this.environment,
    this.config = const TrackingConfig(),
  });

  final ActivityType type;
  final ActivityEnvironment environment;
  final TrackingConfig config;

  SessionStatus _status = SessionStatus.ready;
  SessionStatus get status => _status;

  DateTime? _startedAtUtc;
  DateTime? get startedAtUtc => _startedAtUtc;
  DateTime? _endedAtUtc;
  DateTime? get endedAtUtc => _endedAtUtc;

  int? _startMono;
  int? _endMono;
  int? _pauseStartMono;
  int _pausedAccumMs = 0;

  final List<TrackPoint> _points = [];
  List<TrackPoint> get points => List.unmodifiable(_points);

  int _segmentId = 0;
  double _distanceM = 0;
  LocationSample? _lastAccepted;

  bool get usesGps => environment == ActivityEnvironment.outdoor;

  /// Segments that had a gap between them; the UI can show "some data is missing".
  bool get hasGaps => _segmentId > 0;

  void start({required DateTime nowUtc, required int monoMs}) {
    _require(SessionStatus.ready, 'start');
    _startedAtUtc = nowUtc;
    _startMono = monoMs;
    _status = SessionStatus.recording;
  }

  void pause(int monoMs) {
    _require(SessionStatus.recording, 'pause');
    _pauseStartMono = monoMs;
    _status = SessionStatus.paused;
  }

  void resume(int monoMs) {
    _require(SessionStatus.paused, 'resume');
    _pausedAccumMs += monoMs - _pauseStartMono!;
    _pauseStartMono = null;
    // Position while paused is not trusted: the next sample starts a fresh reference.
    _lastAccepted = null;
    _status = SessionStatus.recording;
  }

  /// Ends recording and moves to `saving`. The owner then calls [markSaved] or [markSaveFailed].
  void stop({required DateTime nowUtc, required int monoMs}) {
    if (!_status.isActive) throw InvalidSessionTransition('stop', _status);
    if (_status == SessionStatus.paused) {
      _pausedAccumMs += monoMs - _pauseStartMono!;
      _pauseStartMono = null;
    }
    _endMono = monoMs;
    _endedAtUtc = nowUtc;
    _status = SessionStatus.saving;
  }

  void markSaved() {
    _require(SessionStatus.saving, 'markSaved');
    _status = SessionStatus.completed;
  }

  /// Save failed: the session stays in `saving` so the user can retry without losing data
  /// (BR-AL-06). Nothing to change; kept as an explicit, testable no-op.
  void markSaveFailed() => _require(SessionStatus.saving, 'markSaveFailed');

  /// Discard everything. Allowed from ready, recording or paused (FR-M03-14).
  void cancel() {
    if (_status != SessionStatus.ready && !_status.isActive) {
      throw InvalidSessionTransition('cancel', _status);
    }
    _status = SessionStatus.cancelled;
  }

  /// Feed a location reading. Ignored unless recording on an outdoor session.
  /// Returns the stored point, or null when the sample was ignored.
  TrackPoint? addSample(LocationSample s) {
    if (!usesGps || _status != SessionStatus.recording) return null;

    var flags = PointFlags.none;
    if (s.horizontalAccuracyM > config.maxAcceptableAccuracyM) {
      flags |= PointFlags.rejected;
    }

    final last = _lastAccepted;
    if (flags == PointFlags.none && last != null) {
      final dtMs = s.monoMs - last.monoMs;
      final d = haversineMeters(last.lat, last.lon, s.lat, s.lon);
      if (dtMs <= 0) {
        // Duplicate or out-of-order reading: its speed cannot be checked, so it is not trusted.
        flags |= PointFlags.rejected;
      } else if (dtMs > config.gapThresholdMs) {
        _segmentId++;
        flags |= PointFlags.gapStart;
      } else if (d / (dtMs / 1000) > config.maxPlausibleSpeedMps) {
        flags |= PointFlags.rejected;
      } else {
        _distanceM += d;
      }
    }

    if (flags & PointFlags.rejected == 0) {
      _lastAccepted = s;
    }
    final point = TrackPoint(
      seq: _points.length,
      sample: s,
      segmentId: _segmentId,
      flags: flags,
    );
    _points.add(point);
    return point;
  }

  /// Metrics at [nowMono] (use the stop time once stopped).
  SessionMetrics metrics(int nowMono) {
    final start = _startMono;
    if (start == null) {
      return const SessionMetrics(
        totalMs: 0,
        movingMs: 0,
        pausedMs: 0,
        distanceM: null,
      );
    }
    final end = _endMono ?? nowMono;
    final total = end - start;
    var paused = _pausedAccumMs;
    if (_status == SessionStatus.paused && _pauseStartMono != null) {
      paused += end - _pauseStartMono!;
    }
    final hasDistance =
        usesGps && _points.any((p) => !p.isRejected) && _distanceM > 0;
    return SessionMetrics(
      totalMs: total,
      movingMs: total - paused,
      pausedMs: paused,
      distanceM: usesGps ? (hasDistance ? _distanceM : null) : null,
    );
  }

  /// True when the finished session is too short to be meaningful: under 60 s, or outdoor under
  /// 100 m. The user is warned but can still save (BR-AL warning rule, FR-M03-15).
  bool isShort([int? nowMono]) {
    final m = metrics(nowMono ?? _endMono ?? _startMono ?? 0);
    if (m.totalMs < config.shortDurationMs) return true;
    if (usesGps) {
      return (m.distanceM ?? 0) < config.shortOutdoorDistanceM;
    }
    return false;
  }

  void _require(SessionStatus expected, String command) {
    if (_status != expected) throw InvalidSessionTransition(command, _status);
  }
}
