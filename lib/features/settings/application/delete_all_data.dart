import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/units/unit_preferences.dart';
import '../../../data/activity/activity_providers.dart';
import '../../../data/local/app_database.dart';
import '../../../data/preferences/settings_providers.dart';
import '../../tracking/application/tracking_controller.dart';

/// FR-XM01-06: delete everything stored on the device. Refuses while a session is open, so a
/// recording is never destroyed by accident. Returns false when refused. On a database error
/// nothing was deleted (single transaction) and the error is rethrown for the UI to report.
Future<bool> deleteAllUserData(WidgetRef ref) async {
  if (ref.read(trackingControllerProvider.notifier).hasOpenSession) {
    return false;
  }
  await ref.read(databaseProvider).deleteAllUserData();
  ref.read(themeModeProvider.notifier).resetInMemory(ThemeMode.system);
  ref.read(localeProvider.notifier).resetInMemory(null);
  ref
      .read(unitPreferencesProvider.notifier)
      .resetInMemory(const UnitPreferences());
  ref.read(onboardingCompletedProvider.notifier).resetInMemory(false);
  ref.invalidate(personalInfoProvider);
  ref.invalidate(historyProvider);
  ref.invalidate(activityStatsProvider);
  ref.invalidate(latestActivityProvider);
  return true;
}
