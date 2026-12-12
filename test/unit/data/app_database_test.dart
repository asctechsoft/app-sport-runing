import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sport_running/data/local/app_database.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;

  setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('schema version is 2', () {
    expect(db.schemaVersion, 2);
  });

  test('reading a missing setting returns null', () async {
    expect(await db.readSetting('missing'), isNull);
  });

  test('write then read returns the stored value', () async {
    await db.writeSetting('k', 'v');
    expect(await db.readSetting('k'), 'v');
  });

  test('writing the same key replaces the value (single row)', () async {
    await db.writeSetting('k', 'one');
    await db.writeSetting('k', 'two');
    expect(await db.readSetting('k'), 'two');
    expect((await db.select(db.appSettings).get()).length, 1);
  });

  test('delete removes the setting', () async {
    await db.writeSetting('k', 'v');
    await db.deleteSetting('k');
    expect(await db.readSetting('k'), isNull);
  });

  test(
    'managed database is closed when its provider container is disposed',
    () async {
      final probe = _CloseSpyDatabase();
      final container = ProviderContainer(
        overrides: [
          databaseProvider.overrideWith(
            (ref) => openManagedDatabase(ref, () => probe),
          ),
        ],
      );
      expect(await container.read(databaseProvider).readSetting('x'), isNull);
      expect(probe.closeCalls, 0);

      container.dispose();

      expect(probe.closeCalls, 1);
    },
  );
}

class _CloseSpyDatabase extends AppDatabase {
  _CloseSpyDatabase() : super.forTesting(NativeDatabase.memory());

  int closeCalls = 0;

  @override
  Future<void> close() {
    closeCalls++;
    return super.close();
  }
}
