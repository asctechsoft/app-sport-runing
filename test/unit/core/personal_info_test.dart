import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sport_running/core/model/personal_info.dart';
import 'package:sport_running/data/local/app_database.dart';
import 'package:sport_running/data/preferences/settings_repository.dart';

void main() {
  group('ranges (RE-20, approved proposal)', () {
    test('weight 20-300 kg inclusive', () {
      expect(PersonalInfo.isValidWeightKg(19.9), isFalse);
      expect(PersonalInfo.isValidWeightKg(20), isTrue);
      expect(PersonalInfo.isValidWeightKg(300), isTrue);
      expect(PersonalInfo.isValidWeightKg(300.1), isFalse);
      expect(PersonalInfo.isValidWeightKg(double.nan), isFalse);
    });

    test('height 100-250 cm inclusive, unusual outside 120-220', () {
      expect(PersonalInfo.isValidHeightCm(99.9), isFalse);
      expect(PersonalInfo.isValidHeightCm(100), isTrue);
      expect(PersonalInfo.isValidHeightCm(250), isTrue);
      expect(PersonalInfo.isValidHeightCm(250.1), isFalse);
      expect(PersonalInfo.isUnusualHeightCm(119.9), isTrue);
      expect(PersonalInfo.isUnusualHeightCm(120), isFalse);
      expect(PersonalInfo.isUnusualHeightCm(220), isFalse);
      expect(PersonalInfo.isUnusualHeightCm(220.1), isTrue);
    });
  });

  group('conversions (hand calculated)', () {
    test('70 kg is 154.32 lb and back', () {
      // 70 x 2.20462262185 = 154.3235835
      expect(PersonalInfo.kgToLb(70), closeTo(154.3236, 0.0001));
      expect(PersonalInfo.lbToKg(PersonalInfo.kgToLb(70)), closeTo(70, 1e-9));
    });

    test('5 ft 10 in is 177.8 cm and back', () {
      // 70 in x 2.54 = 177.8
      expect(PersonalInfo.ftInToCm(5, 10), closeTo(177.8, 1e-9));
      expect(PersonalInfo.cmToFtIn(177.8), (5, 10.0));
    });

    test('inches that round up to 12 carry into the feet', () {
      // 182.87 cm = 71.998 in -> 6 ft 0 in
      expect(PersonalInfo.cmToFtIn(182.87), (6, 0.0));
    });
  });

  group('storage', () {
    late AppDatabase db;
    late SettingsRepository repo;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      repo = SettingsRepository(db);
    });
    tearDown(() => db.close());

    test('nothing stored reads as not provided, never 0', () async {
      final info = await repo.readPersonalInfo();
      expect(info.weightKg, isNull);
      expect(info.heightCm, isNull);
      expect(info.isEmpty, isTrue);
    });

    test('round trip and clearing one field', () async {
      await repo.savePersonalInfo(
        const PersonalInfo(weightKg: 70.5, heightCm: 178),
      );
      var info = await repo.readPersonalInfo();
      expect((info.weightKg, info.heightCm), (70.5, 178.0));
      await repo.savePersonalInfo(const PersonalInfo(heightCm: 178));
      info = await repo.readPersonalInfo();
      expect((info.weightKg, info.heightCm), (null, 178.0));
    });

    test('out-of-range values are refused and not stored', () async {
      await expectLater(
        repo.savePersonalInfo(const PersonalInfo(weightKg: 5)),
        throwsArgumentError,
      );
      await expectLater(
        repo.savePersonalInfo(const PersonalInfo(heightCm: 300)),
        throwsArgumentError,
      );
      expect((await repo.readPersonalInfo()).isEmpty, isTrue);
    });

    test('a corrupt stored value is treated as not provided', () async {
      await db.writeSetting(SettingsRepository.weightKgKey, 'abc');
      await db.writeSetting(SettingsRepository.heightCmKey, '9999');
      expect((await repo.readPersonalInfo()).isEmpty, isTrue);
    });
  });
}
