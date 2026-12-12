import 'package:material_ui/material_ui.dart';

import '../../../core/format/metric_format.dart';
import '../../../core/units/unit_preferences.dart';
import '../../../data/activity/activity_record.dart';
import '../../../l10n/app_localizations.dart';
import '../../tracking/domain/tracking_types.dart';
import '../../tracking/presentation/labels.dart';

IconData activityIcon(ActivityType t) => switch (t) {
  ActivityType.run => Icons.directions_run,
  ActivityType.walk => Icons.directions_walk,
  ActivityType.cycle => Icons.directions_bike,
};

/// Custom name if set, otherwise the activity type (FR-M03-18 default name is Proposed).
String activityTitle(AppLocalizations l10n, ActivityRecord r) =>
    r.name ?? activityTypeLabel(l10n, r.type);

String activitySummaryLine(
  AppLocalizations l10n,
  ActivityRecord r,
  DistanceUnit unit,
) {
  final primary = r.type.prefersPace
      ? formatPace(r.avgPaceSecPerKm, unit)
      : formatSpeed(r.avgSpeedMps, unit);
  return '${formatDistance(r.distanceM, unit)} · '
      '${formatDuration(r.movingTimeMs)} · $primary';
}

class ActivityTile extends StatelessWidget {
  const ActivityTile({
    super.key,
    required this.record,
    required this.unit,
    required this.onTap,
  });

  final ActivityRecord record;
  final DistanceUnit unit;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final date = MaterialLocalizations.of(context)
        .formatMediumDate(record.startedLocal);
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: Icon(activityIcon(record.type)),
      ),
      title: Text(activityTitle(l10n, record)),
      subtitle: Text('$date\n${activitySummaryLine(l10n, record, unit)}'),
      isThreeLine: true,
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
