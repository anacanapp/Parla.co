import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'dart:convert';

import 'package:parla/ui/brand.dart';
import 'package:parla/app.dart';
import 'package:parla/habits/habit_store.dart';
import 'package:parla/services/parla_api.dart';
import 'package:parla/state/app_settings.dart';
import 'package:parla_shared/parla_shared.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_api.dart';
import 'support/fake_reminders.dart';
import 'support/text_sizes.dart';

/// Opens the app as a signed-in user with a profile, so it lands on M-14.
/// Quiz answers that produce the standard four-step routine.
const _standardAnswersChosen = {
  'skin_type': ['oily'],
  'sensitivity': ['never'],
  'routine_level': ['standard'],
};
const _standardAnswers = QuizAnswers(chosen: _standardAnswersChosen);

Future<FakeApi> _pumpHome(
  WidgetTester tester, {
  String language = 'en',
  DateTime? now,
  QuizAnswers? quizAnswers = _standardAnswers,
  MemoryHabitStore? store,
  MemoryHabitStore? sportStore,
  String userId = 'user-1',
}) async {
  tester.view.physicalSize = const Size(390 * 3, 844 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues({'language': language});
  final settings = await AppSettings.load();
  final api = FakeApi()
    ..signedIn = true
    ..profile = ProfileSummary(countryCode: 'AZ', language: language)
    ..quizAnswers = quizAnswers
    ..userId = userId;
  await tester.pumpWidget(
    ParlaApp(
      // A new key per pump, so a second pump is a fresh app start.
      key: UniqueKey(),
      api: api,
      reminderScheduler: FakeReminderScheduler(),
      settings: settings,
      clock: () => now ?? DateTime(2026, 11, 12, 8, 30),
      habitStore: store ?? MemoryHabitStore(),
      sportStore: sportStore ?? MemoryHabitStore(),
    ),
  );
  await tester.pumpAndSettle();
  return api;
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// Scrolls back to the meter at the top of the home screen.
Future<void> _toTop(WidgetTester tester) async {
  await tester.drag(find.byType(Scrollable).first, const Offset(0, 5000));
  await tester.pumpAndSettle();
}

Future<void> _scrollThrough(WidgetTester tester) async {
  final list = find.byType(Scrollable).first;
  for (var i = 0; i < 6; i++) {
    await tester.drag(list, const Offset(0, -500));
    await tester.pumpAndSettle();
  }
}

void main() {
  const steps = [
    'Gentle cleanser',
    'Niacinamide serum',
    'Moisturiser',
    'Sunscreen SPF 30+',
  ];

  Finder summary(int done) =>
      find.bySemanticsLabel('Morning routine: $done of 4 steps done');

  /// A text on the routine tile at the top.
  Finder onHero(String text) => find.descendant(
    of: find.byKey(const ValueKey('routine-hero')),
    matching: find.text(text),
  );

  Future<void> tick(WidgetTester tester, String step) =>
      _tap(tester, find.bySemanticsLabel('$step: mark as done'));

  testWidgets('morning opens with the summary card and every step open', (
    tester,
  ) async {
    await _pumpHome(tester);
    expect(find.text('Good morning!'), findsOneWidget);
    expect(onHero('Morning routine'), findsOneWidget);
    // The slide pill names the next step.
    expect(onHero('Gentle cleanser'), findsOneWidget);
    expect(onHero('About 4 min left'), findsOneWidget);
    expect(summary(0), findsOneWidget);
    for (final step in steps) {
      expect(find.bySemanticsLabel('$step: mark as done'), findsOneWidget);
    }
  });

  testWidgets('ticking a step moves the meter and the status on', (
    tester,
  ) async {
    await _pumpHome(tester);
    await tick(tester, 'Gentle cleanser');
    await _toTop(tester);

    expect(summary(1), findsOneWidget);
    expect(onHero('Niacinamide serum'), findsOneWidget);
    expect(onHero('About 3 min left'), findsOneWidget);

    await tick(tester, 'Niacinamide serum');
    await tick(tester, 'Moisturiser');
    await _toTop(tester);
    expect(onHero('Sunscreen SPF 30+'), findsOneWidget);
  });

  testWidgets('finishing every step shows the success card; restart '
      'clears it', (tester) async {
    await _pumpHome(tester);
    for (final step in steps) {
      await tick(tester, step);
    }
    await _toTop(tester);
    expect(summary(4), findsOneWidget);
    expect(onHero('All done'), findsOneWidget);
    expect(find.text('You glowed again today.'), findsOneWidget);

    await _tap(tester, find.text('Start again'));
    await _toTop(tester);
    expect(summary(0), findsOneWidget);
  });

  testWidgets('a step can be unticked', (tester) async {
    await _pumpHome(tester);
    await tick(tester, 'Sunscreen SPF 30+');
    await _toTop(tester);
    expect(summary(1), findsOneWidget);

    await _tap(
      tester,
      find.bySemanticsLabel('Sunscreen SPF 30+: done, tap to undo'),
    );
    await _toTop(tester);
    expect(summary(0), findsOneWidget);
  });

  testWidgets('switching to evening shows the evening routine', (
    tester,
  ) async {
    await _pumpHome(tester);
    await _tap(tester, find.text('Evening'));
    expect(onHero('Evening routine'), findsOneWidget);
    expect(
      find.bySemanticsLabel('Evening cleanser: mark as done'),
      findsOneWidget,
    );
  });

  testWidgets('in the evening the evening routine opens first', (
    tester,
  ) async {
    await _pumpHome(tester, now: DateTime(2026, 11, 12, 20));
    expect(find.text('Good evening!'), findsOneWidget);
    expect(onHero('Evening routine'), findsOneWidget);
  });

  testWidgets('without a quiz the default routine shows with a quiz '
      'prompt', (tester) async {
    await _pumpHome(tester, quizAnswers: null);
    expect(find.text("Let's personalise your routine"), findsOneWidget);
    expect(find.bySemanticsLabel('Gentle cleanser: mark as done'), findsOne);
    expect(
      find.bySemanticsLabel('Niacinamide serum: mark as done'),
      findsNothing,
    );
    await _tap(tester, find.text('Start the quiz'));
    expect(find.text("Let's get to know you."), findsOneWidget);
  });

  testWidgets('with a quiz there is no prompt', (tester) async {
    await _pumpHome(tester);
    expect(find.text("Let's personalise your routine"), findsNothing);
  });

  testWidgets('water goes up and down within 0 to 8', (tester) async {
    await _pumpHome(tester);
    final add = find.bySemanticsLabel('Add a glass');
    final remove = find.bySemanticsLabel('Remove a glass');

    await _tap(tester, remove);
    expect(find.bySemanticsLabel('0 of 8 glasses'), findsOneWidget);

    for (var i = 0; i < 10; i++) {
      await _tap(tester, add);
    }
    expect(find.bySemanticsLabel('8 of 8 glasses'), findsOneWidget);

    await _tap(tester, remove);
    expect(find.bySemanticsLabel('7 of 8 glasses'), findsOneWidget);
  });

  testWidgets('water and ticked steps are kept on the device across app '
      'starts', (tester) async {
    final store = MemoryHabitStore();
    await _pumpHome(tester, store: store);
    await _tap(tester, find.bySemanticsLabel('Add a glass'));
    await _tap(tester, find.bySemanticsLabel('Add a glass'));
    await tick(tester, 'Gentle cleanser');

    final saved = jsonDecode(store.data['user-1']!) as Map<String, Object?>;
    expect(saved['format'], 'parla-habits-v1');
    expect(saved['days'], {
      '2026-11-12': {
        'water': 2,
        'morningDone': ['face-cleanser-am'],
      },
    });

    await _pumpHome(tester, store: store);
    expect(find.bySemanticsLabel('2 of 8 glasses'), findsOneWidget);
    await _toTop(tester);
    expect(summary(1), findsOneWidget);
  });

  testWidgets('another account on the same phone starts empty', (
    tester,
  ) async {
    final store = MemoryHabitStore();
    await _pumpHome(tester, store: store);
    await _tap(tester, find.bySemanticsLabel('Add a glass'));

    await _pumpHome(tester, store: store, userId: 'user-2');
    expect(find.bySemanticsLabel('0 of 8 glasses'), findsOneWidget);
    expect(store.data.keys, ['user-1']);
  });

  testWidgets('a new day starts with nothing ticked', (tester) async {
    final store = MemoryHabitStore();
    await _pumpHome(tester, store: store);
    await _tap(tester, find.bySemanticsLabel('Add a glass'));

    await _pumpHome(tester, store: store, now: DateTime(2026, 11, 13, 8));
    expect(find.bySemanticsLabel('0 of 8 glasses'), findsOneWidget);
  });

  testWidgets('sleep is logged in half hours from the home tile', (
    tester,
  ) async {
    final store = MemoryHabitStore();
    await _pumpHome(tester, store: store);
    final sleep = find.byKey(const ValueKey('habit-sleep'));
    await _tap(
      tester,
      find.descendant(of: sleep, matching: find.text('Log')),
    );
    expect(find.text('How long did you sleep last night?'), findsOneWidget);
    expect(find.text('7 h'), findsOneWidget);
    await _tap(tester, find.bySemanticsLabel('More'));
    expect(find.text('7½ h'), findsOneWidget);
    await _tap(tester, find.text('Save'));

    expect(
      find.descendant(of: sleep, matching: find.text('7½ h')),
      findsOneWidget,
    );
    expect(store.data['user-1'], contains('"sleepHours":7.5'));

    // Editing offers to remove the entry.
    await _tap(
      tester,
      find.descendant(of: sleep, matching: find.text('Edit')),
    );
    await _tap(tester, find.text('Remove entry'));
    expect(
      find.descendant(of: sleep, matching: find.text('Nothing logged yet')),
      findsOneWidget,
    );
  });

  testWidgets('movement is logged in minutes', (tester) async {
    await _pumpHome(tester);
    final move = find.byKey(const ValueKey('habit-move'));
    await _tap(tester, find.descendant(of: move, matching: find.text('Log')));
    expect(find.text('20 min'), findsOneWidget);
    await _tap(tester, find.bySemanticsLabel('More'));
    await _tap(tester, find.bySemanticsLabel('More'));
    await _tap(tester, find.text('Save'));
    expect(
      find.descendant(of: move, matching: find.text('30 min')),
      findsOneWidget,
    );
  });

  testWidgets('the Routine tab opens the routine screen', (tester) async {
    await _pumpHome(tester);
    await _tap(tester, find.bySemanticsLabel('Routine').last);
    expect(find.byKey(const ValueKey('area-face')), findsOneWidget);
  });

  for (final language in ['az', 'ru', 'en']) {
    testWidgets(
      '$language: every text is at least the minimum size and nothing '
      'overflows on a 390 px phone',
      (tester) async {
        await _pumpHome(tester, language: language);

        final sizes = <double>[...paintedFontSizes(tester)];
        await _scrollThrough(tester);
        sizes.addAll(paintedFontSizes(tester));

        expect(sizes, isNotEmpty);
        expect(sizes.where((s) => s < kMinTextSize), isEmpty);
        expect(tester.takeException(), isNull);
      },
    );
  }

  group('pregnancy answer asked again (RET-2)', () {
    QuizAnswers withPregnancy(String option, String month) => QuizAnswers(
      chosen: {
        ..._standardAnswers.chosen,
        'pregnancy': [option],
      },
      months: {'pregnancy': month},
    );

    testWidgets('a year-old skin answer is asked again; yes keeps it', (
      tester,
    ) async {
      final api = await _pumpHome(
        tester,
        quizAnswers: withPregnancy('breastfeeding', '2025-11'),
      );
      api.healthConsent = true;
      expect(find.byKey(const ValueKey('recheck-skin')), findsOneWidget);
      expect(find.textContaining('“Breastfeeding”'), findsOneWidget);
      await _tap(tester, find.byKey(const ValueKey('recheck-skin-yes')));
      expect(api.savedQuizAnswers.last.chosen, {
        'pregnancy': ['breastfeeding'],
      });
      expect(find.byKey(const ValueKey('recheck-skin')), findsNothing);
    });

    testWidgets('the answer can change', (tester) async {
      final api = await _pumpHome(
        tester,
        quizAnswers: withPregnancy('pregnant', '2025-10'),
      );
      api.healthConsent = true;
      await _tap(tester, find.byKey(const ValueKey('recheck-skin-change')));
      await _tap(tester, find.byKey(const ValueKey('recheck-option-no')));
      expect(api.savedQuizAnswers.last.chosen, {
        'pregnancy': ['no'],
      });
      expect(find.byKey(const ValueKey('recheck-skin')), findsNothing);
    });

    testWidgets('the answer can be deleted', (tester) async {
      final api = await _pumpHome(
        tester,
        quizAnswers: withPregnancy('trying', '2025-10'),
      );
      api.healthConsent = true;
      await _tap(tester, find.byKey(const ValueKey('recheck-skin-remove')));
      expect(api.savedQuizAnswers.last.declined, {'pregnancy'});
      expect(find.byKey(const ValueKey('recheck-skin')), findsNothing);
    });

    testWidgets('a recent or "no" answer is not asked again', (tester) async {
      await _pumpHome(
        tester,
        quizAnswers: withPregnancy('pregnant', '2026-05'),
      );
      expect(find.byKey(const ValueKey('recheck-skin')), findsNothing);
      await _pumpHome(tester, quizAnswers: withPregnancy('no', '2020-01'));
      expect(find.byKey(const ValueKey('recheck-skin')), findsNothing);
    });

    testWidgets('sport: "after birth" is asked again after six months', (
      tester,
    ) async {
      final sport = MemoryHabitStore()
        ..data['user-1'] = jsonEncode({
          'format': 1,
          'answers': {
            ...const SportAnswers(
              goals: ['tone'],
              areas: {'full'},
              types: ['fitness'],
              level: 'beginner',
              days: 3,
              minutes: 15,
              pregnancy: 'postpartum',
              pregnancyMonth: '2026-04',
            ).toJson(),
            'start': '2026-11-09',
          },
        });
      await _pumpHome(tester, sportStore: sport);
      expect(find.byKey(const ValueKey('recheck-sport')), findsOneWidget);
      await _tap(tester, find.byKey(const ValueKey('recheck-sport-change')));
      await _tap(tester, find.byKey(const ValueKey('recheck-option-no')));
      expect(find.byKey(const ValueKey('recheck-sport')), findsNothing);
      final answers =
          (jsonDecode(sport.data['user-1']!) as Map)['answers'] as Map;
      expect(answers['pregnancy'], 'no');
      expect(answers['pregnancyMonth'], '2026-11');
    });
  });

  group('questions added to the quiz', () {
    testWidgets('someone who took the old quiz answers just the new ones', (
      tester,
    ) async {
      final api = await _pumpHome(tester);
      final start = find.byKey(const ValueKey('home-quiz-new-start'));
      expect(start, findsOneWidget);

      await _tap(tester, start);
      expect(find.text('Question 1 of 5'), findsOneWidget);
      for (final option in [
        'Almost never', // flushing
        'No', // marks
        'Rarely burns, tans easily', // sun reaction
        'Green (warm)', // undertone
      ]) {
        await _tap(tester, find.text(option));
        await _tap(tester, find.widgetWithText(FilledButton, 'Next'));
      }
      // No health consent: the gate comes before the diagnosis question.
      await _tap(tester, find.text('Skip this section'));

      final sent = api.savedQuizAnswers.single;
      expect(sent.chosen.keys.toSet(), {
        'flushing',
        'marks_tendency',
        'sun_reaction',
        'undertone',
      });
      expect(find.byKey(const ValueKey('home-quiz-new-start')), findsNothing);
    });

    testWidgets('only the questions not answered yet are asked', (
      tester,
    ) async {
      final api = await _pumpHome(
        tester,
        quizAnswers: const QuizAnswers(
          chosen: {
            ..._standardAnswersChosen,
            'flushing': ['never'],
            'marks_tendency': ['no'],
            'sun_reaction': ['tans'],
          },
        ),
      );
      await _tap(tester, find.byKey(const ValueKey('home-quiz-new-start')));
      expect(find.text('Question 1 of 2'), findsOneWidget);
      await _tap(tester, find.text('Blue, purple (cool)'));
      await _tap(tester, find.widgetWithText(FilledButton, 'Next'));
      await _tap(tester, find.text('Skip this section'));
      expect(api.savedQuizAnswers.single.chosen, {
        'undertone': ['cool'],
      });
    });

    testWidgets('Later hides the card for good', (tester) async {
      await _pumpHome(tester);
      await _tap(tester, find.byKey(const ValueKey('home-quiz-new-later')));
      expect(find.byKey(const ValueKey('home-quiz-new-start')), findsNothing);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool('parla.quiz.tone1.card_dismissed'), isTrue);
    });

    testWidgets('no card when the new questions are answered', (tester) async {
      await _pumpHome(
        tester,
        quizAnswers: const QuizAnswers(
          chosen: {
            ..._standardAnswersChosen,
            'flushing': ['never'],
            'marks_tendency': ['no'],
            'sun_reaction': ['tans'],
            'undertone': ['neutral'],
          },
        ),
      );
      expect(find.byKey(const ValueKey('home-quiz-new-start')), findsNothing);
    });
  });
}
