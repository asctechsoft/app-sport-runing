import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/format/metric_format.dart';
import '../../../data/activity/activity_providers.dart';
import '../../../data/activity/activity_record.dart';
import '../../../data/activity/activity_repository.dart';
import '../../../data/preferences/settings_providers.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/map/map_view.dart';
import '../../tracking/domain/tracking_types.dart';
import '../../tracking/presentation/labels.dart';
import 'activity_tile.dart';

final _pointsProvider = FutureProvider.family<List<TrackPoint>, String>(
  (ref, id) => ref.read(activityRepositoryProvider).points(id),
);

/// SCR-21 Activity details: numbers, route through `MapView`, edit name/note, delete.
class ActivityDetailScreen extends ConsumerWidget {
  const ActivityDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final detail = ref.watch(activityDetailProvider(id));
    final unit = ref.watch(unitPreferencesProvider).distance;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.detailTitle),
        actions: [
          if (detail.value != null) ...[
            IconButton(
              tooltip: l10n.editDetails,
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => _edit(context, ref, detail.value!),
            ),
            IconButton(
              tooltip: l10n.deleteActivity,
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _delete(context, ref),
            ),
          ],
        ],
      ),
      body: detail.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text(l10n.historyLoadError)),
        data: (r) {
          if (r == null) return Center(child: Text(l10n.historyLoadError));
          final points = ref.watch(_pointsProvider(id)).value ?? const [];
          final textTheme = Theme.of(context).textTheme;
          final date = MaterialLocalizations.of(context)
              .formatFullDate(r.startedLocal);
          Widget row(String label, String value) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(label),
                Text(value, style: textTheme.titleMedium),
              ],
            ),
          );
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(activityTitle(l10n, r), style: textTheme.headlineSmall),
              Text(
                '$date · ${environmentLabel(l10n, r.environment)}',
                style: textTheme.bodyMedium,
              ),
              if (r.note != null) ...[const SizedBox(height: 8), Text(r.note!)],
              const SizedBox(height: 16),
              if (r.environment == ActivityEnvironment.outdoor)
                ref.watch(mapViewBuilderProvider)(
                  context,
                  MapViewData.fromPoints(points),
                ),
              const SizedBox(height: 16),
              row(l10n.liveDistance, formatDistance(r.distanceM, unit)),
              row(
                r.type.prefersPace ? l10n.livePace : l10n.liveSpeed,
                r.type.prefersPace
                    ? formatPace(r.avgPaceSecPerKm, unit)
                    : formatSpeed(r.avgSpeedMps, unit),
              ),
              row(l10n.totalTime, formatDuration(r.totalTimeMs)),
              row(l10n.movingTime, formatDuration(r.movingTimeMs)),
              row(l10n.pausedTime, formatDuration(r.pausedTimeMs)),
            ],
          );
        },
      ),
    );
  }

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    ActivityRecord r,
  ) async {
    final result = await showDialog<(String, String)>(
      context: context,
      builder: (ctx) =>
          _EditDetailsDialog(name: r.name ?? '', note: r.note ?? ''),
    );
    if (result != null) {
      await ref
          .read(activityRepositoryProvider)
          .rename(r.id, name: result.$1, note: result.$2);
      ref.invalidate(activityDetailProvider(r.id));
      ref.invalidate(historyProvider);
      ref.invalidate(latestActivityProvider);
    }
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteTitle),
        content: Text(l10n.deleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.deleteActivity),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(activityRepositoryProvider).delete(id);
      ref.invalidate(historyProvider);
      ref.invalidate(activityStatsProvider);
      ref.invalidate(latestActivityProvider);
      ref.invalidate(activityDetailProvider(id));
      if (context.mounted) context.pop();
    }
  }
}

/// Owns its text controllers so they are disposed only after the dialog is fully gone.
class _EditDetailsDialog extends StatefulWidget {
  const _EditDetailsDialog({required this.name, required this.note});

  final String name;
  final String note;

  @override
  State<_EditDetailsDialog> createState() => _EditDetailsDialogState();
}

class _EditDetailsDialogState extends State<_EditDetailsDialog> {
  late final TextEditingController _name = TextEditingController(
    text: widget.name,
  );
  late final TextEditingController _note = TextEditingController(
    text: widget.note,
  );

  @override
  void dispose() {
    _name.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.editDetails),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            decoration: InputDecoration(labelText: l10n.fieldName),
          ),
          TextField(
            controller: _note,
            decoration: InputDecoration(labelText: l10n.fieldNote),
            maxLines: 3,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.actionCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop((_name.text, _note.text)),
          child: Text(l10n.unitsSave),
        ),
      ],
    );
  }
}
