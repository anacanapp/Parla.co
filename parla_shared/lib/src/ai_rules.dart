/// Rules for the AI features (AI coach in Sport, "Sənə özəl"), shared by
/// the server and the app.
///
/// Rules (product decision, owner 2026-12-13):
/// - Only with the separate AI consent ([ConsentKind.ai]) on top of the
///   health consent. Without it everything works as before (rule-based).
/// - Only fixed answer ids, an age band and the content language are sent
///   to the AI provider: no account id, email, name or free text.
/// - Nothing the AI writes is shown unchecked: plans may only use exercises
///   of [exerciseCatalogue] within the safety answers, and texts pass
///   [AiText.clean] (no "harmful", no promise to treat or cure, no scores).
/// - No AI for a doctor's limit, pregnancy or after birth, or warning
///   signs: the rule-based gentle plan or the "see a doctor" note instead.
/// - DRAFTS, NOT REVIEWED by a trainer, dermatologist or make-up artist.
library;

import 'dart:convert';

import 'sport_rules.dart';
import 'texts/exercise_draft_texts.dart';
import 'texts/exercise_sheet_texts.dart';
import 'texts/translations.dart';

/// Common limits.
abstract final class AiRules {
  /// The model on the Anacan AI gateway (pinned, not an alias, so the
  /// behaviour does not change without a code change).
  static const model = 'claude-sonnet-4.6';

  /// Requests a person can make a day (server-side, per account).
  static const coachPerDay = 3;
  static const forYouPerDay = 10;

  /// Age bands sent instead of the birth year.
  static String ageBand(int age) => switch (age) {
    < 25 => '18-24',
    < 35 => '25-34',
    < 45 => '35-44',
    < 55 => '45-54',
    _ => '55+',
  };
}

/// Cleaning of texts written by the AI.
abstract final class AiText {
  /// Words that must never be shown (product rule: no "harmful"; no
  /// diagnosis or promise to treat or cure; no scores).
  static final _banned = RegExp(
    r'zərərl|zararl|harmful|вредн|müalicə ed|tedavi ed|treats?\b|cures?\b|'
    r'лечит|вылеч|diaqnoz|teşhis|diagnos|диагноз|\bscore|bal ver|балл|'
    // Health claims (no medical claims): heart, immunity, metabolism.
    r'ürək-damar|ürək sağlam|kardiovaskulyar|cardiovascular|heart health|'
    r'сердечно-сосуд|здоровье сердца|immunitet|иммунитет|immune|'
    r'metabolizm|метаболизм|metabolism',
    caseSensitive: false,
  );

  /// Lower-case words joined by `_`: how exercise ids look.
  static final _idLike = RegExp(r'\b[a-z][a-z0-9]*(?:_[a-z0-9]+)+\b');

  /// [text] with every exercise id written as its name ([nameOf]), or
  /// `null` when an id-like word has no name (the note is then dropped).
  static String? withNames(String text, String? Function(String id) nameOf) {
    var unknown = false;
    final named = text.replaceAllMapped(_idLike, (m) {
      final name = nameOf(m[0]!);
      if (name == null || name.isEmpty) unknown = true;
      return name ?? m[0]!;
    });
    return unknown ? null : named;
  }

  /// [text] trimmed and shortened to [max] characters, or `null` when it
  /// is empty, not a string or holds a banned word.
  static String? clean(Object? text, {int max = 240}) {
    if (text is! String) return null;
    final t = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (t.isEmpty || _banned.hasMatch(t)) return null;
    return t.length <= max ? t : '${t.substring(0, max - 1).trimRight()}…';
  }

  /// The clean strings of [list], at most [count].
  static List<String> cleanList(Object? list, {int count = 5, int max = 240}) {
    if (list is! List) return const [];
    return [for (final v in list) ?clean(v, max: max)].take(count).toList();
  }
}

/// The name of exercise [id] in [language] from the shared texts, or
/// `null` for an unknown id.
String? exerciseNameOf(String id, String language) {
  final sheet = exerciseSheetTexts[id];
  if (sheet != null) return pickTriple(sheet[0], language);
  return (exerciseDraftTexts[language] ?? exerciseDraftTexts['az']!)[id]?[0] ??
      exerciseDraftTexts['az']![id]?[0];
}

