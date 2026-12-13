import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sport_running/data/activity/activity_record.dart';
import 'package:sport_running/data/activity/activity_repository.dart';
import 'package:sport_running/data/local/app_database.dart';
import 'package:sport_running/features/tracking/domain/tracking_types.dart';

import '../../../fixtures/sample_routes.dart';

ActivityRecord rec(
  String id, {
  DateTime? start,
  double? distanceM = 1000,
  int moving = 600000,
  String? name,
}) {
  final s = start ?? DateTime.utc(2026, 1, 1, 6);
  return ActivityRecord(
    id: id,
    type: ActivityType.run,
    environment: ActivityEnvironment.outdoor,
    startedAtUtc: s,
    endedAtUtc: s.add(Duration(milliseconds: moving)),
    tzOffsetMin: 420,
    totalTimeMs: moving + 30000,
    movingTimeMs: moving,
    pausedTimeMs: 30000,
    distanceM: distanceM,
    name: name,
  );
}

List<TrackPoint> pts(int n) => [
  for (final (i, s) in northRoute(count: n).indexed)
    TrackPoint(seq: i, sample: s, segmentId: 0),
];

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late ActivityRepository repo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = ActivityRepository(db);
  });
  tearDown(() => db.close());

  test('save then read back record and points in order', () async {
    await repo.save(rec('a'), pts(5));
    final got = await repo.get('a');
    expect(got!.totalTimeMs, 630000);
    expect(got.movingTimeMs, 600000);
    expect(got.distanceM, 1000);
    final points = await repo.points('a');
    expect(points.map((p) => p.seq), [0, 1, 2, 3, 4]);
    expect(points.first.sample.lat, 10.0);
    expect(points.last.sample.lat, closeTo(10.0004, 1e-9));
  });

  test('null distance stays null (not 0)', () async {
    await repo.save(rec('i', distanceM: null), const []);
    expect((await repo.get('i'))!.distanceM, isNull);
    expect((await repo.get('i'))!.avgPaceSecPerKm, isNull);
  });

  test('avg pace: 1000 m in 600 s moving = 600 s/km', () async {
    await repo.save(rec('p'), const []);
    expect((await repo.get('p'))!.avgPaceSecPerKm, 600);
    expect((await repo.get('p'))!.avgSpeedMps, closeTo(1.6667, 0.001));
  });

  test('list is newest first with paging', () async {
    for (var i = 0; i < 5; i++) {
      await repo.save(
        rec('r$i', start: DateTime.utc(2026, 1, 1 + i)),
        const [],
      );
    }
    expect((await repo.list(limit: 2)).map((r) => r.id), ['r4', 'r3']);
    expect((await repo.list(limit: 2, offset: 2)).map((r) => r.id), [
      'r2',
      'r1',
    ]);
    expect(await repo.count(), 5);
  });

  test('a failing insert rolls back the whole save', () async {
    await repo.save(rec('dup'), pts(3));
    // Same id again: the activity insert violates the primary key.
    await expectLater(repo.save(rec('dup'), pts(3)), throwsA(anything));
    expect((await repo.points('dup')).length, 3);
    expect(await repo.count(), 1);
  });

  test('points failing mid-save leave no activity behind', () async {
    final bad = [
      TrackPoint(seq: 0, sample: northRoute(count: 1).first, segmentId: 0),
      TrackPoint(seq: 0, sample: northRoute(count: 1).first, segmentId: 0),
    ];
    await expectLater(repo.save(rec('half'), bad), throwsA(anything));
    expect(await repo.get('half'), isNull);
  });

  test('rename sets and clears name and note; blank clears', () async {
    await repo.save(rec('n'), const []);
    await repo.rename('n', name: '  Morning loop ', note: 'felt good');
    var got = (await repo.get('n'))!;
    expect((got.name, got.note), ('Morning loop', 'felt good'));
    await repo.rename('n', name: '   ', note: null);
    got = (await repo.get('n'))!;
    expect((got.name, got.note), (null, null));
  });

  test('delete removes the activity and its points', () async {
    await repo.save(rec('d'), pts(4));
    await repo.delete('d');
    expect(await repo.get('d'), isNull);
    expect(await repo.points('d'), isEmpty);
  });

  test(
    'stats sum distance and moving time; null distance adds nothing',
    () async {
      await repo.save(rec('s1', start: DateTime.utc(2026, 1, 1)), const []);
      await repo.save(
        rec(
          's2',
          start: DateTime.utc(2026, 1, 2),
          distanceM: 2500,
          moving: 900000,
        ),
        const [],
      );
      await repo.save(
        rec(
          's3',
          start: DateTime.utc(2026, 1, 3),
          distanceM: null,
          moving: 60000,
        ),
        const [],
      );
      final all = await repo.stats();
      expect(all.count, 3);
      expect(all.totalDistanceM, 3500);
      expect(all.totalMovingTimeMs, 600000 + 900000 + 60000);
      final some = await repo.stats(
        fromUtc: DateTime.utc(2026, 1, 2),
        toUtc: DateTime.utc(2026, 1, 3),
      );
      expect(some.count, 1);
      expect(some.totalDistanceM, 2500);
    },
  );

  test('stats of an indoor-only range has no distance (null, not 0)', () async {
    await repo.save(
      rec('i1', start: DateTime.utc(2026, 2, 1), distanceM: null),
      const [],
    );
    await repo.save(
      rec('i2', start: DateTime.utc(2026, 2, 2), distanceM: null),
      const [],
    );
    final s = await repo.stats();
    expect(s.count, 2);
    expect(s.totalDistanceM, isNull);
  });

  test('stats on empty database: no distance is null, not zero', () async {
    final s = await repo.stats();
    expect((s.count, s.totalDistanceM, s.totalMovingTimeMs), (0, null, 0));
  });

  test('writes 20,000 points and reads them back (S-09 sized data)', () async {
    final big = [
      for (var i = 0; i < 20000; i++)
        TrackPoint(
          seq: i,
          segmentId: 0,
          sample: LocationSample(
            tsUtc: DateTime.utc(2026, 1, 1).add(Duration(seconds: i)),
            monoMs: i * 1000,
            lat: 10 + i * 0.00001,
            lon: 106,
            horizontalAccuracyM: 5,
          ),
        ),
    ];
    final sw = Stopwatch()..start();
    await repo.save(rec('big'), big);
    final saved = sw.elapsedMilliseconds;
    final back = await repo.points('big');
    expect(back.length, 20000);
    expect(back.last.seq, 19999);
    // Not a pass criterion (no approved threshold); printed so the number is visible.
    // ignore: avoid_print
    print('20000 points saved in ${saved}ms (in-memory, desktop VM)');
  });

  test(
    'migration from schema v1 keeps settings and adds activity tables',
    () async {
      final raw = NativeDatabase.memory(
        setup: (d) {
          d.execute(
            'CREATE TABLE app_settings (key TEXT NOT NULL PRIMARY KEY, value TEXT NOT NULL)',
          );
          d.execute("INSERT INTO app_settings VALUES ('theme_mode','dark')");
          d.execute('PRAGMA user_version = 1');
        },
      );
      final upgraded = AppDatabase.forTesting(raw);
      addTearDown(upgraded.close);
      expect(await upgraded.readSetting('theme_mode'), 'dark');
      final r = ActivityRepository(upgraded);
      await r.save(rec('m'), pts(2));
      expect((await r.get('m'))!.id, 'm');
      expect((await r.points('m')).length, 2);
    },
  );

  test('deleteAllUserData removes activities, points and settings', () async {
    await repo.save(rec('a1'), [
      TrackPoint(
        seq: 0,
        sample: LocationSample(
          tsUtc: DateTime.utc(2026, 1, 1),
          monoMs: 0,
          lat: 10,
          lon: 106,
          horizontalAccuracyM: 5,
        ),
        segmentId: 0,
        flags: PointFlags.none,
      ),
    ]);
    await db.writeSetting('profile_weight_kg', '70');
    await db.deleteAllUserData();
    expect(await repo.count(), 0);
    expect(await repo.points('a1'), isEmpty);
    expect(await db.readSetting('profile_weight_kg'), isNull);
  });
}
