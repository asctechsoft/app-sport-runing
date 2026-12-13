import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sport_running/app/app.dart';
import 'package:sport_running/core/model/tracking_types.dart';
import 'package:sport_running/core/platform/clock.dart';
import 'package:sport_running/core/platform/fake_location_service.dart';
import 'package:sport_running/core/platform/location_service.dart';
import 'package:sport_running/core/platform/permission_gateway.dart';
import 'package:sport_running/core/units/unit_preferences.dart';
import 'package:sport_running/data/activity/activity_record.dart';
import 'package:sport_running/data/activity/activity_repository.dart';
import 'package:sport_running/data/local/app_database.dart';
import 'package:sport_running/data/preferences/settings_providers.dart';
import 'package:sport_running/data/preferences/settings_repository.dart';
import 'package:sport_running/features/tracking/application/tracking_controller.dart';

import '../fixtures/sample_routes.dart';

class _MockSettings extends Mock implements SettingsRepository {}

/// Non-simulated, available source (stands in for the future real one).
class _RealLike extends FakeLocationService {
  _RealLike({required super.route});

  @override
  bool get isSimulated => false;
}

ActivityRecord _rec(
  String id,
  DateTime start, {
  String? name,
  double? distance = 5000,
}) => ActivityRecord(
  id: id,
  type: ActivityType.run,
  environment: ActivityEnvironment.outdoor,
  startedAtUtc: start,
  endedAtUtc: start.add(const Duration(minutes: 25)),
  tzOffsetMin: 0,
  totalTimeMs: 1500000,
  movingTimeMs: 1500000,
  pausedTimeMs: 0,
  distanceM: distance,
  name: name,
);

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late FakeClock clock;
  late FakePermissionGateway permissions;

  setUpAll(() {
    registerFallbackValue(ThemeMode.system);
    registerFallbackValue(const UnitPreferences());
  });

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    clock = FakeClock();
    permissions = FakePermissionGateway();
  });

  Widget app({
    LocationService? service,
    UnitPreferences units = const UnitPreferences(),
  }) {
    final repo = _MockSettings();
    when(() => repo.saveOnboardingCompleted(any())).thenAnswer((_) async {});
    return ProviderScope(
      overrides: [
        settingsRepositoryProvider.overrideWithValue(repo),
        databaseProvider.overrideWithValue(db),
        clockProvider.overrideWithValue(clock),
        autoTickProvider.overrideWithValue(false),
        locationServiceProvider.overrideWithValue(
          service ?? FakeLocationService(route: const []),
        ),
        permissionGatewayProvider.overrideWithValue(permissions),
        localeProvider.overrideWith(() => LocaleNotifier(const Locale('en'))),
        unitPreferencesProvider.overrideWith(
          () => UnitPreferencesNotifier(units),
        ),
        onboardingCompletedProvider.overrideWith(
          () => OnboardingCompletedNotifier(true),
        ),
      ],
      child: const SportRunningApp(),
    );
  }

  Future<void> boot(WidgetTester tester, Widget w) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(w);
    await tester.pumpAndSettle();
  }

  Future<void> openRunTab(WidgetTester tester) async {
    await tester.tap(find.text('Run').last);
    await tester.pumpAndSettle();
  }

  TrackingController controller(WidgetTester tester) =>
      ProviderScope.containerOf(tester.element(find.byType(MaterialApp)))
          .read(trackingControllerProvider.notifier);

  group('countdown (FR-M03-06, AC-19)', () {
    testWidgets('shows 3-2-1 before recording starts', (tester) async {
      await boot(tester, app());
      await openRunTab(tester);
      await tester.tap(find.text('Indoor'));
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'Start'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Get ready'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(controller(tester).state.status, SessionStatus.ready);
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('2'), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('1'), findsOneWidget);
      expect(controller(tester).state.status, SessionStatus.ready);
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(find.text('Recording'), findsOneWidget);
    });

    testWidgets('cancel during the countdown records and stores nothing', (
      tester,
    ) async {
      await boot(tester, app());
      await openRunTab(tester);
      await tester.tap(find.text('Indoor'));
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'Start'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Start an activity'), findsOneWidget);
      expect(controller(tester).state.session, isNull);
      await tester.pump(const Duration(seconds: 5));
      expect(find.text('Recording'), findsNothing);
      expect(await ActivityRepository(db).count(), 0);
    });
  });

  group('indoor activity, end to end', () {
    testWidgets('record, pause, finish, save and see it in Home and History', (
      tester,
    ) async {
      await boot(tester, app());
      await openRunTab(tester);
      await tester.tap(find.text('Indoor'));
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'Start'));
      await tester.pump(); // build the countdown
      await tester.pump(const Duration(seconds: 3)); // 3-2-1
      await tester.pumpAndSettle();

      expect(find.text('Recording'), findsOneWidget);
      expect(find.text('00:00'), findsWidgets);
      // Indoor: distance and pace/speed are not measured -> "--" (never 0).
      expect(find.text('--'), findsNWidgets(2));

      clock.advance(const Duration(minutes: 3));
      controller(tester).refresh();
      await tester.pump();
      expect(find.text('03:00'), findsWidgets);

      await tester.tap(find.text('Pause'));
      await tester.pump();
      expect(find.text('Paused'), findsOneWidget);
      clock.advance(const Duration(minutes: 1));
      controller(tester).refresh();
      await tester.pump();
      expect(find.text('04:00'), findsWidgets); // total keeps growing
      await tester.tap(find.text('Resume'));
      await tester.pump();
      expect(find.text('Recording'), findsOneWidget);

      await tester.tap(find.text('Finish'));
      await tester.pumpAndSettle();
      expect(find.text('Activity summary'), findsOneWidget);
      expect(find.text('Very short activity'), findsNothing); // 4 min indoor

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Activity saved'), findsOneWidget);
      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();

      // Home now shows the saved activity instead of the empty state.
      expect(find.text('No runs yet'), findsNothing);
      expect(find.textContaining('03:00'), findsOneWidget); // moving time
      await tester.tap(find.text('History'));
      await tester.pumpAndSettle();
      expect(find.text('Activities'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);
    });

    testWidgets(
      'an activity under 60 s shows the warning but can still be saved',
      (tester) async {
        await boot(tester, app());
        await openRunTab(tester);
        await tester.tap(find.text('Indoor'));
        await tester.pump();
        await tester.tap(find.widgetWithText(FilledButton, 'Start'));
        await tester.pump(); // build the countdown
        await tester.pump(const Duration(seconds: 3)); // 3-2-1
        await tester.pumpAndSettle();
        clock.advance(const Duration(seconds: 20));
        await tester.tap(find.text('Finish'));
        await tester.pumpAndSettle();
        expect(find.text('Very short activity'), findsOneWidget);
        await tester.tap(find.text('Save'));
        await tester.pumpAndSettle();
        expect(find.text('Activity saved'), findsOneWidget);
        expect(await ActivityRepository(db).count(), 1);
      },
    );

    testWidgets('discard on the live screen asks first and stores nothing', (
      tester,
    ) async {
      await boot(tester, app());
      await openRunTab(tester);
      await tester.tap(find.text('Indoor'));
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'Start'));
      await tester.pump(); // build the countdown
      await tester.pump(const Duration(seconds: 3)); // 3-2-1
      await tester.pumpAndSettle();
      await tester.tap(find.text('Discard'));
      await tester.pumpAndSettle();
      expect(find.text('Discard this activity?'), findsOneWidget);
      await tester.tap(find.text('Keep going'));
      await tester.pumpAndSettle();
      expect(find.text('Recording'), findsOneWidget);
      await tester.tap(find.text('Discard'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Discard'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Start an activity'), findsOneWidget);
      expect(await ActivityRepository(db).count(), 0);
    });
  });

  group('location permission in context (B2-T04)', () {
    final route = [for (final s in northRoute(count: 3)) FakeStep.sample(s)];

    testWidgets('denied: explanation shown, Start disabled until allowed', (
      tester,
    ) async {
      await boot(tester, app(service: _RealLike(route: route)));
      await openRunTab(tester);
      expect(find.text('Location access needed'), findsOneWidget);
      final start = find.widgetWithText(FilledButton, 'Start');
      expect(tester.widget<FilledButton>(start).onPressed, isNull);
      expect(
        permissions.requested,
        isEmpty,
      ); // nothing asked before the user acts

      await tester.tap(find.text('Allow location'));
      await tester.pumpAndSettle();
      expect(permissions.requested, [AppPermission.locationWhileInUse]);
      expect(find.text('Location access needed'), findsNothing);
      expect(tester.widget<FilledButton>(start).onPressed, isNotNull);
    });

    testWidgets('user refuses: stays blocked with an explanation', (
      tester,
    ) async {
      permissions = FakePermissionGateway(
        onRequest: {AppPermission.locationWhileInUse: PermissionState.denied},
      );
      await boot(tester, app(service: _RealLike(route: route)));
      await openRunTab(tester);
      await tester.tap(find.text('Allow location'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Location is off'), findsOneWidget);
      expect(
        tester
            .widget<FilledButton>(find.widgetWithText(FilledButton, 'Start'))
            .onPressed,
        isNull,
      );
    });

    testWidgets('permanently denied: offers system settings, not the dialog', (
      tester,
    ) async {
      permissions = FakePermissionGateway(
        states: {
          AppPermission.locationWhileInUse: PermissionState.permanentlyDenied,
        },
      );
      await boot(tester, app(service: _RealLike(route: route)));
      await openRunTab(tester);
      expect(find.text('Allow location'), findsNothing);
      await tester.tap(find.text('Open settings'));
      await tester.pump();
      expect(permissions.openSettingsCalls, 1);
      expect(permissions.requested, isEmpty);
    });

    testWidgets(
      'granted: no prompt, Start enabled, background permission never asked',
      (tester) async {
        permissions = FakePermissionGateway(
          states: {AppPermission.locationWhileInUse: PermissionState.granted},
        );
        await boot(tester, app(service: _RealLike(route: route)));
        await openRunTab(tester);
        expect(find.text('Location access needed'), findsNothing);
        expect(
          tester
              .widget<FilledButton>(find.widgetWithText(FilledButton, 'Start'))
              .onPressed,
          isNotNull,
        );
        expect(permissions.requested, isEmpty);
      },
    );

    testWidgets('indoor never needs location', (tester) async {
      await boot(tester, app(service: _RealLike(route: route)));
      await openRunTab(tester);
      await tester.tap(find.text('Indoor'));
      await tester.pump();
      expect(find.text('Location access needed'), findsNothing);
      expect(
        tester
            .widget<FilledButton>(find.widgetWithText(FilledButton, 'Start'))
            .onPressed,
        isNotNull,
      );
    });

    testWidgets(
      'no real GPS in this build: outdoor blocked with a clear message, indoor works',
      (tester) async {
        await boot(tester, app(service: const UnavailableLocationService()));
        await openRunTab(tester);
        expect(
          find.textContaining('GPS recording is not available'),
          findsOneWidget,
        );
        expect(
          tester
              .widget<FilledButton>(find.widgetWithText(FilledButton, 'Start'))
              .onPressed,
          isNull,
        );
        await tester.tap(find.text('Indoor'));
        await tester.pump();
        expect(
          tester
              .widget<FilledButton>(find.widgetWithText(FilledButton, 'Start'))
              .onPressed,
          isNotNull,
        );
      },
    );
  });

  group('simulated GPS', () {
    testWidgets('is labelled and never saved into history', (tester) async {
      final route = [for (final s in northRoute(count: 5)) FakeStep.sample(s)];
      await boot(tester, app(service: FakeLocationService(route: route)));
      await openRunTab(tester);
      expect(find.textContaining('SIMULATED DATA'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Start'));
      await tester.pump(); // build the countdown
      await tester.pump(const Duration(seconds: 3)); // 3-2-1
      await tester.pumpAndSettle();
      expect(find.textContaining('SIMULATED DATA'), findsOneWidget);
      clock.advance(const Duration(minutes: 2));
      await tester.tap(find.text('Finish'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();
      expect(await ActivityRepository(db).count(), 0);
      await tester.tap(find.text('History'));
      await tester.pumpAndSettle();
      expect(find.text('No activities yet'), findsOneWidget);
    });
  });

  group('history and details', () {
    Future<void> seed() async {
      final r = ActivityRepository(db);
      await r.save(
        _rec('a1', DateTime.utc(2026, 3, 1, 6), name: 'Lake loop'),
        const [],
      );
      await r.save(_rec('a2', DateTime.utc(2026, 3, 2, 6)), const []);
      await r.save(
        _rec('a3', DateTime.utc(2026, 3, 3, 6), distance: null),
        const [],
      );
    }

    testWidgets('lists newest first with totals; unknown distance shows --', (
      tester,
    ) async {
      await seed();
      await boot(tester, app());
      await tester.tap(find.text('History'));
      await tester.pumpAndSettle();
      expect(find.text('3'), findsOneWidget); // count
      expect(
        find.text('10.00 km'),
        findsOneWidget,
      ); // 5000 + 5000 + (unknown adds nothing)
      expect(find.textContaining('-- ·'), findsOneWidget);
      expect(find.text('Lake loop'), findsOneWidget);
    });

    testWidgets('switching units changes only the display', (tester) async {
      await seed();
      await boot(
        tester,
        app(units: const UnitPreferences(distance: DistanceUnit.mi)),
      );
      await tester.tap(find.text('History'));
      await tester.pumpAndSettle();
      expect(find.textContaining('3.11 mi'), findsWidgets); // 5000 / 1609.344
      expect((await ActivityRepository(db).get('a2'))!.distanceM, 5000);
    });

    testWidgets('detail: rename, then delete with confirmation', (
      tester,
    ) async {
      await seed();
      await boot(tester, app());
      await tester.tap(find.text('History'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Lake loop'));
      await tester.pumpAndSettle();
      expect(find.text('Activity details'), findsOneWidget);
      expect(find.text('5.00 km'), findsOneWidget);

      await tester.tap(find.byTooltip('Edit name and note'));
      await tester.pumpAndSettle();
      await tester.enterText(find.widgetWithText(TextField, 'Name'), 'Renamed');
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();
      expect(find.text('Renamed'), findsOneWidget);

      await tester.tap(find.byTooltip('Delete'));
      await tester.pumpAndSettle();
      expect(find.text('Delete this activity?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(await ActivityRepository(db).count(), 3);

      await tester.tap(find.byTooltip('Delete'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Delete'),
        ),
      );
      await tester.pumpAndSettle();
      expect(await ActivityRepository(db).count(), 2);
      expect(find.text('Renamed'), findsNothing);
    });

    testWidgets(
      'detail route is drawn only from stored points (offline MapView)',
      (tester) async {
        final r = ActivityRepository(db);
        await r.save(
          _rec('route', DateTime.utc(2026, 3, 4, 6), name: 'With route'),
          [
            for (final (i, s) in northRoute(count: 4).indexed)
              TrackPoint(seq: i, sample: s, segmentId: 0),
          ],
        );
        await boot(tester, app());
        await tester.tap(find.text('History'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('With route'));
        await tester.pumpAndSettle();
        expect(find.byType(CustomPaint), findsWidgets);
        expect(find.text('No route recorded'), findsNothing);
      },
    );
  });
}
