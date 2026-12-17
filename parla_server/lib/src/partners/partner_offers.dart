import 'dart:math';

import 'package:parla_shared/parla_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../media/media_store.dart';
import 'partner_feed.dart';

/// Approved partner products for "Sənə özəl".
abstract final class PartnerOffers {
  /// Most partner products sent to the AI for one answer.
  static const maxCandidates = 120;

  /// Up to [maxCandidates] shown partner products of [section]: brands
  /// mixed evenly, in an order that changes once a day. The AI sees only
  /// id, brand, name and category, never price or commission.
  static Future<List<PartnerProduct>> candidates(
    Session session,
    String section, {
    DateTime? now,
  }) async {
    final out = <PartnerProduct>[];
    for (final partner in PartnerFeed.partners.keys) {
      final approvals = await PartnerApprovals.load(session, partner);
      final categories = {
        for (final MapEntry(:key, :value) in approvals.categories.entries)
          if (value == section) key,
      };
      if (categories.isEmpty || approvals.brands.isEmpty) continue;
      out.addAll(
        await PartnerProduct.db.find(
          session,
          where: (t) =>
              t.partner.equals(partner) &
              t.inStock.equals(true) &
              t.imageId.notEquals(null) &
              t.imageId.notEquals('') &
              t.brandKey.inSet(approvals.brands) &
              t.categoryKey.inSet(categories),
          limit: 3000,
        ),
      );
    }
    final day = (now ?? DateTime.now().toUtc());
    return mix(out, seed: day.year * 1000 + day.month * 40 + day.day);
  }

  /// [products] shuffled with [seed] and taken brand by brand, so one
  /// brand with many products does not fill the list.
  static List<PartnerProduct> mix(
    List<PartnerProduct> products, {
    int seed = 0,
  }) {
    final random = Random(seed);
    final byBrand = <String, List<PartnerProduct>>{};
    for (final p in products) {
      (byBrand[p.brandKey] ??= []).add(p);
    }
    final brands = byBrand.keys.toList()..sort();
    brands.shuffle(random);
    for (final list in byBrand.values) {
      list.shuffle(random);
    }
    final out = <PartnerProduct>[];
    for (var round = 0; out.length < maxCandidates; round++) {
      var added = false;
      for (final b in brands) {
        final list = byBrand[b]!;
        if (round < list.length && out.length < maxCandidates) {
          out.add(list[round]);
          added = true;
        }
      }
      if (!added) break;
    }
    return out;
  }

  /// The candidate list as the AI sees it.
  static List<Map<String, Object?>> forPrompt(List<PartnerProduct> list) => [
    for (final p in list)
      {
        'id': 'p${p.id}',
        'brand': p.brand,
        'name': p.title,
        'category': p.category,
      },
  ];

  /// The offer of [p] for the app.
  static ForYouOffer offerOf(PartnerProduct p) => ForYouOffer(
    partner: p.partner,
    price: p.price,
    currency: p.currency,
    url: p.url,
    imageUrl: Media.instance.publicUrl(p.imageId!),
  );

  /// The AI's raw step products with partner products filled in: a
  /// `partnerId` the AI chose from [candidates] gets the feed's brand,
  /// name and offer; another product gets an offer when one candidate has
  /// the same brand and nearly the same name. Unknown ids are dropped.
  static Object? attach(Object? raw, List<PartnerProduct> candidates) {
    if (raw is! Map || candidates.isEmpty) return raw;
    final byId = {for (final p in candidates) 'p${p.id}': p};
    final steps = raw['steps'];
    if (steps is! List) return raw;
    return {
      ...raw,
      'steps': [
        for (final s in steps)
          if (s is Map && s['products'] is List)
            {
              ...s,
              'products': [
                for (final e in s['products'] as List)
                  if (e is Map) _withOffer(e, byId, candidates),
              ],
            }
          else
            s,
      ],
    };
  }

  static Map<Object?, Object?> _withOffer(
    Map<Object?, Object?> e,
    Map<String, PartnerProduct> byId,
    List<PartnerProduct> candidates,
  ) {
    final id = e['partnerId'];
    final chosen = id is String && id.isNotEmpty
        ? byId[id]
        : match(e['brand'], e['product'], candidates);
    if (chosen == null) {
      return {'brand': e['brand'], 'product': e['product']};
    }
    return {
      'brand': chosen.brand,
      'product': chosen.title,
      'offer': offerOf(chosen).toJson(),
    };
  }

  /// The candidate with [brand] whose name shares most words with
  /// [product] (at least two thirds of the product's words), or `null`.
  static PartnerProduct? match(
    Object? brand,
    Object? product,
    List<PartnerProduct> candidates,
  ) {
    if (brand is! String || product is! String) return null;
    final key = PartnerFeed.key(brand);
    final words = _words(product);
    if (words.isEmpty) return null;
    PartnerProduct? best;
    var bestScore = 0.0;
    for (final p in candidates) {
      if (p.brandKey != key) continue;
      final score = words.intersection(_words(p.title)).length / words.length;
      if (score > bestScore) {
        best = p;
        bestScore = score;
      }
    }
    return bestScore >= 2 / 3 ? best : null;
  }

  static Set<String> _words(String text) => {
    for (final w in text.toLowerCase().split(
      RegExp(r'[^\p{L}\p{N}]+', unicode: true),
    ))
      if (w.length > 1) w,
  };
}
