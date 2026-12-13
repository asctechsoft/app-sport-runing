import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sport_running/app/app.dart';
import 'package:sport_running/core/units/unit_preferences.dart';
import 'package:sport_running/core/platform/clock.dart';
import 'package:sport_running/core/platform/fake_location_service.dart';
import 'package:sport_running/core/platform/permission_gateway.dart';
import 'package:sport_running/data/local/app_database.dart';
import 'package:sport_running/data/preferences/settings_providers.dart';
import 'package:sport_running/features/tracking/application/tracking_controller.dart';
import 'package:sport_running/data/preferences/settings_repository.dart';
import 'package:sport_running/features/settings/presentation/settings_screen.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late MockSettingsRepository repo;
  late AppDatabase db;

  setUpAll(() {
    registerFallbackValue(ThemeMode.system);
    registerFallbackValue(const UnitPreferences());
  });

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    repo = MockSettingsRepository();
    when(() => repo.saveThemeMode(any())).thenAnswer((_) async {});
    when(() => repo.saveLocale(any())).thenAnswer((_) async {});
    when(() => repo.saveUnits(any())).thenAnswer((_) async {});
    when(() => repo.saveOnboardingCompleted(any())).thenAnswer((_) async {});
  });

  Widget app({
    ThemeMode theme = ThemeMode.system,
    Locale? locale = const Locale('en'),
    bool onboardingDone = true,
    UnitPreferences units = const UnitPreferences(),
  }) {
    return ProviderScope(
      overrides: [
        settingsRepositoryProvider.overrideWithValue(repo),
        databaseProvider.overrideWithValue(db),
        autoTickProvider.overrideWithValue(false),
        clockProvider.overrideWithValue(FakeClock()),
        locationServiceProvider.overrideWithValue(
          FakeLocationService(route: const []),
        ),
        permissionGatewayProvider.overrideWithValue(FakePermissionGateway()),
        themeModeProvider.overrideWith(() => ThemeModeNotifier(theme)),
        localeProvider.overrideWith(() => LocaleNotifier(locale)),
        unitPreferencesProvider.overrideWith(
          () => UnitPreferencesNotifier(units),
        ),
        onboardingCompletedProvider.overrideWith(
          () => OnboardingCompletedNotifier(onboardingDone),
        ),
        packageInfoProvider.overrideWith(
          (ref) async => PackageInfo(
            appName: 'Sport Running',
            packageName: 'x',
            version: '1.2.3',
            buildNumber: '1',
          ),
        ),
      ],
      child: const SportRunningApp(),
    );
  }

  Future<void> boot(WidgetTester tester, Widget w) async {
    await tester.pumpWidget(w);
    await tester.pumpAndSettle();
  }

  ThemeMode currentThemeMode(WidgetTester tester) =>
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode!;

  Future<void> openSettings(WidgetTester tester) async {
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
  }

  group('first launch', () {
    testWidgets('video that cannot play falls back and buttons keep working', (
      tester,
    ) async {
      await boot(tester, app(onboardingDone: false));
      // No platform video support in tests: the player never becomes ready, times out, and the
      // fallback is shown.
      await tester.pump(const Duration(seconds: 9));
      await tester.pump();
      expect(
        find.byWidgetPredicate(
          (w) => w is Semantics && w.properties.label == 'Video unavailable',
        ),
        findsOneWidget,
      );
      expect(find.byIcon(Icons.directions_run), findsOneWidget);
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text('Your data stays with you'), findsOneWidget);
    });

    testWidgets('shows onboarding page 1 and no home yet', (tester) async {
      await boot(tester, app(onboardingDone: false));
      expect(find.text('Track every move'), findsOneWidget);
      expect(find.text('Ready to run?'), findsNothing);
    });

    testWidgets(
      'Continue twice then Get started reaches Home and persists the flag',
      (tester) async {
        await boot(tester, app(onboardingDone: false));
        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();
        expect(find.text('Your data stays with you'), findsOneWidget);
        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();
        expect(find.text('Ready when you are'), findsOneWidget);
        expect(find.text('Skip'), findsNothing);
        await tester.tap(find.text('Get started'));
        await tester.pumpAndSettle();
        expect(find.text('Ready to run?'), findsOneWidget);
        verify(() => repo.saveOnboardingCompleted(true)).called(1);
      },
    );

    testWidgets('Skip goes to Home and persists the flag', (tester) async {
      await boot(tester, app(onboardingDone: false));
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();
      expect(find.text('Ready to run?'), findsOneWidget);
      verify(() => repo.saveOnboardingCompleted(true)).called(1);
    });
  });

  group('returning user', () {
    testWidgets('goes straight to Home without onboarding (AC: not repeated)', (
      tester,
    ) async {
      await boot(tester, app());
      expect(find.text('Ready to run?'), findsOneWidget);
      expect(find.text('Track every move'), findsNothing);
      expect(find.text('No runs yet'), findsOneWidget);
    });

    testWidgets(
      'Home shows no phase 2 content (steps, weekly activity, streak)',
      (tester) async {
        await boot(tester, app());
        expect(find.textContaining('step', findRichText: true), findsNothing);
        expect(find.textContaining('Streak'), findsNothing);
      },
    );

    testWidgets('Vietnamese locale shows Vietnamese Home', (tester) async {
      await boot(tester, app(locale: const Locale('vi')));
      expect(find.text('Sẵn sàng chạy bộ?'), findsOneWidget);
      expect(find.text('Hôm nay'), findsOneWidget);
    });

    testWidgets('a locale with AI-translated text renders (Japanese)', (
      tester,
    ) async {
      await boot(tester, app(locale: const Locale('ja')));
      expect(find.text('走る準備はできましたか？'), findsOneWidget);
    });
  });

  group('navigation', () {
    testWidgets(
      'Run tab shows the setup screen and History tab the empty state',
      (tester) async {
        await boot(tester, app());
        await tester.tap(find.text('History'));
        await tester.pumpAndSettle();
        expect(find.text('No activities yet'), findsOneWidget);
        await tester.tap(find.text('Run').last);
        await tester.pumpAndSettle();
        expect(find.text('Start an activity'), findsOneWidget);
      },
    );

    testWidgets('Start run on Home opens the Run tab', (tester) async {
      await boot(tester, app());
      await tester.tap(find.text('Start run'));
      await tester.pumpAndSettle();
      expect(find.text('Start an activity'), findsOneWidget);
    });

    testWidgets('Settings tab shows current values and the app version', (
      tester,
    ) async {
      await boot(tester, app());
      await openSettings(tester);
      expect(find.text('English'), findsOneWidget);
      expect(
        find.text('Kilometers (km) · Kilograms (kg) · Centimeters (cm)'),
        findsOneWidget,
      );
      expect(find.text('System default'), findsOneWidget);
      expect(find.text('Version 1.2.3'), findsOneWidget);
    });

    testWidgets('Replay introduction opens onboarding', (tester) async {
      await boot(tester, app());
      await openSettings(tester);
      await tester.tap(find.text('Replay introduction'));
      await tester.pumpAndSettle();
      expect(find.text('Track every move'), findsOneWidget);
    });
  });

  group('settings', () {
    testWidgets('Privacy summary states facts and makes no compliance claim', (
      tester,
    ) async {
      await boot(tester, app());
      await openSettings(tester);
      await tester.tap(find.text('Privacy'));
      await tester.pumpAndSettle();
      expect(find.textContaining('stored on this device only'), findsOneWidget);
      expect(find.textContaining('private by default'), findsOneWidget);
      expect(find.textContaining('does not send analytics'), findsOneWidget);
      expect(find.textContaining('complian'), findsNothing);
      expect(find.textContaining('GDPR'), findsNothing);
    });

    testWidgets('selecting Dark applies and persists the theme mode', (
      tester,
    ) async {
      await boot(tester, app());
      await openSettings(tester);
      await tester.tap(find.text('Appearance'));
      await tester.pumpAndSettle();
      expect(currentThemeMode(tester), ThemeMode.system);
      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();
      expect(currentThemeMode(tester), ThemeMode.dark);
      verify(() => repo.saveThemeMode(ThemeMode.dark)).called(1);
      expect(
        Theme.of(tester.element(find.byType(Scaffold).last)).brightness,
        Brightness.dark,
      );
    });

    testWidgets('language: search filters, no match shows message', (
      tester,
    ) async {
      await boot(tester, app());
      await openSettings(tester);
      await tester.tap(find.text('Language'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'deu');
      await tester.pump();
      expect(find.text('Deutsch'), findsOneWidget);
      expect(find.text('English'), findsNothing);
      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pump();
      expect(find.text('No matching language'), findsOneWidget);
    });

    testWidgets(
      'language: choosing Tiếng Việt and Apply updates UI and persists',
      (tester) async {
        await boot(tester, app());
        await openSettings(tester);
        await tester.tap(find.text('Language'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Tiếng Việt'));
        await tester.pump();
        verifyNever(() => repo.saveLocale(any()));
        await tester.tap(find.text('Apply'));
        await tester.pumpAndSettle();
        verify(() => repo.saveLocale(const Locale('vi'))).called(1);
        expect(find.text('Ngôn ngữ'), findsOneWidget);
      },
    );

    testWidgets('units: Save is disabled until a change, then persists miles', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await boot(tester, app());
      await openSettings(tester);
      await tester.tap(find.text('Units'));
      await tester.pumpAndSettle();
      final save = find.widgetWithText(FilledButton, 'Save changes');
      expect(tester.widget<FilledButton>(save).onPressed, isNull);
      expect(
        find.text('Changing units does not change saved data.'),
        findsOneWidget,
      );
      await tester.tap(find.text('Miles (mi)'));
      await tester.pump();
      expect(tester.widget<FilledButton>(save).onPressed, isNotNull);
      await tester.tap(save);
      await tester.pumpAndSettle();
      verify(
        () => repo.saveUnits(const UnitPreferences(distance: DistanceUnit.mi)),
      ).called(1);
      expect(
        find.text('Miles (mi) · Kilograms (kg) · Centimeters (cm)'),
        findsOneWidget,
      );
    });
  });
}
