import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

/// Local SQLite store for spike data. Raw coordinates stay on the device; reports never contain them.
class SpikeStore {
  SpikeStore._(this.db);

  final Database db;

  static Future<SpikeStore> open() async {
    final path = p.join(await getDatabasesPath(), 'gps_spike.db');
    final db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, v) async {
        await db.execute(
          'CREATE TABLE runs(id INTEGER PRIMARY KEY AUTOINCREMENT, label TEXT, profile TEXT, '
          'interval_ms INTEGER, distance_filter_m INTEGER, batch INTEGER, start_ms INTEGER, '
          'end_ms INTEGER, battery_start INTEGER, battery_end INTEGER, notes TEXT)',
        );
        await db.execute(
          'CREATE TABLE points(run_id INTEGER, ts_ms INTEGER, lat REAL, lon REAL, acc REAL)',
        );
        await db.execute(
          'CREATE INDEX idx_points_run ON points(run_id, ts_ms)',
        );
        await db.execute(
          'CREATE TABLE heartbeats(run_id INTEGER, ts_ms INTEGER, received INTEGER, battery INTEGER)',
        );
        await db.execute(
          'CREATE TABLE events(run_id INTEGER, ts_ms INTEGER, kind TEXT, note TEXT)',
        );
      },
    );
    return SpikeStore._(db);
  }

  Future<int> createRun({
    required String label,
    required String profile,
    required int intervalMs,
    required int distanceFilterM,
    required int batch,
    required int startMs,
    required int? battery,
  }) => db.insert('runs', {
    'label': label,
    'profile': profile,
    'interval_ms': intervalMs,
    'distance_filter_m': distanceFilterM,
    'batch': batch,
    'start_ms': startMs,
    'battery_start': battery,
  });

  Future<void> insertPoints(
    int runId,
    List<({int ts, double lat, double lon, double acc})> pts,
  ) async {
    if (pts.isEmpty) return;
    await db.transaction((txn) async {
      final b = txn.batch();
      for (final x in pts) {
        b.insert('points', {
          'run_id': runId,
          'ts_ms': x.ts,
          'lat': x.lat,
          'lon': x.lon,
          'acc': x.acc,
        });
      }
      await b.commit(noResult: true);
    });
  }

  Future<void> heartbeat(int runId, int ts, int received, int? battery) =>
      db.insert('heartbeats', {
        'run_id': runId,
        'ts_ms': ts,
        'received': received,
        'battery': battery,
      });

  Future<void> event(int runId, int ts, String kind, [String? note]) =>
      db.insert('events', {
        'run_id': runId,
        'ts_ms': ts,
        'kind': kind,
        'note': note,
      });

  Future<void> finishRun(int runId, int endMs, int? battery) => db.update(
    'runs',
    {'end_ms': endMs, 'battery_end': battery},
    where: 'id = ?',
    whereArgs: [runId],
  );

  Future<List<Map<String, Object?>>> unfinishedRuns() =>
      db.query('runs', where: 'end_ms IS NULL', orderBy: 'id DESC');

  Future<List<Map<String, Object?>>> runs() =>
      db.query('runs', orderBy: 'id DESC', limit: 30);

  Future<List<int>> pointTimes(int runId) async {
    final rows = await db.query(
      'points',
      columns: ['ts_ms'],
      where: 'run_id = ?',
      whereArgs: [runId],
      orderBy: 'ts_ms ASC',
    );
    return [for (final r in rows) r['ts_ms']! as int];
  }

  Future<Map<String, Object?>?> lastHeartbeat(int runId) async {
    final rows = await db.query(
      'heartbeats',
      where: 'run_id = ?',
      whereArgs: [runId],
      orderBy: 'ts_ms DESC',
      limit: 1,
    );
    return rows.isEmpty ? null : rows.first;
  }

  Future<List<Map<String, Object?>>> events(int runId) => db.query(
    'events',
    where: 'run_id = ?',
    whereArgs: [runId],
    orderBy: 'ts_ms ASC',
  );
}
