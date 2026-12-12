import '../../../l10n/app_localizations.dart';
import '../domain/tracking_types.dart';

String activityTypeLabel(AppLocalizations l10n, ActivityType t) => switch (t) {
  ActivityType.run => l10n.typeRun,
  ActivityType.walk => l10n.typeWalk,
  ActivityType.cycle => l10n.typeCycle,
};

String environmentLabel(AppLocalizations l10n, ActivityEnvironment e) =>
    switch (e) {
      ActivityEnvironment.outdoor => l10n.envOutdoor,
      ActivityEnvironment.indoor => l10n.envIndoor,
    };
