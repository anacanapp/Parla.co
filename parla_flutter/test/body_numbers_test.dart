import 'package:flutter_test/flutter_test.dart';
import 'package:parla/habits/habit_store.dart';
import 'package:parla/sport/body_numbers.dart';

void main() {
  test('estimates body fat from BMI and age, only for adults', () {
    // 165 cm, 60 kg: BMI 22.0; 1.2 × 22.04 + 0.23 × 30 − 5.4 = 27.9.
    expect(BodyRules.bodyFat(165, 60, 30), 28);
    expect(BodyRules.bodyFat(165, 60, 17), isNull);
    expect(BodyRules.bodyFat(165, 60, null), isNull);
  });

  test('a target below a BMI of 18.5 is refused', () {
    // 18.5 × 1.65² = 50.37 → 50.5 kg.
    expect(BodyRules.minTarget(165), 50.5);
    expect(BodyNumbers.check(165, 60, 50), BodyProblem.targetLow);
    expect(BodyNumbers.check(165, 60, 50.5), isNull);
    // Already underweight: no lower target at all.
    expect(BodyNumbers.check(170, 50, 49), BodyProblem.targetLow);
    // 18.5 × 1.70² = 53.5 kg.
    expect(BodyNumbers.check(170, 50, 54), isNull);
  });

  test('out-of-range numbers are refused', () {
    expect(BodyNumbers.check(120, 60, null), BodyProblem.height);
    expect(BodyNumbers.check(null, 60, null), BodyProblem.height);
    expect(BodyNumbers.check(165, 20, null), BodyProblem.weight);
    expect(BodyNumbers.check(165, 60, 250), BodyProblem.weight);
  });

  test('the aim the numbers suggest', () {
    expect(BodyRules.suggestedAim(70, 62), 'fat_loss');
    expect(BodyRules.suggestedAim(70, 70.5), 'maintain');
    expect(BodyRules.suggestedAim(55, 58), 'muscle');
    expect(BodyRules.suggestedAim(55, null), isNull);
  });

  test('kept per account on the phone and erased', () async {
    final store = MemoryHabitStore();
    BodyStore.store = store;
    const numbers = BodyNumbers(heightCm: 165, weightKg: 60.5, targetKg: 58);
    await BodyStore.write('user-1', numbers);
    final read = await BodyStore.read('user-1');
    expect(read?.weightKg, 60.5);
    expect(read?.targetKg, 58);
    expect(await BodyStore.read('user-2'), isNull);
    await BodyStore.erase('user-1');
    expect(await BodyStore.read('user-1'), isNull);
    // Tampered data is ignored.
    store.data['user-1'] = '{"height": 165, "weight": 60, "target": 30}';
    expect(await BodyStore.read('user-1'), isNull);
  });
}
