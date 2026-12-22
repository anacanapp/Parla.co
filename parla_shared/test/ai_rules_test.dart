import 'dart:convert';

import 'package:parla_shared/parla_shared.dart';
import 'package:test/test.dart';

const _answers = SportAnswers(
  goals: ['tone'],
  areas: {'legs', 'glutes'},
  types: ['fitness'],
  level: 'beginner',
  days: 3,
  minutes: 25,
  injuries: {'knee'},
);

const _request = CoachRequest(
  answers: _answers,
  experience: 'under_6m',
  activity: 'some',
  equipment: {'mat'},
);

Map<String, Object?> _day(List<Map<String, Object?>> items) => {
  'type': 'fitness',
  'focus': ['legs', 'nose'],
  'items': items,
};

Map<String, Object?> _item(String id, [num sets = 3, num amount = 12]) => {
  'id': id,
  'sets': sets,
  'amount': amount,
  'rest': 45,
};

Map<String, Object?> _raw(List<Map<String, Object?>> items) => {
  'weeks': [
    for (var w = 0; w < 4; w++)
      {
        'workouts': [for (var d = 0; d < 3; d++) _day(items)],
      },
  ],
  'notes': [
    'Isın və yavaş başla.',
    'Bu zərərli deyil.',
    'glute_bridge zamanı ombanı sıx.',
    'made_up_move et.',
  ],
};

