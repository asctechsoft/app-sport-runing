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

/// A finished activity (data-model.md `activity_sessions`, Proposed fields). Measures are stored in
/// SI units; nullable columns mean "not measured" and are never filled with 0.
/// Only saved activities live here: in-progress state is held in memory until recovery (B3-T12)
/// is designed after spike S-06.
@DataClassName('ActivityRow')
class Activities extends Table {
  TextColumn get id => text()();

  TextColumn get type => text()();

  TextColumn get environment => text()();

  DateTimeColumn get startedAtUtc => dateTime()();

  DateTimeColumn get endedAtUtc => dateTime()();

  IntColumn get tzOffsetMin => integer()();

  IntColumn get totalTimeMs => integer()();

  IntColumn get movingTimeMs => integer()();

  IntColumn get pausedTimeMs => integer()();

  RealColumn get distanceM => real().nullable()();

  TextColumn get name => text().nullable()();

  TextColumn get note => text().nullable()();

  TextColumn get appVersion => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Raw GPS points kept in full (accuracy, flags, segment) so metrics can be recomputed later.
@DataClassName('TrackPointRow')
class TrackPoints extends Table {
  TextColumn get sessionId =>
      text().references(Activities, #id, onDelete: KeyAction.cascade)();

  IntColumn get seq => integer()();

  DateTimeColumn get tsUtc => dateTime()();

  IntColumn get monoMs => integer()();

  RealColumn get lat => real()();

  RealColumn get lon => real()();

  RealColumn get hAccM => real()();

  RealColumn get altM => real().nullable()();

  RealColumn get speedMps => real().nullable()();

  IntColumn get segmentId => integer()();

  IntColumn get flags => integer()();

  @override
  Set<Column<Object>> get primaryKey => {sessionId, seq};
}

/// Local database (ADR-006). v1: settings. v2 (B3-T02): activities and track points.
@DriftDatabase(tables: [AppSettings, Activities, TrackPoints])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'sport_running'));

  /// Use an in-memory executor in tests.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 2;

  static final _activitiesStartedIndex = Index(
    'idx_activities_started',
    'CREATE INDEX idx_activities_started ON activities (started_at_utc DESC)',
  );

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await m.createIndex(_activitiesStartedIndex);
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(activities);
        await m.createTable(trackPoints);
        await m.createIndex(_activitiesStartedIndex);
      }
    },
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

  /// Removes everything the user created: activities and their points, personal info and all
  /// preferences (FR-XM01-06). One transaction, so a failure leaves the data untouched.
  Future<void> deleteAllUserData() {
    return transaction(() async {
      await delete(trackPoints).go();
      await delete(activities).go();
      await delete(appSettings).go();
    });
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
