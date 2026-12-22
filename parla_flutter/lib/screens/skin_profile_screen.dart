import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parla_shared/parla_shared.dart';

import '../home/widgets/home_cards.dart';
import '../l10n/app_localizations.dart';
import '../parla_scope.dart';
import '../routes.dart';
import '../ui/common.dart';

/// "Dəri profilin" ([skinProfileOf]): what the skin answers say, in plain
/// words. A guide, not a diagnosis; no scores.
class SkinProfileCard extends StatelessWidget {
  const SkinProfileCard({
    super.key,
    required this.answers,
    required this.language,
  });

  final QuizAnswers answers;
  final String language;

  static String partLabel(AppLocalizations l10n, SkinProfilePart part) =>
      switch (part) {
        SkinProfilePart.skinType => l10n.skinProfileSkinType,
        SkinProfilePart.undertone => l10n.skinProfileUndertone,
        SkinProfilePart.sensitivity => l10n.skinProfileSensitivity,
        SkinProfilePart.sun => l10n.skinProfileSun,
        SkinProfilePart.textures => l10n.skinProfileTextures,
        SkinProfilePart.ingredients => l10n.skinProfileIngredients,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final items = skinProfileOf(answers);
    if (items.isEmpty) return const SizedBox.shrink();
    return SoftCard(
      key: const ValueKey('skin-profile'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.skinProfileTitle, style: text.titleLarge),
          const SizedBox(height: 14),
          for (final item in items) ...[
            EyebrowText(partLabel(l10n, item.part)),
            const SizedBox(height: 4),
            Text(
              item.text != null
                  ? ContentRules.pick(item.text!, language)
                  : item.names
                        .map((n) => ContentRules.pick(n, language))
                        .join(' · '),
              key: ValueKey('skin-profile-${item.part.name}'),
              style: item.text != null ? text.bodyLarge : text.titleMedium,
            ),
            if (item.part == SkinProfilePart.ingredients) ...[
              const SizedBox(height: 4),
              Text(l10n.skinProfileIngredientsNote, style: text.bodySmall),
            ],
            const SizedBox(height: 14),
          ],
          Text(l10n.skinProfileNote, style: text.bodySmall),
        ],
      ),
    );
  }
}

/// The profile on its own page (from the routine screen), built from the
/// saved answers.
class SkinProfileScreen extends StatefulWidget {
  const SkinProfileScreen({super.key});

  @override
  State<SkinProfileScreen> createState() => _SkinProfileScreenState();
}

class _SkinProfileScreenState extends State<SkinProfileScreen> {
  bool _loaded = false;
  QuizAnswers? _answers;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    QuizAnswers? answers;
    try {
      answers = await ParlaScope.of(context).api.myQuizAnswers();
    } on Object {
      answers = null;
    }
    if (!mounted) return;
    setState(() {
      _answers = answers;
      _loaded = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final answers = _answers;
    final hasProfile = answers != null && skinProfileOf(answers).isNotEmpty;
    return ParlaPage(
      title: l10n.skinProfileTitle,
      onBack: () => context.go(Routes.habits),
      primaryLabel: _loaded ? l10n.skinProfileRetake : null,
      onPrimary: _loaded ? () => context.go(Routes.quiz) : null,
      children: [
        if (!_loaded)
          const Center(child: CircularProgressIndicator())
        else if (hasProfile)
          SkinProfileCard(
            answers: answers,
            language: ParlaScope.of(context).settings.textLanguage,
          )
        else
          Text(
            l10n.skinProfileEmpty,
            key: const ValueKey('skin-profile-empty'),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
      ],
    );
  }
}
