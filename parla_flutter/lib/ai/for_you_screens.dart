import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parla_shared/parla_shared.dart';

import '../check/shop_screen.dart' show AdLabel, shopShows, sponsorOf;
import '../discover/banner_strip.dart' show openPartnerSite;
import '../discover/discover_widgets.dart' show ContentImage;
import '../habits/habit_store.dart';
import '../l10n/app_localizations.dart';
import '../parla_scope.dart';
import '../routes.dart';
import '../services/parla_api.dart';
import '../ui/brand.dart';
import '../ui/common.dart';
import '../ui/warm.dart';
import 'ai_consent.dart';

/// The last advice of each area, kept on this phone only (encrypted
/// storage, one entry per account and area). Never synced.
abstract final class ForYouStore {
  static HabitStore store = const SecureHabitStore.forYou();

  static String _key(String account, String section) => '$account.$section';

  static Future<ForYouAdvice?> read(String? account, String section) async {
    if (account == null) return null;
    try {
      final raw = await store.read(_key(account, section));
      if (raw == null) return null;
      final json = jsonDecode(raw);
      return ForYouAdvice.fromJson(
        json,
        section: section,
        language: json is Map ? '${json['language']}' : 'az',
      );
    } on Object {
      return null;
    }
  }

  static Future<void> write(String? account, ForYouAdvice advice) async {
    if (account == null) return;
    try {
      await store.write(
        _key(account, advice.section),
        jsonEncode(advice.toJson()),
      );
    } on Object {
      // Not kept: it is shown now and can be asked again.
    }
  }

  /// Account deletion: forgets every area.
  static Future<void> erase(String account) async {
    for (final s in ForYouSections.all) {
      try {
        await store.delete(_key(account, s));
      } on Object {
        // Nothing stored.
      }
    }
  }
}

String forYouSectionLabel(AppLocalizations l10n, String id) => switch (id) {
  'makeup' => l10n.forYouMakeup,
  'body' => l10n.forYouBody,
  'hands_feet' => l10n.forYouHandsFeet,
  'hair' => l10n.forYouHair,
  _ => l10n.forYouFace,
};

IconData _sectionIcon(String id) => switch (id) {
  'makeup' => Icons.brush_outlined,
  'body' => Icons.spa_outlined,
  'hands_feet' => Icons.back_hand_outlined,
  'hair' => Icons.content_cut,
  _ => Icons.face_retouching_natural,
};

/// "Sənə özəl": the five care areas.
class ForYouScreen extends StatelessWidget {
  const ForYouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ParlaPage(
      eyebrow: l10n.aiBadge,
      title: l10n.forYouTitle,
      subtitle: l10n.forYouHint,
      onBack: () => context.go(Routes.discover),
      children: [
        for (final s in ForYouSections.all)
          ParlaOptionCard(
            child: ListTile(
              key: ValueKey('for-you-$s'),
              leading: ExcludeSemantics(
                child: Icon(_sectionIcon(s), color: ParlaColors.espresso),
              ),
              title: Text(forYouSectionLabel(l10n, s)),
              trailing: const ExcludeSemantics(
                child: Icon(Icons.chevron_right),
              ),
              onTap: () => context.go(Routes.forYouSection, extra: s),
            ),
          ),
        const SizedBox(height: 8),
        Text(
          l10n.forYouPrivacy,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: ParlaColors.muted),
        ),
      ],
    );
  }
}

/// One area: its questions on one page, then the advice.
class ForYouSectionScreen extends StatefulWidget {
  const ForYouSectionScreen({super.key, required this.section});

  /// One of [ForYouSections.all].
  final String section;

  @override
  State<ForYouSectionScreen> createState() => _ForYouSectionScreenState();
}

class _ForYouSectionScreenState extends State<ForYouSectionScreen> {
  final _answers = <String, List<String>>{};
  ForYouAdvice? _advice;
  bool _asking = true;
  bool _busy = false;
  bool _loaded = false;

  List<ForYouQuestion> get _questions =>
      forYouQuestions[widget.section] ?? const [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final scope = ParlaScope.of(context);
    scope.content.ensure('product').ignore();
    ForYouStore.read(scope.api.accountId, widget.section).then((advice) {
      if (advice != null && mounted) {
        setState(() {
          _advice = advice;
          _asking = false;
        });
      }
    });
  }

