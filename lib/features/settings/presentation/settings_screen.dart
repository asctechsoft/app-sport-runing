import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/units/unit_preferences.dart';
import '../../../data/preferences/settings_providers.dart';
import '../../../l10n/app_localizations.dart';
import 'language_screen.dart';

final packageInfoProvider = FutureProvider<PackageInfo>(
  (ref) => PackageInfo.fromPlatform(),
);

/// SCR-26. Only phase 1 groups that exist: language, units, appearance, replay intro.
/// Personal information (blocked, RE-20) and permissions (spike-gated) are not listed yet.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = ref.watch(localeProvider);
    final units = ref.watch(unitPreferencesProvider);
    final themeMode = ref.watch(themeModeProvider);
    final version = ref.watch(packageInfoProvider).asData?.value.version;

    final languageName = locale == null
        ? l10n.languageSystem
        : supportedLanguages
                  .where((l) => l.locale == locale)
                  .map((l) => l.name)
                  .firstOrNull ??
              locale.toLanguageTag();
    final unitsSummary = [
      units.distance == DistanceUnit.km ? l10n.unitKm : l10n.unitMi,
      units.weight == WeightUnit.kg ? l10n.unitKg : l10n.unitLb,
      units.height == HeightUnit.cm ? l10n.unitCm : l10n.unitFtIn,
    ].join(' · ');
    final themeName = switch (themeMode) {
      ThemeMode.system => l10n.themeSystem,
      ThemeMode.light => l10n.themeLight,
      ThemeMode.dark => l10n.themeDark,
    };

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(l10n.settingsLanguage),
            subtitle: Text(languageName),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/settings/language'),
          ),
          ListTile(
            leading: const Icon(Icons.straighten),
            title: Text(l10n.settingsUnits),
            subtitle: Text(unitsSummary),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/settings/units'),
          ),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: Text(l10n.settingsPersonal),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/settings/personal'),
          ),
          ListTile(
            leading: const Icon(Icons.brightness_6_outlined),
            title: Text(l10n.settingsTheme),
            subtitle: Text(themeName),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/settings/theme'),
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: Text(l10n.settingsPrivacy),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/settings/privacy'),
          ),
          ListTile(
            leading: const Icon(Icons.delete_outline),
            title: Text(l10n.settingsDeleteData),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/settings/delete-data'),
          ),
          ListTile(
            leading: const Icon(Icons.slideshow),
            title: Text(l10n.settingsReplayIntro),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/onboarding'),
          ),
          if (version != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                l10n.settingsVersion(version),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
        ],
      ),
    );
  }
}
