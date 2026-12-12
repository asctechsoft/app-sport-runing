import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// Honest placeholder for destinations built in later batches. It promises nothing.
class ComingSoon extends StatelessWidget {
  const ComingSoon({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.comingSoonTitle, style: textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(
                l10n.comingSoonBody,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
