import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// BR-LC-01: nine languages. Every ARB file must define exactly the template keys
/// (NFR-LZ: no missing translation keys).
void main() {
  const expectedLocales = {
    'en',
    'vi',
    'es',
    'fr',
    'de',
    'pt',
    'ja',
    'ko',
    'zh',
  };
  final files = Directory('lib/l10n')
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.arb'))
      .toList();

  Map<String, dynamic> read(File f) =>
      jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;

  Set<String> messageKeys(Map<String, dynamic> m) =>
      m.keys.where((k) => !k.startsWith('@')).toSet();

  // Regional variants (pt_BR, zh_Hans) only inherit from their base language.
  final baseFiles = files
      .where((f) => !read(f)['@@locale'].toString().contains('_'))
      .toList();

  test('exactly the nine supported base languages exist, plus pt_BR and zh_Hans variants', () {
    final locales = baseFiles.map((f) => read(f)['@@locale'] as String).toSet();
    expect(locales, expectedLocales);
    final all = files.map((f) => read(f)['@@locale'] as String).toSet();
    expect(all, {...expectedLocales, 'pt_BR', 'zh_Hans'});
  });

  test('AI-translated languages are marked Pending Language Review', () {
    for (final f in baseFiles) {
      final loc = read(f)['@@locale'] as String;
      final status = read(f)['@@x-translation-status'] as String?;
      if (loc == 'en' || loc == 'vi') {
        expect(status, isNull, reason: loc);
      } else {
        expect(status, contains('Pending Language Review'), reason: loc);
      }
    }
  });

  test(
    'every ARB file defines the same message keys as the English template',
    () {
      final template = messageKeys(read(File('lib/l10n/app_en.arb')));
      for (final f in baseFiles) {
        expect(messageKeys(read(f)), template, reason: f.path);
      }
    },
  );

  test('no message value is empty', () {
    for (final f in baseFiles) {
      for (final e in read(f).entries.where((e) => !e.key.startsWith('@'))) {
        expect(
          (e.value as String).trim(),
          isNotEmpty,
          reason: '${f.path}:${e.key}',
        );
      }
    }
  });
}
