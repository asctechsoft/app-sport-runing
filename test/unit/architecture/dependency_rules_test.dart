import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Enforces dependency rules from docs/architecture/source-structure.md and
/// .claude/rules/architecture.md.
void main() {
  List<File> dartFiles(String dir) => Directory(dir).existsSync()
      ? Directory(dir)
            .listSync(recursive: true)
            .whereType<File>()
            .where((f) => f.path.endsWith('.dart'))
            .toList()
      : <File>[];

  List<String> imports(File f) => f
      .readAsLinesSync()
      .where((l) => l.startsWith('import ') || l.startsWith('export '))
      .toList();

  String norm(String p) => p.replaceAll('\\', '/');

  test('a feature never imports the data layer of another feature', () {
    final offenders = <String>[];
    for (final f in dartFiles('lib/features')) {
      final path = norm(f.path);
      final feature = path.split('/')[2];
      for (final line in imports(f)) {
        final m = RegExp(r'features/(\w+)/data').firstMatch(line);
        if (m != null && m.group(1) != feature) offenders.add('$path: $line');
        final rel = RegExp(r"'\.\./\.\./(\w+)/data").firstMatch(line);
        if (rel != null && rel.group(1) != feature) {
          offenders.add('$path: $line');
        }
      }
    }
    expect(offenders, isEmpty);
  });

  test('domain code does not import Flutter, Firebase or Drift', () {
    final offenders = <String>[];
    for (final f in dartFiles('lib')) {
      if (!norm(f.path).contains('/domain/')) continue;
      for (final line in imports(f)) {
        if (RegExp(
          r'package:(flutter|material_ui|firebase|cloud_firestore|drift)',
        ).hasMatch(line)) {
          offenders.add('${f.path}: $line');
        }
      }
    }
    expect(offenders, isEmpty);
  });

  test('core and data do not depend on features or app', () {
    final offenders = <String>[];
    for (final dir in ['lib/core', 'lib/data']) {
      for (final f in dartFiles(dir)) {
        for (final line in imports(f)) {
          if (RegExp(r'(features|/app/)').hasMatch(line)) {
            offenders.add('${f.path}: $line');
          }
        }
      }
    }
    expect(offenders, isEmpty);
  });

  test('GPS/network/Firebase packages are not used in the foundation', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    for (final p in [
      'firebase_',
      'cloud_firestore',
      // google_maps_flutter was allowed by the PO on 2026-12-13 (temporary, behind MapView).
      'geolocator',
    ]) {
      expect(pubspec.contains(p), isFalse, reason: p);
    }
  });

  test('only lib/shared/map imports the Google Maps package (ADR-010)', () {
    final offenders = <String>[];
    for (final f in Directory('lib').listSync(recursive: true)) {
      if (f is! File || !f.path.endsWith('.dart')) continue;
      final path = f.path.replaceAll('\\', '/');
      if (path.startsWith('lib/shared/map/')) continue;
      if (f.readAsStringSync().contains('package:google_maps_flutter')) {
        offenders.add(path);
      }
    }
    expect(offenders, isEmpty);
  });
}
