import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/logging/logger_provider.dart';
import '../../core/model/personal_info.dart';
import '../../core/units/unit_preferences.dart';
import '../local/app_database.dart';
import 'settings_repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SettingsRepository(ref.watch(databaseProvider)),
);

/// Base for preference notifiers: set the new state, persist it, and on failure
/// restore the previous state and log (no silent divergence between UI and storage).
abstract class PersistedNotifier<T> extends Notifier<T> {
  /// Sets the in-memory value without writing (used after all stored data was deleted).
  void resetInMemory(T value) => state = value;

  Future<void> update(
    T value,
    Future<void> Function(SettingsRepository) save,
    String what,
  ) async {
    final previous = state;
    state = value;
    try {
      await save(ref.read(settingsRepositoryProvider));
    } on Object catch (e, st) {
      state = previous;
      ref.read(loggerProvider).error('Saving $what failed', e, st);
    }
  }
}

/// Theme mode (Light / Dark / System). The initial value is read from the
/// database before the first frame (see bootstrap).
class ThemeModeNotifier extends PersistedNotifier<ThemeMode> {
  ThemeModeNotifier([this._initial = ThemeMode.system]);

  final ThemeMode _initial;

  @override
  ThemeMode build() => _initial;

  Future<void> select(ThemeMode mode) =>
      update(mode, (r) => r.saveThemeMode(mode), 'theme mode');
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

/// Selected locale; null means "follow the device language".
class LocaleNotifier extends PersistedNotifier<Locale?> {
  LocaleNotifier([this._initial]);

  final Locale? _initial;

  @override
  Locale? build() => _initial;

  Future<void> select(Locale? locale) =>
      update(locale, (r) => r.saveLocale(locale), 'locale');
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale?>(
  LocaleNotifier.new,
);

class UnitPreferencesNotifier extends PersistedNotifier<UnitPreferences> {
  UnitPreferencesNotifier([this._initial = const UnitPreferences()]);

  final UnitPreferences _initial;

  @override
  UnitPreferences build() => _initial;

  Future<void> save(UnitPreferences units) =>
      update(units, (r) => r.saveUnits(units), 'units');
}

final unitPreferencesProvider =
    NotifierProvider<UnitPreferencesNotifier, UnitPreferences>(
      UnitPreferencesNotifier.new,
    );

class OnboardingCompletedNotifier extends PersistedNotifier<bool> {
  OnboardingCompletedNotifier([this._initial = false]);

  final bool _initial;

  @override
  bool build() => _initial;

  Future<void> complete() =>
      update(true, (r) => r.saveOnboardingCompleted(true), 'onboarding flag');
}

final onboardingCompletedProvider =
    NotifierProvider<OnboardingCompletedNotifier, bool>(
      OnboardingCompletedNotifier.new,
    );

/// Personal info read from the local database; invalidate after saving.
final personalInfoProvider = FutureProvider<PersonalInfo>(
  (ref) => ref.watch(settingsRepositoryProvider).readPersonalInfo(),
);
