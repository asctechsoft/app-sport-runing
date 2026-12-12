import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/preferences/settings_providers.dart';
import '../../../l10n/app_localizations.dart';

/// SCR-29: System (default), Light, Dark; applied immediately. No design image exists (G-19);
/// pattern follows SCR-28. Dark colours are an unapproved proposal.
class ThemeScreen extends ConsumerWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final mode = ref.watch(themeModeProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTheme)),
      body: RadioGroup<ThemeMode>(
        groupValue: mode,
        onChanged: (value) {
          if (value != null) {
            ref.read(themeModeProvider.notifier).select(value);
          }
        },
        child: ListView(
          children: [
            RadioListTile<ThemeMode>(
              title: Text(l10n.themeSystem),
              value: ThemeMode.system,
            ),
            RadioListTile<ThemeMode>(
              title: Text(l10n.themeLight),
              value: ThemeMode.light,
            ),
            RadioListTile<ThemeMode>(
              title: Text(l10n.themeDark),
              value: ThemeMode.dark,
            ),
          ],
        ),
      ),
    );
  }
}
