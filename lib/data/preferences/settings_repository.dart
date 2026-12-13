import 'package:material_ui/material_ui.dart';

import '../../core/model/personal_info.dart';
import '../../core/units/unit_preferences.dart';
import '../local/app_database.dart';

/// Persists user preferences in the local database (local first, ADR-002).
class SettingsRepository {
  SettingsRepository(this._db);

  final AppDatabase _db;

  static const themeModeKey = 'theme_mode';
  static const localeKey = 'locale';
  static const distanceUnitKey = 'unit_distance';
  static const weightUnitKey = 'unit_weight';
  static const heightUnitKey = 'unit_height';
  static const onboardingCompletedKey = 'onboarding_completed';
  static const weightKgKey = 'profile_weight_kg';
  static const heightCmKey = 'profile_height_cm';

  Future<ThemeMode> readThemeMode() async {
    final raw = await _db.readSetting(themeModeKey);
    return ThemeMode.values.firstWhere(
      (m) => m.name == raw,
      orElse: () => ThemeMode.system,
    );
  }

  Future<void> saveThemeMode(ThemeMode mode) =>
      _db.writeSetting(themeModeKey, mode.name);

  /// Returns null when the user follows the device language.
  Future<Locale?> readLocale() async =>
      parseLocale(await _db.readSetting(localeKey));

  Future<void> saveLocale(Locale? locale) {
    if (locale == null) return _db.deleteSetting(localeKey);
    return _db.writeSetting(localeKey, locale.toLanguageTag());
  }

  Future<UnitPreferences> readUnits() async {
    final distance = await _db.readSetting(distanceUnitKey);
    final weight = await _db.readSetting(weightUnitKey);
    final height = await _db.readSetting(heightUnitKey);
    return UnitPreferences(
      distance: DistanceUnit.values.firstWhere(
        (u) => u.name == distance,
        orElse: () => DistanceUnit.km,
      ),
      weight: WeightUnit.values.firstWhere(
        (u) => u.name == weight,
        orElse: () => WeightUnit.kg,
      ),
      height: HeightUnit.values.firstWhere(
        (u) => u.name == height,
        orElse: () => HeightUnit.cm,
      ),
    );
  }

  Future<void> saveUnits(UnitPreferences units) async {
    await _db.writeSetting(distanceUnitKey, units.distance.name);
    await _db.writeSetting(weightUnitKey, units.weight.name);
    await _db.writeSetting(heightUnitKey, units.height.name);
  }

  /// Optional personal info (FR-M05-11). Invalid stored values are treated as not provided.
  Future<PersonalInfo> readPersonalInfo() async {
    final w = double.tryParse(await _db.readSetting(weightKgKey) ?? '');
    final h = double.tryParse(await _db.readSetting(heightCmKey) ?? '');
    return PersonalInfo(
      weightKg: (w != null && PersonalInfo.isValidWeightKg(w)) ? w : null,
      heightCm: (h != null && PersonalInfo.isValidHeightCm(h)) ? h : null,
    );
  }

  /// Saves in one go; a null field is removed, not stored as 0.
  Future<void> savePersonalInfo(PersonalInfo info) async {
    final w = info.weightKg;
    final h = info.heightCm;
    if (w != null && !PersonalInfo.isValidWeightKg(w)) {
      throw ArgumentError('weight out of range');
    }
    if (h != null && !PersonalInfo.isValidHeightCm(h)) {
      throw ArgumentError('height out of range');
    }
    if (w == null) {
      await _db.deleteSetting(weightKgKey);
    } else {
      await _db.writeSetting(weightKgKey, w.toString());
    }
    if (h == null) {
      await _db.deleteSetting(heightCmKey);
    } else {
      await _db.writeSetting(heightCmKey, h.toString());
    }
  }

  /// FR-M01-03: onboarding is shown on first launch only.
  Future<bool> readOnboardingCompleted() async =>
      (await _db.readSetting(onboardingCompletedKey)) == 'true';

  Future<void> saveOnboardingCompleted(bool value) =>
      _db.writeSetting(onboardingCompletedKey, value ? 'true' : 'false');

  /// Parses tags such as `vi`, `pt-BR`, `zh-Hans`; returns null for null/empty/invalid input.
  static Locale? parseLocale(String? tag) {
    if (tag == null || tag.isEmpty) return null;
    final parts = tag.split('-');
    final language = parts.first;
    if (!RegExp(r'^[a-zA-Z]{2,3}$').hasMatch(language)) {
      return null;
    }
    if (parts.length == 1) return Locale(language);
    final second = parts[1];
    if (second.length == 4) {
      return Locale.fromSubtags(languageCode: language, scriptCode: second);
    }
    return Locale(language, second);
  }
}
