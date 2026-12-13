import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sport_running/app/app.dart';
import 'package:sport_running/core/model/personal_info.dart';
import 'package:sport_running/core/model/tracking_types.dart';
import 'package:sport_running/core/units/unit_preferences.dart';
import 'package:sport_running/data/activity/activity_record.dart';
import 'package:sport_running/data/activity/activity_repository.dart';
import 'package:sport_running/data/local/app_database.dart';
import 'package:sport_running/data/preferences/settings_providers.dart';
import 'package:sport_running/data/preferences/settings_repository.dart';
import 'package:sport_running/features/tracking/application/tracking_controller.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await ActivityRepository(db).save(
      ActivityRecord(
        id: 'a1',
        type: ActivityType.run,
        environment: ActivityEnvironment.indoor,
        startedAtUtc: DateTime.utc(2026, 1, 1, 6),
        endedAtUtc: DateTime.utc(2026, 1, 1, 7),
        tzOffsetMin: 0,
        totalTimeMs: 3600000,
        movingTimeMs: 3600000,
        pausedTimeMs: 0,
        distanceM: null,
      ),
      const [],
    );
    await SettingsRepository(db)
        .savePersonalInfo(const PersonalInfo(weightKg: 70, heightCm: 178));
  });

  Future<ProviderContainer> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          localeProvider.overrideWith(() => LocaleNotifier(const Locale('en'))),
          themeModeProvider.overrideWith(
            () => ThemeModeNotifier(ThemeMode.dark),
          ),
          unitPreferencesProvider.overrideWith(
            () => UnitPreferencesNotifier(
              const UnitPreferences(distance: DistanceUnit.mi),
            ),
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
    await tester.tap(find.text('Delete all my data'));
    await tester.pumpAndSettle();
    return ProviderScope.containerOf(tester.element(find.byType(MaterialApp)));
  }

  testWidgets('cancel in the confirmation deletes nothing', (tester) async {
    await open(tester);
    await tester.tap(find.text('Delete everything'));
    await tester.pumpAndSettle();
    expect(find.text('Delete all data?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(await ActivityRepository(db).count(), 1);
    expect((await SettingsRepository(db).readPersonalInfo()).isEmpty, isFalse);
  });

  testWidgets('confirming erases data and returns to first-launch state', (
    tester,
  ) async {
    final container = await open(tester);
    await tester.tap(find.text('Delete everything'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('Delete everything'),
      ),
    );
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(await ActivityRepository(db).count(), 0);
    expect((await SettingsRepository(db).readPersonalInfo()).isEmpty, isTrue);
    expect(container.read(themeModeProvider), ThemeMode.system);
    expect(container.read(unitPreferencesProvider).distance, DistanceUnit.km);
    expect(container.read(onboardingCompletedProvider), isFalse);
    expect(find.text('Delete all my data'), findsNothing); // left Settings
    expect(find.text('Skip'), findsOneWidget); // first-launch onboarding
  });

  testWidgets('refused while an activity is open, nothing deleted', (
    tester,
  ) async {
    final container = await open(tester);
    container
        .read(trackingControllerProvider.notifier)
        .prepare(ActivityType.run, ActivityEnvironment.indoor);
    await container.read(trackingControllerProvider.notifier).startRecording();
    await tester.tap(find.text('Delete everything'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('Delete everything'),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Finish or discard the current activity first.'),
      findsOneWidget,
    );
    expect(await ActivityRepository(db).count(), 1);
    container.read(trackingControllerProvider.notifier).discard();
  });
}