void main() {
  group('AiText', () {
    test('drops banned words and trims', () {
      expect(AiText.clean('  Yaxşı   məsləhət '), 'Yaxşı məsləhət');
      expect(AiText.clean('Bu məhsul zərərlidir'), isNull);
      expect(AiText.clean('It cures acne'), isNull);
      expect(AiText.clean('Это лечит кожу'), isNull);
      expect(AiText.clean('Your score is 8'), isNull);
      expect(AiText.clean(42), isNull);
      expect(AiText.clean('a' * 300, max: 10)!.length, 10);
    });

    test('drops health claims', () {
      expect(
        AiText.clean(
          'Kardio günləri tonusu artırır və ürək-damar sağlamlığını dəstəkləyir.',
        ),
        isNull,
      );
      expect(
        AiText.clean('Кардио укрепляет сердечно-сосудистую систему'),
        isNull,
      );
      expect(AiText.clean('Cardio boosts your metabolism'), isNull);
      expect(AiText.clean('It supports your immune system'), isNull);
      expect(AiText.clean('Kardio günlərində nəfəsini bərpa et.'), isNotNull);
    });

    test('writes exercise ids as names', () {
      expect(
        AiText.withNames(
          'Duruş üçün wall_angel və superman hərəkətlərini yavaş et.',
          (id) => exerciseNameOf(id, 'az'),
        ),
        'Duruş üçün ${exerciseNameOf('wall_angel', 'az')} və superman '
        'hərəkətlərini yavaş et.',
      );
      expect(exerciseNameOf('wall_angel', 'az'), isNot('wall_angel'));
      // An unknown id-like word drops the note.
      expect(AiText.withNames('Do made_up slowly', (_) => null), isNull);
      expect(AiText.withNames('No ids here', (_) => null), 'No ids here');
    });
  });

  group('CoachPlan.fromAi', () {
    test('keeps safe exercises, drops avoided, unknown and too hard ones', () {
      final plan = CoachPlan.fromAi(
        _raw([
          _item('glute_bridge'),
          _item('squat'), // knee: avoided
          _item('pushup'), // level 2: too hard
          _item('db_row'), // dumbbells: not available
          _item('made_up'),
          _item('calf_raise', 9, 200), // clamped
          _item('donkey_kick'),
          _item('face_yoga_x'),
        ]),
        request: _request,
        start: '2026-12-14',
        language: 'az',
      )!;
      expect(plan.weeks, hasLength(4));
      final ids = plan.weeks.first.first.items.map((i) => i.id).toList();
      expect(ids, ['glute_bridge', 'calf_raise', 'donkey_kick']);
      final calf = plan.weeks.first.first.items[1];
      expect((calf.sets, calf.amount), (5, 30));
      expect(plan.weeks.first.first.focus, ['legs']);
      expect(plan.notes, [
        'Isın və yavaş başla.',
        '${exerciseNameOf('glute_bridge', 'az')} zamanı ombanı sıx.',
      ]);
    });

    test('a stomach vacuum hold is cut to its 20 seconds', () {
      final plan = CoachPlan.fromAi(
        _raw([
          _item('glute_bridge'),
          _item('stomach_vacuum', 3, 60),
          _item('donkey_kick'),
        ]),
        request: _request,
        start: '2026-12-14',
        language: 'az',
      )!;
      final vacuum = plan.weeks.first.first.items[1];
      expect((vacuum.id, vacuum.amount), ('stomach_vacuum', 20));
    });

    test('too few usable exercises or weeks gives no plan', () {
      expect(
        CoachPlan.fromAi(
          _raw([_item('glute_bridge'), _item('squat')]),
          request: _request,
          start: '2026-12-14',
          language: 'az',
        ),
        isNull,
      );
      expect(
        CoachPlan.fromAi(
          {'weeks': []},
          request: _request,
          start: '2026-12-14',
          language: 'az',
        ),
        isNull,
      );
    });

    test('no AI plan with a doctor limit or pregnancy', () {
      for (final a in [
        _answers.copyWith(doctorLimit: true),
        _answers.copyWith(pregnancy: 'pregnant'),
      ]) {
        final r = CoachRequest(answers: a, experience: 'none', activity: 'low');
        expect(r.aiAllowed, isFalse);
        expect(
          CoachPlan.fromAi(
            _raw([
              _item('glute_bridge'),
              _item('calf_raise'),
              _item('donkey_kick'),
            ]),
            request: r,
            start: '2026-12-14',
            language: 'az',
          ),
          isNull,
        );
      }
    });

    test('round-trips through the sport document and builds week plans', () {
      final plan = CoachPlan.fromAi(
        _raw([
          _item('glute_bridge'),
          _item('calf_raise'),
          _item('march', 1, 40),
        ]),
        request: _request,
        start: '2026-12-14',
        language: 'az',
      )!;
      final doc = jsonEncode({
        'format': SportRules.format,
        'answers': _answers.toJson(),
        'coach': plan.toJson(),
      });
      expect(SportRules.isValid(doc), isTrue);
      final back = CoachPlan.fromJson(jsonDecode(doc)['coach'])!;
      final week = back.weekPlan(2);
      expect(week.workouts.map((w) => w.id), ['w1', 'w2', 'w3']);
      expect(week.workouts.first.items.last.amount, 40);
      final broken = jsonEncode({
        'format': SportRules.format,
        'coach': {'start': '2026-12-14', 'weeks': []},
      });
      expect(SportRules.isValid(broken), isFalse);
    });
  });

  group('CoachRequest', () {
    test('validates the extra answers', () {
      expect(CoachRequest.isValid(jsonEncode(_request.toJson())), isTrue);
      final bad = {..._request.toJson(), 'experience': 'forever'};
      expect(CoachRequest.isValid(jsonEncode(bad)), isFalse);
      final extra = {..._request.toJson(), 'weight': 60};
      expect(CoachRequest.isValid(jsonEncode(extra)), isFalse);
    });

    test('the new answers are checked, and numbers are never accepted', () {
      const full = CoachRequest(
        answers: _answers,
        experience: 'under_6m',
        activity: 'some',
        equipment: {'mat', 'band'},
        aim: 'fat_loss',
        place: 'home',
        avoid: {'jumping', 'floor'},
        feel: 'strong',
        event: 'wedding',
        energy: 'low',
      );
      final json = full.toJson();
      expect(CoachRequest.isValid(jsonEncode(json)), isTrue);
      final back = CoachRequest.fromJson(json);
      expect(back.aim, 'fat_loss');
      expect(back.avoid, {'jumping', 'floor'});
      expect(back.energy, 'low');
      for (final bad in [
        {...json, 'aim': 'lose_10kg'},
        {...json, 'energy': 'stressed'},
        {
          ...json,
          'avoid': ['none', 'floor'],
        },
        {...json, 'targetWeight': 55},
        {...json, 'height': 165},
      ]) {
        expect(CoachRequest.isValid(jsonEncode(bad)), isFalse, reason: '$bad');
      }
    });

    test('what she leaves out is not in the plan', () {
      const request = CoachRequest(
        answers: _answers,
        experience: 'none',
        activity: 'low',
        avoid: {'jumping', 'floor'},
      );
      expect(request.allows(exerciseById('jumping_jack')!), isFalse);
      expect(request.allows(exerciseById('glute_bridge')!), isFalse);
      expect(request.allows(exerciseById('squat')!), isTrue);
      expect(_request.allows(exerciseById('jumping_jack')!), isTrue);
      for (final id in {
        ...CoachOptions.jumpingExercises,
        ...CoachOptions.floorExercises,
      }) {
        expect(exerciseById(id), isNotNull, reason: id);
      }
    });
  });

  group('For you', () {
    Map<String, Object?> answersFor(String section) => {
      for (final q in forYouQuestions[section]!) q.id: [q.options.first.id],
    };

    test('every area has questions with texts in az, ru and en', () {
      expect(forYouQuestions.keys, ForYouSections.all);
      for (final qs in forYouQuestions.values) {
        for (final q in qs) {
          for (final l in ['az', 'ru', 'en']) {
            expect(q.text[l], isNotEmpty, reason: q.id);
            for (final o in q.options) {
              expect(o.text[l], isNotEmpty, reason: '${q.id}.${o.id}');
            }
          }
          expect(
            q.options.map((o) => o.id).toSet(),
            hasLength(q.options.length),
          );
        }
      }
    });

    test('answers are checked and warning signs send to a doctor', () {
      for (final s in ForYouSections.all) {
        final a = answersFor(s);
        expect(ForYouRules.answersValid(s, a), isTrue, reason: s);
        expect(ForYouRules.seeDoctor(s, a), isFalse, reason: s);
      }
      final face = answersFor('face');
      expect(
        ForYouRules.answersValid('face', {
          ...face,
          'weight': ['60'],
        }),
        isFalse,
      );
      expect(
        ForYouRules.answersValid('face', {
          ...face,
          'skin_type': ['dry', 'oily'],
        }),
        isFalse,
      );
      expect(
        ForYouRules.answersValid('face', {
          ...face,
          'warning': ['none', 'mole'],
        }),
        isFalse,
      );
      final mole = {
        ...face,
        'warning': ['mole'],
      };
      expect(ForYouRules.answersValid('face', mole), isTrue);
      expect(ForYouRules.seeDoctor('face', mole), isTrue);
    });

    test('advice is cleaned and catalogue ids are checked', () {
      final advice = ForYouAdvice.fromJson(
        {
          'summary': 'Quru dəri üçün yumşaq qulluq.',
          'steps': [
            {
              'when': 'morning',
              'productType': 'Nəmləndirici krem',
              'ingredients': ['seramidlər', 'qliserin'],
              'why': 'Dərinin baryerini dəstəkləyir.',
            },
            {
              'when': 'never',
              'productType': 'Skrab',
              'ingredients': [],
              'why': 'Bu zərərli maddələri təmizləyir.',
            },
          ],
          'catalog': [5, 99, '7', 5],
          'examples': [
            {
              'brand': 'CeraVe',
              'product': 'Moisturising Cream',
              'productType': 'Krem',
            },
            {'brand': '', 'product': 'X', 'productType': 'Y'},
          ],
          'avoid': ['Spirtli toniklər'],
        },
        section: 'face',
        language: 'az',
        productIds: {5, 7},
      )!;
      expect(advice.steps, hasLength(1));
      expect(advice.catalog, [5, 7]);
      expect(advice.examples.single.brand, 'CeraVe');
      final back = ForYouAdvice.fromJson(
        advice.toJson(),
        section: 'face',
        language: 'az',
      )!;
      expect(back.toJson(), advice.toJson());
    });
  });

  test('brand products per step, repeated in the list for older apps', () {
    final advice = ForYouAdvice.fromJson(
      {
        'summary': 'Yumşaq qulluq.',
        'steps': [
          {
            'when': 'morning',
            'productType': 'Təmizləyici',
            'ingredients': ['Glycerin'],
            'why': 'Dərini qurutmadan təmizləyir.',
            'products': [
              {'brand': 'CeraVe', 'product': 'Hydrating Cleanser'},
              {'brand': 'La Roche-Posay', 'product': 'Toleriane Cleanser'},
              {'brand': 'Bioderma', 'product': 'Sensibio Gel'},
              {'brand': 'Avène', 'product': 'Extra Gentle Cleanser'},
              {'brand': '', 'product': 'No brand'},
            ],
          },
        ],
        'catalog': [],
      },
      section: 'face',
      language: 'az',
    )!;
    final step = advice.steps.single;
    expect(
      [for (final p in step.products) p.brand],
      ['CeraVe', 'La Roche-Posay', 'Bioderma'],
    );
    expect(step.products.first.productType, 'Təmizləyici');
    expect(advice.examples, hasLength(3));
    final back = ForYouAdvice.fromJson(
      advice.toJson(),
      section: 'face',
      language: 'az',
    )!;
    expect(back.toJson(), advice.toJson());
  });

  test('the AI consent has a text in every interface language', () {
    final text = currentConsentText(ConsentKind.ai);
    for (final l in interfaceLanguages) {
      expect(text.bodyFor(l), isNotEmpty, reason: l);
    }
    expect(onboardingConsentKinds, isNot(contains(ConsentKind.ai)));
  });

  test('"Sənə özəl" has no "up to 3" limit and keeps up to 10 steps', () {
    for (final qs in forYouQuestions.values) {
      for (final q in qs) {
        expect(q.maxChoices, isNull, reason: q.id);
        expect(q.text['az'], isNot(contains('3-ə qədər')), reason: q.id);
      }
    }
    final answers = {
      for (final q in forYouQuestions['makeup']!) q.id: [q.options.first.id],
    };
    answers['focus'] = ['base', 'eyes', 'brows', 'lips', 'cheeks'];
    expect(ForYouRules.answersValid('makeup', answers), isTrue);

    final advice = ForYouAdvice.fromJson(
      {
        'summary': 'Tam makiyaj.',
        'steps': [
          for (var i = 0; i < 12; i++)
            {
              'area': i == 0 ? 'prep' : 'none',
              'when': 'as_needed',
              'productType': 'Addım $i',
              'ingredients': <String>[],
              'why': 'Səbəb.',
              'products': [
                {'brand': 'A$i', 'product': 'P'},
                {'brand': 'B$i', 'product': 'P'},
                {'brand': 'C$i', 'product': 'P'},
              ],
            },
        ],
        'catalog': [],
      },
      section: 'makeup',
      language: 'az',
    )!;
    expect(advice.steps, hasLength(ForYouAdvice.maxSteps));
    expect(advice.examples, hasLength(30));
    expect(advice.steps.first.area, 'prep');
    expect(advice.steps[1].area, isNull);
    expect(
      ForYouAdvice.fromJson(
        advice.toJson(),
        section: 'makeup',
        language: 'az',
      )!.steps.first.area,
      'prep',
    );
  });
  test('a partner offer is kept only when every field is valid', () {
    Map<String, Object?> offer([Map<String, Object?> change = const {}]) => {
      'partner': 'trendyol',
      'price': '24.90',
      'currency': 'AZN',
      'url': 'https://www.trendyol.com/p/1',
      'imageUrl': 'https://media.parla.az/partner/a.jpg',
      ...change,
    };
    final ok = ForYouOffer.fromJson(offer())!;
    expect(ok.partnerName, 'Trendyol');
    expect(ForYouOffer.fromJson(ok.toJson())!.toJson(), ok.toJson());
    for (final bad in [
      {'partner': 'Trendyol!'},
      {'price': '24.9'},
      {'price': '-1.00'},
      {'currency': 'manat'},
      {'url': 'http://www.trendyol.com/p/1'},
      {'url': 'javascript:alert(1)'},
    ]) {
      expect(ForYouOffer.fromJson(offer(bad)), isNull, reason: '$bad');
    }
    expect(
      ForYouOffer.fromJson(offer({'imageUrl': 'http://x.az/a.jpg'}))!.imageUrl,
      isNull,
    );
    final advice = ForYouAdvice.fromJson(
      {
        'summary': 'S.',
        'steps': [
          {
            'when': 'both',
            'productType': 'Krem',
            'ingredients': <String>[],
            'why': 'W.',
            'products': [
              {'brand': 'B', 'product': 'P', 'offer': offer()},
              {
                'brand': 'C',
                'product': 'Q',
                'offer': offer({'price': 'x'}),
              },
            ],
          },
        ],
        'avoid': <String>[],
        'tips': <String>[],
        'catalog': <int>[],
      },
      section: 'face',
      language: 'az',
    )!;
    final products = advice.steps.single.products;
    expect(products.first.offer?.price, '24.90');
    expect(products.last.offer, isNull);
  });
}
