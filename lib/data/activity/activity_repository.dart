import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/model/tracking_types.dart';
import '../local/app_database.dart';
import 'activity_record.dart';

/// Reads and writes activities. Local first: no network, no Firebase (ADR-002, ADR-006).
class ActivityRepository {
  ActivityRepository(this._db);

  final AppDatabase _db;

  static const _batchSize = 500;

  /// Saves the activity and all its points in one transaction, points in batches, so a failure
  /// leaves nothing half-written (BR-AL-06: the caller keeps the data and may retry).
  Future<void> save(
    ActivityRecord record,
    List<TrackPoint> points, {
    DateTime? now,
    String? appVersion,
  }) {
    final stamp = (now ?? DateTime.now()).toUtc();
    return _db.transaction(() async {
      await _db
          .into(_db.activities)
          .insert(
            ActivitiesCompanion.insert(
              id: record.id,
              type: record.type.name,
              environment: record.environment.name,
              startedAtUtc: record.startedAtUtc,
              endedAtUtc: record.endedAtUtc,
              tzOffsetMin: record.tzOffsetMin,
              totalTimeMs: record.totalTimeMs,
              movingTimeMs: record.movingTimeMs,
              pausedTimeMs: record.pausedTimeMs,
              distanceM: Value(record.distanceM),
              name: Value(record.name),
              note: Value(record.note),
              appVersion: Value(appVersion),
              createdAt: stamp,
              updatedAt: stamp,
            ),
          );
      for (var i = 0; i < points.length; i += _batchSize) {
        final chunk = points.sublist(
          i,
          i + _batchSize > points.length ? points.length : i + _batchSize,
        );
        await _db.batch((b) {
          b.insertAll(_db.trackPoints, [
            for (final p in chunk)
              TrackPointsCompanion.insert(
                sessionId: record.id,
                seq: p.seq,
                tsUtc: p.sample.tsUtc,
                monoMs: p.sample.monoMs,
                lat: p.sample.lat,
                lon: p.sample.lon,
                hAccM: p.sample.horizontalAccuracyM,
                altM: Value(p.sample.altitudeM),
                speedMps: Value(p.sample.speedMps),
                segmentId: p.segmentId,
                flags: p.flags,
              ),
          ]);
        });
      }
    });
  }

  /// Newest first. [limit]/[offset] give local paging (FR-M04-04).
  Future<List<ActivityRecord>> list({int limit = 20, int offset = 0}) async {
    final rows =
        await (_db.select(_db.activities)
              ..orderBy([(t) => OrderingTerm.desc(t.startedAtUtc)])
              ..limit(limit, offset: offset))
            .get();
    return rows.map(_toRecord).toList();
  }

  Future<int> count() async {
    final c = _db.activities.id.count();
    final row = await (_db.selectOnly(
      _db.activities,
    )..addColumns([c])).getSingle();
    return row.read(c) ?? 0;
  }

  Future<ActivityRecord?> get(String id) async {
    final row = await (_db.select(
      _db.activities,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _toRecord(row);
  }

  Future<List<TrackPoint>> points(String id) async {
    final rows =
        await (_db.select(_db.trackPoints)
              ..where((t) => t.sessionId.equals(id))
              ..orderBy([(t) => OrderingTerm.asc(t.seq)]))
            .get();
    return [
      for (final r in rows)
        TrackPoint(
          seq: r.seq,
          segmentId: r.segmentId,
          flags: r.flags,
          sample: LocationSample(
            tsUtc: r.tsUtc,
            monoMs: r.monoMs,
            lat: r.lat,
            lon: r.lon,
            horizontalAccuracyM: r.hAccM,
            altitudeM: r.altM,
            speedMps: r.speedMps,
          ),
        ),
    ];
  }

  /// Updates name and note. Blank text clears the field.
  Future<void> rename(String id, {String? name, String? note, DateTime? now}) {
    String? clean(String? v) =>
        (v == null || v.trim().isEmpty) ? null : v.trim();
    return (_db.update(_db.activities)..where((t) => t.id.equals(id))).write(
      ActivitiesCompanion(
        name: Value(clean(name)),
        note: Value(clean(note)),
        updatedAt: Value((now ?? DateTime.now()).toUtc()),
      ),
    );
  }

  /// Permanent delete (no trash, per the confirmed rule). Points go with it via cascade.
  Future<void> delete(String id) async {
    await (_db.delete(_db.activities)..where((t) => t.id.equals(id))).go();
  }

  /// Totals for activities that started in `[fromUtc, toUtc)` (both optional).
  Future<ActivityStats> stats({DateTime? fromUtc, DateTime? toUtc}) async {
    final q = _db.select(_db.activities);
    q.where((t) {
      var cond = const Constant(true);
      Expression<bool> c = cond;
      if (fromUtc != null) c = c & t.startedAtUtc.isBiggerOrEqualValue(fromUtc);
      if (toUtc != null) c = c & t.startedAtUtc.isSmallerThanValue(toUtc);
      return c;
    });
    final rows = await q.get();
    double? dist;
    var moving = 0;
    for (final r in rows) {
      final d = r.distanceM;
      if (d != null) dist = (dist ?? 0) + d;
      moving += r.movingTimeMs;
    }
    return ActivityStats(
      count: rows.length,
      totalDistanceM: dist,
      totalMovingTimeMs: moving,
    );
  }

  ActivityRecord _toRecord(ActivityRow r) => ActivityRecord(
    id: r.id,
    type: ActivityType.values.firstWhere(
      (t) => t.name == r.type,
      orElse: () => ActivityType.run,
    ),
    environment: ActivityEnvironment.values.firstWhere(
      (e) => e.name == r.environment,
      orElse: () => ActivityEnvironment.outdoor,
    ),
    startedAtUtc: r.startedAtUtc,
    endedAtUtc: r.endedAtUtc,
    tzOffsetMin: r.tzOffsetMin,
    totalTimeMs: r.totalTimeMs,
    movingTimeMs: r.movingTimeMs,
    pausedTimeMs: r.pausedTimeMs,
    distanceM: r.distanceM,
    name: r.name,
    note: r.note,
  );
}

final activityRepositoryProvider = Provider<ActivityRepository>(
  (ref) => ActivityRepository(ref.watch(databaseProvider)),
);
