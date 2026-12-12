import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

part 'app_database.g.dart';

/// Key/value application settings (theme, language, ...). Values are plain text.
class AppSettings extends Table {
  TextColumn get key => text()();

  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// Local database (ADR-006). Schema v1 holds settings only; activity tables
/// are added in task B3-T02 together with a tested migration.
@DriftDatabase(tables: [AppSettings])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'sport_running'));

  /// Use an in-memory executor in tests.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Future<String?> readSetting(String key) async {
    final row = await (select(
      appSettings,
    )..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> writeSetting(String key, String value) {
    return into(appSettings).insertOnConflictUpdate(
      AppSettingsCompanion.insert(key: key, value: value),
    );
  }

  Future<void> deleteSetting(String key) {
    return (delete(appSettings)..where((t) => t.key.equals(key))).go();
  }
}

/// Opens a database through [open] and closes it when the owning provider is disposed
/// (e.g. when the root ProviderScope/container is disposed), so the connection never leaks.
AppDatabase openManagedDatabase(Ref ref, AppDatabase Function() open) {
  final db = open();
  ref.onDispose(db.close);
  return db;
}

/// Real database. Tests override it with an in-memory database.
final databaseProvider = Provider<AppDatabase>(
  (ref) => openManagedDatabase(ref, AppDatabase.new),
);
