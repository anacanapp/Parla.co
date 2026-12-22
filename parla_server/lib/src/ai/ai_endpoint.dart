import 'dart:convert';

import 'package:parla_shared/parla_shared.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../consent/consent_endpoint.dart';
import '../generated/protocol.dart';
import '../partners/partner_offers.dart';
import 'ai_gateway.dart';
import 'ai_prompts.dart';

/// Error codes returned by [AiEndpoint]. The app translates them.
abstract final class AiErrors {
  static const consentRequired = 'ai.consent_required';
  static const invalid = 'ai.invalid';
  static const notAllowed = 'ai.not_allowed';
  static const limit = 'ai.limit';
  static const unavailable = 'ai.unavailable';
}

/// Where the AI features get their model. Replaced in tests.
abstract final class Ai {
  static AiGateway? Function(Session session) gatewayFor = _anacan;

  static AnacanAiGateway? _cached;
  static String? _cachedKey;

  static AiGateway? _anacan(Session session) {
    final key = session.passwords['anacanAiKey'];
    // "unset" is the placeholder prod starts with (deploy/aws/prod).
    if (key == null || !key.startsWith('sk-')) return null;
    if (_cached == null || _cachedKey != key) {
      _cached = AnacanAiGateway(
        key: key,
        model: AiRules.model,
        base: session.passwords['anacanAiUrl'] ?? AnacanAiGateway.defaultBase,
      );
      _cachedKey = key;
    }
    return _cached;
  }

  /// Requests per account and day, in memory: a restart forgets them,
  /// which is fine for a cost limit.
  static final _used = <String, int>{};

  /// Counts one request of [kind]; `false` when [max] is reached.
  static bool take(String kind, UuidValue userId, int max, DateTime now) {
    final day = now.toIso8601String().substring(0, 10);
    _used.removeWhere((k, _) => !k.startsWith(day));
    final key = '$day|$kind|$userId';
    final n = _used[key] ?? 0;
    if (n >= max) return false;
    _used[key] = n + 1;
    return true;
  }

  /// Forgets the counts (tests).
  static void reset() => _used.clear();
}

