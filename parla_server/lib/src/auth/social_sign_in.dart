import 'dart:convert';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/apple.dart';
import 'package:serverpod_auth_idp_server/providers/google.dart';
import 'package:sign_in_with_apple_server/sign_in_with_apple_server.dart';

import '../generated/protocol.dart';

/// Error codes of Google and Apple sign-in, shown in the app.
abstract final class SocialSignInErrors {
  /// The provider is not set up on this server.
  static const unavailable = 'auth.social_unavailable';

  /// Google or Apple did not confirm the address.
  static const emailUnverified = 'auth.social_email_unverified';

  /// Staff sign in with their password only.
  static const staffUsePassword = 'auth.staff_use_password';
}

/// Google and Apple sign-in (owner 2026-12-22), on top of email and
/// password.
///
/// Only what sign-in needs is kept: the provider's account id and the
/// email address. Serverpod's own login would also store the name and the
/// profile photo (do-not-collect list), so the endpoints below do not call
/// it: they check the provider's token, link or create the account and
/// issue Parla's tokens themselves. No user profile row is written.
///
/// A provider address that the provider has confirmed and that already
/// signs in to Parla (email, Google or Apple) joins that account instead
/// of making a second, empty one. Staff accounts never sign in this way.
///
/// The settings come from the `socialSignIn` password (Secrets Manager
/// `parla-prod/sign-in`), a JSON object:
///
/// ```json
/// {
///   "google": {"web": {"client_id": "…", "client_secret": "…",
///                      "redirect_uris": ["…"]}},
///   "apple": {"bundleId": "com.atlasoon.parla", "teamId": "…",
///             "keyId": "…", "key": "-----BEGIN PRIVATE KEY-----…"}
/// }
/// ```
///
/// Either part may be missing; the placeholder `unset` turns both off.
class SocialSignIn {
  SocialSignIn._({this.google, this.apple});

  /// No provider (tests, development, or settings not stored yet).
  static SocialSignIn none = SocialSignIn._();

  /// The settings in use; set once at start-up.
  static SocialSignIn current = none;

  final GoogleIdpConfig? google;
  final AppleIdpConfig? apple;

  /// Reads the `socialSignIn` password; anything unusable turns a provider
  /// off (and is logged without the values) instead of stopping the server.
  static SocialSignIn fromPassword(String? raw, {void Function(String)? log}) {
    if (raw == null || raw.trim().isEmpty || raw.trim() == 'unset') {
      return none;
    }
    Object? data;
    try {
      data = jsonDecode(raw);
    } on FormatException {
      log?.call('socialSignIn is not JSON; Google and Apple sign-in are off.');
      return none;
    }
    if (data is! Map<String, dynamic>) return none;

    GoogleIdpConfig? google;
    final g = data['google'];
    if (g is Map<String, dynamic>) {
      try {
        google = GoogleIdpConfig(
          clientSecret: GoogleClientSecret.fromJson(g),
          // Only a confirmed address is needed; no name or photo.
          googleAccountDetailsValidation: (details) {
            if (details.verifiedEmail != true) {
              throw GoogleUserInfoMissingDataException();
            }
          },
        );
      } on FormatException catch (e) {
        log?.call('socialSignIn.google is incomplete (${e.message}).');
      }
    }

    AppleIdpConfig? apple;
    final a = data['apple'];
    if (a is Map<String, dynamic>) {
      String? field(String key) {
        final value = a[key];
        return value is String && value.trim().isNotEmpty ? value : null;
      }

      final bundleId = field('bundleId');
      final teamId = field('teamId');
      final keyId = field('keyId');
      final key = field('key');
      if (bundleId == null || teamId == null || keyId == null || key == null) {
        log?.call('socialSignIn.apple is incomplete.');
      } else {
        apple = AppleIdpConfig(
          // Only native sign-in on iPhone is used; the service id and the
          // web redirect are for the web flow, which Parla does not offer.
          serviceIdentifier: field('serviceId') ?? bundleId,
          bundleIdentifier: bundleId,
          redirectUri:
              field('redirectUri') ??
              'https://parla.anacan.az/auth/apple/callback',
          teamId: teamId,
          keyId: keyId,
          key: key,
        );
      }
    }
    return SocialSignIn._(google: google, apple: apple);
  }

  /// Identity providers to register with Serverpod (their account tables
  /// merge and cascade with the user).
  List<IdentityProviderBuilder> get builders => [?google, ?apple];

