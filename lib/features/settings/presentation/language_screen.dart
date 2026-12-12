import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/preferences/settings_providers.dart';
import '../../../l10n/app_localizations.dart';

/// Languages offered by the app (BR-LC-01/03). `pt` means Português (Brasil) and `zh` means
/// Simplified Chinese (BR-LC-03). Names are endonyms and are not translated.
const supportedLanguages = <({Locale locale, String name})>[
  (locale: Locale('vi'), name: 'Tiếng Việt'),
  (locale: Locale('en'), name: 'English'),
  (locale: Locale('es'), name: 'Español'),
  (locale: Locale('fr'), name: 'Français'),
  (locale: Locale('de'), name: 'Deutsch'),
  (locale: Locale('pt'), name: 'Português (Brasil)'),
  (locale: Locale('ja'), name: '日本語'),
  (locale: Locale('ko'), name: '한국어'),
  (locale: Locale('zh'), name: '中文 (简体)'),
];

/// SCR-28 (UI-11): search box, radio list (device default first), Apply.
class LanguageScreen extends ConsumerStatefulWidget {
  const LanguageScreen({super.key});

  @override
  ConsumerState<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends ConsumerState<LanguageScreen> {
  late Locale? _selected = ref.read(localeProvider);
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final q = _query.trim().toLowerCase();
    final showSystem =
        q.isEmpty || l10n.languageSystem.toLowerCase().contains(q);
    final matches = supportedLanguages
        .where((l) => q.isEmpty || l.name.toLowerCase().contains(q))
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsLanguage)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: l10n.languageSearchHint,
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Expanded(
            child: (!showSystem && matches.isEmpty)
                ? Center(child: Text(l10n.languageNoResults))
                : RadioGroup<Locale?>(
                    groupValue: _selected,
                    onChanged: (value) => setState(() => _selected = value),
                    child: ListView(
                      children: [
                        if (showSystem)
                          RadioListTile<Locale?>(
                            title: Text(l10n.languageSystem),
                            value: null,
                          ),
                        for (final language in matches)
                          RadioListTile<Locale?>(
                            title: Text(language.name),
                            value: language.locale,
                          ),
                      ],
                    ),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () async {
                  await ref.read(localeProvider.notifier).select(_selected);
                  if (context.mounted) context.pop();
                },
                child: Text(l10n.languageApply),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
