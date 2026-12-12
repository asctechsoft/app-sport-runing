import 'dart:ui';

import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:flutter_test/flutter_test.dart';
import 'package:sport_running/core/units/unit_preferences.dart';
import 'package:sport_running/data/local/app_database.dart';
import 'package:sport_running/data/preferences/settings_repository.dart';

void main() {
  late AppDatabase db;
  late SettingsRepository repo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = SettingsRepository(db);
  });
  tearDown(() => db.close());

  test('theme mode defaults to system', () async {
    expect(await repo.readThemeMode(), ThemeMode.system);
  });

  test('theme mode round-trips for every value', () async {
    for (final mode in ThemeMode.values) {
      await repo.saveThemeMode(mode);
      expect(await repo.readThemeMode(), mode);
    }
  });

  test('unknown stored theme value falls back to system', () async {
    await db.writeSetting(SettingsRepository.themeModeKey, 'neon');
    expect(await repo.readThemeMode(), ThemeMode.system);
  });

  test('locale defaults to null (device language)', () async {
    expect(await repo.readLocale(), isNull);
  });

  test('locale round-trips and null clears it', () async {
    await repo.saveLocale(const Locale('vi'));
    expect(await repo.readLocale(), const Locale('vi'));
    await repo.saveLocale(null);
    expect(await repo.readLocale(), isNull);
  });

  test('units default to km/kg/cm and round-trip', () async {
    expect(await repo.readUnits(), const UnitPreferences());
    const chosen = UnitPreferences(
      distance: DistanceUnit.mi,
      weight: WeightUnit.lb,
      height: HeightUnit.ftIn,
    );
    await repo.saveUnits(chosen);
    expect(await repo.readUnits(), chosen);
  });

  test('unknown stored unit values fall back to defaults', () async {
    await db.writeSetting(SettingsRepository.distanceUnitKey, 'furlong');
    expect((await repo.readUnits()).distance, DistanceUnit.km);
  });

  test('onboarding flag defaults to false and persists', () async {
    expect(await repo.readOnboardingCompleted(), isFalse);
    await repo.saveOnboardingCompleted(true);
    expect(await repo.readOnboardingCompleted(), isTrue);
  });

  group('parseLocale', () {
    test(
      'language only',
      () => expect(SettingsRepository.parseLocale('ja'), const Locale('ja')),
    );
    test(
      'language and country',
      () => expect(
        SettingsRepository.parseLocale('pt-BR'),
        const Locale('pt', 'BR'),
      ),
    );
    test('language and script', () {
      expect(
        SettingsRepository.parseLocale('zh-Hans'),
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      );
    });
    test('null, empty and invalid are null', () {
      expect(SettingsRepository.parseLocale(null), isNull);
      expect(SettingsRepository.parseLocale(''), isNull);
      expect(SettingsRepository.parseLocale('x'), isNull);
      expect(SettingsRepository.parseLocale('1x'), isNull);
    });
  });
}