  SignInWithApple? get _appleClient {
    final config = apple;
    if (config == null) return null;
    return SignInWithApple(config: config.toSignInWithAppleConfiguration());
  }

  /// Ends Parla's access to the user's Apple ID when the account is
  /// deleted (App Store rule 5.1.1(v)). Best effort: the account is
  /// deleted even if Apple cannot be reached.
  Future<void> revokeApple(Session session, UuidValue authUserId) async {
    final client = _appleClient;
    if (client == null) return;
    final accounts = await AppleAccount.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    for (final account in accounts) {
      try {
        await client.revokeAuthorization(
          refreshToken: account.refreshToken,
          useBundleIdentifier:
              account.refreshTokenRequestedWithBundleIdentifier,
        );
      } on Object catch (e) {
        // No id or token in the log.
        session.log(
          'Apple authorization could not be revoked: ${e.runtimeType}',
          level: LogLevel.warning,
        );
      }
    }
  }
}

/// The user who already signs in to Parla with [email], or `null`.
///
/// [email] must be one the provider has confirmed.
Future<UuidValue?> existingUserForEmail(
  Session session,
  String email, {
  required Transaction transaction,
}) async {
  final clean = email.trim().toLowerCase();
  if (clean.isEmpty) return null;
  final byEmail = await EmailAccount.db.findFirstRow(
    session,
    where: (t) => t.email.equals(clean),
    transaction: transaction,
  );
  if (byEmail != null) return byEmail.authUserId;
  final byGoogle = await GoogleAccount.db.findFirstRow(
    session,
    where: (t) => t.email.equals(clean),
    transaction: transaction,
  );
  if (byGoogle != null) return byGoogle.authUserId;
  final byApple = await AppleAccount.db.findFirstRow(
    session,
    where: (t) => t.email.equals(clean) & t.isEmailVerified.equals(true),
    transaction: transaction,
  );
  return byApple?.authUserId;
}

/// Staff sign in to the panel with their password only (12+ characters);
/// a Google or Apple account must not become a way into it.
Future<void> refuseStaff(
  Session session,
  UuidValue authUserId, {
  required Transaction transaction,
}) async {
  final staff = await StaffMember.db.findFirstRow(
    session,
    where: (t) => t.authUserId.equals(authUserId),
    transaction: transaction,
  );
  if (staff != null) {
    throw ParlaException(code: SocialSignInErrors.staffUsePassword);
  }
}

/// Issues Parla's tokens for [authUserId] after a provider sign-in.
Future<AuthSuccess> issueSocialTokens(
  Session session,
  UuidValue authUserId, {
  required String method,
  required Transaction transaction,
}) async {
  final user = await const AuthUsers().get(
    session,
    authUserId: authUserId,
    transaction: transaction,
  );
  if (user.blocked) throw AuthUserBlockedException();
  await refuseStaff(session, authUserId, transaction: transaction);
  return AuthServices.instance.tokenManager.issueToken(
    session,
    authUserId: authUserId,
    method: method,
    scopes: user.scopes,
    transaction: transaction,
  );
}

/// The sign-in address(es) of [userIds]: the email account first, then
/// Google, then Apple. For the export, the profile card, support and the
/// admin lookup.
Future<Map<UuidValue, String>> signInEmailsOf(
  Session session,
  Set<UuidValue> userIds,
) async {
  if (userIds.isEmpty) return {};
  final result = <UuidValue, String>{};
  final apple = await AppleAccount.db.find(
    session,
    where: (t) => t.authUserId.inSet(userIds),
  );
  for (final a in apple) {
    final email = a.email;
    if (email != null) result[a.authUserId] = email;
  }
  final google = await GoogleAccount.db.find(
    session,
    where: (t) => t.authUserId.inSet(userIds),
  );
  for (final g in google) {
    result[g.authUserId] = g.email;
  }
  final emails = await EmailAccount.db.find(
    session,
    where: (t) => t.authUserId.inSet(userIds),
  );
  for (final e in emails) {
    result[e.authUserId] = e.email;
  }
  return result;
}

/// The user who signs in with exactly [email] (any method), or `null`.
Future<UuidValue?> userForSignInEmail(Session session, String email) =>
    session.db.transaction(
      (transaction) =>
          existingUserForEmail(session, email, transaction: transaction),
    );
