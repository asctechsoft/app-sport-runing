import 'package:flutter_test/flutter_test.dart';
import 'package:sport_running/core/units/unit_preferences.dart';

void main() {
  test('defaults are km, kg, cm', () {
    const u = UnitPreferences();
    expect(
      (u.distance, u.weight, u.height),
      (DistanceUnit.km, WeightUnit.kg, HeightUnit.cm),
    );
  });

  test('copyWith changes only the given field and equality is by value', () {
    const base = UnitPreferences();
    final changed = base.copyWith(distance: DistanceUnit.mi);
    expect(changed.distance, DistanceUnit.mi);
    expect(changed.weight, WeightUnit.kg);
    expect(changed, isNot(base));
    expect(base.copyWith(), base);
  });
}