  String get _language =>
      contentLanguageFor(Localizations.localeOf(context).languageCode);

  void _toggle(ForYouQuestion q, QuizOption o) {
    final list = _answers.putIfAbsent(q.id, () => []);
    setState(() {
      if (!q.multiple) {
        list
          ..clear()
          ..add(o.id);
        return;
      }
      if (list.remove(o.id)) return;
      if (o.exclusive) {
        list.clear();
      } else {
        final exclusive = {
          for (final x in q.options)
            if (x.exclusive) x.id,
        };
        list.removeWhere(exclusive.contains);
      }
      final max = q.maxChoices ?? q.options.length;
      if (list.length >= max) list.removeAt(0);
      list.add(o.id);
    });
  }

  Future<void> _ask() async {
    final l10n = AppLocalizations.of(context);
    final answers = {
      for (final q in _questions)
        if (_answers[q.id] case final v? when v.isNotEmpty) q.id: v,
    };
    if (!ForYouRules.answersValid(widget.section, answers)) {
      showError(context, l10n.aiChooseAll);
      return;
    }
    final scope = ParlaScope.of(context);
    final language = _language;
    if (ForYouRules.seeDoctor(widget.section, answers)) {
      setState(() {
        _advice = ForYouAdvice.doctor(widget.section, language);
        _asking = false;
      });
      return;
    }
    if (!await ensureAiConsent(context)) return;
    if (!mounted) return;
    setState(() => _busy = true);
    try {
      final raw = await scope.api.aiForYou(
        widget.section,
        jsonEncode(answers),
        language,
      );
      final advice = ForYouAdvice.fromJson(
        jsonDecode(raw),
        section: widget.section,
        language: language,
      );
      if (!mounted) return;
      if (advice == null) {
        showError(context, l10n.error_ai_unavailable);
        return;
      }
      if (!advice.seeDoctor) {
        await ForYouStore.write(scope.api.accountId, advice);
      }
      if (!mounted) return;
      setState(() {
        _advice = advice;
        _asking = false;
      });
    } on Object catch (e) {
      if (mounted) showError(context, errorMessage(l10n, e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final title = forYouSectionLabel(l10n, widget.section);
    void back() => context.go(Routes.forYou);
    final advice = _advice;
    if (!_asking && advice != null) {
      return _AdviceView(
        advice: advice,
        title: title,
        onBack: back,
        onAgain: () => setState(() => _asking = true),
      );
    }
    final lang = _language;
    return ParlaPage(
      eyebrow: l10n.forYouTitle,
      title: title,
      onBack: back,
      busy: _busy,
      primaryLabel: l10n.forYouGet,
      onPrimary: _ask,
      children: [
        for (final q in _questions) ...[
          Text(pickText(q.text, lang), style: text.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final o in q.options)
                WarmChip(
                  key: ValueKey('fy-${q.id}-${o.id}'),
                  label: pickText(o.text, lang),
                  selected: _answers[q.id]?.contains(o.id) ?? false,
                  onTap: () => _toggle(q, o),
                ),
            ],
          ),
          const SizedBox(height: 18),
        ],
        if (_busy)
          Semantics(
            liveRegion: true,
            child: Text(
              l10n.aiWorkingShort,
              key: const ValueKey('fy-working'),
              style: text.bodyMedium,
            ),
          ),
        const AiNote(),
      ],
    );
  }
}

/// A text of [map] in [language], else Azerbaijani.
String pickText(Map<String, String> map, String language) =>
    map[language] ?? map['az'] ?? map.values.first;

class _AdviceView extends StatelessWidget {
  const _AdviceView({
    required this.advice,
    required this.title,
    required this.onBack,
    required this.onAgain,
  });

