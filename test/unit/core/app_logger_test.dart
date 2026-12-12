import 'package:flutter_test/flutter_test.dart';
import 'package:sport_running/core/logging/app_logger.dart';

void main() {
  group('AppLogger.sanitize', () {
    test('redacts GPS coordinates', () {
      expect(
        AppLogger.sanitize('pos 10.762622, 106.660172 acc 5.0'),
        'pos <coord>, <coord> acc 5.0',
      );
    });

    test('redacts negative coordinates', () {
      expect(AppLogger.sanitize('lat -33.8688197'), 'lat <coord>');
    });

    test('redacts e-mail addresses', () {
      expect(
        AppLogger.sanitize('user a.b+c@example.com failed'),
        'user <email> failed',
      );
    });

    test('redacts long opaque tokens but keeps short words', () {
      expect(AppLogger.sanitize('token ${'a' * 40} ok'), 'token <token> ok');
    });

    test('keeps ordinary numbers and text', () {
      expect(
        AppLogger.sanitize('distance 5.2 km in 30 min'),
        'distance 5.2 km in 30 min',
      );
    });
  });

  group('AppLogger output', () {
    test('error() sanitizes message and error object', () {
      final lines = <String>[];
      AppLogger(sink: lines.add).error('failed at 10.762622', 'x@y.com');
      expect(lines, ['[E] failed at <coord> | <email>']);
    });

    test('info() and warning() prefix levels', () {
      final lines = <String>[];
      final log = AppLogger(sink: lines.add)
        ..info('a')
        ..warning('b');
      expect(lines, ['[I] a', '[W] b']);
      expect(log, isNotNull);
    });
  });
}
