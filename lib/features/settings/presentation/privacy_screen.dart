import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';

/// Frame only (B2-T07): no dedicated screen in the spec yet. States facts about this build: data stays on the device, activities
/// are private by default (FR-XM01-02/03), nothing is sent anywhere. The consent model, data
/// deletion (FR-XM01-06) and analytics wait for PO decisions (RE-9, OD-13, OD-15); this screen
/// makes no legal-compliance claim.
/// Revisit these strings when any sync, analytics or map SDK dependency is added (GĐ3+).
class PrivacyScreen extends ConsumerWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    Widget fact(IconData icon, String text) => ListTile(
      leading: Icon(icon),
      title: Text(text),
      minVerticalPadding: 12,
    );
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsPrivacy)),
      body: ListView(
        children: [
          fact(Icons.phone_android, l10n.privacyLocalOnly),
          fact(Icons.lock_outline, l10n.privacyPrivateDefault),
          fact(Icons.cloud_off_outlined, l10n.privacyNoAnalytics),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              l10n.privacyMoreLater,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
