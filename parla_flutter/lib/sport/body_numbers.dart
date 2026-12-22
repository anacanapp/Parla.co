/// Height, weight and target weight for the AI coach (owner, 2026-12-21).
///
/// PHONE ONLY: kept in the platform's encrypted storage (iOS Keychain,
/// Android Keystore), never sent to the server or the AI, not in the
/// account's documents. The AI gets only the aim she picks ("fat_loss",
/// "maintain", ...), which the app may suggest from these numbers.
/// Deleted with the account and with "Delete my numbers".
///
/// The body-fat figure is an ESTIMATE from BMI and age (Deurenberg et al.
/// 1991, women: 1.2 × BMI + 0.23 × age − 5.4). It ignores muscle, so the
/// app says so next to it. A target below a BMI of 18.5 is refused.
/// NOT REVIEWED by a doctor or a lawyer yet (see ARCHITECTURE).
library;

import 'dart:convert';
import 'dart:math';

import '../habits/habit_store.dart';

/// Limits and formulas, in one place for the tests.
abstract final class BodyRules {
  static const minHeight = 140;
  static const maxHeight = 210;
  static const minWeight = 35.0;
  static const maxWeight = 200.0;

  /// The lowest BMI a target may have (WHO: below 18.5 is underweight).
  static const minTargetBmi = 18.5;

  static double bmi(int heightCm, double weightKg) =>
      weightKg / pow(heightCm / 100, 2);

  /// The lowest target weight for [heightCm], rounded up to 0.5 kg.
  static double minTarget(int heightCm) =>
      (minTargetBmi * pow(heightCm / 100, 2) * 2).ceil() / 2;

  /// Estimated body fat in percent for an adult woman of [age], or `null`
  /// under 18 or without an age.
  static int? bodyFat(int heightCm, double weightKg, int? age) {
    if (age == null || age < 18) return null;
    final value = 1.2 * bmi(heightCm, weightKg) + 0.23 * age - 5.4;
    return value.round().clamp(5, 60);
  }

  /// The aim the numbers suggest: lower target → fat_loss, higher →
  /// muscle, within 1 kg → maintain; `null` without a target.
  static String? suggestedAim(double weightKg, double? targetKg) {
    if (targetKg == null) return null;
    if (targetKg < weightKg - 1) return 'fat_loss';
    if (targetKg > weightKg + 1) return 'muscle';
    return 'maintain';
  }
}

/// Her numbers. All three are checked by [BodyNumbers.parse].
class BodyNumbers {
  const BodyNumbers({
    required this.heightCm,
    required this.weightKg,
    this.targetKg,
  });

  final int heightCm;
  final double weightKg;
  final double? targetKg;

  double get bmi => BodyRules.bmi(heightCm, weightKg);

  /// Below a healthy weight: weight loss is not offered.
  bool get underweight => bmi < BodyRules.minTargetBmi;

  int? bodyFat(int? age) => BodyRules.bodyFat(heightCm, weightKg, age);

  String? get suggestedAim => BodyRules.suggestedAim(weightKg, targetKg);

  /// What is wrong with the numbers, or `null` when they are fine.
  static BodyProblem? check(int? height, double? weight, double? target) {
    if (height == null ||
        height < BodyRules.minHeight ||
        height > BodyRules.maxHeight) {
      return BodyProblem.height;
    }
    if (weight == null ||
        weight < BodyRules.minWeight ||
        weight > BodyRules.maxWeight) {
      return BodyProblem.weight;
    }
    if (target != null) {
      if (target < BodyRules.minTarget(height)) return BodyProblem.targetLow;
      if (target > BodyRules.maxWeight) return BodyProblem.weight;
      final underweight =
          BodyRules.bmi(height, weight) < BodyRules.minTargetBmi;
      if (underweight && target < weight) return BodyProblem.targetLow;
    }
    return null;
  }

  Map<String, Object?> toJson() => {
    'format': 1,
    'height': heightCm,
    'weight': weightKg,
    'target': ?targetKg,
  };

  static BodyNumbers? fromJson(Object? json) {
    if (json is! Map) return null;
    final h = json['height'];
    final w = json['weight'];
    final t = json['target'];
    if (h is! int || w is! num || (t != null && t is! num)) return null;
    final target = (t as num?)?.toDouble();
    if (check(h, w.toDouble(), target) != null) return null;
    return BodyNumbers(heightCm: h, weightKg: w.toDouble(), targetKg: target);
  }
}

enum BodyProblem { height, weight, targetLow }

/// The numbers of each account on this phone.
abstract final class BodyStore {
  static HabitStore store = const SecureHabitStore.body();

  static Future<BodyNumbers?> read(String? account) async {
    if (account == null) return null;
    try {
      final raw = await store.read(account);
      return raw == null ? null : BodyNumbers.fromJson(jsonDecode(raw));
    } on Object {
      return null;
    }
  }

  static Future<void> write(String? account, BodyNumbers numbers) async {
    if (account == null) return;
    try {
      await store.write(account, jsonEncode(numbers.toJson()));
    } on Object {
      // Not kept: she can enter them again.
    }
  }

  /// "Delete my numbers" and account deletion.
  static Future<void> erase(String account) async {
    try {
      await store.delete(account);
    } on Object {
      // Nothing stored.
    }
  }
}
