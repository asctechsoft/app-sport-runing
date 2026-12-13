import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../application/tracking_controller.dart';
import '../domain/tracking_types.dart';

/// Length of one countdown step.
final countdownStepProvider = Provider<Duration>(
  (ref) => const Duration(seconds: 1),
);

/// FR-M03-06 / AC-19: 3-2-1 before recording starts. The session exists (`ready`) but nothing is
/// recorded until the count ends; Cancel leaves nothing behind.
class CountdownScreen extends ConsumerStatefulWidget {
  const CountdownScreen({super.key});

  @override
  ConsumerState<CountdownScreen> createState() => _CountdownScreenState();
}

class _CountdownScreenState extends ConsumerState<CountdownScreen> {
  static const _from = 3;
  int _left = _from;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(ref.read(countdownStepProvider), (_) => _tick());
  }

  Future<void> _tick() async {
    if (_left > 1) {
      setState(() => _left--);
      return;
    }
    _timer?.cancel();
    final c = ref.read(trackingControllerProvider.notifier);
    if (ref.read(trackingControllerProvider).status != SessionStatus.ready) {
      // No session to start (e.g. restored onto this route): go back to setup.
      if (mounted) context.go('/run');
      return;
    }
    await c.startRecording();
    if (mounted) context.go('/tracking');
  }

  void _cancel() {
    _timer?.cancel();
    ref.read(trackingControllerProvider.notifier).discard();
    context.go('/run');
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: scheme.primary,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.countdownGetReady,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: scheme.onPrimary),
                ),
                const SizedBox(height: 16),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    '$_left',
                    style: Theme.of(context).textTheme.displayLarge
                        ?.copyWith(color: scheme.onPrimary, fontSize: 120),
                  ),
                ),
                const SizedBox(height: 32),
                OutlinedButton(
                  onPressed: _cancel,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: scheme.onPrimary,
                  ),
                  child: Text(l10n.actionCancel),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
