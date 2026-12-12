import 'package:flutter_test/flutter_test.dart';
import 'package:gps_spike/stats.dart';

void main() {
  test('perfect 1 Hz run: full coverage, 1 s max gap, no long gaps', () {
    final t = [for (var i = 1; i <= 60; i++) i * 1000];
    final s = computeStats(
      timestampsMs: t,
      startMs: 0,
      endMs: 60000,
      intervalMs: 1000,
    );
    expect(s.points, 60);
    expect(s.expectedPoints, 60);
    expect(s.coverage, 1.0);
    expect(s.maxGapMs, 1000);
    expect(s.gapsOverThreshold, 0);
  });

  test('a 20 s hole in a 1 Hz run is the max gap and one long gap', () {
    // fixes at 1..10 s, then silence, then 31..40 s; run ends at 40 s
    final t = [
      for (var i = 1; i <= 10; i++) i * 1000,
      for (var i = 31; i <= 40; i++) i * 1000,
    ];
    final s = computeStats(
      timestampsMs: t,
      startMs: 0,
      endMs: 40000,
      intervalMs: 1000,
    );
    expect(s.maxGapMs, 21000);
    expect(s.gapsOverThreshold, 1);
    expect(s.points, 20);
    expect(s.coverage, 0.5);
  });

  test('silent start and silent end count as gaps', () {
    final s = computeStats(
      timestampsMs: [30000],
      startMs: 0,
      endMs: 100000,
      intervalMs: 1000,
    );
    expect(s.maxGapMs, 70000);
    expect(s.gapsOverThreshold, 2);
  });

  test('no fixes at all: whole run is one gap, zero coverage', () {
    final s = computeStats(
      timestampsMs: const [],
      startMs: 0,
      endMs: 60000,
      intervalMs: 1000,
    );
    expect(s.points, 0);
    expect(s.maxGapMs, 60000);
    expect(s.coverage, 0);
  });

  test('zero interval gives no expectation (coverage null)', () {
    final s = computeStats(
      timestampsMs: const [1],
      startMs: 0,
      endMs: 10,
      intervalMs: 0,
    );
    expect(s.coverage, isNull);
  });
}