/// Extra coach questions on top of the fitness answers.
abstract final class CoachOptions {
  static const experience = ['none', 'under_6m', '6_24m', 'over_2y'];
  static const activity = ['low', 'some', 'active'];
  static const equipment = [
    'mat',
    'chair',
    'wall',
    'light_dumbbells',
    'band',
    'kettlebell',
    'gym_machines',
  ];

  /// The main aim (owner, 2026-12-21). Weight and height never leave the
  /// phone; the app may suggest the aim from them.
  static const aims = ['fat_loss', 'maintain', 'muscle', 'tone'];
  static const places = ['home', 'gym', 'outdoor'];

  /// What she wants to leave out; `none` stands alone.
  static const avoid = ['jumping', 'floor', 'none'];
  static const feel = ['strong', 'light', 'energetic', 'calm'];
  static const events = ['wedding', 'holiday', 'other', 'none'];

  /// How much energy she has these days (instead of asking about stress,
  /// which could be health data).
  static const energy = ['low', 'medium', 'high'];

  /// Exercises with jumps (impact on knees, noise for the neighbours).
  static const jumpingExercises = {'jumping_jack', 'high_knees'};

  /// Exercises done lying, sitting or kneeling on the floor.
  static const floorExercises = {
    'glute_bridge',
    'donkey_kick',
    'knee_pushup',
    'pushup',
    'plank',
    'side_plank',
    'dead_bug',
    'superman',
    'bicycle_crunch',
    'pil_hundred',
    'pil_single_leg_stretch',
    'pil_criss_cross',
    'pil_leg_circles',
    'pil_swimming',
    'pil_side_kick',
    'pil_clam',
    'pil_bird_dog',
    'mountain_climber',
    'wall_bridge',
    'cat_cow',
    'child_pose',
    'hamstring_stretch',
    'figure_four',
    'hip_flexor_stretch',
  };

  /// Exercise types a coach plan may use (the fixed yoga sessions stay
  /// separate).
  static const types = [
    'fitness',
    'stretching',
    'cardio',
    'pilates',
    'wall_pilates',
  ];
}

/// The answers sent for a coach plan.
class CoachRequest {
  const CoachRequest({
    required this.answers,
    required this.experience,
    required this.activity,
    this.equipment = const {},
    this.aim,
    this.place,
    this.avoid = const {},
    this.feel,
    this.event,
    this.energy,
  });

  factory CoachRequest.fromJson(Map<String, Object?> json) => CoachRequest(
    answers: SportAnswers.fromJson(
      (json['answers'] as Map?)?.cast<String, Object?>() ?? const {},
    ),
    experience: json['experience'] as String? ?? '',
    activity: json['activity'] as String? ?? '',
    equipment: {...(json['equipment'] as List? ?? const []).cast<String>()},
    aim: json['aim'] as String?,
    place: json['place'] as String?,
    avoid: {...(json['avoid'] as List? ?? const []).cast<String>()},
    feel: json['feel'] as String?,
    event: json['event'] as String?,
    energy: json['energy'] as String?,
  );

  final SportAnswers answers;
  final String experience;
  final String activity;
  final Set<String> equipment;

  /// The extra answers (all optional, for older app builds).
  final String? aim;
  final String? place;
  final Set<String> avoid;
  final String? feel;
  final String? event;
  final String? energy;

  /// Whether [e] may be in her plan, given what she wants to leave out.
  bool allows(Exercise e) =>
      !(avoid.contains('jumping') &&
          CoachOptions.jumpingExercises.contains(e.id)) &&
      !(avoid.contains('floor') && CoachOptions.floorExercises.contains(e.id));

  /// Whether the AI may be asked at all (no doctor's limit, not pregnant
  /// or after birth).
  bool get aiAllowed => !answers.doctorLimit && answers.pregnancy == 'no';

  Map<String, Object?> toJson() => {
    'answers': answers.toJson(),
    'experience': experience,
    'activity': activity,
    'equipment': [
      for (final e in CoachOptions.equipment)
        if (equipment.contains(e)) e,
    ],
    'aim': ?aim,
    'place': ?place,
    if (avoid.isNotEmpty)
      'avoid': [
        for (final a in CoachOptions.avoid)
          if (avoid.contains(a)) a,
      ],
    'feel': ?feel,
    'event': ?event,
    'energy': ?energy,
  };

