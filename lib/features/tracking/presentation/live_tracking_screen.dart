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

/// SCR-08/11/13: live numbers and controls. Reads only the controller state; recording does not
/// depend on this screen being visible.
class LiveTrackingScreen extends ConsumerWidget {
  const LiveTrackingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(trackingControllerProvider);
    final unit = ref.watch(unitPreferencesProvider).distance;
    final controller = ref.read(trackingControllerProvider.notifier);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    ref.listen(trackingControllerProvider.select((s) => s.status), (
      prev,
      next,
    ) {
      if (next == SessionStatus.saving) context.go('/tracking/result');
      if (next == SessionStatus.idle) context.go('/run');
    });

    final session = state.session;
    if (session == null) {
      return const Scaffold(body: SizedBox.shrink());
    }
    final m = state.metrics;
    final paused = state.status == SessionStatus.paused;
    final prefersPace = session.type.prefersPace;

    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(
            '${activityTypeLabel(l10n, session.type)} · '
            '${environmentLabel(l10n, session.environment)}',
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                if (state.isSimulated)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: scheme.tertiaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      l10n.simulatedBanner,
                      textAlign: TextAlign.center,
                      style: textTheme.labelLarge,
                    ),
                  ),
                Text(
                  paused ? l10n.statusPaused : l10n.statusRecording,
                  style: textTheme.titleMedium?.copyWith(
                    color: paused ? scheme.tertiary : scheme.primary,
                  ),
                ),
                Text(
                  formatDuration(m?.totalMs ?? 0),
                  key: const ValueKey('total_time'),
                  style: textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _Stat(
                      label: l10n.liveDistance,
                      value: formatDistance(m?.distanceM, unit),
                      valueKey: const ValueKey('distance'),
                    ),
                    _Stat(
                      label: prefersPace ? l10n.livePace : l10n.liveSpeed,
                      value: prefersPace
                          ? formatPace(m?.avgPaceSecPerKm, unit)
                          : formatSpeed(m?.avgSpeedMps, unit),
                      valueKey: const ValueKey('pace_or_speed'),
                    ),
                    _Stat(
                      label: l10n.movingTime,
                      value: formatDuration(m?.movingMs ?? 0),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (state.hasGaps)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(l10n.gapNotice, style: textTheme.bodySmall),
                  ),
                if (session.usesGps)
                  Expanded(
                    child: ref.watch(mapViewBuilderProvider)(
                      context,
                      MapViewData.fromPoints(state.points),
                    ),
                  )
                else
                  const Spacer(),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _confirmDiscard(context, controller),
                        child: Text(l10n.actionDiscard),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.tonal(
                        onPressed: paused
                            ? controller.resume
                            : controller.pause,
                        child: Text(
                          paused ? l10n.actionResume : l10n.actionPause,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton(
                        onPressed: controller.stop,
                        child: Text(l10n.actionFinish),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _confirmDiscard(
    BuildContext context,
    TrackingController controller,
  ) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.discardDialogTitle),
        content: Text(l10n.discardDialogBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.keepGoing),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.actionDiscard),
          ),
        ],
      ),
    );
    if (ok == true) controller.discard();
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, this.valueKey});

  final String label;
  final String value;
  final Key? valueKey;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            key: valueKey,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
          Text(label, style: textTheme.bodySmall, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
