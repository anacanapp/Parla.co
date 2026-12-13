import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parla_shared/parla_shared.dart';

import '../l10n/app_localizations.dart';
import '../parla_scope.dart';
import '../routes.dart';
import '../ui/brand.dart';
import '../ui/common.dart';

/// Makes sure the health and AI consents are granted before anything is
/// sent to the AI. The AI consent is asked here, when the feature is first
/// used (not during onboarding), with its full text; declining keeps the
/// rule-based features. Returns whether both are granted.
Future<bool> ensureAiConsent(BuildContext context) async {
  final scope = ParlaScope.of(context);
  final l10n = AppLocalizations.of(context);
  final Map<ConsentKind, bool> states;
  try {
    states = await scope.api.consentStates();
  } on Object catch (e) {
    if (context.mounted) showError(context, errorMessage(l10n, e));
    return false;
  }
  if (!context.mounted) return false;
  if (states[ConsentKind.health] != true) {
    final open = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l10n.aiHealthNeeded),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.aiConsentLater),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.aiOpenPrivacy),
          ),
        ],
      ),
    );
    if (open == true && context.mounted) context.go(Routes.privacy);
    return false;
  }
  if (states[ConsentKind.ai] == true) return true;

  final language = Localizations.localeOf(context).languageCode;
  final text = currentConsentText(ConsentKind.ai);
  final shown = text.languageFor(language);
  final agreed = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                l10n.consentAiTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: 12),
            Flexible(
              child: SingleChildScrollView(
                child: Text(
                  text.bodyFor(shown)!,
                  key: const ValueKey('ai-consent-text'),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.consentVersion(text.version),
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: ParlaColors.muted),
            ),
            const SizedBox(height: 16),
            FilledButton(
              key: const ValueKey('ai-consent-agree'),
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.aiConsentAgree),
            ),
            TextButton(
              key: const ValueKey('ai-consent-later'),
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.aiConsentLater),
            ),
          ],
        ),
      ),
    ),
  );
  if (agreed != true || !context.mounted) return false;
  try {
    await scope.api.decideConsent(
      kind: ConsentKind.ai,
      granted: true,
      textVersion: text.version,
      language: shown,
    );
    return true;
  } on Object catch (e) {
    if (context.mounted) showError(context, errorMessage(l10n, e));
    return false;
  }
}

/// The "made with AI" note shown under every AI result (transparency).
class AiNote extends StatelessWidget {
  const AiNote({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(
          child: Icon(Icons.auto_awesome, size: 18, color: ParlaColors.sunInk),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            '${l10n.aiBadge}. ${l10n.aiDisclaimer}',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: ParlaColors.muted),
          ),
        ),
      ],
    );
  }
}