/// The AI coach and "Sənə özəl" (see `ai_rules.dart` in parla_shared).
///
/// Needs the health consent and the AI consent. Only fixed answer ids, an
/// age band and the content language go to the provider; nothing is
/// stored or logged here: the app keeps the result (the coach plan in the
/// encrypted sport document).
class AiEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// A four-week coach plan (JSON, see `CoachPlan`) for [requestJson] (see
  /// `CoachRequest`), in the content language for [language].
  Future<String> coachPlan(
    Session session,
    String requestJson,
    String language,
  ) async {
    final userId = session.authenticated!.authUserId;
    if (!CoachRequest.isValid(requestJson)) {
      throw ParlaException(code: AiErrors.invalid);
    }
    final request = CoachRequest.fromJson(
      jsonDecode(requestJson) as Map<String, Object?>,
    );
    if (!request.aiAllowed) throw ParlaException(code: AiErrors.notAllowed);
    final ageBand = await _guard(session, userId, 'coach', AiRules.coachPerDay);
    final gateway = Ai.gatewayFor(session)!;
    final lang = contentLanguageFor(language);
    final a = request.answers;

    final hidden = await _hidden(session, 'exercise');
    final dumbbells =
        a.dumbbells || request.equipment.contains('light_dumbbells');
    final catalogue = [
      for (final e in exerciseCatalogue)
        if (CoachOptions.types.contains(e.type) &&
            !hidden.contains(e.id) &&
            e.level <= a.levelIndex &&
            (!e.dumbbells || dumbbells) &&
            !e.avoid.any(a.injuries.contains) &&
            request.allows(e))
          {
            'id': e.id,
            'name': ?exerciseNameOf(e.id, lang),
            'type': e.type,
            'areas': e.areas.toList(),
            'mode': e.mode.name,
            'level': e.level,
            if (e.alsoTypes.isNotEmpty) 'alsoTypes': e.alsoTypes.toList(),
            if (e.maxSeconds != null) 'maxSeconds': e.maxSeconds,
          },
    ];
    final user = jsonEncode({
      'ageBand': ageBand,
      'goals': a.goals,
      'areas': a.areas.toList(),
      'preferredTypes': a.types,
      'level': a.level,
      'experience': request.experience,
      'activity': request.activity,
      'equipment': request.equipment.toList(),
      'dumbbells': dumbbells,
      'days': a.days,
      'minutes': a.minutes,
      'injuries': a.injuries.toList(),
      'aim': ?request.aim,
      'place': ?request.place,
      'leaveOut': request.avoid.where((x) => x != 'none').toList(),
      'feel': ?request.feel,
      'event': ?request.event,
      'energy': ?request.energy,
      'catalogue': catalogue,
    });
    final raw = await gateway.json(
      system: AiPrompts.coachSystem(lang),
      user: user,
      schemaName: 'coach_plan',
      schema: AiPrompts.coachSchema([for (final e in catalogue) '${e['id']}']),
      maxTokens: 8000,
    );
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final plan = CoachPlan.fromAi(
      raw,
      request: request,
      start: a.start ?? today,
      language: lang,
      exclude: hidden,
    );
    if (plan == null) throw ParlaException(code: AiErrors.unavailable);
    return jsonEncode(plan.toJson());
  }

  /// Advice for one "Sənə özəl" [section] (JSON, see `ForYouAdvice`).
  Future<String> forYou(
    Session session,
    String section,
    String answersJson,
    String language,
  ) async {
    final userId = session.authenticated!.authUserId;
    final answers = ForYouRules.decode(section, answersJson);
    if (answers == null) throw ParlaException(code: AiErrors.invalid);
    final lang = contentLanguageFor(language);
    if (ForYouRules.seeDoctor(section, answers)) {
      return jsonEncode(ForYouAdvice.doctor(section, lang).toJson());
    }
    final ageBand = await _guard(
      session,
      userId,
      'forYou',
      AiRules.forYouPerDay,
    );
    final gateway = Ai.gatewayFor(session)!;

    final products = await _products(
      session,
      ForYouSections.productCategoryOf(section),
      lang,
    );
    final partners = await PartnerOffers.candidates(session, section);
    final raw = await gateway.json(
      system: AiPrompts.forYouSystem(section, lang),
      user: jsonEncode({
        'ageBand': ageBand,
        'section': section,
        'answers': answers,
        'products': products,
        'partners': PartnerOffers.forPrompt(partners),
      }),
      schemaName: 'for_you',
      schema: AiPrompts.forYouSchema,
      // A short answer is a fast one: about 15 seconds for 6 steps, 20-25
      // for a full make-up of 10 steps.
      maxTokens: 4000,
    );
    final advice = ForYouAdvice.fromJson(
      PartnerOffers.attach(raw, partners),
      section: section,
      language: lang,
      productIds: {for (final p in products) p['id']! as int},
    );
    if (advice == null) throw ParlaException(code: AiErrors.unavailable);
    return jsonEncode(advice.toJson());
  }

  /// Checks both consents, the provider and the daily limit; returns the
  /// age band sent instead of the birth year.
  static Future<String> _guard(
    Session session,
    UuidValue userId,
    String kind,
    int max,
  ) async {
    if (!await hasConsent(session, userId, ConsentType.health) ||
        !await hasConsent(session, userId, ConsentType.ai)) {
      throw ParlaException(code: AiErrors.consentRequired);
    }
    if (Ai.gatewayFor(session) == null) {
      throw ParlaException(code: AiErrors.unavailable);
    }
    if (!Ai.take(kind, userId, max, DateTime.now().toUtc())) {
      throw ParlaException(code: AiErrors.limit);
    }
    final profile = await MemberProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    final age = profile == null
        ? 30
        : DateTime.now().toUtc().year - profile.birthYear;
    return AiRules.ageBand(age);
  }

  static Future<Set<String>> _hidden(Session session, String kind) async {
    final rows = await ContentItem.db.find(
      session,
      where: (t) => t.kind.equals(kind) & t.hidden.equals(true),
    );
    return {for (final r in rows) r.slug};
  }

  /// Published, visible products of [category] for the prompt: only id,
  /// brand, name and a short description (no price, seller or sponsor:
  /// they must not change the choice).
  static Future<List<Map<String, Object?>>> _products(
    Session session,
    String category,
    String language,
  ) async {
    final rows = await ContentItem.db.find(
      session,
      where: (t) =>
          t.kind.equals('product') &
          t.category.equals(category) &
          t.publishedJson.notEquals(null) &
          t.hidden.equals(false),
      limit: 80,
    );
    String? text(Object? v) => switch (v) {
      final String s => s,
      final Map<String, Object?> m =>
        (m[language] ?? m['en'] ?? m['az']) as String?,
      _ => null,
    };
    return [
      for (final r in rows)
        if (jsonDecode(r.publishedJson!) case final Map<String, Object?> j)
          {
            'id': r.id!,
            'brand': j['brand'],
            'name': text(j['name']),
            'description': switch (text(j['description'])) {
              final String d when d.length > 200 => d.substring(0, 200),
              final d => d,
            },
          },
    ];
  }
}
