import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:sport_running/core/logging/app_logger.dart';
import 'package:sport_running/core/logging/logger_provider.dart';
import 'package:sport_running/data/local/app_database.dart';
import 'package:sport_running/data/preferences/settings_repository.dart';
import 'package:sport_running/data/preferences/settings_providers.dart';

class _FailingRepository extends SettingsRepository {
  _FailingRepository(super.db);

  @override
  Future<void> saveThemeMode(ThemeMode mode) => throw StateError('disk full');
}

void main() {
  test(
    'selecting a theme persists through the real repository and in-memory DB',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final container = ProviderContainer(
        overrides: [databaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);

      await container.read(themeModeProvider.notifier).select(ThemeMode.dark);

      expect(container.read(themeModeProvider), ThemeMode.dark);
      expect(await SettingsRepository(db).readThemeMode(), ThemeMode.dark);
    },
  );

  test(
    'a failed save restores the previous state and logs a sanitized error',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final lines = <String>[];
      final container = ProviderContainer(
        overrides: [
          databaseProvider.overrideWithValue(db),
          settingsRepositoryProvider.overrideWithValue(_FailingRepository(db)),
          loggerProvider.overrideWithValue(AppLogger(sink: lines.add)),
        ],
      );
      addTearDown(container.dispose);

      await container.read(themeModeProvider.notifier).select(ThemeMode.dark);

      expect(container.read(themeModeProvider), ThemeMode.system);
      expect(lines.first, contains('Saving theme mode failed'));
    },
  );
}
