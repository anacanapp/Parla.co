import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parla/ai/for_you_screens.dart';
import 'package:parla/app.dart';
import 'package:parla/discover/discover_widgets.dart';
import 'package:parla/habits/habit_store.dart';
import 'package:parla/home/widgets/parla_nav_bar.dart';
import 'package:parla/services/parla_api.dart';
import 'package:parla/state/app_settings.dart';
import 'package:parla/sport/body_numbers.dart';
import 'package:parla_shared/parla_shared.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_api.dart';
import 'support/fake_reminders.dart';

/// Signed-in user with the health consent, on Discover.
Future<(FakeApi, MemoryHabitStore)> _open(
  WidgetTester tester, {
  Map<String, List<PublishedItem>> published = const {},
}) async {
  tester.view.physicalSize = const Size(390 * 3, 844 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({'language': 'en'});
  ForYouStore.store = MemoryHabitStore();
  BodyStore.store = MemoryHabitStore();
  final settings = await AppSettings.load();
  final api = FakeApi()
    ..signedIn = true
    ..profile = const ProfileSummary(
      countryCode: 'AZ',
      language: 'en',
      birthYear: 1996,
    )
    ..healthConsent = true;
  api.published.addAll(published);
  final sport = MemoryHabitStore();
  await tester.pumpWidget(
    ParlaApp(
      key: UniqueKey(),
      api: api,
      reminderScheduler: FakeReminderScheduler(),
      settings: settings,
      clock: () => DateTime(2026, 11, 15, 10),
      habitStore: MemoryHabitStore(),
      routineStore: MemoryHabitStore(),
      careListStore: MemoryHabitStore(),
      sportStore: sport,
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(
    find
        .descendant(
          of: find.byType(ParlaNavBar),
          matching: find.byType(InkWell),
        )
        .at(3),
  );
  await tester.pumpAndSettle();
  return (api, sport);
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  final list = find.byWidgetPredicate(
    (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
  );
  for (var i = 0; i < 40 && finder.evaluate().isEmpty; i++) {
    await tester.drag(list.last, const Offset(0, -200));
    await tester.pumpAndSettle();
  }
  await tester.ensureVisible(finder.first);
  await tester.pumpAndSettle();
  await tester.tap(finder.first);
  await tester.pumpAndSettle();
}

Future<void> _next(WidgetTester tester) => _tap(tester, find.text('Next'));

/// The default fitness answers (tone, full body, fitness).
Future<void> _answerSport(WidgetTester tester) async {
  await _tap(tester, find.byKey(const ValueKey('discover-sport')));
  await _tap(tester, find.byKey(const ValueKey('sport-start')));
  await _tap(tester, find.byKey(const ValueKey('opt-tone')));
  await _next(tester);
  await _tap(tester, find.byKey(const ValueKey('opt-full')));
  await _next(tester);
  await _tap(tester, find.byKey(const ValueKey('opt-fitness')));
  await _next(tester);
  await _next(tester); // level
  await _next(tester); // schedule
  await _tap(tester, find.text('Build my plan'));
}

Map<String, Object?> _coachJson(String start, int days) => {
  'start': start,
  'language': 'en',
  'notes': ['Slow and steady.'],
  'weeks': [
    for (var w = 0; w < 4; w++)
      [
        for (var d = 0; d < days; d++)
          {
            'type': 'fitness',
            'focus': ['full'],
            'items': [
              for (final id in ['squat', 'glute_bridge', 'plank'])
                {'id': id, 'sets': 2, 'amount': 12, 'rest': 40},
            ],
          },
      ],
  ],
};

/// Answers every question of [section] with its first option, except
/// [pick] (question id → option id).
Future<void> _answerForYou(
  WidgetTester tester,
  String section, {
  Map<String, String> pick = const {},
}) async {
  for (final q in forYouQuestions[section]!) {
    final option = pick[q.id] ?? q.options.first.id;
    await _tap(tester, find.byKey(ValueKey('fy-${q.id}-$option')));
  }
}

void main() {
  testWidgets('the AI coach asks first, shows the plan and starts it', (
    tester,
  ) async {
    final (api, sport) = await _open(tester);
    await _answerSport(tester);
    final local = jsonDecode(sport.data['user-1']!) as Map;
    final answers = local['answers'] as Map;
    api.aiCoachAnswer = _coachJson(
      answers['start'] as String,
      answers['days'] as int,
    );

    await _tap(tester, find.byKey(const ValueKey('sport-coach')));
    // Height and weight are optional and stay on the phone.
    await tester.enterText(find.byKey(const ValueKey('coach-height')), '165');
    await tester.enterText(find.byKey(const ValueKey('coach-weight')), '70');
    await tester.enterText(find.byKey(const ValueKey('coach-target')), '45');
    await tester.pump();
    expect(find.byKey(const ValueKey('coach-body-fat')), findsOneWidget);
    await _next(tester);
    // 45 kg is below a healthy weight for 165 cm.
    expect(find.byKey(const ValueKey('coach-body-problem')), findsOneWidget);
    await tester.enterText(find.byKey(const ValueKey('coach-target')), '62');
    await _next(tester);
    expect(BodyStore.store, isA<MemoryHabitStore>());
    expect((await BodyStore.read('user-1'))?.targetKg, 62);
    // The numbers suggest the aim.
    expect(
      find.text('Picked from your numbers; change it if you like.'),
      findsOneWidget,
    );
    await _next(tester); // aim: fat loss
    await _tap(tester, find.byKey(const ValueKey('coach-exp-under_6m')));
    await _next(tester);
    await _next(tester); // activity
    await _next(tester); // place
    await _next(tester); // equipment
    await _tap(tester, find.byKey(const ValueKey('coach-avoid-jumping')));
    await _next(tester);
    await _tap(tester, find.byKey(const ValueKey('coach-feel-strong')));
    await _next(tester);
    await _tap(tester, find.byKey(const ValueKey('coach-event-wedding')));
    await _next(tester);
    await _tap(tester, find.text('Build my AI plan'));

    // The AI consent is asked with its full text; nothing is sent before.
    expect(find.byKey(const ValueKey('ai-consent-text')), findsOneWidget);
    expect(api.aiCalls, isEmpty);
    await _tap(tester, find.byKey(const ValueKey('ai-consent-agree')));
    expect(api.consents[ConsentKind.ai], isTrue);
    expect(
      api.consentCalls.last.$3,
      currentConsentText(ConsentKind.ai).version,
    );

    // Only answer ids go out: no account id or email.
    expect(api.aiCalls, hasLength(1));
    final sent = api.aiCalls.single.$2;
    expect(sent, isNot(contains('user-1')));
    expect(sent, isNot(contains('@')));
    expect(jsonDecode(sent)['experience'], 'under_6m');
    final request = jsonDecode(sent) as Map;
    expect(request['aim'], 'fat_loss');
    expect(request['avoid'], ['jumping']);
    expect(request['feel'], 'strong');
    expect(request['event'], 'wedding');
    // No height, weight or target weight leaves the phone.
    for (final number in ['165', '70', '62']) {
      expect(sent, isNot(contains(number)));
    }
    expect(sent, isNot(contains('weight')));

    expect(find.text('Your AI plan'), findsOneWidget);
    expect(find.textContaining('Slow and steady.'), findsOneWidget);
    await _tap(tester, find.text('Start this plan'));

    final stored = jsonDecode(sport.data['user-1']!) as Map;
    expect(stored['coach'], isNotNull);
    expect(find.text('The AI plan is in use'), findsOneWidget);

    // The ready plan comes back without deleting the AI plan.
    await _tap(tester, find.byKey(const ValueKey('sport-coach')));
    await _tap(tester, find.byKey(const ValueKey('coach-rules')));
    var doc = jsonDecode(sport.data['user-1']!) as Map;
    expect(doc['coach'], isNotNull);
    expect(doc['coachOn'], isFalse);

    // The switch on Fitness goes back to the AI plan.
    await _tap(tester, find.byKey(const ValueKey('sport-plan-ai')));
    doc = jsonDecode(sport.data['user-1']!) as Map;
    expect(doc['coachOn'], isTrue);
    expect(
      find.text('The AI plan is in use', skipOffstage: false),
      findsOneWidget,
    );
  });

  testWidgets('declining the AI consent sends nothing', (tester) async {
    final (api, _) = await _open(tester);
    await _tap(tester, find.byKey(const ValueKey('discover-for-you')));
    await _tap(tester, find.byKey(const ValueKey('for-you-hands_feet')));
    await _answerForYou(tester, 'hands_feet');
    await _tap(tester, find.text('Get my suggestions'));
    await _tap(tester, find.byKey(const ValueKey('ai-consent-later')));
    expect(api.aiCalls, isEmpty);
    expect(api.consents[ConsentKind.ai], isNot(true));
  });

  testWidgets('"Just for you" shows the advice with catalogue products and '
      'brand examples, kept on the phone', (tester) async {
    final (api, _) = await _open(tester);
    api.consents[ConsentKind.ai] = true;
    api.aiForYouAnswer = {
      'section': 'face',
      'language': 'en',
      'summary': 'Gentle care for dry skin.',
      'steps': [
        {
          'when': 'morning',
          'productType': 'Gentle cleanser',
          'ingredients': ['glycerin'],
          'why': 'Cleans without drying.',
          'products': [
            {
              'brand': 'CeraVe',
              'product': 'Hydrating Cleanser',
              'productType': 'Gentle cleanser',
            },
            {
              'brand': 'La Roche-Posay',
              'product': 'Toleriane Cleanser',
              'productType': 'Gentle cleanser',
            },
          ],
        },
      ],
      'avoid': ['Strong scrubs'],
      'tips': ['Use lukewarm water.'],
      'catalog': <int>[],
      'examples': [
        {
          'brand': 'CeraVe',
          'product': 'Hydrating Cleanser',
          'productType': 'Cleanser',
        },
      ],
      'seeDoctor': false,
    };
    await _tap(tester, find.byKey(const ValueKey('discover-for-you')));
    await _tap(tester, find.byKey(const ValueKey('for-you-face')));

    // Every question needs an answer.
    await _tap(tester, find.text('Get my suggestions'));
    expect(find.text('Choose an answer for every question.'), findsOneWidget);
    expect(api.aiCalls, isEmpty);
    await tester.pump(const Duration(seconds: 6)); // The message goes.
    await tester.pumpAndSettle();

    await _answerForYou(tester, 'face');
    await _tap(tester, find.text('Get my suggestions'));
    expect(api.aiCalls.single.$1, 'face');
    expect(find.text('Gentle care for dry skin.'), findsOneWidget);
    expect(find.text('Gentle cleanser'), findsOneWidget);
    // Brand products sit under their step; no separate list.
    expect(
      find.text('CeraVe — Hydrating Cleanser', findRichText: true),
      findsOneWidget,
    );
    expect(
      find.text('La Roche-Posay — Toleriane Cleanser', findRichText: true),
      findsOneWidget,
    );
    expect(find.text('Brand examples'), findsNothing);
    expect(find.text('Strong scrubs', skipOffstage: false), findsNothing);
    expect(find.textContaining('Strong scrubs', skipOffstage: false), findsOne);
    final stored = await ForYouStore.store.read('user-1.face');
    expect(jsonDecode(stored!)['summary'], 'Gentle care for dry skin.');

    // "Check it" opens the ingredient search with the product name.
    await _tap(tester, find.text('Check it').first);
    expect(find.byType(EditableText), findsWidgets);
    expect(find.text('CeraVe Hydrating Cleanser'), findsOneWidget);
  });

  testWidgets('a warning sign sends her to a doctor without asking the AI', (
    tester,
  ) async {
    final (api, _) = await _open(tester);
    api.consents[ConsentKind.ai] = true;
    await _tap(tester, find.byKey(const ValueKey('discover-for-you')));
    await _tap(tester, find.byKey(const ValueKey('for-you-face')));
    await _answerForYou(tester, 'face', pick: {'warning': 'mole'});
    await _tap(tester, find.text('Get my suggestions'));
    expect(api.aiCalls, isEmpty);
    expect(find.text('See a doctor first'), findsOneWidget);
  });

  testWidgets('a daily limit is explained', (tester) async {
    final (api, _) = await _open(tester);
    api
      ..consents[ConsentKind.ai] = true
      ..aiError = 'ai.limit';
    await _tap(tester, find.byKey(const ValueKey('discover-for-you')));
    await _tap(tester, find.byKey(const ValueKey('for-you-hair')));
    await _answerForYou(tester, 'hair');
    await _tap(tester, find.text('Get my suggestions'));
    expect(
      find.text("You've reached today's limit. Try again tomorrow."),
      findsOneWidget,
    );
  });

  testWidgets('"Just for you" make-up takes every area and shows catalogue '
      'products with picture and price', (tester) async {
    PublishedItem product(int id, String slug, Map<String, Object?> data) =>
        PublishedItem(
          id: id,
          kind: 'product',
          slug: slug,
          category: 'makeup',
          publishedAt: DateTime.utc(2026, 11, id),
          data: {
            'brand': 'Brand',
            'price': '24.90',
            'sale': 'redirect',
            'url': 'https://partner.az/p/$slug',
            ...data,
          },
        );
    final (api, _) = await _open(
      tester,
      published: {
        'product': [
          product(7, 'lip-tint', {
            'name': {'az': 'Dodaq', 'ru': 'Губы', 'en': 'Lip tint'},
          }),
          product(8, 'brow-gel', {
            'name': {'az': 'Qaş', 'ru': 'Брови', 'en': 'Brow gel'},
            'campaign': 2,
            'sponsor': 'Brand X',
            'price': '15.00',
          }),
        ],
      },
    );
    api.consents[ConsentKind.ai] = true;
    api.aiForYouAnswer = {
      'section': 'makeup',
      'language': 'en',
      'summary': 'A natural full look.',
      'steps': [
        for (var i = 0; i < 10; i++)
          {
            'area': ForYouStep.makeupAreas[i % 8],
            'when': 'morning',
            'productType': 'Step $i',
            'ingredients': <String>[],
            'why': 'Because.',
            'products': <Object>[],
          },
      ],
      'avoid': <String>[],
      'tips': <String>[],
      'catalog': [8, 7],
      'seeDoctor': false,
    };
    await _tap(tester, find.byKey(const ValueKey('discover-for-you')));
    await _tap(tester, find.byKey(const ValueKey('for-you-makeup')));
    await _answerForYou(tester, 'makeup');
    // No "up to 3": every area can be chosen.
    for (final o in ['eyes', 'brows', 'lips', 'cheeks']) {
      await _tap(tester, find.byKey(ValueKey('fy-focus-$o')));
    }
    await _tap(tester, find.text('Get my suggestions'));
    final sent = jsonDecode(api.aiCalls.single.$2) as Map;
    expect(sent['focus'], hasLength(5));
    // Make-up names the area of each step, never a time of day.
    expect(find.text('PREP'), findsOneWidget);
    expect(find.text('BASE'), findsOneWidget);
    expect(find.text('MORNING'), findsNothing);
    await tester.scrollUntilVisible(find.text('Step 9'), 300);
    expect(find.text('Step 9'), findsOneWidget);

    final brow = find.byKey(
      const ValueKey('fy-product-8'),
      skipOffstage: false,
    );
    await tester.scrollUntilVisible(brow, 200);
    await tester.pumpAndSettle();
    expect(find.text('Brow gel'), findsOneWidget);
    expect(find.text('15.00 ₼'), findsOneWidget);
    expect(find.text('Ad · Brand X'), findsOneWidget);
    expect(find.text('24.90 ₼', skipOffstage: false), findsOneWidget);
    // The sponsored product does not jump the AI's order.
    expect(
      tester.getTopLeft(brow).dy,
      lessThan(
        tester
            .getTopLeft(
              find.byKey(const ValueKey('fy-product-7'), skipOffstage: false),
            )
            .dy,
      ),
    );
  });
  testWidgets('"Just for you" shows a partner product with picture, price, '
      'Ad label and asks before leaving', (tester) async {
    final requested = <String>[];
    final provider = ContentImage.provider;
    addTearDown(() => ContentImage.provider = provider);
    ContentImage.provider = (url) {
      requested.add(url);
      return MemoryImage(
        base64Decode(
          'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
        ),
      );
    };
    final (api, _) = await _open(tester);
    api.consents[ConsentKind.ai] = true;
    api.aiForYouAnswer = {
      'section': 'makeup',
      'language': 'en',
      'summary': 'A natural look.',
      'steps': [
        {
          'area': 'base',
          'when': 'as_needed',
          'productType': 'Foundation',
          'ingredients': <String>[],
          'why': 'Even tone.',
          'products': [
            {
              'brand': 'Maybelline',
              'product': 'Fit Me Matte',
              'offer': {
                'partner': 'trendyol',
                'price': '24.90',
                'currency': 'AZN',
                'url': 'https://www.trendyol.com/p/1',
                'imageUrl': 'https://media.parla.az/partner/abc.jpg',
              },
            },
            {'brand': 'NYX', 'product': 'Can\'t Stop'},
          ],
        },
        {
          'area': 'lips',
          'when': 'as_needed',
          'productType': 'Lipstick',
          'ingredients': <String>[],
          'why': 'Colour.',
          'products': <Object>[],
        },
      ],
      'avoid': <String>[],
      'tips': <String>[],
      'catalog': <int>[],
      'seeDoctor': false,
    };
    await _tap(tester, find.byKey(const ValueKey('discover-for-you')));
    await _tap(tester, find.byKey(const ValueKey('for-you-makeup')));
    await _answerForYou(tester, 'makeup');
    await _tap(tester, find.text('Get my suggestions'));

    final offer = find.byKey(const ValueKey('for-you-offer'));
    await tester.scrollUntilVisible(offer, 200);
    await tester.pumpAndSettle();
    expect(offer, findsOneWidget);
    expect(find.text('Ad · Trendyol'), findsOneWidget);
    expect(find.text('24.90 ₼'), findsOneWidget);
    expect(requested, ['https://media.parla.az/partner/abc.jpg']);
    // A product without an offer stays a plain line.
    expect(
      find.textContaining("Can't Stop", findRichText: true),
      findsOneWidget,
    );
    expect(
      find.textContaining('Price and stock may change', skipOffstage: false),
      findsOneWidget,
    );

    await _tap(tester, find.byKey(const ValueKey('for-you-offer-open')));
    expect(find.text('Leaving Parla'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('banner-leave-cancel')));
    await tester.pumpAndSettle();
    expect(find.text('Leaving Parla'), findsNothing);
  });
}
