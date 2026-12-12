import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/app.dart';
import '../core/logging/app_logger.dart';
import '../core/logging/logger_provider.dart';
import '../data/local/app_database.dart';
import '../core/units/unit_preferences.dart';
import '../data/preferences/settings_providers.dart';
import '../data/preferences/settings_repository.dart';

/// Initialises the app: logging, local database, saved preferences, then runs it.
/// No network, map or Firebase dependency (GPS recording must stay independent of them).
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  final logger = AppLogger();

  FlutterError.onError = (details) {
    logger.error('Flutter error', details.exception, details.stack);
    FlutterError.presentError(details);
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    logger.error('Unhandled async error', error, stack);
    return true;
  };

  final database = AppDatabase();
  final repository = SettingsRepository(database);
  // Each setting is read on its own so one unreadable value does not discard the others.
  Future<T> readOrDefault<T>(
    String name,
    Future<T> Function() read,
    T fallback,
  ) async {
    try {
      return await read();
    } on Object catch (e, st) {
      logger.error('Reading saved $name failed; using default', e, st);
      return fallback;
    }
  }

  final themeMode = await readOrDefault(
    'theme mode',
    repository.readThemeMode,
    ThemeMode.system,
  );
  final locale = await readOrDefault<Locale?>(
    'locale',
    repository.readLocale,
    null,
  );
  final units = await readOrDefault(
    'units',
    repository.readUnits,
    const UnitPreferences(),
  );
  final onboardingCompleted = await readOrDefault(
    'onboarding flag',
    repository.readOnboardingCompleted,
    false,
  );

  runApp(
    ProviderScope(
      overrides: [
        loggerProvider.overrideWithValue(logger),
        databaseProvider.overrideWith(
          (ref) => openManagedDatabase(ref, () => database),
        ),
        themeModeProvider.overrideWith(() => ThemeModeNotifier(themeMode)),
        localeProvider.overrideWith(() => LocaleNotifier(locale)),
        unitPreferencesProvider.overrideWith(
          () => UnitPreferencesNotifier(units),
        ),
        onboardingCompletedProvider.overrideWith(
          () => OnboardingCompletedNotifier(onboardingCompleted),
        ),
      ],
      child: const SportRunningApp(),
    ),
  );
}
