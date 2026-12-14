import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parla_shared/parla_shared.dart';

import '../l10n/app_localizations.dart';
import '../parla_scope.dart';
import '../routes.dart';
import '../services/parla_api.dart';
import '../ui/common.dart';

/// M-08: three separate consents, all off by default (checklist CON-1).
///
/// The full text shown is the exact text whose version and hash the server
/// records, taken from parla_shared in the current language.
class ConsentScreen extends StatefulWidget {
  const ConsentScreen({super.key});

  @override
  State<ConsentScreen> createState() => _ConsentScreenState();
}

class _ConsentScreenState extends State<ConsentScreen> {
  final Map<ConsentKind, bool> _granted = {
    for (final kind in onboardingConsentKinds) kind: false,
  };
  bool _busy = false;

  String _title(AppLocalizations l10n, ConsentKind kind) => switch (kind) {
    ConsentKind.health => l10n.consentHealthTitle,
    ConsentKind.analytics => l10n.consentAnalyticsTitle,
    ConsentKind.marketing => l10n.consentMarketingTitle,
    ConsentKind.ai => l10n.consentAiTitle,
  };

  Future<void> _finish() async {
    final scope = ParlaScope.of(context);
    final l10n = AppLocalizations.of(context);
    final onboarding = scope.onboarding;
    final language = scope.settings.contentLanguage;
    if (onboarding.birthYear == null || onboarding.countryCode == null) {
      context.go(Routes.age);
      return;
    }

    setState(() => _busy = true);
    try {
      try {
        await scope.api.createProfile(
          birthYear: onboarding.birthYear!,
          birthdayPassedThisYear: onboarding.birthdayPassedThisYear,
          countryCode: onboarding.countryCode!,
          language: language,
        );
      } on ApiError catch (e) {
        // A retry after a failed consent call: the profile is already there.
        if (e.code != 'profile.exists') rethrow;
      }
      for (final kind in onboardingConsentKinds) {
        if (_granted[kind] != true) continue;
        await scope.api.decideConsent(
          kind: kind,
          granted: true,
          textVersion: currentConsentText(kind).version,
          language: currentConsentText(
            kind,
          ).languageFor(scope.settings.textLanguage),
        );
      }
      onboarding.clear();
      if (mounted) context.go(Routes.quiz);
    } on Object catch (error) {
      if (mounted) showError(context, errorMessage(l10n, error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final language = ParlaScope.of(context).settings.textLanguage;
    return ParlaPage(
      title: l10n.consentTitle,
      eyebrow: l10n.onboardingStepPrivacy,
      subtitle: l10n.consentIntro,
      step: 4,
      steps: 4,
      onBack: () => context.go(Routes.country),
      primaryLabel: l10n.continueButton,
      onPrimary: _finish,
      busy: _busy,
      children: [
        for (final kind in onboardingConsentKinds)
          _ConsentCard(
            key: ValueKey('consent-${kind.name}'),
            title: _title(l10n, kind),
            hint: kind == ConsentKind.health ? l10n.consentHealthHint : null,
            text: currentConsentText(kind),
            language: language,
            granted: _granted[kind]!,
            onChanged: (value) => setState(() => _granted[kind] = value),
          ),
      ],
    );
  }
}

class _ConsentCard extends StatelessWidget {
  const _ConsentCard({
    super.key,
    required this.title,
    required this.hint,
    required this.text,
    required this.language,
    required this.granted,
    required this.onChanged,
  });

  final String title;
  final String? hint;
  final ConsentText text;
  final String language;
  final bool granted;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final small = Theme.of(context).textTheme.bodySmall;
    return ParlaOptionCard(
      selected: granted,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SwitchListTile(
            title: Text(title),
            subtitle: hint == null ? null : Text(hint!),
            value: granted,
            onChanged: onChanged,
          ),
          ExpansionTile(
            title: Text(l10n.consentVersion(text.version), style: small),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            children: [Text(text.bodyFor(text.languageFor(language)) ?? '')],
          ),
        ],
      ),
    );
  }
}
