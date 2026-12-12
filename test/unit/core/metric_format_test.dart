import 'package:flutter_test/flutter_test.dart';
import 'package:sport_running/core/format/metric_format.dart';
import 'package:sport_running/core/units/unit_preferences.dart';

void main() {
  group('formatDuration', () {
    test('under an hour is MM:SS', () {
      expect(formatDuration(0), '00:00');
      expect(formatDuration(59999), '00:59');
      expect(formatDuration(65000), '01:05');
    });

    test('one hour or more is H:MM:SS', () {
      expect(formatDuration(3600000), '1:00:00');
      expect(formatDuration(3723000), '1:02:03');
    });

    test(
      'negative is clamped to zero',
      () => expect(formatDuration(-5), '00:00'),
    );
  });

  group('formatDistance (BR-DM-05, BR-DM-06)', () {
    test('null is -- in both units', () {
      expect(formatDistance(null, DistanceUnit.km), '--');
      expect(formatDistance(null, DistanceUnit.mi), '--');
    });

    test(
      '5000 m is 5.00 km',
      () => expect(formatDistance(5000, DistanceUnit.km), '5.00 km'),
    );

    test('1609.344 m is exactly 1.00 mi', () {
      expect(formatDistance(1609.344, DistanceUnit.mi), '1.00 mi');
    });

    test('10 km is 6.21 mi (10000 / 1609.344 = 6.2137)', () {
      expect(formatDistance(10000, DistanceUnit.mi), '6.21 mi');
    });

    test(
      'a real zero is shown as 0.00 (measured zero differs from unknown)',
      () {
        expect(formatDistance(0, DistanceUnit.km), '0.00 km');
      },
    );
  });

  group('formatPace', () {
    test(
      '300 s/km is 5:00 /km',
      () => expect(formatPace(300, DistanceUnit.km), '5:00 /km'),
    );

    test('300 s/km is 8:03 /mi (300 x 1.609344 = 482.8 s)', () {
      expect(formatPace(300, DistanceUnit.mi), '8:03 /mi');
    });

    test('null, zero, infinity and NaN show --', () {
      for (final v in [null, 0.0, -1.0, double.infinity, double.nan]) {
        expect(formatPace(v, DistanceUnit.km), '--');
      }
    });
  });

  group('formatSpeed', () {
    test(
      '5 m/s is 18.0 km/h',
      () => expect(formatSpeed(5, DistanceUnit.km), '18.0 km/h'),
    );

    test('5 m/s is 11.2 mph (5 x 3600 / 1609.344 = 11.18)', () {
      expect(formatSpeed(5, DistanceUnit.mi), '11.2 mph');
    });

    test(
      'null shows --',
      () => expect(formatSpeed(null, DistanceUnit.km), '--'),
    );
  });
}
