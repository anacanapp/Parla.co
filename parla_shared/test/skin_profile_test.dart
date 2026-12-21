import 'package:parla_shared/parla_shared.dart';
import 'package:test/test.dart';

QuizAnswers _a(Map<String, List<String>> chosen) => QuizAnswers(chosen: chosen);

void main() {
  test('combination skin with a warm undertone', () {
    final profile = skinProfileOf(
      _a({
        'skin_type': ['combination'],
        'undertone': ['warm'],
        'sun_reaction': ['burns_tans'],
        'concerns': ['blackheads', 'dark_spots', 'redness'],
      }),
    );
    expect(profile.map((i) => i.part), [
      SkinProfilePart.skinType,
      SkinProfilePart.undertone,
      SkinProfilePart.sun,
      SkinProfilePart.textures,
      SkinProfilePart.ingredients,
    ]);
    expect(profile.first.text!['az'], startsWith('Qarışıq dəri.'));
    expect(profile[1].text!['en'], startsWith('Warm undertone.'));
    expect(profile.last.names.map((n) => n['en']), [
      'Niacinamide',
      'Vitamin C',
      'Panthenol',
      'Centella',
    ]);
  });

  test('every part has az, ru and en', () {
    final profile = skinProfileOf(
      _a({
        'skin_type': ['dry'],
        'undertone': ['unsure'],
        'sensitivity': ['often'],
        'flushing': ['sometimes'],
        'sun_reaction': ['burns'],
        'marks_tendency': ['yes'],
        'concerns': ['dryness', 'fine_lines'],
      }),
    );
    expect(profile, hasLength(6));
    for (final item in profile) {
      for (final language in supportedLanguages) {
        if (item.text != null) {
          expect(item.text![language], isNotEmpty, reason: '$item $language');
        }
        for (final name in item.names) {
          expect(name[language], isNotEmpty);
        }
      }
    }
  });

  test('reactive skin gets no vitamin C', () {
    for (final answers in [
      {
        'sensitivity': ['often'],
      },
      {
        'flushing': ['often'],
      },
      {
        'diagnosed_conditions': ['rosacea'],
      },
    ]) {
      final ids = skinProfileIngredients(
        _a({
          ...answers,
          'concerns': ['dark_spots', 'fine_lines'],
        }),
      );
      expect(ids, isNot(contains('vitamin_c')), reason: '$answers');
      expect(ids, contains('panthenol'));
    }
  });

  test('never more than four ingredients, never actives', () {
    final ids = skinProfileIngredients(
      _a({
        'skin_type': ['dry'],
        'concerns': ['blackheads', 'dark_spots', 'redness'],
      }),
    );
    expect(ids, hasLength(skinProfileMaxIngredients));
    // Acids and retinoids stay with the routine rules.
    for (final item in skinProfileOf(
      _a({
        'skin_type': ['oily'],
      }),
    )) {
      final az = item.text?['az'] ?? '';
      expect(az, isNot(contains('retinoid')));
      expect(az.toLowerCase(), isNot(contains('zərərli')));
    }
  });

  test('nothing without skin answers', () {
    expect(
      skinProfileOf(
        _a({
          'hair_type': ['straight'],
        }),
      ),
      isEmpty,
    );
    // "Not sure" explains how to check, and suggests no textures.
    final unsure = skinProfileOf(
      _a({
        'skin_type': ['unsure'],
      }),
    );
    expect(unsure.map((i) => i.part), [SkinProfilePart.skinType]);
  });
}