  final ForYouAdvice advice;
  final String title;
  final VoidCallback onBack;
  final VoidCallback onAgain;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final again = TextButton(
      key: const ValueKey('fy-again'),
      onPressed: onAgain,
      child: Text(l10n.forYouAgain),
    );
    if (advice.seeDoctor) {
      return ParlaPage(
        eyebrow: title,
        title: l10n.forYouDoctorTitle,
        subtitle: l10n.forYouDoctorBody,
        onBack: onBack,
        secondary: [again],
        children: const [],
      );
    }
    final library = ParlaScope.of(context).content;
    Widget heading(String s) => Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Text(s, style: text.titleMedium),
    );
    return ListenableBuilder(
      listenable: library,
      builder: (context, _) {
        final products = <PublishedItem>[
          for (final id in advice.catalog)
            for (final p in library.items('product'))
              if (p.id == id && shopShows(p)) p,
        ];
        final steps = [
          for (final s in advice.steps)
            if (s.products.isNotEmpty) s,
        ];
        return ParlaPage(
          eyebrow: l10n.aiBadge,
          title: title,
          subtitle: advice.summary,
          onBack: onBack,
          secondary: [again],
          children: [
            heading(l10n.forYouSteps),
            for (final s in advice.steps)
              ParlaOptionCard(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        // Make-up names the area, not a time of day.
                        (s.area != null
                                ? _area(l10n, s.area!)
                                : _when(l10n, s.when))
                            .toUpperCase(),
                        style: text.labelSmall?.copyWith(
                          color: ParlaColors.sunInk,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(s.productType, style: text.titleSmall),
                      if (s.ingredients.isNotEmpty)
                        Text(
                          s.ingredients.join(', '),
                          style: text.bodySmall?.copyWith(
                            color: ParlaColors.muted,
                          ),
                        ),
                      const SizedBox(height: 4),
                      Text(s.why, style: text.bodyMedium),
                      for (final (i, e) in s.products.indexed)
                        _StepProduct(
                          key: ValueKey(
                            'fy-step-${advice.steps.indexOf(s)}-product-$i',
                          ),
                          example: e,
                        ),
                    ],
                  ),
                ),
              ),
            if (products.isNotEmpty) ...[
              heading(l10n.forYouCatalog),
              for (final p in products)
                _CatalogProduct(key: ValueKey('fy-product-${p.id}'), item: p),
              Text(
                l10n.shopPriceNote,
                style: text.bodySmall?.copyWith(color: ParlaColors.muted),
              ),
            ],
            if (products.isEmpty &&
                steps.any((s) => s.products.any((e) => e.offer != null)))
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  l10n.shopPriceNote,
                  style: text.bodySmall?.copyWith(color: ParlaColors.muted),
                ),
              ),
            if (steps.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  l10n.forYouExampleNote,
                  style: text.bodySmall?.copyWith(color: ParlaColors.muted),
                ),
              ),
            // Advice saved before products came with the steps.
            if (steps.isEmpty && advice.examples.isNotEmpty) ...[
              heading(l10n.forYouExamples),
              Text(
                l10n.forYouExampleNote,
                style: text.bodySmall?.copyWith(color: ParlaColors.muted),
              ),
              const SizedBox(height: 8),
              for (final (i, e) in advice.examples.indexed)
                ParlaOptionCard(
                  child: ListTile(
                    key: ValueKey('fy-example-$i'),
                    title: Text('${e.brand} — ${e.product}'),
                    subtitle: Text(e.productType),
                    trailing: TextButton(
                      onPressed: () => _checkIngredients(context, e),
                      child: Text(l10n.forYouCheck),
                    ),
                  ),
                ),
            ],
            if (advice.avoid.isNotEmpty) ...[
              heading(l10n.forYouAvoid),
              for (final a in advice.avoid)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text('• $a', style: text.bodyMedium),
                ),
            ],
            if (advice.tips.isNotEmpty) ...[
              heading(l10n.forYouTips),
              for (final t in advice.tips)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text('• $t', style: text.bodyMedium),
                ),
            ],
            const SizedBox(height: 16),
            const AiNote(),
          ],
        );
      },
    );
  }
}

/// Opens the ingredient search with the product's name (the server tries
/// shorter forms of a long name).
void _checkIngredients(BuildContext context, ForYouExample e) {
  final q = '${e.brand} ${e.product}';
  context.go(
    Uri(
      path: Routes.products,
      queryParameters: {'q': q.length > 80 ? q.substring(0, 80) : q},
    ).toString(),
  );
}

/// A Parla catalogue product: picture, brand, name, price and the ad label;
/// opens the product page, where "Buy" asks before leaving for the partner.
class _CatalogProduct extends StatelessWidget {
  const _CatalogProduct({super.key, required this.item});

