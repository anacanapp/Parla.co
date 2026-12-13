import 'dart:convert';

import 'package:parla_server/src/ai/ai_endpoint.dart';
import 'package:parla_server/src/ai/ai_gateway.dart';
import 'package:parla_server/src/generated/protocol.dart';
import 'package:parla_shared/parla_shared.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

TestSessionBuilder _as(TestSessionBuilder builder, String userId) =>
    builder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(userId, {}),
    );

Matcher _parlaError(String code) =>
    isA<ParlaException>().having((e) => e.code, 'code', code);

/// Records what would go to the provider and answers with [answer].
class _FakeAi implements AiGateway {
  _FakeAi(this.answer);

  Map<String, Object?>? answer;
  final users = <String>[];
  final systems = <String>[];

  @override
  Future<Map<String, Object?>?> json({
    required String system,
    required String user,
    required String schemaName,
    required Map<String, Object?> schema,
    int maxTokens = 4000,
    double temperature = 0.4,
  }) async {
    systems.add(system);
    users.add(user);
    return answer;
  }
}

String _coachRequest({String pregnancy = 'no'}) => jsonEncode({
  'answers': {
    'goals': ['tone'],
    'areas': ['legs'],
    'types': ['fitness'],
    'level': 'beginner',
    'days': 2,
    'minutes': 25,
    'dumbbells': false,
    'pregnancy': pregnancy,
    'injuries': ['knee'],
    'doctorLimit': false,
    'start': '2026-12-14',
  },
  'experience': 'none',
  'activity': 'low',
  'equipment': ['mat'],
});

Map<String, Object?> _coachAnswer() => {
  'weeks': [
    for (var w = 0; w < 4; w++)
      {
        'workouts': [
          for (var d = 0; d < 2; d++)
            {
              'type': 'fitness',
              'focus': ['legs'],
              'items': [
                for (final id in [
                  'march',
                  'glute_bridge',
                  'calf_raise',
                  'squat',
                ])
                  {'id': id, 'sets': 2, 'amount': 12, 'rest': 40},
              ],
            },
        ],
      },
  ],
  'notes': ['Yavaş başla.'],
};

Map<String, Object?> _faceAnswers({String warning = 'none'}) => {
  for (final q in forYouQuestions['face']!)
    q.id: [q.id == 'warning' ? warning : q.options.first.id],
};

void main() {
  const alice = '0b6c1f3e-8a4d-4c7e-9f21-3d5a7e9b1c01';

  withServerpod('Given the AI endpoint', (sessionBuilder, endpoints) {
    late _FakeAi fake;

    setUp(() {
      Ai.reset();
      fake = _FakeAi(_coachAnswer());
      Ai.gatewayFor = (_) => fake;
    });

    Future<void> decide(ConsentType type, ConsentKind kind) =>
        endpoints.consent.decide(
          _as(sessionBuilder, alice),
          consentType: type,
          granted: true,
          textVersion: currentConsentText(kind).version,
          language: 'az',
          source: 'app',
        );

    Future<void> grantBoth() async {
      await decide(ConsentType.health, ConsentKind.health);
      await decide(ConsentType.ai, ConsentKind.ai);
    }

    test('nothing goes to the AI without both consents', () async {
      final session = _as(sessionBuilder, alice);
      await expectLater(
        endpoints.ai.coachPlan(session, _coachRequest(), 'az'),
        throwsA(_parlaError(AiErrors.consentRequired)),
      );
      await decide(ConsentType.health, ConsentKind.health);
      await expectLater(
        endpoints.ai.coachPlan(session, _coachRequest(), 'az'),
        throwsA(_parlaError(AiErrors.consentRequired)),
      );
      expect(fake.users, isEmpty);
    });

    test(
      'a coach plan keeps only safe exercises and sends no identity',
      () async {
        await grantBoth();
        final session = _as(sessionBuilder, alice);
        final plan = CoachPlan.fromJson(
          jsonDecode(
            await endpoints.ai.coachPlan(session, _coachRequest(), 'kk'),
          ),
        )!;
        expect(plan.start, '2026-12-14');
        expect(plan.language, 'ru');
        final ids = plan.weeks.first.first.items.map((i) => i.id);
        expect(ids, isNot(contains('squat')));
        final sent = fake.users.single;
        expect(sent, isNot(contains(alice)));
        final json = jsonDecode(sent) as Map<String, Object?>;
        expect(json.keys, isNot(contains('birthYear')));
        final catalogue = [
          for (final e in json['catalogue']! as List) (e as Map)['id'],
        ];
        expect(catalogue, isNot(contains('squat')));
        expect(catalogue, isNot(contains('db_row')));
      },
    );

    test('pregnancy is never sent to the AI', () async {
      await grantBoth();
      await expectLater(
        endpoints.ai.coachPlan(
          _as(sessionBuilder, alice),
          _coachRequest(pregnancy: 'pregnant'),
          'az',
        ),
        throwsA(_parlaError(AiErrors.notAllowed)),
      );
      expect(fake.users, isEmpty);
    });

    test('an unusable answer and the daily limit', () async {
      await grantBoth();
      final session = _as(sessionBuilder, alice);
      fake.answer = {'weeks': []};
      await expectLater(
        endpoints.ai.coachPlan(session, _coachRequest(), 'az'),
        throwsA(_parlaError(AiErrors.unavailable)),
      );
      fake.answer = _coachAnswer();
      for (var i = 1; i < AiRules.coachPerDay; i++) {
        await endpoints.ai.coachPlan(session, _coachRequest(), 'az');
      }
      await expectLater(
        endpoints.ai.coachPlan(session, _coachRequest(), 'az'),
        throwsA(_parlaError(AiErrors.limit)),
      );
    });

    test('for you: warning signs go to a doctor without the AI', () async {
      await grantBoth();
      final session = _as(sessionBuilder, alice);
      final advice = jsonDecode(
        await endpoints.ai.forYou(
          session,
          'face',
          jsonEncode(_faceAnswers(warning: 'mole')),
          'az',
        ),
      );
      expect(advice['seeDoctor'], isTrue);
      expect(fake.users, isEmpty);
    });

    test('for you: advice is cleaned and invalid answers refused', () async {
      await grantBoth();
      final session = _as(sessionBuilder, alice);
      fake.answer = {
        'summary': 'Quru dəri üçün sadə qulluq.',
        'steps': [
          {
            'when': 'evening',
            'productType': 'Krem',
            'ingredients': ['seramidlər'],
            'why': 'Nəmi saxlayır.',
          },
        ],
        'avoid': ['Bu zərərlidir'],
        'tips': [],
        'catalog': [123456],
        'examples': [
          {
            'brand': 'CeraVe',
            'product': 'Moisturising Cream',
            'productType': 'Krem',
          },
        ],
      };
      final advice = jsonDecode(
        await endpoints.ai.forYou(
          session,
          'face',
          jsonEncode(_faceAnswers()),
          'az',
        ),
      );
      expect(advice['avoid'], isEmpty);
      expect(advice['catalog'], isEmpty);
      expect(advice['examples'].single['brand'], 'CeraVe');
      expect(fake.systems.single, contains('Azerbaijani'));
      await expectLater(
        endpoints.ai.forYou(session, 'face', '{"weight":["60"]}', 'az'),
        throwsA(_parlaError(AiErrors.invalid)),
      );
    });
  });
}
