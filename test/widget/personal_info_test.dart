import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sport_running/app/app.dart';
import 'package:sport_running/core/model/personal_info.dart';
import 'package:sport_running/core/units/unit_preferences.dart';
import 'package:sport_running/data/local/app_database.dart';
import 'package:sport_running/data/preferences/settings_providers.dart';
import 'package:sport_running/data/preferences/settings_repository.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
  });

  Future<void> open(
    WidgetTester tester, {
    UnitPreferences units = const UnitPreferences(),
  }) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          localeProvider.overrideWith(() => LocaleNotifier(const Locale('en'))),
          unitPreferencesProvider.overrideWith(
            () => UnitPreferencesNotifier(units),
          ),
          onboardingCompletedProvider.overrideWith(
            () => OnboardingCompletedNotifier(true),
          ),
        ],
        child: const SportRunningApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Personal information'));
    await tester.pumpAndSettle();
  }

  testWidgets('empty form can be saved and stores nothing (skippable)', (
    tester,
  ) async {
    await open(tester);
    expect(find.text('Allowed: 20–300 kg'), findsOneWidget);
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();
    expect((await SettingsRepository(db).readPersonalInfo()).isEmpty, isTrue);
    expect(find.text('Settings'), findsWidgets); // back on Settings
  });

  testWidgets('valid weight and height are stored in SI units', (tester) async {
    await open(tester);
    await tester.enterText(find.widgetWithText(TextField, 'Weight'), '70,5');
    await tester.enterText(find.widgetWithText(TextField, 'Height'), '178');
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();
    final info = await SettingsRepository(db).readPersonalInfo();
    expect((info.weightKg, info.heightCm), (70.5, 178.0));
  });

  testWidgets('out-of-range weight shows an error and nothing is saved', (
    tester,
  ) async {
    await open(tester);
    await tester.enterText(find.widgetWithText(TextField, 'Weight'), '15');
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();
    expect(find.text('This value is outside the allowed range.'), findsOne);
    expect((await SettingsRepository(db).readPersonalInfo()).isEmpty, isTrue);
  });

  testWidgets('unusual height warns but can still be saved', (tester) async {
    await open(tester);
    await tester.enterText(find.widgetWithText(TextField, 'Height'), '230');
    await tester.pump();
    expect(find.textContaining('This height is unusual'), findsOneWidget);
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();
    expect((await SettingsRepository(db).readPersonalInfo()).heightCm, 230);
  });

  testWidgets('pounds and feet-inches are converted before storing', (
    tester,
  ) async {
    await open(
      tester,
      units: const UnitPreferences(
        weight: WeightUnit.lb,
        height: HeightUnit.ftIn,
      ),
    );
    await tester.enterText(find.widgetWithText(TextField, 'Weight'), '154.32');
    await tester.enterText(
      find.widgetWithText(TextField, 'Height · Feet'),
      '5',
    );
    await tester.enterText(find.widgetWithText(TextField, 'Inches'), '10');
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();
    final info = await SettingsRepository(db).readPersonalInfo();
    // 70 kg is 154.3236 lb, so 154.32 lb is 0.0036 lb short: 70 - 0.0036 / 2.2046 = 69.99837 kg
    // 5 ft 10 in = 70 in x 2.54 = 177.8 cm
    expect(info.weightKg, closeTo(69.99837, 0.0001));
    expect(info.heightCm, closeTo(177.8, 1e-6));
  });

  testWidgets('saving without editing keeps the exact stored values', (
    tester,
  ) async {
    await SettingsRepository(
      db,
    ).savePersonalInfo(const PersonalInfo(weightKg: 70.4949, heightCm: 178.05));
    await open(tester, units: const UnitPreferences(weight: WeightUnit.lb));
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();
    final info = await SettingsRepository(db).readPersonalInfo();
    expect((info.weightKg, info.heightCm), (70.4949, 178.05));
  });

  testWidgets('saved values come back in the form next time', (tester) async {
    await SettingsRepository(db)
        .savePersonalInfo(const PersonalInfo(weightKg: 62, heightCm: 170));
    await open(tester);
    expect(find.text('62'), findsOneWidget);
    expect(find.text('170'), findsOneWidget);
  });
}
