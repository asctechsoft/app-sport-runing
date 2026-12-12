import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// Brand logo (UI-36 `img_logo.png`). The image file is copied into `assets/images/` by the
/// Product Owner (design assets are not moved by agents); until then a plain icon is shown.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 160});

  final double size;

  static const assetPath = 'assets/images/img_logo.png';

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      width: size,
      height: size,
      semanticLabel: AppLocalizations.of(context).appTitle,
      errorBuilder: (context, error, stackTrace) => Icon(
        Icons.directions_run,
        size: size * 0.6,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}