  static bool isValid(String encoded) {
    if (encoded.length > 4096) return false;
    try {
      final json = jsonDecode(encoded);
      if (json is! Map<String, Object?>) return false;
      if (!json.keys.every(
        {
          'answers',
          'experience',
          'activity',
          'equipment',
          'aim',
          'place',
          'avoid',
          'feel',
          'event',
          'energy',
        }.contains,
      )) {
        return false;
      }
      bool oneOf(String key, List<String> ids) =>
          json[key] == null || ids.contains(json[key]);
      if (!oneOf('aim', CoachOptions.aims) ||
          !oneOf('place', CoachOptions.places) ||
          !oneOf('feel', CoachOptions.feel) ||
          !oneOf('event', CoachOptions.events) ||
          !oneOf('energy', CoachOptions.energy)) {
        return false;
      }
      final avoid = json['avoid'] ?? const [];
      if (avoid is! List ||
          avoid.length > CoachOptions.avoid.length ||
          !avoid.every(CoachOptions.avoid.contains) ||
          avoid.toSet().length != avoid.length ||
          (avoid.contains('none') && avoid.length > 1)) {
        return false;
      }
      final doc = jsonEncode({
        'format': SportRules.format,
        'answers': json['answers'],
      });
      if (json['answers'] == null || !SportRules.isValid(doc)) return false;
      final eq = json['equipment'] ?? const [];
      return CoachOptions.experience.contains(json['experience']) &&
          CoachOptions.activity.contains(json['activity']) &&
          eq is List &&
          eq.length <= CoachOptions.equipment.length &&
          eq.every(CoachOptions.equipment.contains);
    } on Object {
      return false;
    }
  }
}

/// One exercise of a coach workout.
class CoachItem {
  const CoachItem(this.id, this.sets, this.amount, this.rest);

  final String id;
  final int sets;

  /// Repetitions, or seconds for hold and timed exercises.
  final int amount;
  final int rest;

  Map<String, Object?> toJson() => {
    'id': id,
    'sets': sets,
    'amount': amount,
    'rest': rest,
  };
}

/// One workout day of a coach plan.
class CoachWorkout {
  const CoachWorkout(this.type, this.focus, this.items);

  final String type;
  final List<String> focus;
  final List<CoachItem> items;

  Map<String, Object?> toJson() => {
    'type': type,
    'focus': focus,
    'items': [for (final i in items) i.toJson()],
  };
}

/// A four-week plan written by the AI coach for the fitness section,
/// checked against the catalogue and the safety answers.
class CoachPlan {
  const CoachPlan({
    required this.start,
    required this.weeks,
    this.notes = const [],
    this.language = 'az',
  });

  /// The fitness answers' start day ("2026-12-14") it was made for; a new
  /// monthly plan (new answers) leaves it out.
  final String start;

  /// Four weeks, each with one workout per planned day.
  final List<List<CoachWorkout>> weeks;

  /// Short coach notes in [language].
  final List<String> notes;
  final String language;

  static const weekCount = 4;
  static const minItems = 3;
  static const maxItems = 10;

  Map<String, Object?> toJson() => {
    'start': start,
    'language': language,
    'notes': notes,
    'weeks': [
      for (final w in weeks) [for (final d in w) d.toJson()],
    ],
  };

  /// The workouts of [week] (0 to 3) as the app's plan, with the fitness
  /// ids "w1" … so the log and calendar work as for the rule-based plan.
  SportPlan weekPlan(int week) {
    final days = weeks[week.clamp(0, weeks.length - 1)];
    return SportPlan([
      for (var d = 0; d < days.length; d++)
        Workout(
          id: 'w${d + 1}',
          type: days[d].type,
          focus: days[d].focus,
          items: [
            for (final i in days[d].items)
              if (exerciseById(i.id) case final e?)
                WorkoutItem(
                  exercise: e,
                  sets: i.sets,
                  amount: i.amount,
                  restSeconds: i.rest,
                ),
          ],
        ),
    ]);
  }

