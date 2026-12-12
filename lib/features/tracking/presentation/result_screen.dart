import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/format/metric_format.dart';
import '../../../data/preferences/settings_providers.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/map/map_view.dart';
import '../application/tracking_controller.dart';
import '../domain/tracking_types.dart';
import 'labels.dart';

/// SCR-13/14/15/17: summary after Finish, short-activity warning, save / discard, save error.
class ResultScreen extends ConsumerStatefulWidget {
  const ResultScreen({super.key});

  @override
  ConsumerState<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends ConsumerState<ResultScreen> {
  final _name = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    await ref.read(trackingControllerProvider.notifier).save(name: _name.text);
    if (mounted) setState(() => _saving = false);
  }

  void _close() {
    ref.read(trackingControllerProvider.notifier).reset();
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(trackingControllerProvider);
    final unit = ref.watch(unitPreferencesProvider).distance;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final session = state.session;
    final m = state.metrics;

    if (session == null || m == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.resultTitle)),
        body: Center(
          child: state.discardedSimulated
              ? Text(l10n.savedSimulated)
              : const SizedBox.shrink(),
        ),
        bottomNavigationBar: _bottom(
          FilledButton(onPressed: _close, child: Text(l10n.done)),
        ),
      );
    }

    final finished = state.status == SessionStatus.completed;
    final short = session.isShort(m.totalMs);
    final prefersPace = session.type.prefersPace;

    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(l10n.resultTitle),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              '${activityTypeLabel(l10n, session.type)} · '
              '${environmentLabel(l10n, session.environment)}',
              style: textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            if (session.usesGps)
              ref.watch(mapViewBuilderProvider)(
                context,
                MapViewData.fromPoints(state.points),
              ),
            const SizedBox(height: 16),
            _Row(l10n.liveDistance, formatDistance(m.distanceM, unit)),
            _Row(
              prefersPace ? l10n.livePace : l10n.liveSpeed,
              prefersPace
                  ? formatPace(m.avgPaceSecPerKm, unit)
                  : formatSpeed(m.avgSpeedMps, unit),
            ),
            _Row(l10n.totalTime, formatDuration(m.totalMs)),
            _Row(l10n.movingTime, formatDuration(m.movingMs)),
            _Row(l10n.pausedTime, formatDuration(m.pausedMs)),
            const SizedBox(height: 12),
            if (state.hasGaps)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(l10n.gapNotice, style: textTheme.bodySmall),
              ),
            if (short && !finished)
              Card(
                color: scheme.tertiaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.shortWarningTitle, style: textTheme.titleSmall),
                      Text(l10n.shortWarningBody),
                    ],
                  ),
                ),
              ),
            if (state.saveFailed)
              Card(
                color: scheme.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.saveFailedTitle, style: textTheme.titleSmall),
                      Text(l10n.saveFailedBody),
                    ],
                  ),
                ),
              ),
            if (state.isSimulated)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(l10n.savedSimulated, style: textTheme.labelLarge),
              ),
            if (!finished && !state.isSimulated) ...[
              const SizedBox(height: 12),
              TextField(
                controller: _name,
                decoration: InputDecoration(
                  hintText: l10n.saveNameHint,
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
            if (finished)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(l10n.savedDone, style: textTheme.titleMedium),
              ),
          ],
        ),
        bottomNavigationBar: _bottom(
          (finished || state.isSimulated)
              ? FilledButton(onPressed: _close, child: Text(l10n.done))
              : Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _saving ? null : _confirmDiscard,
                        child: Text(l10n.actionDiscard),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton(
                        onPressed: _saving ? null : _save,
                        child: Text(
                          state.saveFailed ? l10n.retry : l10n.saveActivity,
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _bottom(Widget child) => SafeArea(
    child: Padding(padding: const EdgeInsets.all(16), child: child),
  );

  Future<void> _confirmDiscard() async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.discardDialogTitle),
        content: Text(l10n.discardDialogBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.actionDiscard),
          ),
        ],
      ),
    );
    if (ok == true) {
      ref.read(trackingControllerProvider.notifier).discard();
      if (mounted) context.go('/home');
    }
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}
