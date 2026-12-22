import 'package:parla_shared/parla_shared.dart';
import 'package:test/test.dart';

QuizAnswers _answers(
  Map<String, List<String>> chosen, {
  Set<String> declined = const {},
}) => QuizAnswers(chosen: chosen, declined: declined);

void main() {
  group('quiz content', () {
    test('ids are unique and every text exists in every language', () {
      final ids = quizQuestions.map((q) => q.id).toList();
      expect(ids.toSet().length, ids.length);
      for (final q in quizQuestions) {
        for (final language in supportedLanguages) {
          expect(q.text[language], isNotEmpty, reason: '${q.id} $language');
          for (final o in q.options) {
            expect(
              o.text[language],
              isNotEmpty,
              reason: '${q.id}.${o.id} $language',
            );
          }
        }
        final optionIds = q.options.map((o) => o.id).toList();
        expect(optionIds.toSet().length, optionIds.length, reason: q.id);
      }
    });

    test('sample content is never marked approved', () {
      expect(quizQuestions.where((q) => q.approved), isEmpty);
    });

    test('health questions are sensitive and declinable', () {
      for (final q in quizQuestions.where(
        (q) => q.section == QuizSection.health,
      )) {
        expect(q.sensitive, isTrue, reason: q.id);
        expect(q.declinable, isTrue, reason: q.id);
      }
    });

    test('warning signs are never stored', () {
      expect(quizQuestion('warning_signs')!.stored, isFalse);
    });

    test('answer validation', () {
      final skin = quizQuestion('skin_type')!;
      expect(skin.accepts(['oily']), isTrue);
      expect(skin.accepts([]), isFalse);
      expect(skin.accepts(['oily', 'dry']), isFalse);
      expect(skin.accepts(['shiny']), isFalse);

      final allergies = quizQuestion('allergies')!;
      expect(allergies.accepts(['fragrance', 'lanolin']), isTrue);
      expect(allergies.accepts(['fragrance', 'none']), isFalse);
      expect(allergies.accepts(['lanolin', 'lanolin']), isFalse);
      expect(allergies.accepts(['nickel']), isFalse);
    });

    test('red flags', () {
      expect(hasRedFlag(_answers({})), isFalse);
      expect(
        hasRedFlag(
          _answers({
            'warning_signs': ['none'],
          }),
        ),
        isFalse,
      );
      expect(
        hasRedFlag(
          _answers({
            'warning_signs': ['changing_mole'],
          }),
        ),
        isTrue,
      );
    });
  });

  test('the v2 questions are all there, with why we ask', () {
    expect(quizQuestions.map((q) => q.id), [
      'skin_type',
      'sensitivity',
      'flushing',
      'concerns',
      'marks_tendency',
      'sun_reaction',
      'undertone',
      'pregnancy',
      'diagnosed_conditions',
      'medications',
      'allergies',
      'sun_exposure',
      'makeup_spf',
      'routine_level',
      'actives_experience',
      'fragrance_pref',
      'body_skin',
      'body_concerns',
      'hair_type',
      'scalp',
      'hair_concerns',
      'heat_styling',
      'wash_frequency',
      'hair_treated',
      'warning_signs',
    ]);
    expect(quizContentVersion, 'quiz-2026-12-tone1');
    // The age comes from the birth year; under 18 cannot sign up.
    expect(quizQuestion('age_range'), isNull);
    for (final q in quizQuestions.where(
      (q) => q.asked && q.id != 'warning_signs',
    )) {
      for (final language in supportedLanguages) {
        expect(q.why[language], isNotEmpty, reason: '${q.id} $language');
      }
    }
    expect(
      [for (final q in quizQuestions.where((q) => q.sensitive)) q.id],
      ['pregnancy', 'diagnosed_conditions', 'medications', 'allergies'],
    );
    for (final id in quizQuestionsAddedLater) {
      expect(quizQuestion(id), isNotNull, reason: id);
    }
  });

  test('older app builds keep working', () {
    // No longer asked, still accepted and still applied.
    final fragrance = quizQuestion('fragrance_pref')!;
    expect(fragrance.asked, isFalse);
    expect(fragrance.accepts(['avoid']), isTrue);
    // The limit of 3 is the app's: the server accepts more.
    final concerns = quizQuestion('concerns')!;
    expect(concerns.maxChoices, 3);
    expect(
      concerns.accepts(['breakouts', 'dark_spots', 'redness', 'pores']),
      isTrue,
    );
    // Every option id the old set had is still there.
    const old = {
      'skin_type': ['dry', 'oily', 'combination', 'normal', 'unsure'],
      'sensitivity': ['often', 'sometimes', 'never'],
      'concerns': [
        'breakouts',
        'dark_spots',
        'redness',
        'dryness',
        'fine_lines',
        'pores',
        'none',
      ],
      'medications': ['oral_isotretinoin', 'topical_rx', 'none', 'prefer_not'],
      'allergies': ['fragrance', 'preservatives', 'lanolin', 'none', 'unsure'],
      'scalp': ['oily', 'dry', 'flaky', 'normal'],
      'warning_signs': [
        'changing_mole',
        'non_healing',
        'hair_loss',
        'painful_rash',
        'none',
      ],
    };
    for (final MapEntry(key: id, value: options) in old.entries) {
      for (final o in options) {
        expect(quizQuestion(id)!.option(o), isNotNull, reason: '$id.$o');
      }
    }
  });

  test('none and prefer-not cannot be combined', () {
    final dx = quizQuestion('diagnosed_conditions')!;
    expect(dx.accepts(['rosacea', 'psoriasis']), isTrue);
    expect(dx.accepts(['rosacea', 'none']), isFalse);
    expect(dx.accepts(['rosacea', 'prefer_not']), isFalse);
    final scalp = quizQuestion('scalp')!;
    expect(scalp.accepts(['oily', 'flaky']), isTrue);
    expect(scalp.accepts(['oily', 'normal']), isFalse);
  });

  test('the new warning signs send to a doctor', () {
    for (final id in ['severe_acne', 'swelling']) {
      expect(
        hasRedFlag(
          _answers({
            'warning_signs': [id],
          }),
        ),
        isTrue,
        reason: id,
      );
    }
  });
}