  /// A stored plan, or `null` when it is not a well-formed plan.
  static CoachPlan? fromJson(Object? json) {
    if (json is! Map<String, Object?>) return null;
    final start = json['start'];
    final weeks = json['weeks'];
    if (start is! String || DateTime.tryParse(start) == null) return null;
    if (weeks is! List || weeks.length != weekCount) return null;
    final parsed = <List<CoachWorkout>>[];
    for (final w in weeks) {
      if (w is! List || w.isEmpty || w.length > 7) return null;
      final days = <CoachWorkout>[];
      for (final d in w) {
        if (d is! Map) return null;
        final items = d['items'];
        final type = d['type'];
        if (items is! List || !CoachOptions.types.contains(type)) return null;
        final list = <CoachItem>[];
        for (final i in items) {
          if (i is! Map) return null;
          final (id, sets, amount, rest) = (
            i['id'],
            i['sets'],
            i['amount'],
            i['rest'],
          );
          if (id is! String || exerciseById(id) == null) return null;
          if (sets is! int || amount is! int || rest is! int) return null;
          if (sets < 1 || sets > 5 || amount < 1 || amount > 120) return null;
          if (rest < 0 || rest > 120) return null;
          list.add(CoachItem(id, sets, amount, rest));
        }
        if (list.length < minItems || list.length > maxItems) return null;
        final focus = d['focus'];
        days.add(
          CoachWorkout(type as String, [
            if (focus is List)
              for (final f in focus)
                if (f is String && SportOptions.areas.contains(f)) f,
          ], list),
        );
      }
      parsed.add(days);
    }
    final language = json['language'];
    return CoachPlan(
      start: start,
      weeks: parsed,
      notes: AiText.cleanList(json['notes']),
      language: language is String ? language : 'az',
    );
  }

  /// The plan the AI wrote ([raw], the decoded JSON) made safe for
  /// [request]: exercises outside the catalogue, a fixed session, above
  /// the level, needing dumbbells she does not have or avoided for her
  /// injuries are dropped; numbers are kept in range. `null` when the
  /// result is not a usable plan (the app then keeps the rule-based one).
  static CoachPlan? fromAi(
    Object? raw, {
    required CoachRequest request,
    required String start,
    required String language,
    Set<String> exclude = const {},
  }) {
    if (!request.aiAllowed || raw is! Map) return null;
    final a = request.answers;
    final weeks = raw['weeks'];
    if (weeks is! List || weeks.length < weekCount) return null;
    final level = a.levelIndex;
    final dumbbells =
        a.dumbbells || request.equipment.contains('light_dumbbells');
    final parsed = <List<CoachWorkout>>[];
    for (final w in weeks.take(weekCount)) {
      final list = w is Map ? w['workouts'] : w;
      if (list is! List || list.length < a.days) return null;
      final days = <CoachWorkout>[];
      for (final d in list.take(a.days)) {
        if (d is! Map) return null;
        final items = <CoachItem>[];
        final seen = <String>{};
        for (final i in (d['items'] is List ? d['items'] as List : const [])) {
          if (i is! Map) continue;
          final e = exerciseById('${i['id']}');
          if (e == null ||
              !CoachOptions.types.contains(e.type) ||
              exclude.contains(e.id) ||
              e.level > level ||
              (e.dumbbells && !dumbbells) ||
              e.avoid.any(a.injuries.contains) ||
              !request.allows(e) ||
              !seen.add(e.id)) {
            continue;
          }
          int number(Object? v, int min, int max, int fallback) =>
              v is num ? v.round().clamp(min, max) : fallback;
          final reps = e.mode == ExerciseMode.reps;
          items.add(
            CoachItem(
              e.id,
              number(i['sets'], 1, 5, 2),
              reps
                  ? number(i['amount'], 4, 30, 10)
                  : number(i['amount'], 10, e.maxSeconds ?? 90, 30),
              number(i['rest'], 10, 120, 40),
            ),
          );
        }
        if (items.length < minItems) return null;
        final type = d['type'];
        final focus = d['focus'];
        days.add(
          CoachWorkout(
            CoachOptions.types.contains(type) ? type as String : 'fitness',
            [
              if (focus is List)
                for (final f in focus)
                  if (f is String && SportOptions.areas.contains(f)) f,
            ],
            items.take(maxItems).toList(),
          ),
        );
      }
      parsed.add(days);
    }
    return CoachPlan(
      start: start,
      weeks: parsed,
      notes: [
        for (final note in AiText.cleanList(raw['notes'], count: 4))
          ?AiText.withNames(note, (id) => exerciseNameOf(id, language)),
      ],
      language: language,
    );
  }
}
