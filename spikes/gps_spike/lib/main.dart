import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

import 'recorder.dart';
import 'store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = await SpikeStore.open();
  runApp(
    SpikeApp(store: store, detectedAtMs: DateTime.now().millisecondsSinceEpoch),
  );
}

class SpikeApp extends StatelessWidget {
  const SpikeApp({super.key, required this.store, required this.detectedAtMs});

  final SpikeStore store;
  final int detectedAtMs;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'GPS spike',
    theme: ThemeData(colorSchemeSeed: const Color(0xFF127043)),
    home: SpikeHome(store: store, detectedAtMs: detectedAtMs),
  );
}

/// Measurement tool for spikes S-01 / S-02 / S-06. Not product code.
class SpikeHome extends StatefulWidget {
  const SpikeHome({super.key, required this.store, required this.detectedAtMs});

  final SpikeStore store;
  final int detectedAtMs;

  @override
  State<SpikeHome> createState() => _SpikeHomeState();
}

class _SpikeHomeState extends State<SpikeHome> {
  late final SpikeRecorder _rec = SpikeRecorder(widget.store);
  final _label = TextEditingController(text: 'device-1 / Android 14');
  Profile _profile = Profile.all.first;
  int _batch = 10;
  List<Map<String, Object?>> _unfinished = [];
  List<Map<String, Object?>> _runs = [];
  String _report = '';

  @override
  void initState() {
    super.initState();
    _reload();
    Permission.notification.request();
  }

  @override
  void dispose() {
    _label.dispose();
    super.dispose();
  }

  Future<void> _reload() async {
    final u = await widget.store.unfinishedRuns();
    final r = await widget.store.runs();
    if (mounted) {
      setState(() {
        _unfinished = u;
        _runs = r;
      });
    }
  }

  Future<void> _show(Map<String, Object?> report) async {
    final file = await saveReport(report);
    final text = const JsonEncoder.withIndent('  ').convert(report);
    if (mounted) setState(() => _report = '$text\n\nSaved: ${file.path}');
  }

  Future<void> _stop() async {
    final r = await _rec.stop();
    await _show(r);
    await _reload();
  }

  /// S-06: unfinished run found at start-up. Report how much survived and how long it took to
  /// notice (time from the last heartbeat to this launch).
  Future<void> _reviewUnfinished(Map<String, Object?> run) async {
    final id = run['id']! as int;
    final hb = await widget.store.lastHeartbeat(id);
    final hbTs = hb?['ts_ms'] as int?;
    await widget.store.event(
      id,
      widget.detectedAtMs,
      'recovery_detected',
      hbTs == null
          ? 'no heartbeat'
          : 'ms_since_last_heartbeat=${widget.detectedAtMs - hbTs}',
    );
    await widget.store.finishRun(id, hbTs ?? widget.detectedAtMs, null);
    final report = await buildReport(widget.store, id);
    await _show(report);
    await _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GPS spike (S-01/02/06)')),
      body: StreamBuilder<RecorderStatus>(
        stream: _rec.status,
        initialData: _rec.current,
        builder: (context, snap) {
          final s = snap.data!;
          final fixAge = s.lastFixMs == null
              ? '-'
              : '${((DateTime.now().millisecondsSinceEpoch - s.lastFixMs!) / 1000).round()} s ago';
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final r in _unfinished)
                Card(
                  color: Theme.of(context).colorScheme.tertiaryContainer,
                  child: ListTile(
                    title: Text(
                      'Unfinished run #${r['id']} found (${r['label']})',
                    ),
                    subtitle: const Text(
                      'The app was killed during recording. Tap to measure what survived.',
                    ),
                    onTap: () => _reviewUnfinished(r),
                  ),
                ),
              TextField(
                controller: _label,
                decoration: const InputDecoration(
                  labelText: 'Device label (model / Android / scenario)',
                ),
                enabled: !s.running,
              ),
              DropdownButton<Profile>(
                value: _profile,
                isExpanded: true,
                items: [
                  for (final p in Profile.all)
                    DropdownMenuItem(value: p, child: Text(p.name)),
                ],
                onChanged: s.running
                    ? null
                    : (p) => setState(() => _profile = p!),
              ),
              DropdownButton<int>(
                value: _batch,
                isExpanded: true,
                items: [
                  for (final b in [1, 10, 30])
                    DropdownMenuItem(
                      value: b,
                      child: Text('Flush every $b fixes'),
                    ),
                ],
                onChanged: s.running
                    ? null
                    : (b) => setState(() => _batch = b!),
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: s.running
                    ? _stop
                    : () => _rec.start(
                        label: _label.text,
                        profile: _profile,
                        batch: _batch,
                      ),
                child: Text(s.running ? 'Stop and report' : 'Start recording'),
              ),
              if (s.error != null)
                Text(
                  'Error: ${s.error}',
                  style: const TextStyle(color: Colors.red),
                ),
              const SizedBox(height: 8),
              Text(
                'Received: ${s.received}   Durable: ${s.durable}   Last fix: $fixAge   Battery: ${s.battery ?? '-'}%',
              ),
              const Divider(),
              if (_report.isNotEmpty) ...[
                SelectableText(
                  _report,
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                ),
                TextButton(
                  onPressed: () =>
                      Clipboard.setData(ClipboardData(text: _report)),
                  child: const Text('Copy report'),
                ),
              ],
              const Divider(),
              const Text('Previous runs'),
              for (final r in _runs)
                ListTile(
                  dense: true,
                  title: Text('#${r['id']} ${r['label']} (${r['profile']})'),
                  subtitle: Text(
                    r['end_ms'] == null ? 'unfinished' : 'finished',
                  ),
                  onTap: () async =>
                      _show(await buildReport(widget.store, r['id']! as int)),
                ),
            ],
          );
        },
      ),
    );
  }
}
