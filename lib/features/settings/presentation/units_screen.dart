import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/units/unit_preferences.dart';
import '../../../data/preferences/settings_providers.dart';
import '../../../l10n/app_localizations.dart';

/// SCR-27 (UI-10): three radio groups and a Save button that is disabled until something changes.
class UnitsScreen extends ConsumerStatefulWidget {
  const UnitsScreen({super.key});

  @override
  ConsumerState<UnitsScreen> createState() => _UnitsScreenState();
}

class _UnitsScreenState extends ConsumerState<UnitsScreen> {
  late final UnitPreferences _initial = ref.read(unitPreferencesProvider);
  late UnitPreferences _draft = _initial;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final changed = _draft != _initial;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsUnits)),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _Group<DistanceUnit>(
                  title: l10n.unitsDistance,
                  value: _draft.distance,
                  onChanged: (v) =>
                      setState(() => _draft = _draft.copyWith(distance: v)),
                  options: [
                    (DistanceUnit.km, l10n.unitKm),
                    (DistanceUnit.mi, l10n.unitMi),
                  ],
                ),
                _Group<WeightUnit>(
                  title: l10n.unitsWeight,
                  value: _draft.weight,
                  onChanged: (v) =>
                      setState(() => _draft = _draft.copyWith(weight: v)),
                  options: [
                    (WeightUnit.kg, l10n.unitKg),
                    (WeightUnit.lb, l10n.unitLb),
                  ],
                ),
                _Group<HeightUnit>(
                  title: l10n.unitsHeight,
                  value: _draft.height,
                  onChanged: (v) =>
                      setState(() => _draft = _draft.copyWith(height: v)),
                  options: [
                    (HeightUnit.cm, l10n.unitCm),
                    (HeightUnit.ftIn, l10n.unitFtIn),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(l10n.unitsNote, style: textTheme.bodyMedium),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: changed
                    ? () async {
                        await ref
                            .read(unitPreferencesProvider.notifier)
                            .save(_draft);
                        if (context.mounted) context.pop();
                      }
                    : null,
                child: Text(l10n.unitsSave),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Group<T> extends StatelessWidget {
  const _Group({
    required this.title,
    required this.value,
    required this.onChanged,
    required this.options,
  });

  final String title;
  final T value;
  final ValueChanged<T> onChanged;
  final List<(T, String)> options;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
        RadioGroup<T>(
          groupValue: value,
          onChanged: (v) {
            if (v != null) {
              onChanged(v);
            }
          },
          child: Column(
            children: [
              for (final o in options)
                RadioListTile<T>(title: Text(o.$2), value: o.$1),
            ],
          ),
        ),
      ],
    );
  }
}
