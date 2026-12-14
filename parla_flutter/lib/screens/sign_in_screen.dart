import 'package:flutter/material.dart';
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
    final fields = <Widget>[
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
        if (_mode == _Mode.register) const _LegalNote(),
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
