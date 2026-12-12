import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sport_running/core/platform/clock.dart';
import 'package:sport_running/core/platform/fake_location_service.dart';
import 'package:sport_running/data/activity/activity_record.dart';
import 'package:sport_running/data/activity/activity_repository.dart';
import 'package:sport_running/data/local/app_database.dart';
import 'package:sport_running/features/tracking/application/tracking_controller.dart';
import 'package:sport_running/features/tracking/domain/tracking_types.dart';

import '../../../fixtures/sample_routes.dart';

class _FlakyRepository extends ActivityRepository {
  _FlakyRepository(super.db);

  int failuresLeft = 1;

  @override
  Future<void> save(
    ActivityRecord record,
    List<TrackPoint> points, {
    DateTime? now,
    String? appVersion,
  }) {
    if (failuresLeft > 0) {
      failuresLeft--;
      throw StateError('disk full');
    }
    return super.save(record, points, now: now, appVersion: appVersion);
  }
}

class _Setup {
  _Setup({
    required bool simulated,
    List<LocationSample>? route,
    bool flaky = false,
  }) {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    clock = FakeClock();
    final samples = route ?? northRoute(count: 12);
    container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        if (flaky)
          activityRepositoryProvider.overrideWithValue(_FlakyRepository(db)),
        clockProvider.overrideWithValue(clock),
        autoTickProvider.overrideWithValue(false),
        locationServiceProvider.overrideWithValue(
          simulated
              ? FakeLocationService(
                  route: [for (final s in samples) FakeStep.sample(s)],
                )
              : _RealLikeService(samples),
        ),
      ],
    );
  }

  late final AppDatabase db;
  late final FakeClock clock;
  late final ProviderContainer container;

  TrackingController get c =>
      container.read(trackingControllerProvider.notifier);
  TrackingState get s => container.read(trackingControllerProvider);

  Future<void> dispose() async {
    container.dispose();
    await db.close();
  }
}

/// A non-simulated source (stands in for the future real service) replaying fixed samples.
class _RealLikeService extends FakeLocationService {
  _RealLikeService(List<LocationSample> samples)
    : super(route: [for (final s in samples) FakeStep.sample(s)]);

  @override
  bool get isSimulated => false;
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('full outdoor flow with a real-like source saves to history', () async {
    final t = _Setup(simulated: false);
    addTearDown(t.dispose);

    t.c.prepare(ActivityType.run, ActivityEnvironment.outdoor);
    expect(t.s.status, SessionStatus.ready);
    await t.c.startRecording();
    await Future<void>.delayed(Duration.zero); // let the stream deliver
    await Future<void>.delayed(Duration.zero);
    t.clock.advance(const Duration(seconds: 100));
    t.c.pause();
    t.clock.advance(const Duration(seconds: 20));
    t.c.resume();
    t.clock.advance(const Duration(seconds: 30));
    t.c.stop();
    expect(t.s.status, SessionStatus.saving);
    final m = t.s.metrics!;
    expect((m.totalMs, m.pausedMs, m.movingMs), (150000, 20000, 130000));
    expect(m.distanceM, closeTo(11 * metersPerStep, 0.1));

    await t.c.save(name: ' Park loop ');
    expect(t.s.status, SessionStatus.completed);
    final id = t.s.savedId!;
    final stored = await t.container.read(activityRepositoryProvider).get(id);
    expect(stored!.name, 'Park loop');
    expect(stored.totalTimeMs, 150000);
    expect(stored.type, ActivityType.run);
    expect(
      (await t.container.read(activityRepositoryProvider).points(id)).length,
      12,
    );
  });

  test('simulated sessions are never written to history', () async {
    final t = _Setup(simulated: true);
    addTearDown(t.dispose);
    t.c.prepare(ActivityType.run, ActivityEnvironment.outdoor);
    expect(t.s.isSimulated, isTrue);
    await t.c.startRecording();
    await Future<void>.delayed(Duration.zero);
    t.clock.advance(const Duration(seconds: 120));
    t.c.stop();
    await t.c.save();
    expect(t.s.savedId, isNull);
    expect(t.s.discardedSimulated, isTrue);
    expect(await t.container.read(activityRepositoryProvider).count(), 0);
  });

