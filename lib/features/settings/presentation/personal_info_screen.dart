import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/logging/logger_provider.dart';
import '../../../core/model/personal_info.dart';
import '../../../core/units/unit_preferences.dart';
import '../../../data/preferences/settings_providers.dart';
import '../../../l10n/app_localizations.dart';

/// SCR-31 (no design image yet, G-20). Weight and height only, both optional and skippable
/// (FR-M05-11). Ranges are the PO-approved RE-20 proposal. Stored in SI; shown in the units the
/// user chose. Blank means "not provided" and is stored as nothing, never as 0.
class PersonalInfoScreen extends ConsumerStatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  ConsumerState<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends ConsumerState<PersonalInfoScreen> {
  final _weight = TextEditingController();
  final _heightCm = TextEditingController();
  final _feet = TextEditingController();
  final _inches = TextEditingController();
  bool _loaded = false;
  PersonalInfo _original = const PersonalInfo();
  String _shownWeight = '';
  String _shownHeight = '';
  bool _showErrors = false;
  bool _saving = false;

  @override
  void dispose() {
    _weight.dispose();
    _heightCm.dispose();
    _feet.dispose();
    _inches.dispose();
    super.dispose();
  }

  static String _fmt(double v, [int digits = 1]) {
    final s = v.toStringAsFixed(digits);
    return s.contains('.') ? s.replaceFirst(RegExp(r'\.?0+$'), '') : s;
  }

  void _fill(PersonalInfo info, UnitPreferences units) {
    _original = info;
    final w = info.weightKg;
    if (w != null) {
      _weight.text = units.weight == WeightUnit.kg
          ? _fmt(w)
          : _fmt(PersonalInfo.kgToLb(w));
    }
    final h = info.heightCm;
    if (h != null) {
      if (units.height == HeightUnit.cm) {
        _heightCm.text = _fmt(h);
      } else {
        final (ft, inch) = PersonalInfo.cmToFtIn(h);
        _feet.text = '$ft';
        _inches.text = _fmt(inch);
      }
    }
    _shownWeight = _weight.text;
    _shownHeight = _heightKey(units);
  }

  String _heightKey(UnitPreferences units) => units.height == HeightUnit.cm
      ? _heightCm.text
      : '${_feet.text}|${_inches.text}';

  /// Parsed value: null when blank, [double.nan] when it is not a number.
  static double? _parse(String raw) {
    final t = raw.trim().replaceAll(',', '.');
    if (t.isEmpty) return null;
    return double.tryParse(t) ?? double.nan;
  }

  double? _weightKg(UnitPreferences units) {
    // Unedited text keeps the exact stored value (display rounding must not change data).
    if (_weight.text == _shownWeight) return _original.weightKg;
    final v = _parse(_weight.text);
    if (v == null || v.isNaN) return v;
    return units.weight == WeightUnit.kg ? v : PersonalInfo.lbToKg(v);
  }

  double? _heightInCm(UnitPreferences units) {
    if (_heightKey(units) == _shownHeight) return _original.heightCm;
    if (units.height == HeightUnit.cm) return _parse(_heightCm.text);
    final f = _parse(_feet.text);
    final i = _parse(_inches.text);
    if (f == null && i == null) return null;
    if ((f != null && f.isNaN) || (i != null && i.isNaN)) return double.nan;
    return PersonalInfo.ftInToCm(f ?? 0, i ?? 0);
  }

  bool _weightBad(UnitPreferences units) {
    final v = _weightKg(units);
    return v != null && (v.isNaN || !PersonalInfo.isValidWeightKg(v));
  }

  bool _heightBad(UnitPreferences units) {
    final v = _heightInCm(units);
    return v != null && (v.isNaN || !PersonalInfo.isValidHeightCm(v));
  }

  Future<void> _save(UnitPreferences units) async {
    setState(() => _showErrors = true);
    if (_weightBad(units) || _heightBad(units)) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    setState(() => _saving = true);
    try {
      await ref
          .read(settingsRepositoryProvider)
          .savePersonalInfo(
            PersonalInfo(
              weightKg: _weightKg(units),
              heightCm: _heightInCm(units),
            ),
          );
      if (!mounted) return;
      ref.invalidate(personalInfoProvider);
      messenger.showSnackBar(SnackBar(content: Text(l10n.personalSaved)));
      router.pop();
    } on Object catch (e, st) {
      ref.read(loggerProvider).error('Saving personal info failed', e, st);
      messenger.showSnackBar(SnackBar(content: Text(l10n.saveFailedTitle)));
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final units = ref.watch(unitPreferencesProvider);
    final info = ref.watch(personalInfoProvider);

    if (info.hasValue && !_loaded) {
      _loaded = true;
      _fill(info.requireValue, units);
    }

    final kg = units.weight == WeightUnit.kg;
    final weightRange = kg
        ? (PersonalInfo.minWeightKg, PersonalInfo.maxWeightKg)
        : (
            PersonalInfo.kgToLb(PersonalInfo.minWeightKg),
            PersonalInfo.kgToLb(PersonalInfo.maxWeightKg),
          );
    final cmUnit = units.height == HeightUnit.cm;
    final height = _heightInCm(units);
    final heightUnusual =
        height != null &&
        !height.isNaN &&
        PersonalInfo.isValidHeightCm(height) &&
        PersonalInfo.isUnusualHeightCm(height);
    final decimal = [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))];
    const keyboard = TextInputType.numberWithOptions(decimal: true);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsPersonal)),
      body: info.isLoading && !_loaded
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  l10n.personalIntro,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: _weight,
                  keyboardType: keyboard,
                  inputFormatters: decimal,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    labelText: l10n.personalWeight,
                    suffixText: kg ? 'kg' : 'lb',
                    helperText: l10n.personalRangeHint(
                      _fmt(weightRange.$1, 0),
                      _fmt(weightRange.$2, 0),
                      kg ? 'kg' : 'lb',
                    ),
                    errorText: _showErrors && _weightBad(units)
                        ? l10n.personalOutOfRange
                        : null,
                  ),
                ),
                const SizedBox(height: 24),
                if (cmUnit)
                  TextField(
                    controller: _heightCm,
                    keyboardType: keyboard,
                    inputFormatters: decimal,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: l10n.personalHeight,
                      suffixText: 'cm',
                      helperText: l10n.personalRangeHint(
                        _fmt(PersonalInfo.minHeightCm, 0),
                        _fmt(PersonalInfo.maxHeightCm, 0),
                        'cm',
                      ),
                      errorText: _showErrors && _heightBad(units)
                          ? l10n.personalOutOfRange
                          : null,
                    ),
                  )
                else
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _feet,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          onChanged: (_) => setState(() {}),
                          decoration: InputDecoration(
                            labelText:
                                '${l10n.personalHeight} · ${l10n.personalFeet}',
                            suffixText: 'ft',
                            errorText: _showErrors && _heightBad(units)
                                ? l10n.personalOutOfRange
                                : null,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _inches,
                          keyboardType: keyboard,
                          inputFormatters: decimal,
                          onChanged: (_) => setState(() {}),
                          decoration: InputDecoration(
                            labelText: l10n.personalInches,
                            suffixText: 'in',
                            errorText: _showErrors && _heightBad(units)
                                ? l10n.personalOutOfRange
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                if (heightUnusual)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      l10n.personalHeightUnusual,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.tertiary,
                      ),
                    ),
                  ),
                const SizedBox(height: 32),
                FilledButton(
                  onPressed: _saving ? null : () => _save(units),
                  child: Text(l10n.unitsSave),
                ),
              ],
            ),
    );
  }
}
