/// Time source. `monoMs` never goes backwards and is used for durations; `nowUtc` is stored.
abstract interface class Clock {
  DateTime nowUtc();

  int monoMs();
}

class SystemClock implements Clock {
  SystemClock() : _watch = Stopwatch()..start();

  final Stopwatch _watch;

  @override
  DateTime nowUtc() => DateTime.now().toUtc();

  @override
  int monoMs() => _watch.elapsedMilliseconds;
}

/// Manually advanced clock for tests.
class FakeClock implements Clock {
  FakeClock({DateTime? start}) : _utc = start ?? DateTime.utc(2026, 1, 1, 6);

  DateTime _utc;
  int _mono = 0;

  void advance(Duration d) {
    _utc = _utc.add(d);
    _mono += d.inMilliseconds;
  }

  @override
  DateTime nowUtc() => _utc;

  @override
  int monoMs() => _mono;
}