  test(
    'indoor session has no distance and ignores the location source',
    () async {
      final t = _Setup(simulated: false);
      addTearDown(t.dispose);
      t.c.prepare(ActivityType.walk, ActivityEnvironment.indoor);
      expect(t.s.isSimulated, isFalse);
      await t.c.startRecording();
      await Future<void>.delayed(Duration.zero);
      t.clock.advance(const Duration(minutes: 5));
      t.c.stop();
      expect(t.s.metrics!.distanceM, isNull);
      await t.c.save();
      final saved = await t.container
          .read(activityRepositoryProvider)
          .get(t.s.savedId!);
      expect(saved!.distanceM, isNull);
      expect(saved.environment, ActivityEnvironment.indoor);
    },
  );

  test('only one session at a time', () async {
    final t = _Setup(simulated: false);
    addTearDown(t.dispose);
    t.c.prepare(ActivityType.run, ActivityEnvironment.indoor);
    await t.c.startRecording();
    expect(
      () => t.c.prepare(ActivityType.walk, ActivityEnvironment.indoor),
      throwsStateError,
    );
    t.c.discard();
    t.c.prepare(ActivityType.walk, ActivityEnvironment.indoor); // now fine
    expect(t.s.status, SessionStatus.ready);
  });

  test('repeated taps do not throw or double-save', () async {
    final t = _Setup(simulated: false);
    addTearDown(t.dispose);

    t.c.prepare(ActivityType.run, ActivityEnvironment.outdoor);
    await t.c.startRecording();
    t.clock.advance(const Duration(seconds: 10));
    t.c.pause();
    t.c.pause(); // second tap: ignored
    expect(t.s.status, SessionStatus.paused);
    t.c.resume();
    t.c.resume(); // ignored
    expect(t.s.status, SessionStatus.recording);
    t.c.stop();
    t.c.stop(); // ignored
    expect(t.s.status, SessionStatus.saving);

    await Future.wait([t.c.save(), t.c.save()]);
    final repo = t.container.read(activityRepositoryProvider);
    expect(await repo.count(), 1);
  });

  test('cancel while recording leaves nothing in history', () async {
    final t = _Setup(simulated: false);
    addTearDown(t.dispose);
    t.c.prepare(ActivityType.run, ActivityEnvironment.outdoor);
    await t.c.startRecording();
    await Future<void>.delayed(Duration.zero);
    t.c.discard();
    expect(t.s.status, SessionStatus.idle);
    expect(await t.container.read(activityRepositoryProvider).count(), 0);
  });

  test('discarding from the summary does not store anything', () async {
    final t = _Setup(simulated: false);
    addTearDown(t.dispose);
    t.c.prepare(ActivityType.run, ActivityEnvironment.indoor);
    await t.c.startRecording();
    t.clock.advance(const Duration(seconds: 30));
    t.c.stop();
    t.c.discard();
    expect(t.s.status, SessionStatus.idle);
    expect(await t.container.read(activityRepositoryProvider).count(), 0);
  });

  test('failed save keeps data and a retry succeeds (BR-AL-06)', () async {
    final t = _Setup(simulated: false, flaky: true);
    addTearDown(t.dispose);
    t.c.prepare(ActivityType.run, ActivityEnvironment.indoor);
    await t.c.startRecording();
    t.clock.advance(const Duration(minutes: 2));
    t.c.stop();

    await t.c.save();
    expect(t.s.saveFailed, isTrue);
    expect(t.s.status, SessionStatus.saving);
    expect(t.s.metrics!.totalMs, 120000);
    expect(t.s.savedId, isNull);

    await t.c.save(); // retry
    expect(t.s.saveFailed, isFalse);
    expect(t.s.status, SessionStatus.completed);
    expect(await t.container.read(activityRepositoryProvider).count(), 1);
  });
}
