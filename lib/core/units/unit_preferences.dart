/// Display units chosen by the user (FR-M05-02..05, BR-DM-05). Stored values are always SI;
/// these only affect formatting, so changing them never changes saved data.
enum DistanceUnit { km, mi }

enum WeightUnit { kg, lb }

enum HeightUnit { cm, ftIn }

class UnitPreferences {
  const UnitPreferences({
    this.distance = DistanceUnit.km,
    this.weight = WeightUnit.kg,
    this.height = HeightUnit.cm,
  });

  final DistanceUnit distance;
  final WeightUnit weight;
  final HeightUnit height;

  UnitPreferences copyWith({
    DistanceUnit? distance,
    WeightUnit? weight,
    HeightUnit? height,
  }) {
    return UnitPreferences(
      distance: distance ?? this.distance,
      weight: weight ?? this.weight,
      height: height ?? this.height,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is UnitPreferences &&
      other.distance == distance &&
      other.weight == weight &&
      other.height == height;

  @override
  int get hashCode => Object.hash(distance, weight, height);
}
