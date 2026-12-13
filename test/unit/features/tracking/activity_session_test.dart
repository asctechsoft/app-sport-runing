import 'package:flutter_test/flutter_test.dart';
import 'package:sport_running/features/tracking/domain/activity_session.dart';
import 'package:sport_running/features/tracking/domain/geo.dart';
import 'package:sport_running/features/tracking/domain/tracking_config.dart';
import 'package:sport_running/features/tracking/domain/tracking_types.dart';

import '../../../fixtures/sample_routes.dart';

final _now = DateTime.utc(2026, 1, 1, 6);

ActivitySession outdoor([TrackingConfig c = const TrackingConfig()]) =>
    ActivitySession(
      type: ActivityType.run,
      environment: ActivityEnvironment.outdoor,
      config: c,
    );

ActivitySession indoor() => ActivitySession(
  type: ActivityType.run,
  environment: ActivityEnvironment.indoor,
);

void main() {
  group('geo', () {
    test('0.0001 degree of latitude is about 11.12 m', () {
      expect(
        haversineMeters(10, 106, 10.0001, 106),
        closeTo(metersPerStep, 0.001),
      );
    });

    test('same point is 0 m', () {
      expect(haversineMeters(10, 106, 10, 106), 0);
    });
  });

  group('state machine', () {
    test('valid path ready -> recording -> paused -> recording -> saving -> completed', () {
      final s = outdoor();
      expect(s.status, SessionStatus.ready);
      s.start(nowUtc: _now, monoMs: 0);
      expect(s.status, SessionStatus.recording);
      s.pause(1000);
      expect(s.status, SessionStatus.paused);
      s.resume(2000);
      expect(s.status, SessionStatus.recording);
      s.stop(nowUtc: _now, monoMs: 3000);
      expect(s.status, SessionStatus.saving);
      s.markSaved();
      expect(s.status, SessionStatus.completed);
    });

    test('invalid commands throw and keep the state', () {
      final s = outdoor();
      expect(() => s.pause(0), throwsA(isA<InvalidSessionTransition>()));
      expect(() => s.resume(0), throwsA(isA<InvalidSessionTransition>()));
      expect(
        () => s.stop(nowUtc: _now, monoMs: 0),
        throwsA(isA<InvalidSessionTransition>()),
      );
      expect(s.status, SessionStatus.ready);
      s.start(nowUtc: _now, monoMs: 0);
      expect(
        () => s.start(nowUtc: _now, monoMs: 1),
        throwsA(isA<InvalidSessionTransition>()),
      );
      expect(() => s.resume(5), throwsA(isA<InvalidSessionTransition>()));
      s.pause(10);
      expect(() => s.pause(11), throwsA(isA<InvalidSessionTransition>()));
      expect(s.status, SessionStatus.paused);
    });

    test(
      'stop from paused is allowed and counts the pause up to the stop time',
      () {
        final s = outdoor()..start(nowUtc: _now, monoMs: 0);
        s.pause(10000);
        s.stop(nowUtc: _now, monoMs: 25000);
        final m = s.metrics(999999);
        expect(m.totalMs, 25000);
        expect(m.pausedMs, 15000);
        expect(m.movingMs, 10000);
      },
    );

    test('cancel works from ready, recording and paused; not after saving', () {
      final a = outdoor()..cancel();
      expect(a.status, SessionStatus.cancelled);
      final b = outdoor()..start(nowUtc: _now, monoMs: 0);
      b.cancel();
      expect(b.status, SessionStatus.cancelled);
      final c = outdoor()..start(nowUtc: _now, monoMs: 0);
      c.pause(5);
      c.cancel();
      expect(c.status, SessionStatus.cancelled);
      final d = outdoor()..start(nowUtc: _now, monoMs: 0);
      d.stop(nowUtc: _now, monoMs: 10);
      expect(d.cancel, throwsA(isA<InvalidSessionTransition>()));
      d.markSaved();
      expect(d.cancel, throwsA(isA<InvalidSessionTransition>()));
    });

    test(
      'failed save keeps the session in saving so it can be retried (BR-AL-06)',
      () {
        final s = outdoor()..start(nowUtc: _now, monoMs: 0);
        s.stop(nowUtc: _now, monoMs: 100);
        s.markSaveFailed();
        expect(s.status, SessionStatus.saving);
        s.markSaved();
        expect(s.status, SessionStatus.completed);
      },
    );
  });

  group('three kinds of time (BR-DM-02)', () {
    test('150 s total, 30 s paused -> 120 s moving', () {
      final s = outdoor()..start(nowUtc: _now, monoMs: 0);
      s.pause(60000);
      s.resume(90000);
      s.stop(nowUtc: _now, monoMs: 150000);
      final m = s.metrics(0);
      expect((m.totalMs, m.pausedMs, m.movingMs), (150000, 30000, 120000));
    });

    test('while paused, total keeps growing and moving does not', () {
      final s = outdoor()..start(nowUtc: _now, monoMs: 0);
      s.pause(20000);
      final m = s.metrics(50000);
      expect((m.totalMs, m.pausedMs, m.movingMs), (50000, 30000, 20000));
    });

    test('multiple pauses add up', () {
      final s = outdoor()..start(nowUtc: _now, monoMs: 0);
      s.pause(10000);
      s.resume(15000);
      s.pause(20000);
      s.resume(30000);
      final m = s.metrics(40000);
      expect((m.totalMs, m.pausedMs, m.movingMs), (40000, 15000, 25000));
    });
  });

  group('distance, pace, speed', () {
    test('three northward steps give 3 x 11.12 m', () {
      final s = outdoor()..start(nowUtc: _now, monoMs: 0);
      for (final p in northRoute(count: 4)) {
        s.addSample(p);
      }
      expect(s.metrics(3000).distanceM, closeTo(3 * metersPerStep, 0.05));
    });

    test('pace uses moving time: 33.358 m in 100 s moving = 2997.8 s/km', () {
      final s = outdoor()..start(nowUtc: _now, monoMs: 0);
      for (final p in northRoute(count: 4)) {
        s.addSample(p);
      }
      s.pause(20000);
      s.resume(50000); // 30 s paused
      s.stop(nowUtc: _now, monoMs: 130000); // 130 s total -> 100 s moving
      final m = s.metrics(0);
      expect(m.movingMs, 100000);
      // 100 s / 0.033358 km = 2997.8 s/km (calculated by hand)
      expect(m.avgPaceSecPerKm, closeTo(2997.8, 1));
      expect(m.avgSpeedMps, closeTo(0.33358, 0.001));
    });

    test('no distance yet -> null metrics, never 0 (BR-DM-04/06)', () {
      final s = outdoor()..start(nowUtc: _now, monoMs: 0);
      final m = s.metrics(30000);
      expect(m.distanceM, isNull);
      expect(m.avgPaceSecPerKm, isNull);
      expect(m.avgSpeedMps, isNull);
    });

    test('a single sample gives no distance', () {
      final s = outdoor()..start(nowUtc: _now, monoMs: 0);
      s.addSample(northRoute(count: 1).first);
      expect(s.metrics(1000).distanceM, isNull);
    });

    test('indoor sessions never have distance and ignore GPS samples', () {
      final s = indoor()..start(nowUtc: _now, monoMs: 0);
      expect(s.addSample(northRoute(count: 1).first), isNull);
      expect(s.metrics(60000).distanceM, isNull);
    });

    test('distance does not grow while paused (BR-AL-04)', () {
      final s = outdoor()..start(nowUtc: _now, monoMs: 0);
      final route = northRoute(count: 6);
      for (final p in route.take(3)) {
        s.addSample(p);
      }
      s.pause(9000);
      for (final p in route.skip(3)) {
        expect(s.addSample(p), isNull);
      }
      expect(s.metrics(6000).distanceM, closeTo(2 * metersPerStep, 0.05));
    });

    test(
      'after resume the first sample is a new reference: no jump distance',
      () {
        final s = outdoor()..start(nowUtc: _now, monoMs: 0);
        final route = northRoute(count: 10);
        s.addSample(route[0]);
        s.addSample(route[1]);
        s.pause(2000);
        s.resume(7000);
        s.addSample(route[7]); // 5 steps away, must not be counted
        s.addSample(route[8]);
        expect(s.metrics(9000).distanceM, closeTo(2 * metersPerStep, 0.05));
      },
    );
  });

  group('GPS quality', () {
    test('inaccurate samples are stored as rejected and not counted', () {
      final s = outdoor()..start(nowUtc: _now, monoMs: 0);
      final good = northRoute(count: 3);
      s.addSample(good[0]);
      final bad = northRoute(count: 2, startMono: 1000, accuracy: 120)[1];
      final stored = s.addSample(bad)!;
      expect(stored.isRejected, isTrue);
      s.addSample(good[2]);
      // good[0] -> good[2] is 2 steps
      expect(s.metrics(3000).distanceM, closeTo(2 * metersPerStep, 0.05));
    });

    test('an impossible jump is rejected', () {
      final s = outdoor()..start(nowUtc: _now, monoMs: 0);
      s.addSample(northRoute(count: 1).first);
      // 0.05 degree = 5.5 km in 1 s
      final jump = LocationSample(
        tsUtc: _now,
        monoMs: 1000,
        lat: 10.05,
        lon: 106,
        horizontalAccuracyM: 5,
      );
      expect(s.addSample(jump)!.isRejected, isTrue);
      expect(s.metrics(2000).distanceM, isNull);
    });

    test('a duplicate or out-of-order timestamp is rejected, not counted', () {
      final s = outdoor()..start(nowUtc: _now, monoMs: 0);
      final r = northRoute(count: 3);
      s.addSample(r[0]);
      s.addSample(r[1]); // 4000 ms
      final repeat = LocationSample(
        tsUtc: r[1].tsUtc,
        monoMs: r[1].monoMs, // same instant, different place
        lat: r[2].lat,
        lon: r[2].lon,
        horizontalAccuracyM: 5,
      );
      expect(s.addSample(repeat)!.isRejected, isTrue);
      expect(s.metrics(5000).distanceM, closeTo(metersPerStep, 0.05));
    });

    test(
      'a bad first fix recovers after the gap threshold as a new segment',
      () {
        final s = outdoor()..start(nowUtc: _now, monoMs: 0);
        // First accepted fix is 5.5 km off; real positions follow.
        s.addSample(
          LocationSample(
            tsUtc: _now,
            monoMs: 0,
            lat: 10.05,
            lon: 106,
            horizontalAccuracyM: 5,
          ),
        );
        final real = northRoute(count: 4, everyMs: 4000, startMono: 4000);
        expect(s.addSample(real[0])!.isRejected, isTrue); // 5.5 km in 4 s
        expect(s.addSample(real[1])!.isRejected, isTrue); // 8 s since anchor
        final third = s.addSample(
          real[2],
        )!; // 12 s since anchor: gap, new segment
        expect(third.isRejected, isFalse);
        expect(third.startsAfterGap, isTrue);
        s.addSample(real[3]);
        expect(s.metrics(20000).distanceM, closeTo(metersPerStep, 0.05));
      },
    );

    test(
      'isShort() without an argument uses the stop time of a finished session',
      () {
        final s = indoor()..start(nowUtc: _now, monoMs: 1000);
        s.stop(nowUtc: _now, monoMs: 1000 + 59999);
        expect(s.isShort(), isTrue);
        final t = indoor()..start(nowUtc: _now, monoMs: 1000);
        t.stop(nowUtc: _now, monoMs: 1000 + 60000);
        expect(t.isShort(), isFalse);
      },
    );

    test(
      'GPS loss keeps time, marks a gap, and does not interpolate (spec rule)',
      () {
        final s = outdoor()..start(nowUtc: _now, monoMs: 0);
        final a = northRoute(count: 2); // t=0,1000
        s.addSample(a[0]);
        s.addSample(a[1]);
        // silence for 29 s, then a reading 5 steps further north at t=30000
        final back = LocationSample(
          tsUtc: _now,
          monoMs: 30000,
          lat: 10.006,
          lon: 106,
          horizontalAccuracyM: 5,
        );
        final p = s.addSample(back)!;
        expect(p.startsAfterGap, isTrue);
        expect(p.segmentId, 1);
        expect(s.hasGaps, isTrue);
        final m = s.metrics(30000);
        expect(m.totalMs, 30000); // clock kept running
        expect(
          m.distanceM,
          closeTo(metersPerStep, 0.05),
        ); // only the first step
      },
    );
  });

  group('short activity warning (60 s / 100 m)', () {
    test('under 60 s warns', () {
      final s = indoor()..start(nowUtc: _now, monoMs: 0);
      expect(s.isShort(59999), isTrue);
      expect(s.isShort(60000), isFalse);
    });

    test('outdoor under 100 m warns even if long; 100 m or more does not', () {
      final s = outdoor()..start(nowUtc: _now, monoMs: 0);
      expect(s.isShort(120000), isTrue); // no distance at all
      for (final p in northRoute(count: 11)) {
        s.addSample(p);
      } // 10 steps = 111.19 m
      expect(s.isShort(120000), isFalse);
    });

    test('thresholds are configurable', () {
      final s = outdoor(const TrackingConfig(shortOutdoorDistanceM: 500))
        ..start(nowUtc: _now, monoMs: 0);
      for (final p in northRoute(count: 11)) {
        s.addSample(p);
      }
      expect(s.isShort(120000), isTrue); // 111 m < 500 m
    });
  });
}
