/// Optional personal data (FR-M05-11). Stored in SI units; `null` means "not provided" and is
/// shown as `--` where it is needed, never replaced by a default (BR-CAL-03).
///
/// Valid ranges are the PO-approved proposal (RE-20, data-model.md section 5): they only block
/// impossible input and are not medical thresholds.
class PersonalInfo {
  const PersonalInfo({this.weightKg, this.heightCm});

  static const double minWeightKg = 20;
  static const double maxWeightKg = 300;
  static const double minHeightCm = 100;
  static const double maxHeightCm = 250;

  /// Heights outside this band are accepted but the user is asked to double-check.
  static const double usualMinHeightCm = 120;
  static const double usualMaxHeightCm = 220;

  static const double poundsPerKg = 2.20462262185;
  static const double cmPerInch = 2.54;

  final double? weightKg;
  final double? heightCm;

  bool get isEmpty => weightKg == null && heightCm == null;

  static bool isValidWeightKg(double kg) =>
      kg.isFinite && kg >= minWeightKg && kg <= maxWeightKg;

  static bool isValidHeightCm(double cm) =>
      cm.isFinite && cm >= minHeightCm && cm <= maxHeightCm;

  static bool isUnusualHeightCm(double cm) =>
      cm < usualMinHeightCm || cm > usualMaxHeightCm;

  static double lbToKg(double lb) => lb / poundsPerKg;
  static double kgToLb(double kg) => kg * poundsPerKg;

  static double ftInToCm(double feet, double inches) =>
      (feet * 12 + inches) * cmPerInch;

  /// Whole feet and the remaining inches (one decimal is enough for display).
  static (int feet, double inches) cmToFtIn(double cm) {
    final totalIn = cm / cmPerInch;
    var feet = totalIn ~/ 12;
    var inches = totalIn - feet * 12;
    if (inches >= 11.95) {
      feet += 1;
      inches = 0;
    }
    return (feet, double.parse(inches.toStringAsFixed(1)));
  }

  @override
  bool operator ==(Object other) =>
      other is PersonalInfo &&
      other.weightKg == weightKg &&
      other.heightCm == heightCm;

  @override
  int get hashCode => Object.hash(weightKg, heightCm);
}
