import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logger_provider.dart';
import '../../../core/platform/clock.dart';
import '../../../core/platform/location_service.dart';
import '../../../core/platform/simulated_location_service.dart';
import '../../../data/activity/activity_providers.dart';
import '../../../data/activity/activity_record.dart';
import '../../../data/activity/activity_repository.dart';
import '../domain/activity_session.dart';
import '../domain/tracking_types.dart';

final clockProvider = Provider<Clock>((ref) => SystemClock());

/// Location source. Real background recording is not built yet (waits for spikes S-01/S-02):
/// debug builds use clearly-labelled simulated data, other builds report "unavailable".
final locationServiceProvider = Provider<LocationService>((ref) {
  if (kDebugMode) {
    return SimulatedLocationService(clock: ref.watch(clockProvider));
  }
  return const UnavailableLocationService();
});

/// Turn off the 1 s UI refresh in tests (they call `refresh()` by hand).
final autoTickProvider = Provider<bool>((ref) => true);

class TrackingState {
  const TrackingState({
    this.session,
    this.metrics,
    this.isSimulated = false,
    this.saveFailed = false,
    this.savedId,
    this.discardedSimulated = false,
    this.revision = 0,
  });

  final ActivitySession? session;
  final SessionMetrics? metrics;
  final bool isSimulated;
  final bool saveFailed;

  /// Id of the stored activity once saved (null for simulated sessions, which are never stored).
  final String? savedId;
  final bool discardedSimulated;
  final int revision;

  SessionStatus get status => session?.status ?? SessionStatus.idle;
  bool get hasGaps => session?.hasGaps ?? false;
  List<TrackPoint> get points => session?.points ?? const [];

  TrackingState copyWith({
    SessionMetrics? metrics,
    bool? saveFailed,
    String? savedId,
    bool? discardedSimulated,
  }) => TrackingState(
    session: session,
    metrics: metrics ?? this.metrics,
    isSimulated: isSimulated,
    saveFailed: saveFailed ?? this.saveFailed,
    savedId: savedId ?? this.savedId,
    discardedSimulated: discardedSimulated ?? this.discardedSimulated,
    revision: revision + 1,
  );
}

/// Owns the one active session (one at a time). The UI only observes; the state machine and the
/// location stream live here, independent of any screen, network or map (architecture rule).
class TrackingController extends Notifier<TrackingState> {
  StreamSubscription<LocationSample>? _locationSub;
  Timer? _ticker;
  bool _savingNow = false;

  @override
  TrackingState build() {
    ref.onDispose(() {
      _locationSub?.cancel();
      _ticker?.cancel();
    });
    return const TrackingState();
  }

  Clock get _clock => ref.read(clockProvider);

  /// True while a session exists that is not finished (recording, paused or waiting to be saved).
  bool get hasOpenSession {
    final s = state.status;
    return s.isActive || s == SessionStatus.saving;
  }

  /// Creates a ready session. Fails if another one is still open.
  void prepare(ActivityType type, ActivityEnvironment environment) {
    if (hasOpenSession) {
      throw StateError('A session is already open');
    }
    final service = ref.read(locationServiceProvider);
    state = TrackingState(
      session: ActivitySession(type: type, environment: environment),
      metrics: null,
      isSimulated: environment == ActivityEnvironment.outdoor
          ? service.isSimulated
          : false,
    );
  }

  Future<void> startRecording() async {
    final s = state.session!;
    s.start(nowUtc: _clock.nowUtc(), monoMs: _clock.monoMs());
    if (s.usesGps) {
      _locationSub = ref.read(locationServiceProvider).samples.listen(
        (sample) {
          s.addSample(sample);
          refresh();
        },
        onError: (Object e, StackTrace st) =>
            ref.read(loggerProvider).error('Location stream failed', e, st),
      );
    }
    if (ref.read(autoTickProvider)) {
      _ticker = Timer.periodic(const Duration(seconds: 1), (_) => refresh());
    }
    refresh();
  }

  void pause() {
    final s = state.session;
    if (s == null || s.status != SessionStatus.recording) return;
    s.pause(_clock.monoMs());
    refresh();
  }

  void resume() {
    final s = state.session;
    if (s == null || s.status != SessionStatus.paused) return;
    s.resume(_clock.monoMs());
    refresh();
  }

  /// Ends recording. The session waits in `saving` for [save] or [discard].
  void stop() {
    final s = state.session;
    if (s == null || !s.status.isActive) return;
    s.stop(nowUtc: _clock.nowUtc(), monoMs: _clock.monoMs());
    _stopSources();
    refresh();
  }

  /// Throws away the session (from ready, recording, paused, or from the summary).
  void discard() {
    final s = state.session;
    if (s == null) return;
    _stopSources();
    if (s.status == SessionStatus.saving) {
      // The user chose not to save a finished session.
      state = TrackingState(
        session: null,
        isSimulated: state.isSimulated,
        discardedSimulated: state.isSimulated,
      );
      return;
    }
    s.cancel();
    state = const TrackingState();
  }

  /// Saves a stopped session. Simulated sessions are not stored (they must never reach the
  /// user's real history). On failure the data stays in memory so the user can retry (BR-AL-06).
  Future<void> save({String? name}) async {
    final s = state.session;
    if (s == null || s.status != SessionStatus.saving || _savingNow) return;
    if (state.isSimulated) {
      s.markSaved();
      state = state.copyWith(discardedSimulated: true, saveFailed: false);
      return;
    }
    final metrics = s.metrics(_clock.monoMs());
    final id = _newId();
    final record = ActivityRecord(
      id: id,
      type: s.type,
      environment: s.environment,
      startedAtUtc: s.startedAtUtc!,
      endedAtUtc: s.endedAtUtc!,
      tzOffsetMin: s.startedAtUtc!.toLocal().timeZoneOffset.inMinutes,
      totalTimeMs: metrics.totalMs,
      movingTimeMs: metrics.movingMs,
      pausedTimeMs: metrics.pausedMs,
      distanceM: metrics.distanceM,
      name: (name == null || name.trim().isEmpty) ? null : name.trim(),
    );
    _savingNow = true;
    try {
      await ref.read(activityRepositoryProvider).save(record, s.points);
      s.markSaved();
      invalidateActivityData(ref);
      state = state.copyWith(savedId: id, saveFailed: false);
    } on Object catch (e, st) {
      ref.read(loggerProvider).error('Saving activity failed', e, st);
      s.markSaveFailed();
      state = state.copyWith(saveFailed: true);
    } finally {
      _savingNow = false;
    }
  }

  /// Back to idle after the summary screen is closed.
  void reset() {
    _stopSources();
    state = const TrackingState();
  }

  /// Recompute the numbers now (also called every second while a session runs).
  void refresh() {
    final s = state.session;
    if (s == null) return;
    state = state.copyWith(metrics: s.metrics(_clock.monoMs()));
  }

  void _stopSources() {
    _locationSub?.cancel();
    _locationSub = null;
    _ticker?.cancel();
    _ticker = null;
  }

  static String _newId() {
    final r = math.Random.secure();
    final bytes = List<int>.generate(16, (_) => r.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }
}

final trackingControllerProvider =
    NotifierProvider<TrackingController, TrackingState>(TrackingController.new);
