import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:parla_shared/parla_shared.dart';

import '../discover/content_library.dart';
import '../l10n/app_localizations.dart';
import '../parla_scope.dart';
import '../routes.dart';
import '../services/parla_api.dart';
import '../ui/brand.dart';
import '../ui/common.dart';
import 'legal_docs.dart';

/// What the sign-in screen is doing.
enum _Mode { login, register, reset }

/// Where in a registration or reset the user is.
enum _Step { email, code, password }

/// M-05 and M-06: sign in with email and password, create an account (the
/// email is confirmed with a code first) or reset a forgotten password
/// with an emailed code. Accounts made with the earlier one-time code
/// sign-in have no password yet; "Forgot your password?" sets one.
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _repeat = TextEditingController();
  final _code = TextEditingController();
  _Mode? _modeOrNull;
  var _step = _Step.email;
  var _busy = false;
  var _hidden = true;
  String? _requestId;
  String? _token;
  String? _error;

  /// People who start onboarding are new; "I already have an account"
  /// comes here without an age.
  _Mode get _mode => _modeOrNull ??= ParlaScope.of(context).onboarding.hasAge
      ? _Mode.register
      : _Mode.login;
  set _mode(_Mode mode) => _modeOrNull = mode;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _repeat.dispose();
    _code.dispose();
    super.dispose();
  }

  void _switch(_Mode mode) => setState(() {
    _mode = mode;
    _step = _Step.email;
    _requestId = null;
    _token = null;
    _error = null;
    _password.clear();
    _repeat.clear();
    _code.clear();
  });

  static bool _looksLikeEmail(String email) =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email.trim());

  Future<void> _run(Future<void> Function() call) async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await call();
    } on Object catch (error) {
      if (mounted) setState(() => _error = _message(l10n, error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _message(AppLocalizations l10n, Object error) =>
      error is ApiError && error.code == 'auth.failed'
      ? l10n.signInFailed
      : errorMessage(l10n, error);

  void _primary() {
    final api = ParlaScope.of(context).api;
    final l10n = AppLocalizations.of(context);
    final email = _email.text.trim();
    if (_step == _Step.email && !_looksLikeEmail(email)) {
      setState(() => _error = l10n.error_auth_email_invalid);
      return;
    }
    switch ((_mode, _step)) {
      case (_Mode.login, _):
        if (_password.text.isEmpty) {
          setState(() => _error = l10n.error_auth_invalid_credentials);
          return;
        }
        _run(() async {
          await api.signInWithPassword(email, _password.text);
          if (mounted) await _afterSignIn(context);
        });
      case (_, _Step.email):
        _run(() async {
          final id = _mode == _Mode.register
              ? await api.startRegistration(email)
              : await api.startPasswordReset(email);
          setState(() {
            _requestId = id;
            _step = _Step.code;
            _code.clear();
          });
        });
      case (_, _Step.code):
        _run(() async {
          final token = _mode == _Mode.register
              ? await api.verifyRegistrationCode(_requestId!, _code.text)
              : await api.verifyPasswordResetCode(_requestId!, _code.text);
          setState(() {
            _token = token;
            _step = _Step.password;
          });
        });
      case (_, _Step.password):
        final password = _password.text;
        if (password.length < minPasswordLength) {
          setState(() => _error = l10n.error_auth_password_weak);
          return;
        }
        if (password != _repeat.text) {
          setState(() => _error = l10n.error_auth_password_mismatch);
          return;
        }
        _run(() async {
          if (_mode == _Mode.register) {
            await api.finishRegistration(_token!, password);
            if (mounted) await _afterSignIn(context);
          } else {
            await api.finishPasswordReset(_token!, password);
            if (!mounted) return;
            _switch(_Mode.login);
            showMessage(context, l10n.authPasswordSaved);
          }
        });
    }
  }

  /// Google or Apple: the provider's sheet, then the same next step as an
  /// email sign-in (a new account goes through the age gate and consent).
  void _social(Future<void> Function() signIn) => _run(() async {
    try {
      await signIn();
    } on ApiError catch (e) {
      // Closing the provider's sheet is not an error.
      if (e.code == 'auth.cancelled') return;
      rethrow;
    }
    if (mounted) await _afterSignIn(context);
  });

  Future<void> _afterSignIn(BuildContext context) async {
    final scope = ParlaScope.of(context);
    final l10n = AppLocalizations.of(context);
    try {
      final profile = await scope.api.myProfile();
      ContentLibrary.country = profile?.countryCode;
      if (!context.mounted) return;
      if (profile != null) {
        context.go(Routes.home);
      } else if (scope.onboarding.hasAge) {
        context.go(Routes.country);
      } else {
        // Signed in from "I already have an account" without a profile:
        // the age gate still has to run.
        context.go(Routes.age);
      }
    } on Object catch (error) {
      if (context.mounted) showError(context, errorMessage(l10n, error));
    }
  }

  Widget _passwordField({
    required Key key,
    required TextEditingController controller,
    required String label,
    required bool isNew,
    String? helper,
  }) {
    final l10n = AppLocalizations.of(context);
    return TextField(
      key: key,
      controller: controller,
      obscureText: _hidden,
      enableSuggestions: false,
      autocorrect: false,
      autofillHints: [
        isNew ? AutofillHints.newPassword : AutofillHints.password,
      ],
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => _busy ? null : _primary(),
      decoration: InputDecoration(
        labelText: label,
        helperText: helper,
        suffixIcon: IconButton(
          key: ValueKey('${(key as ValueKey<String>).value}-show'),
          tooltip: _hidden ? l10n.authShowPassword : l10n.authHidePassword,
          icon: Icon(
            _hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          ),
          onPressed: () => setState(() => _hidden = !_hidden),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final scope = ParlaScope.of(context);
    final (title, body) = switch (_mode) {
      _Mode.login => (l10n.signInTitle, l10n.signInBody),
      _Mode.register => (l10n.authRegisterTitle, l10n.authRegisterBody),
      _Mode.reset => (l10n.authResetTitle, l10n.authResetBody),
    };
    final primary = switch ((_mode, _step)) {
      (_Mode.login, _) => l10n.authSignIn,
      (_, _Step.email) => l10n.authSendCode,
      (_, _Step.code) => l10n.authCheckCode,
      (_Mode.register, _Step.password) => l10n.authCreateAccount,
      (_, _Step.password) => l10n.authSavePassword,
    };
    Widget link(String key, String label, VoidCallback onTap) => Align(
      alignment: AlignmentDirectional.centerStart,
      child: TextButton(
        key: ValueKey(key),
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          minimumSize: const Size(48, 48),
        ),
        onPressed: _busy ? null : onTap,
        child: Text(label),
      ),
    );
    final email = TextField(
      key: const ValueKey('auth-email'),
      controller: _email,
      enabled: _step == _Step.email,
      keyboardType: TextInputType.emailAddress,
      autocorrect: false,
      enableSuggestions: false,
      autofillHints: const [AutofillHints.email],
      textInputAction: _mode == _Mode.login
          ? TextInputAction.next
          : TextInputAction.done,
      onSubmitted: _mode == _Mode.login ? null : (_) => _primary(),
      decoration: InputDecoration(labelText: l10n.authEmail),
    );
    final social = scope.api.socialSignIn;
    final showSocial =
        _step == _Step.email &&
        _mode != _Mode.reset &&
        (social.google || social.apple);
    final fields = <Widget>[
      if (showSocial) ...[
        if (social.apple)
          _ProviderButton(
            key: const ValueKey('auth-apple'),
            label: l10n.authContinueApple,
            logo: 'apple.svg',
            dark: true,
            onPressed: _busy ? null : () => _social(scope.api.signInWithApple),
          ),
        if (social.apple && social.google) const SizedBox(height: 12),
        if (social.google)
          _ProviderButton(
            key: const ValueKey('auth-google'),
            label: l10n.authContinueGoogle,
            logo: 'google.svg',
            dark: false,
            onPressed: _busy ? null : () => _social(scope.api.signInWithGoogle),
          ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                l10n.authOrEmail,
                style: text.bodySmall?.copyWith(color: ParlaColors.muted),
              ),
            ),
            const Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 16),
      ],
      email,
      const SizedBox(height: 12),
      if (_mode == _Mode.login) ...[
        _passwordField(
          key: const ValueKey('auth-password'),
          controller: _password,
          label: l10n.authPassword,
          isNew: false,
        ),
        link('auth-forgot', l10n.authForgot, () => _switch(_Mode.reset)),
        Text(
          l10n.authOldUser,
          key: const ValueKey('auth-old-user'),
          style: text.bodySmall?.copyWith(color: ParlaColors.muted),
        ),
      ],
      if (_step == _Step.code) ...[
        Text(l10n.authCodeSent(_email.text.trim()), style: text.bodyMedium),
        const SizedBox(height: 12),
        TextField(
          key: const ValueKey('auth-code'),
          controller: _code,
          keyboardType: TextInputType.number,
          autofillHints: const [AutofillHints.oneTimeCode],
          maxLength: 6,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _busy ? null : _primary(),
          decoration: InputDecoration(labelText: l10n.authCode),
        ),
        Text(
          l10n.authCodeMissing,
          style: text.bodySmall?.copyWith(color: ParlaColors.muted),
        ),
      ],
      if (_step == _Step.password) ...[
        _passwordField(
          key: const ValueKey('auth-new-password'),
          controller: _password,
          label: _mode == _Mode.register
              ? l10n.authPassword
              : l10n.authNewPassword,
          isNew: true,
          helper: l10n.authPasswordRule,
        ),
        const SizedBox(height: 12),
        _passwordField(
          key: const ValueKey('auth-repeat'),
          controller: _repeat,
          label: l10n.authPasswordRepeat,
          isNew: true,
        ),
      ],
      if (_step != _Step.email && _mode != _Mode.login)
        link('auth-change-email', l10n.authChangeEmail, () => _switch(_mode)),
      if (_error != null) ...[
        const SizedBox(height: 8),
        Text(
          _error!,
          key: const ValueKey('auth-error'),
          style: text.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.error,
          ),
        ),
      ],
    ];
    return ParlaPage(
      title: title,
      eyebrow: l10n.onboardingStepAccount,
      subtitle: body,
      step: scope.onboarding.hasAge ? 2 : null,
      steps: 4,
      onBack: () {
        if (_mode == _Mode.reset) return _switch(_Mode.login);
        context.go(scope.onboarding.hasAge ? Routes.age : Routes.welcome);
      },
      primaryLabel: primary,
      onPrimary: _primary,
      busy: _busy,
      secondary: [
        if (_mode == _Mode.login)
          TextButton(
            key: const ValueKey('auth-to-register'),
            onPressed: _busy ? null : () => _switch(_Mode.register),
            child: Text(l10n.authToRegister),
          )
        else
          TextButton(
            key: const ValueKey('auth-to-login'),
            onPressed: _busy ? null : () => _switch(_Mode.login),
            child: Text(l10n.authToLogin),
          ),
      ],
      children: [
        AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: fields,
          ),
        ),
        const SizedBox(height: 20),
        // A Google or Apple sign-in may create the account too.
        if (_mode == _Mode.register || showSocial) const _LegalNote(),
      ],
    );
  }
}