  final PublishedItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final language = Localizations.localeOf(context).languageCode;
    final sponsor = sponsorOf(item);
    final price = '${item.data['price'] ?? ''}';
    return ParlaOptionCard(
      child: InkWell(
        onTap: () => context.go(Routes.shopProduct, extra: item.slug),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              SizedBox(
                width: 72,
                height: 72,
                child: item.image == null
                    ? DecoratedBox(
                        decoration: BoxDecoration(
                          color: ParlaColors.blush,
                          borderRadius: const BorderRadius.all(
                            Radius.circular(16),
                          ),
                        ),
                        child: const Center(
                          child: ExcludeSemantics(
                            child: Icon(Icons.spa_outlined),
                          ),
                        ),
                      )
                    : ContentImage(
                        image: item.image!,
                        aspectRatio: 1,
                        radius: 16,
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (sponsor != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: AdLabel(text: l10n.bannerAd(sponsor)),
                      ),
                    Text(
                      '${item.data['brand'] ?? ''}'.toUpperCase(),
                      style: text.labelSmall?.copyWith(
                        color: ParlaColors.muted,
                        letterSpacing: 1,
                      ),
                    ),
                    Text(item.text('name', language), style: text.titleSmall),
                    if (price.isNotEmpty)
                      Text(
                        l10n.shopPrice(price),
                        style: text.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ],
                ),
              ),
              const ExcludeSemantics(child: Icon(Icons.chevron_right)),
            ],
          ),
        ),
      ),
    );
  }
}

/// One brand product under a step, with "Check it".
class _StepProduct extends StatelessWidget {
  const _StepProduct({super.key, required this.example});

  final ForYouExample example;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final offer = example.offer;
    final name = Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: example.brand,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          TextSpan(text: ' — ${example.product}'),
        ],
      ),
      style: text.bodyMedium,
    );
    final check = TextButton(
      style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
      onPressed: () => _checkIngredients(context, example),
      child: Text(l10n.forYouCheck),
    );
    if (offer == null) {
      return Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Row(
          children: [
            Expanded(child: name),
            check,
          ],
        ),
      );
    }
    return Padding(
      key: const ValueKey('for-you-offer'),
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 64,
            height: 64,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: offer.imageUrl == null
                  ? ColoredBox(
                      color: ParlaColors.blush,
                      child: const Center(
                        child: ExcludeSemantics(
                          child: Icon(Icons.spa_outlined),
                        ),
                      ),
                    )
                  : Image(
                      image: ContentImage.provider(offer.imageUrl!),
                      fit: BoxFit.cover,
                      excludeFromSemantics: true,
                      errorBuilder: (_, _, _) =>
                          ColoredBox(color: ParlaColors.line),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AdLabel(text: l10n.bannerAd(offer.partnerName)),
                const SizedBox(height: 4),
                name,
                Text(
                  offerPrice(l10n, offer),
                  style: text.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Wrap(
                  spacing: 4,
                  children: [
                    TextButton(
                      key: const ValueKey('for-you-offer-open'),
                      style: TextButton.styleFrom(
                        minimumSize: const Size(48, 48),
                      ),
                      onPressed: () => openPartnerSite(context, offer.url),
                      child: Text(l10n.forYouOpenShop),
                    ),
                    check,
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The price of [offer]: "24.90 ₼" for manats, "24.90 TRY" otherwise.
String offerPrice(AppLocalizations l10n, ForYouOffer offer) =>
    offer.currency == 'AZN'
    ? l10n.shopPrice(offer.price)
    : '${offer.price} ${offer.currency}';

String _area(AppLocalizations l10n, String id) => switch (id) {
  'prep' => l10n.forYouAreaPrep,
  'base' => l10n.forYouAreaBase,
  'conceal' => l10n.forYouAreaConceal,
  'brows' => l10n.forYouAreaBrows,
  'eyes' => l10n.forYouAreaEyes,
  'cheeks' => l10n.forYouAreaCheeks,
  'lips' => l10n.forYouAreaLips,
  _ => l10n.forYouAreaSet,
};

String _when(AppLocalizations l10n, String id) => switch (id) {
  'morning' => l10n.forYouMorning,
  'evening' => l10n.forYouEvening,
  'both' => l10n.forYouBoth,
  'weekly' => l10n.forYouWeekly,
  _ => l10n.forYouAsNeeded,
};
