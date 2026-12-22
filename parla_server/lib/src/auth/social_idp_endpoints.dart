import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/apple.dart';
import 'package:serverpod_auth_idp_server/providers/google.dart';
import 'package:sign_in_with_apple_server/sign_in_with_apple_server.dart';

import '../generated/protocol.dart';
import 'social_sign_in.dart';

/// Google sign-in from the app (an ID token from the phone). See
/// [SocialSignIn] for what is kept and why Serverpod's own login is not
/// used.
class GoogleIdpEndpoint extends GoogleIdpBaseEndpoint {
  @override
  Future<AuthSuccess> login(
    Session session, {
    required String idToken,
    required String? accessToken,
  }) async {
    if (SocialSignIn.current.google == null) {
      throw ParlaException(code: SocialSignInErrors.unavailable);
    }
    final utils = googleIdp.utils;
    // Only the ID token: its audience is checked against Parla's client.
    // The access token would only add the name and photo.
    final GoogleAccountDetails details;
    try {
      details = await utils.fetchAccountDetails(
        session,
        idToken: idToken,
        accessToken: null,
      );
    } on GoogleUserInfoMissingDataException {
      throw ParlaException(code: SocialSignInErrors.emailUnverified);
    }
    return session.db.transaction((transaction) async {
      final existing = await GoogleAccount.db.findFirstRow(
        session,
        where: (t) => t.userIdentifier.equals(details.userIdentifier),
        transaction: transaction,
      );
      var authUserId = existing?.authUserId;
      if (authUserId == null) {
        authUserId =
            await existingUserForEmail(
              session,
              details.email,
              transaction: transaction,
            ) ??
            (await const AuthUsers().create(
              session,
              transaction: transaction,
            )).id;
        await refuseStaff(session, authUserId, transaction: transaction);
        await utils.linkGoogleAuthentication(
          session,
          authUserId: authUserId,
          accountDetails: details,
          transaction: transaction,
        );
      }
      return issueSocialTokens(
        session,
        authUserId,
        method: googleIdp.method,
        transaction: transaction,
      );
    });
  }

  /// The web code flow is not offered.
  @override
  Future<AuthSuccess> loginWithCode(
    Session session, {
    required String code,
    required String codeVerifier,
    required String redirectUri,
  }) => throw ParlaException(code: SocialSignInErrors.unavailable);

  @override
  Future<bool> hasAccount(Session session) async =>
      SocialSignIn.current.google != null && await super.hasAccount(session);
}

/// Sign in with Apple from the iPhone app. The name Apple may send on the
/// first sign-in is ignored (do-not-collect list).
class AppleIdpEndpoint extends AppleIdpBaseEndpoint {
  @override
  Future<AuthSuccess> login(
    Session session, {
    required String identityToken,
    required String authorizationCode,
    required bool isNativeApplePlatformSignIn,
    String? firstName,
    String? lastName,
  }) async {
    final config = SocialSignIn.current.apple;
    if (config == null) {
      throw ParlaException(code: SocialSignInErrors.unavailable);
    }
    final apple = SignInWithApple(
      config: config.toSignInWithAppleConfiguration(),
    );
    final IdentityToken token;
    try {
      token = await apple.verifyIdentityToken(
        identityToken,
        useBundleIdentifier: isNativeApplePlatformSignIn,
        nonce: null,
      );
    } on Object {
      throw ParlaException(code: 'auth.failed');
    }
    return session.db.transaction((transaction) async {
      final existing = await AppleAccount.db.findFirstRow(
        session,
        where: (t) => t.userIdentifier.equals(token.userId),
        transaction: transaction,
      );
      var authUserId = existing?.authUserId;
      if (authUserId == null) {
        final email = token.email?.trim().toLowerCase();
        final verified = token.emailVerified == true;
        authUserId =
            (email != null && verified
                ? await existingUserForEmail(
                    session,
                    email,
                    transaction: transaction,
                  )
                : null) ??
            (await const AuthUsers().create(
              session,
              transaction: transaction,
            )).id;
        await refuseStaff(session, authUserId, transaction: transaction);
        // Apple's refresh token: needed to revoke access when the account
        // is deleted.
        final AuthorizationCodeExchangeResponse exchange;
        try {
          exchange = await apple.exchangeAuthorizationCode(
            authorizationCode,
            useBundleIdentifier: isNativeApplePlatformSignIn,
          );
        } on Object {
          throw ParlaException(code: 'auth.failed');
        }
        await AppleAccount.db.insertRow(
          session,
          AppleAccount(
            userIdentifier: token.userId,
            refreshToken: exchange.refreshToken,
            refreshTokenRequestedWithBundleIdentifier:
                isNativeApplePlatformSignIn,
            email: email,
            isEmailVerified: token.emailVerified,
            isPrivateEmail: token.isPrivateEmail,
            authUserId: authUserId,
          ),
          transaction: transaction,
        );
      }
      return issueSocialTokens(
        session,
        authUserId,
        method: appleIdp.method,
        transaction: transaction,
      );
    });
  }

  @override
  Future<bool> hasAccount(Session session) async =>
      SocialSignIn.current.apple != null && await super.hasAccount(session);
}