/// What creating an account means, with the terms and the privacy policy
/// one tap away (they open over this screen; back returns here).
class _LegalNote extends StatelessWidget {
  const _LegalNote();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    Widget link(String label, LegalDoc doc) => TextButton(
      key: ValueKey('sign-in-legal-${doc.name}'),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        minimumSize: const Size(48, 48),
      ),
      onPressed: () => context.push(Routes.legalDoc, extra: doc),
      child: Text(label),
    );
    return Column(
      key: const ValueKey('sign-in-legal'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.signInLegalNote, style: text.bodyMedium),
        Wrap(
          spacing: 8,
          children: [
            link(l10n.legalTerms, LegalDoc.terms),
            link(l10n.legalPrivacyPolicy, LegalDoc.privacy),
          ],
        ),
      ],
    );
  }
}

/// "Continue with Google" / "Continue with Apple", with the provider's
/// logo as their brand rules ask (Apple: black button, white logo).
class _ProviderButton extends StatelessWidget {
  const _ProviderButton({
    super.key,
    required this.label,
    required this.logo,
    required this.dark,
    required this.onPressed,
  });

  final String label;
  final String logo;
  final bool dark;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final foreground = dark ? Colors.white : Colors.black87;
    return SizedBox(
      height: 52,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: dark ? Colors.black : Colors.white,
          foregroundColor: foreground,
          side: BorderSide(color: dark ? Colors.black : Colors.black26),
          shape: const StadiumBorder(),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ExcludeSemantics(
              child: SvgPicture.asset(
                'assets/images/$logo',
                package: 'serverpod_auth_idp_flutter',
                width: 20,
                height: 20,
                colorFilter: dark
                    ? const ColorFilter.mode(Colors.white, BlendMode.srcIn)
                    : null,
              ),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: foreground,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
