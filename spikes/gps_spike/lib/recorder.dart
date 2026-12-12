import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:battery_plus/battery_plus.dart';
import 'package:geolocator/geolocator.dart';
import 'package:path_provider/path_provider.dart';

import 'stats.dart';
import 'store.dart';

/// Sampling profiles under test (S-02 compares at least two). Values are proposals.
class Profile {
  const Profile(this.name, this.intervalMs, this.distanceFilterM);

  final String name;
  final int intervalMs;
  final int distanceFilterM;

  static const all = [
    Profile('A fixed 1 s / 0 m', 1000, 0),
    Profile('B 3 s / 5 m', 3000, 5),
    Profile('C 5 s / 10 m', 5000, 10),
  ];
}

class RecorderStatus {
  const RecorderStatus({
    this.running = false,
    this.received = 0,
    this.durable = 0,
    this.lastFixMs,
    this.startMs,
    this.battery,
    this.error,
  });

  final bool running;
  final int received;
  final int durable;
  final int? lastFixMs;
  final int? startMs;
  final int? battery;
  final String? error;
}

/// Records fixes through geolocator's foreground service, writing batches to SQLite.
/// Independent of network and maps. Takes a heartbeat every 5 s so that after a kill the number
/// of fixes received but never made durable can be estimated (S-06).
class SpikeRecorder {
  SpikeRecorder(this.store);

  final SpikeStore store;
  final Battery _battery = Battery();
  final _status = StreamController<RecorderStatus>.broadcast();
  Stream<RecorderStatus> get status => _status.stream;
  RecorderStatus current = const RecorderStatus();

  StreamSubscription<Position>? _sub;
  Timer? _heartbeat;
  int? _runId;
  int _batch = 10;
  final List<({int ts, double lat, double lon, double acc})> _buffer = [];

  int _nowMs() => DateTime.now().millisecondsSinceEpoch;

  Future<int?> _battLevel() async {
    try {
      return await _battery.batteryLevel;
    } on Object {
      return null;
    }
  }

  void _emit(RecorderStatus s) {
    current = s;
    _status.add(s);
  }

  Future<String?> _ensurePermission() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      return 'Location service is off';
    }
    var p = await Geolocator.checkPermission();
    if (p == LocationPermission.denied) {
      p = await Geolocator.requestPermission();
    }
    if (p == LocationPermission.denied ||
        p == LocationPermission.deniedForever) {
      return 'Location permission $p';
    }
    return null;
  }

  Future<void> start({
    required String label,
    required Profile profile,
    required int batch,
  }) async {
    if (current.running) return;
    final err = await _ensurePermission();
    if (err != null) {
      _emit(RecorderStatus(error: err));
      return;
    }
    _batch = batch;
    final startMs = _nowMs();
    final battery = await _battLevel();
    _runId = await store.createRun(
      label: label,
      profile: profile.name,
      intervalMs: profile.intervalMs,
      distanceFilterM: profile.distanceFilterM,
      batch: batch,
      startMs: startMs,
      battery: battery,
    );
    await store.event(_runId!, startMs, 'start');
    var received = 0;
    var durable = 0;
    _emit(RecorderStatus(running: true, startMs: startMs, battery: battery));

    final settings = AndroidSettings(
      accuracy: LocationAccuracy.best,
      distanceFilter: profile.distanceFilterM,
      intervalDuration: Duration(milliseconds: profile.intervalMs),
      foregroundNotificationConfig: const ForegroundNotificationConfig(
        notificationTitle: 'GPS spike recording',
        notificationText: 'Measurement run in progress',
        enableWakeLock: true,
        setOngoing: true,
      ),
    );
    _sub = Geolocator.getPositionStream(locationSettings: settings).listen(
      (pos) async {
        received++;
        final ts = pos.timestamp.millisecondsSinceEpoch;
        _buffer.add((
          ts: ts,
          lat: pos.latitude,
          lon: pos.longitude,
          acc: pos.accuracy,
        ));
        if (_buffer.length >= _batch) {
          final chunk = List.of(_buffer);
          _buffer.clear();
          await store.insertPoints(_runId!, chunk);
          durable += chunk.length;
        }
        _emit(
          RecorderStatus(
            running: true,
            received: received,
            durable: durable,
            lastFixMs: ts,
            startMs: startMs,
            battery: current.battery,
          ),
        );
      },
      onError: (Object e) async {
        await store.event(
          _runId!,
          _nowMs(),
          'stream_error',
          e.runtimeType.toString(),
        );
        _emit(
          RecorderStatus(running: true, error: e.toString(), startMs: startMs),
        );
      },
    );
    _heartbeat = Timer.periodic(const Duration(seconds: 5), (_) async {
      final b = await _battLevel();
      await store.heartbeat(_runId!, _nowMs(), received, b);
      _emit(
        RecorderStatus(
          running: true,
          received: received,
          durable: durable,
          lastFixMs: current.lastFixMs,
          startMs: startMs,
          battery: b,
        ),
      );
    });
  }

  /// Stops, flushes, closes the run and returns its report.
  Future<Map<String, Object?>> stop() async {
    await _sub?.cancel();
    _heartbeat?.cancel();
    final id = _runId!;
    if (_buffer.isNotEmpty) {
      await store.insertPoints(id, List.of(_buffer));
      _buffer.clear();
    }
    final end = _nowMs();
    await store.event(id, end, 'stop');
    await store.finishRun(id, end, await _battLevel());
    _emit(const RecorderStatus());
    return buildReport(store, id);
  }
}

/// Report without coordinates: counts, gaps, battery, events. Safe to paste.
Future<Map<String, Object?>> buildReport(SpikeStore store, int runId) async {
  final run = (await store.db.query(
    'runs',
    where: 'id = ?',
    whereArgs: [runId],
  )).first;
  final times = await store.pointTimes(runId);
  final heartbeat = await store.lastHeartbeat(runId);
  final events = await store.events(runId);
  final start = run['start_ms']! as int;
  final endMs =
      (run['end_ms'] as int?) ?? (heartbeat?['ts_ms'] as int?) ?? start;
  final stats = computeStats(
    timestampsMs: times,
    startMs: start,
    endMs: endMs,
    intervalMs: run['interval_ms']! as int,
  );
  final received = heartbeat?['received'] as int?;
  return {
    'run_id': runId,
    'label': run['label'],
    'profile': run['profile'],
    'interval_ms': run['interval_ms'],
    'distance_filter_m': run['distance_filter_m'],
    'flush_batch': run['batch'],
    'finished_normally': run['end_ms'] != null,
    'battery_start': run['battery_start'],
    'battery_end': run['battery_end'],
    'stats': stats.toJson(),
    // S-06: fixes the last heartbeat said were received, minus those that are durable now.
    'last_heartbeat_received': received,
    'durable_points': times.length,
    'estimated_lost_points': received == null
        ? null
        : (received - times.length).clamp(0, 1 << 30),
    'events': [
      for (final e in events)
        {'ts_ms': e['ts_ms'], 'kind': e['kind'], 'note': e['note']},
    ],
    'note': 'Preliminary measurement from one device; not a spike verdict.',
  };
}

Future<File> saveReport(Map<String, Object?> report) async {
  final dir = Directory(
    '${(await getApplicationDocumentsDirectory()).path}/reports',
  );
  await dir.create(recursive: true);
  final f = File('${dir.path}/run_${report['run_id']}.json');
  await f.writeAsString(const JsonEncoder.withIndent('  ').convert(report));
  return f;
}
