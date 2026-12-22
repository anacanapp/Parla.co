/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:http/http.dart' as _i85jenna;
import 'package:parla_client/src/protocol/ads/ad_campaign.dart' as _inapiarc;
import 'package:parla_client/src/protocol/ads/ad_campaign_option.dart'
    as _i9ua3fbf;
import 'package:parla_client/src/protocol/ads/ad_report.dart' as _irrhq6po;
import 'package:parla_client/src/protocol/ads/advertiser.dart' as _ixi2a1cx;
import 'package:parla_client/src/protocol/audit/audit_log_entry.dart'
    as _ijguob4z;
import 'package:parla_client/src/protocol/consent/consent_state.dart'
    as _iflgmsvc;
import 'package:parla_client/src/protocol/consent/consent_type.dart'
    as _ibhb6xek;
import 'package:parla_client/src/protocol/content/content_admin_item.dart'
    as _i9q5wd3k;
import 'package:parla_client/src/protocol/content/public_content.dart'
    as _iryaqqq7;
import 'package:parla_client/src/protocol/media/media_admin_item.dart'
    as _izgab4v7;
import 'package:parla_client/src/protocol/partners/partner_overview.dart'
    as _i7igj7xl;
import 'package:parla_client/src/protocol/products/product_summary.dart'
    as _isvy2zc1;
import 'package:parla_client/src/protocol/profile/member_profile.dart'
    as _isrsmpwu;
import 'package:parla_client/src/protocol/push/push_job_view.dart' as _iw57ee7d;
import 'package:parla_client/src/protocol/quiz/quiz_answer_input.dart'
    as _ikoicjb8;
import 'package:parla_client/src/protocol/shop/shop_checkout.dart' as _iezvlbke;
import 'package:parla_client/src/protocol/shop/shop_order_status.dart'
    as _ibxs43rj;
import 'package:parla_client/src/protocol/shop/shop_order_view.dart'
    as _ikoh500j;
import 'package:parla_client/src/protocol/staff/staff_invite_summary.dart'
    as _ivj2ydpk;
import 'package:parla_client/src/protocol/staff/staff_me.dart' as _i7hd0p59;
import 'package:parla_client/src/protocol/staff/staff_role.dart' as _ibknl9pl;
import 'package:parla_client/src/protocol/staff/staff_summary.dart'
    as _i48vujj3;
import 'package:parla_client/src/protocol/stats/dashboard_report.dart'
    as _idkwnzi6;
import 'package:parla_client/src/protocol/stats/stats_report.dart' as _iod6dk31;
import 'package:parla_client/src/protocol/stats/usage_report.dart' as _iwtollrz;
import 'package:parla_client/src/protocol/support/support_entry.dart'
    as _iv2bnak3;
import 'package:parla_client/src/protocol/support/support_thread_summary.dart'
    as _ici4godl;
import 'package:parla_client/src/protocol/users/user_admin_view.dart'
    as _i8wvbfgy;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// The user's rights over their own data (privacy centre, M-27 to M-33).
/// {@category Endpoint}
class EndpointAccount extends _isc.EndpointRef {
  EndpointAccount(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'account';

  /// Everything Parla stores about the caller, as JSON (GDPR Art. 15 and 20,
  /// checklist EXP-1). Health answers are decrypted for the export.
  ///
  /// The file is built on request and returned directly; it is never stored
  /// on the server.
  _ida.Future<String> exportMyData() => caller.callServerEndpoint<String>(
    'account',
    'exportMyData',
    {},
  );

  /// Deletes the caller's account (checklist DEL-1, DEL-2); see
  /// [eraseAccount].
  _ida.Future<void> deleteAccount() => caller.callServerEndpoint<void>(
    'account',
    'deleteAccount',
    {},
  );
}

/// Advertisers, their campaigns and the campaign reports (admins only).
/// Contracts hold company facts only (no contact person). Reports are
/// totals over users with the analytics consent; counts under
/// [minGroupSize] are hidden. Every change and every report is audited.
/// {@category Endpoint}
class EndpointAdAdmin extends _isc.EndpointRef {
  EndpointAdAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'adAdmin';

  _ida.Future<List<_ixi2a1cx.Advertiser>> advertisers() =>
      caller.callServerEndpoint<List<_ixi2a1cx.Advertiser>>(
        'adAdmin',
        'advertisers',
        {},
      );

  /// Adds an advertiser (no id) or changes one.
  _ida.Future<_ixi2a1cx.Advertiser> saveAdvertiser(
    _ixi2a1cx.Advertiser input,
  ) => caller.callServerEndpoint<_ixi2a1cx.Advertiser>(
    'adAdmin',
    'saveAdvertiser',
    {'input': input},
  );

  /// Deletes an advertiser that has no campaigns.
  _ida.Future<void> deleteAdvertiser(int id) => caller.callServerEndpoint<void>(
    'adAdmin',
    'deleteAdvertiser',
    {'id': id},
  );

  _ida.Future<List<_inapiarc.AdCampaign>> campaigns() =>
      caller.callServerEndpoint<List<_inapiarc.AdCampaign>>(
        'adAdmin',
        'campaigns',
        {},
      );

  /// Adds a campaign (no id) or changes one. Its banners must still fit
  /// the new dates.
  _ida.Future<_inapiarc.AdCampaign> saveCampaign(_inapiarc.AdCampaign input) =>
      caller.callServerEndpoint<_inapiarc.AdCampaign>(
        'adAdmin',
        'saveCampaign',
        {'input': input},
      );

  /// Deletes a campaign that no banner names.
  _ida.Future<void> deleteCampaign(int id) => caller.callServerEndpoint<void>(
    'adAdmin',
    'deleteCampaign',
    {'id': id},
  );

  /// The campaigns a banner may join, for the banner editor (writers and
  /// the reviewing expert see which brand a banner belongs to).
  _ida.Future<List<_i9ua3fbf.AdCampaignOption>> campaignOptions() =>
      caller.callServerEndpoint<List<_i9ua3fbf.AdCampaignOption>>(
        'adAdmin',
        'campaignOptions',
        {},
      );

  /// The campaign's views and taps by day and by banner.
  _ida.Future<_irrhq6po.AdReport> report(int campaignId) =>
      caller.callServerEndpoint<_irrhq6po.AdReport>(
        'adAdmin',
        'report',
        {'campaignId': campaignId},
      );
}

/// The AI coach and "Sənə özəl" (see `ai_rules.dart` in parla_shared).
///
/// Needs the health consent and the AI consent. Only fixed answer ids, an
/// age band and the content language go to the provider; nothing is
/// stored or logged here: the app keeps the result (the coach plan in the
/// encrypted sport document).
/// {@category Endpoint}
class EndpointAi extends _isc.EndpointRef {
  EndpointAi(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ai';

  /// A four-week coach plan (JSON, see `CoachPlan`) for [requestJson] (see
  /// `CoachRequest`), in the content language for [language].
  _ida.Future<String> coachPlan(
    String requestJson,
    String language,
  ) => caller.callServerEndpoint<String>(
    'ai',
    'coachPlan',
    {
      'requestJson': requestJson,
      'language': language,
    },
  );

  /// Advice for one "Sənə özəl" [section] (JSON, see `ForYouAdvice`).
  _ida.Future<String> forYou(
    String section,
    String answersJson,
    String language,
  ) => caller.callServerEndpoint<String>(
    'ai',
    'forYou',
    {
      'section': section,
      'answersJson': answersJson,
      'language': language,
    },
  );
}

/// The audit log, read-only, for admins (checklist AUD-1..AUD-4).
///
/// The rows hold ids only; nothing here resolves an id to an email or a
/// name. There is no update, delete or export: the table is append-only
/// and the panel only shows it. Opening the log (its first page) is itself
/// audited as `audit.viewed`.
/// {@category Endpoint}
class EndpointAuditAdmin extends _isc.EndpointRef {
  EndpointAuditAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'auditAdmin';

  /// The newest entries first. [actionPrefix] matches the start of the
  /// action (`content.` or `content.published`); [from] and [to] bound
  /// `createdAt` (from inclusive, to exclusive); [beforeId] continues
  /// after the last row of the previous page.
  _ida.Future<List<_ijguob4z.AuditLogEntry>> list(
    String? actionPrefix,
    String? actorRole,
    String? objectType,
    String? objectId,
    DateTime? from,
    DateTime? to,
    int? beforeId,
  ) => caller.callServerEndpoint<List<_ijguob4z.AuditLogEntry>>(
    'auditAdmin',
    'list',
    {
      'actionPrefix': actionPrefix,
      'actorRole': actorRole,
      'objectType': objectType,
      'objectId': objectId,
      'from': from,
      'to': to,
      'beforeId': beforeId,
    },
  );
}

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints are made available: email and password sign-in for the app and
/// the admin panel, registration and password reset with an emailed code,
/// and the one-time code sign-in that staff may still use for the panel.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// App users need at least [minPasswordLength] characters, staff at
  /// least [staffMinPasswordLength]. The password rule of the email provider
  /// does not know the address, so a staff member whose password is shorter
  /// (set in the app, for example) cannot sign in with it anywhere until it
  /// is reset in the admin panel. The answer is the same as for a wrong
  /// password, so it does not reveal who is on the team.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Google sign-in from the app (an ID token from the phone). See
/// [SocialSignIn] for what is kept and why Serverpod's own login is not
/// used.
/// {@category Endpoint}
class EndpointGoogleIdp extends _iaic.EndpointGoogleIdpBase {
  EndpointGoogleIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'googleIdp';

  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String idToken,
    required String? accessToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'googleIdp',
    'login',
    {
      'idToken': idToken,
      'accessToken': accessToken,
    },
  );

  /// The web code flow is not offered.
  @override
  _ida.Future<_iacc.AuthSuccess> loginWithCode({
    required String code,
    required String codeVerifier,
    required String redirectUri,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'googleIdp',
    'loginWithCode',
    {
      'code': code,
      'codeVerifier': codeVerifier,
      'redirectUri': redirectUri,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'googleIdp',
    'hasAccount',
    {},
  );
}

/// Sign in with Apple from the iPhone app. The name Apple may send on the
/// first sign-in is ignored (do-not-collect list).
/// {@category Endpoint}
class EndpointAppleIdp extends _iaic.EndpointAppleIdpBase {
  EndpointAppleIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'appleIdp';

  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String identityToken,
    required String authorizationCode,
    required bool isNativeApplePlatformSignIn,
    String? firstName,
    String? lastName,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'appleIdp',
    'login',
    {
      'identityToken': identityToken,
      'authorizationCode': authorizationCode,
      'isNativeApplePlatformSignIn': isNativeApplePlatformSignIn,
      'firstName': firstName,
      'lastName': lastName,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'appleIdp',
    'hasAccount',
    {},
  );
}

/// Grants and withdraws the three consents (screens M-08, M-28).
///
/// Every decision is a new [ConsentRecord] row; nothing is updated in place.
/// {@category Endpoint}
class EndpointConsent extends _isc.EndpointRef {
  EndpointConsent(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'consent';

  /// The latest decision for every consent type. Defaults to not granted
  /// (checklist CON-1).
  _ida.Future<List<_iflgmsvc.ConsentState>> current() =>
      caller.callServerEndpoint<List<_iflgmsvc.ConsentState>>(
        'consent',
        'current',
        {},
      );

  /// Records a decision for [consentType] about the text [textVersion] that
  /// the user saw in [language].
  ///
  /// Granting is only possible for the current text version, or for an older
  /// one whose words in [language] are the same (an app build from before a
  /// version that only added languages). The record keeps the version the
  /// person saw. Withdrawing is always possible.
  _ida.Future<_iflgmsvc.ConsentState> decide({
    required _ibhb6xek.ConsentType consentType,
    required bool granted,
    required String textVersion,
    required String language,
    required String source,
  }) => caller.callServerEndpoint<_iflgmsvc.ConsentState>(
    'consent',
    'decide',
    {
      'consentType': consentType,
      'granted': granted,
      'textVersion': textVersion,
      'language': language,
      'source': source,
    },
  );
}

/// Writing, reviewing and publishing content in the admin panel.
///
/// Flow: an editor saves a draft and sends it for review; an expert
/// approves it or returns it with a note; an editor or admin publishes the
/// approved copy. Expert profiles need no review but need the expert's
/// written consent recorded by an admin. Every step is audited.
/// {@category Endpoint}
class EndpointContentAdmin extends _isc.EndpointRef {
  EndpointContentAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'contentAdmin';

  _ida.Future<List<_i9q5wd3k.ContentAdminItem>> list(String kind) =>
      caller.callServerEndpoint<List<_i9q5wd3k.ContentAdminItem>>(
        'contentAdmin',
        'list',
        {'kind': kind},
      );

  _ida.Future<_i9q5wd3k.ContentAdminItem> create(
    String kind,
    String slug,
    String category,
  ) => caller.callServerEndpoint<_i9q5wd3k.ContentAdminItem>(
    'contentAdmin',
    'create',
    {
      'kind': kind,
      'slug': slug,
      'category': category,
    },
  );

  /// Saves the working copy. Changing an item in review or approved sends
  /// it back to draft: the next version needs its own review.
  _ida.Future<_i9q5wd3k.ContentAdminItem> saveDraft(
    int id,
    String json,
    String category,
  ) => caller.callServerEndpoint<_i9q5wd3k.ContentAdminItem>(
    'contentAdmin',
    'saveDraft',
    {
      'id': id,
      'json': json,
      'category': category,
    },
  );

  _ida.Future<_i9q5wd3k.ContentAdminItem> submitForReview(int id) =>
      caller.callServerEndpoint<_i9q5wd3k.ContentAdminItem>(
        'contentAdmin',
        'submitForReview',
        {'id': id},
      );

  /// The reviewer approves the working copy as it is now: an expert, or an
  /// admin for the team's own banners ([ContentRules.reviewerRole]).
  _ida.Future<_i9q5wd3k.ContentAdminItem> approve(int id) =>
      caller.callServerEndpoint<_i9q5wd3k.ContentAdminItem>(
        'contentAdmin',
        'approve',
        {'id': id},
      );

  /// The reviewer sends it back to the writer with a note.
  _ida.Future<_i9q5wd3k.ContentAdminItem> returnToWriter(
    int id,
    String note,
  ) => caller.callServerEndpoint<_i9q5wd3k.ContentAdminItem>(
    'contentAdmin',
    'returnToWriter',
    {
      'id': id,
      'note': note,
    },
  );

  /// Records that the expert gave written consent to be listed, with a
  /// reference to where the signed document is kept.
  _ida.Future<_i9q5wd3k.ContentAdminItem> recordConsent(
    int id,
    String reference,
  ) => caller.callServerEndpoint<_i9q5wd3k.ContentAdminItem>(
    'contentAdmin',
    'recordConsent',
    {
      'id': id,
      'reference': reference,
    },
  );

  /// Makes the working copy live. Articles and recipes must be approved by
  /// an expert; expert profiles need the recorded consent.
  _ida.Future<_i9q5wd3k.ContentAdminItem> publish(int id) =>
      caller.callServerEndpoint<_i9q5wd3k.ContentAdminItem>(
        'contentAdmin',
        'publish',
        {'id': id},
      );

  /// How far the push campaign [id] has got, or `null` before it is sent.
  _ida.Future<_iw57ee7d.PushJobView?> pushStatus(int id) =>
      caller.callServerEndpoint<_iw57ee7d.PushJobView?>(
        'contentAdmin',
        'pushStatus',
        {'id': id},
      );

  _ida.Future<_i9q5wd3k.ContentAdminItem> unpublish(int id) =>
      caller.callServerEndpoint<_i9q5wd3k.ContentAdminItem>(
        'contentAdmin',
        'unpublish',
        {'id': id},
      );

  /// Imports the articles and recipes of the content sheet as drafts
  /// (admins only). Nothing is published. An existing item is left alone,
  /// so the team's edits are never overwritten, with one exception: a
  /// draft that still holds only the first sheet's writing plan gets the
  /// full article. Returns how many items were added or filled in.
  _ida.Future<int> importSheet() => caller.callServerEndpoint<int>(
    'contentAdmin',
    'importSheet',
    {},
  );

  /// Publishes the imported blog articles and recipes that are still
  /// drafts, without the expert's approval (admins only; the owner's decision of
  /// 2026-11-20, while the app is not public). Each is audited as
  /// `content.published_unreviewed` and keeps no review date, so the app
  /// shows no "reviewed by an expert" line. Returns how many were
  /// published.
  _ida.Future<int> publishImported() => caller.callServerEndpoint<int>(
    'contentAdmin',
    'publishImported',
    {},
  );

  /// Hides or shows a catalogue item in the app at once (no review: it
  /// only removes the item from what the app offers).
  _ida.Future<_i9q5wd3k.ContentAdminItem> setHidden(
    int id,
    bool hidden,
  ) => caller.callServerEndpoint<_i9q5wd3k.ContentAdminItem>(
    'contentAdmin',
    'setHidden',
    {
      'id': id,
      'hidden': hidden,
    },
  );

  /// Deletes an item that is not live (admins only).
  _ida.Future<void> delete(int id) => caller.callServerEndpoint<void>(
    'contentAdmin',
    'delete',
    {'id': id},
  );
}

/// Published content for the app. No sign-in needed and nothing personal:
/// articles, recipes and expert profiles the team has published.
/// {@category Endpoint}
class EndpointContent extends _isc.EndpointRef {
  EndpointContent(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'content';

  /// Published items of [kind] (a ContentKind name), newest first. For
  /// catalogue kinds this also lists hidden items, so the app can leave
  /// them out.
  _ida.Future<List<_iryaqqq7.PublicContent>> published(String kind) =>
      caller.callServerEndpoint<List<_iryaqqq7.PublicContent>>(
        'content',
        'published',
        {'kind': kind},
      );
}

/// Images and videos for content, uploaded in the admin panel. Every upload
/// is re-encoded on the server (no metadata or sound kept) and stored
/// privately; the app sees one only while published content uses it.
///
/// A video is larger than one request may be, so the panel sends it in
/// chunks ([uploadVideoChunk]) kept in the media store under the uploader's
/// id, then [finishVideoUpload] joins, re-encodes and removes them.
/// {@category Endpoint}
class EndpointMediaAdmin extends _isc.EndpointRef {
  EndpointMediaAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'mediaAdmin';

  _ida.Future<_izgab4v7.MediaAdminItem> upload(
    _idt.ByteData data,
    String license,
    String? source,
    String altJson,
  ) => caller.callServerEndpoint<_izgab4v7.MediaAdminItem>(
    'mediaAdmin',
    'upload',
    {
      'data': data,
      'license': license,
      'source': source,
      'altJson': altJson,
    },
  );

  /// Stores chunk [index] of video upload [upload] (an id the panel makes).
  _ida.Future<void> uploadVideoChunk(
    String upload,
    int index,
    _idt.ByteData chunk,
  ) => caller.callServerEndpoint<void>(
    'mediaAdmin',
    'uploadVideoChunk',
    {
      'upload': upload,
      'index': index,
      'chunk': chunk,
    },
  );

  /// Joins the [chunks] of [upload], re-encodes the video and adds it to
  /// the library. The chunks are removed whatever the outcome.
  _ida.Future<_izgab4v7.MediaAdminItem> finishVideoUpload(
    String upload,
    int chunks,
    String license,
    String? source,
    String altJson,
  ) => caller.callServerEndpoint<_izgab4v7.MediaAdminItem>(
    'mediaAdmin',
    'finishVideoUpload',
    {
      'upload': upload,
      'chunks': chunks,
      'license': license,
      'source': source,
      'altJson': altJson,
    },
  );

  /// Removes the chunks of an upload the panel gave up on.
  _ida.Future<void> abortVideoUpload(
    String upload,
    int chunks,
  ) => caller.callServerEndpoint<void>(
    'mediaAdmin',
    'abortVideoUpload',
    {
      'upload': upload,
      'chunks': chunks,
    },
  );

  _ida.Future<List<_izgab4v7.MediaAdminItem>> list() =>
      caller.callServerEndpoint<List<_izgab4v7.MediaAdminItem>>(
        'mediaAdmin',
        'list',
        {},
      );

  /// The stored (cleaned) image or video, for the panel's preview.
  _ida.Future<_idt.ByteData> preview(int id) =>
      caller.callServerEndpoint<_idt.ByteData>(
        'mediaAdmin',
        'preview',
        {'id': id},
      );

  /// Changes the licence, source or alt text. Applies to the app at once
  /// when the image is already published.
  _ida.Future<_izgab4v7.MediaAdminItem> update(
    int id,
    String license,
    String? source,
    String altJson,
  ) => caller.callServerEndpoint<_izgab4v7.MediaAdminItem>(
    'mediaAdmin',
    'update',
    {
      'id': id,
      'license': license,
      'source': source,
      'altJson': altJson,
    },
  );

  /// Deletes an image or video no content uses (admins only).
  _ida.Future<void> delete(int id) => caller.callServerEndpoint<void>(
    'mediaAdmin',
    'delete',
    {'id': id},
  );
}

/// Partner feeds in the admin panel. Experts and admins approve brands and
/// categories (a product is shown only when both are approved); admins
/// start an import. Every change is audited (ids only).
/// {@category Endpoint}
class EndpointPartnerAdmin extends _isc.EndpointRef {
  EndpointPartnerAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'partnerAdmin';

  _ida.Future<_i7igj7xl.PartnerOverview> overview(String partner) =>
      caller.callServerEndpoint<_i7igj7xl.PartnerOverview>(
        'partnerAdmin',
        'overview',
        {'partner': partner},
      );

  /// Approves a brand, or a category for one "Sənə özəl" [section]
  /// (approving it again changes the section).
  _ida.Future<void> approve(
    String partner,
    String kind,
    String value,
    String? section,
  ) => caller.callServerEndpoint<void>(
    'partnerAdmin',
    'approve',
    {
      'partner': partner,
      'kind': kind,
      'value': value,
      'section': section,
    },
  );

  /// Withdraws an approval: the brand's or category's products stop being
  /// shown at once.
  _ida.Future<void> revoke(
    String partner,
    String kind,
    String value,
  ) => caller.callServerEndpoint<void>(
    'partnerAdmin',
    'revoke',
    {
      'partner': partner,
      'kind': kind,
      'value': value,
    },
  );

  /// Starts an import now (admins), for example after new approvals, so
  /// their pictures are cleaned without waiting a day.
  _ida.Future<void> runNow(String partner) => caller.callServerEndpoint<void>(
    'partnerAdmin',
    'runNow',
    {'partner': partner},
  );
}

/// Product search (M-20). Signed-in users only for now, which also limits
/// load on Open Beauty Facts; guests get it with the guest flow.
/// {@category Endpoint}
class EndpointProduct extends _isc.EndpointRef {
  EndpointProduct(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'product';

  /// Products whose name or brand matches [query] (2 to 80 characters).
  _ida.Future<List<_isvy2zc1.ProductSummary>> search(String query) =>
      caller.callServerEndpoint<List<_isvy2zc1.ProductSummary>>(
        'product',
        'search',
        {'query': query},
      );
}

/// Creates and reads the signed-in user's core profile (screens M-03, M-07).
/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  /// The caller's profile, or `null` before onboarding.
  _ida.Future<_isrsmpwu.MemberProfile?> me() =>
      caller.callServerEndpoint<_isrsmpwu.MemberProfile?>(
        'profile',
        'me',
        {},
      );

  /// The caller's own sign-in email, shown on the profile's account card
  /// (owner 2026-11-24). Only ever the caller's own; `null` without an
  /// email account.
  _ida.Future<String?> email() => caller.callServerEndpoint<String?>(
    'profile',
    'email',
    {},
  );

  /// Creates the profile once, after the age gate and country choice.
  ///
  /// The age rule is checked again here: the app's check can be bypassed.
  _ida.Future<_isrsmpwu.MemberProfile> create({
    required int birthYear,
    bool? birthdayPassedThisYear,
    required String countryCode,
    required String language,
  }) => caller.callServerEndpoint<_isrsmpwu.MemberProfile>(
    'profile',
    'create',
    {
      'birthYear': birthYear,
      'birthdayPassedThisYear': birthdayPassedThisYear,
      'countryCode': countryCode,
      'language': language,
    },
  );
}

/// The app turns push notifications on or off for this phone.
/// {@category Endpoint}
class EndpointPush extends _isc.EndpointRef {
  EndpointPush(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'push';

  _ida.Future<void> register(
    String token,
    String platform,
  ) => caller.callServerEndpoint<void>(
    'push',
    'register',
    {
      'token': token,
      'platform': platform,
    },
  );

  /// Notifications off, or signing out on this phone.
  _ida.Future<void> unregister(String token) => caller.callServerEndpoint<void>(
    'push',
    'unregister',
    {'token': token},
  );
}

/// Saves and returns the user's onboarding quiz answers (M-09 to M-13).
///
/// Non-health answers go to `quiz_answer`; health answers are encrypted in
/// `health_record` and only accepted with the health consent (CON-2).
/// Warning-sign answers are refused outright: they never leave the device.
/// {@category Endpoint}
class EndpointQuiz extends _isc.EndpointRef {
  EndpointQuiz(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'quiz';

  /// Saves [answers], replacing earlier answers to the same questions.
  _ida.Future<void> saveAnswers(List<_ikoicjb8.QuizAnswerInput> answers) =>
      caller.callServerEndpoint<void>(
        'quiz',
        'saveAnswers',
        {'answers': answers},
      );

  /// The user's saved answers. Health answers are included only while the
  /// health consent is granted.
  _ida.Future<List<_ikoicjb8.QuizAnswerInput>> myAnswers() =>
      caller.callServerEndpoint<List<_ikoicjb8.QuizAnswerInput>>(
        'quiz',
        'myAnswers',
        {},
      );
}

/// The user's product preferences, recently checked products and shopping
/// list ("Yoxla"), kept encrypted in `care_list_record` and only with a
/// health consent whose text covers them ([healthVersionsCoveringCareList]):
/// the shopping list is free text that may hold health details. The server
/// never reads the content beyond checking it against [CareListRules].
///
/// Saves are not written to the audit log, like own routines: the user
/// changes her own data often and nobody else can read it.
/// {@category Endpoint}
class EndpointCareList extends _isc.EndpointRef {
  EndpointCareList(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'careList';

  /// The stored care list as JSON, or `null` when there is none or the
  /// covering health consent is not granted.
  _ida.Future<String?> myCareList() => caller.callServerEndpoint<String?>(
    'careList',
    'myCareList',
    {},
  );

  /// Replaces the stored care list with [json].
  _ida.Future<void> saveCareList(String json) =>
      caller.callServerEndpoint<void>(
        'careList',
        'saveCareList',
        {'json': json},
      );
}

/// The user's daily plate entries (which food groups each day; no
/// calories or amounts), kept encrypted in `nutrition_record` and only with
/// a health consent whose text covers them
/// ([healthVersionsCoveringNutrition]).
///
/// Saves are not written to the audit log, like own routines.
/// {@category Endpoint}
class EndpointNutrition extends _isc.EndpointRef {
  EndpointNutrition(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'nutrition';

  /// The stored plate entries as JSON, or `null` when there are none or
  /// the covering health consent is not granted.
  _ida.Future<String?> myNutrition() => caller.callServerEndpoint<String?>(
    'nutrition',
    'myNutrition',
    {},
  );

  /// Replaces the stored plate entries with [json].
  _ida.Future<void> saveNutrition(String json) =>
      caller.callServerEndpoint<void>(
        'nutrition',
        'saveNutrition',
        {'json': json},
      );
}

/// The user's own routines and their daily ticks, kept encrypted in
/// `custom_routine_record` and only with a health consent whose text covers
/// them ([healthVersionsCoveringOwnRoutines]): the names and steps are free
/// text that may hold health details. The server never reads
/// the content beyond checking it against [CustomRoutineRules].
///
/// Saves are not written to the audit log: the user changes her own data
/// many times a day (every tick), and nobody else can read it.
/// {@category Endpoint}
class EndpointRoutine extends _isc.EndpointRef {
  EndpointRoutine(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'routine';

  /// The stored routines as JSON, or `null` when there are none or the
  /// health consent is not granted.
  _ida.Future<String?> myRoutines() => caller.callServerEndpoint<String?>(
    'routine',
    'myRoutines',
    {},
  );

  /// Replaces the stored routines with [json]. Ticks older than
  /// [CustomRoutineRules.keepTickDays] are dropped.
  _ida.Future<void> saveRoutines(String json) =>
      caller.callServerEndpoint<void>(
        'routine',
        'saveRoutines',
        {'json': json},
      );
}

/// The user's sport answers (goals, areas, pregnancy, injuries, a doctor's
/// limit) and the log of finished workouts, kept encrypted in
/// `sport_record` and only with a health consent whose text covers them
/// ([healthVersionsCoveringSport]). The server never reads the content
/// beyond checking it against [SportRules].
///
/// Saves are not written to the audit log, like own routines: the user
/// changes her own data often and nobody else can read it.
/// {@category Endpoint}
class EndpointSport extends _isc.EndpointRef {
  EndpointSport(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'sport';

  /// The stored sport document as JSON, or `null` when there is none or
  /// the covering health consent is not granted.
  _ida.Future<String?> mySport() => caller.callServerEndpoint<String?>(
    'sport',
    'mySport',
    {},
  );

  /// Replaces the stored sport document with [json]. Log entries older
  /// than [SportRules.keepLogDays] are the app's to drop; the size limit
  /// keeps the document small.
  _ida.Future<void> saveSport(String json) => caller.callServerEndpoint<void>(
    'sport',
    'saveSport',
    {'json': json},
  );
}

/// Orders in the admin panel (admins only). No buyer details are shown:
/// there are none yet besides the account, which stays hidden.
/// {@category Endpoint}
class EndpointShopAdmin extends _isc.EndpointRef {
  EndpointShopAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'shopAdmin';

  _ida.Future<List<_ikoh500j.ShopOrderView>> orders() =>
      caller.callServerEndpoint<List<_ikoh500j.ShopOrderView>>(
        'shopAdmin',
        'orders',
        {},
      );

  /// Moves an order on: paid → shipped → delivered, or cancels one that
  /// was never paid.
  _ida.Future<_ikoh500j.ShopOrderView> setStatus(
    String number,
    _ibxs43rj.ShopOrderStatus status,
  ) => caller.callServerEndpoint<_ikoh500j.ShopOrderView>(
    'shopAdmin',
    'setStatus',
    {
      'number': number,
      'status': status,
    },
  );

  /// Returns the money of a paid order through Epoint.
  _ida.Future<_ikoh500j.ShopOrderView> refund(String number) =>
      caller.callServerEndpoint<_ikoh500j.ShopOrderView>(
        'shopAdmin',
        'refund',
        {'number': number},
      );
}

/// The buyer's side of in-app sales: whether they are open, starting an
/// order and "My orders". Card details are entered on Epoint's page only.
/// {@category Endpoint}
class EndpointShop extends _isc.EndpointRef {
  EndpointShop(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'shop';

  /// Whether products sold in the app may be offered now.
  _ida.Future<bool> salesOpen() => caller.callServerEndpoint<bool>(
    'shop',
    'salesOpen',
    {},
  );

  /// Starts an order and returns Epoint's payment page.
  _ida.Future<_iezvlbke.ShopCheckout> startOrder(
    String slug,
    int quantity,
    String language,
  ) => caller.callServerEndpoint<_iezvlbke.ShopCheckout>(
    'shop',
    'startOrder',
    {
      'slug': slug,
      'quantity': quantity,
      'language': language,
    },
  );

  /// The caller's orders, newest first.
  _ida.Future<List<_ikoh500j.ShopOrderView>> myOrders() =>
      caller.callServerEndpoint<List<_ikoh500j.ShopOrderView>>(
        'shop',
        'myOrders',
        {},
      );

  /// One of the caller's orders, asking Epoint first when it still waits
  /// for the payment.
  _ida.Future<_ikoh500j.ShopOrderView> refreshOrder(String number) =>
      caller.callServerEndpoint<_ikoh500j.ShopOrderView>(
        'shop',
        'refreshOrder',
        {'number': number},
      );
}

/// The website's statistics for the admin panel (admins only): totals of
/// the last days per metric. The totals name no visitor, so small counts
/// are shown as they are.
/// {@category Endpoint}
class EndpointSiteStatsAdmin extends _isc.EndpointRef {
  EndpointSiteStatsAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'siteStatsAdmin';

  /// The totals of the last [days] days (1 to 366), today included.
  _ida.Future<_iod6dk31.StatsReport> report(int days) =>
      caller.callServerEndpoint<_iod6dk31.StatsReport>(
        'siteStatsAdmin',
        'report',
        {'days': days},
      );
}

/// Staff accounts, for admins only (second factor required).
/// {@category Endpoint}
class EndpointStaffAdmin extends _isc.EndpointRef {
  EndpointStaffAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'staffAdmin';

  _ida.Future<List<_i48vujj3.StaffSummary>> listStaff() =>
      caller.callServerEndpoint<List<_i48vujj3.StaffSummary>>(
        'staffAdmin',
        'listStaff',
        {},
      );

  _ida.Future<List<_ivj2ydpk.StaffInviteSummary>> listInvites() =>
      caller.callServerEndpoint<List<_ivj2ydpk.StaffInviteSummary>>(
        'staffAdmin',
        'listInvites',
        {},
      );

  /// Emails a one-time code that lets [email] join with [role].
  _ida.Future<void> invite(
    String email,
    _ibknl9pl.StaffRole role,
  ) => caller.callServerEndpoint<void>(
    'staffAdmin',
    'invite',
    {
      'email': email,
      'role': role,
    },
  );

  _ida.Future<void> revokeInvite(int inviteId) =>
      caller.callServerEndpoint<void>(
        'staffAdmin',
        'revokeInvite',
        {'inviteId': inviteId},
      );

  _ida.Future<void> setRole(
    _isc.UuidValue authUserId,
    _ibknl9pl.StaffRole role,
  ) => caller.callServerEndpoint<void>(
    'staffAdmin',
    'setRole',
    {
      'authUserId': authUserId,
      'role': role,
    },
  );

  _ida.Future<void> setActive(
    _isc.UuidValue authUserId,
    bool active,
  ) => caller.callServerEndpoint<void>(
    'staffAdmin',
    'setActive',
    {
      'authUserId': authUserId,
      'active': active,
    },
  );
}

/// Joining the admin panel. Any signed-in account can call these; they only
/// ever act on the caller's own staff row.
/// {@category Endpoint}
class EndpointStaff extends _isc.EndpointRef {
  EndpointStaff(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'staff';

  /// The caller's staff state, or `null` for someone who is not staff.
  /// Refused with `staff.sign_in_again` once the password sign-in is older
  /// than 12 hours.
  _ida.Future<_i7hd0p59.StaffMe?> me() =>
      caller.callServerEndpoint<_i7hd0p59.StaffMe?>(
        'staff',
        'me',
        {},
      );

  /// Turns an invitation for the caller's email into a staff role.
  _ida.Future<_i7hd0p59.StaffMe> acceptInvite(String code) =>
      caller.callServerEndpoint<_i7hd0p59.StaffMe>(
        'staff',
        'acceptInvite',
        {'code': code},
      );

  /// The first admin: allowed only while there is no staff at all, and
  /// only for the email in the `staffBootstrapEmail` password.
  _ida.Future<_i7hd0p59.StaffMe> claimFirstAdmin() =>
      caller.callServerEndpoint<_i7hd0p59.StaffMe>(
        'staff',
        'claimFirstAdmin',
        {},
      );
}

/// Anonymous usage statistics from the app, only with the analytics
/// consent. The account is counted as active (a keyed hash, kept for
/// [UsageRules.markDays] days) and the report's counts are added to the
/// day's totals per country and platform; no row names the account.
/// {@category Endpoint}
class EndpointActivity extends _isc.EndpointRef {
  EndpointActivity(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'activity';

  /// Older apps: marks the account as active today.
  _ida.Future<void> markActive() => caller.callServerEndpoint<void>(
    'activity',
    'markActive',
    {},
  );

  /// Marks the account as active today and adds [report]'s counts. Returns
  /// whether they were counted (`false` without the analytics consent, so
  /// the app stops counting).
  _ida.Future<bool> report(_iwtollrz.UsageReport report) =>
      caller.callServerEndpoint<bool>(
        'activity',
        'report',
        {'report': report},
      );
}

/// The admin dashboard (admins only). Like the statistics, only totals
/// leave the server and every count under [minGroupSize] is hidden.
/// {@category Endpoint}
class EndpointDashboardAdmin extends _isc.EndpointRef {
  EndpointDashboardAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dashboardAdmin';

  _ida.Future<_idkwnzi6.DashboardReport> report(int days) =>
      caller.callServerEndpoint<_idkwnzi6.DashboardReport>(
        'dashboardAdmin',
        'report',
        {'days': days},
      );
}

/// Anonymous aggregate statistics for the admin panel (admins only).
/// Only counts leave the server, groups under [minGroupSize] are
/// hidden, and health answers (encrypted) are never counted.
/// {@category Endpoint}
class EndpointStatsAdmin extends _isc.EndpointRef {
  EndpointStatsAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'statsAdmin';

  _ida.Future<_iod6dk31.StatsReport> report() =>
      caller.callServerEndpoint<_iod6dk31.StatsReport>(
        'statsAdmin',
        'report',
        {},
      );
}

/// Support conversations in the admin panel (support role and admins). The
/// list shows no message text; opening a conversation is audited.
/// {@category Endpoint}
class EndpointSupportAdmin extends _isc.EndpointRef {
  EndpointSupportAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'supportAdmin';

  _ida.Future<List<_ici4godl.SupportThreadSummary>> threads() =>
      caller.callServerEndpoint<List<_ici4godl.SupportThreadSummary>>(
        'supportAdmin',
        'threads',
        {},
      );

  _ida.Future<List<_iv2bnak3.SupportEntry>> open(int threadId) =>
      caller.callServerEndpoint<List<_iv2bnak3.SupportEntry>>(
        'supportAdmin',
        'open',
        {'threadId': threadId},
      );

  _ida.Future<void> reply(
    int threadId,
    String text,
  ) => caller.callServerEndpoint<void>(
    'supportAdmin',
    'reply',
    {
      'threadId': threadId,
      'text': text,
    },
  );

  _ida.Future<void> close(int threadId) => caller.callServerEndpoint<void>(
    'supportAdmin',
    'close',
    {'threadId': threadId},
  );
}

/// The user's own conversation with the Parla team. Messages are stored
/// encrypted and deleted 12 months after the last message or with the
/// account.
/// {@category Endpoint}
class EndpointSupport extends _isc.EndpointRef {
  EndpointSupport(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'support';

  /// The conversation, oldest first (empty when none). Marks the team's
  /// replies as read.
  _ida.Future<List<_iv2bnak3.SupportEntry>> myMessages() =>
      caller.callServerEndpoint<List<_iv2bnak3.SupportEntry>>(
        'support',
        'myMessages',
        {},
      );

  /// Whether the team replied and the user has not read it yet.
  _ida.Future<bool> hasUnreadReply() => caller.callServerEndpoint<bool>(
    'support',
    'hasUnreadReply',
    {},
  );

  _ida.Future<void> send(String text) => caller.callServerEndpoint<void>(
    'support',
    'send',
    {'text': text},
  );
}

/// App accounts in the admin panel (admins only): look one up by its exact
/// email, block or unblock it, or delete it on the user's request. Shows
/// account data and consent decisions only, never health data. Every
/// look-up and action is audited (ids only).
/// {@category Endpoint}
class EndpointUserAdmin extends _isc.EndpointRef {
  EndpointUserAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'userAdmin';

  /// The account with exactly this email, or `null`. There is no list or
  /// partial search on purpose.
  _ida.Future<_i8wvbfgy.UserAdminView?> find(String email) =>
      caller.callServerEndpoint<_i8wvbfgy.UserAdminView?>(
        'userAdmin',
        'find',
        {'email': email},
      );

  /// Blocks or unblocks sign-in. Blocking also ends the user's sessions;
  /// no data is deleted.
  _ida.Future<_i8wvbfgy.UserAdminView> setBlocked(
    _isc.UuidValue userId,
    bool blocked,
  ) => caller.callServerEndpoint<_i8wvbfgy.UserAdminView>(
    'userAdmin',
    'setBlocked',
    {
      'userId': userId,
      'blocked': blocked,
    },
  );

  /// Deletes the account on the user's request (for example by email), with
  /// the same deletion as in the app. [confirmEmail] must repeat the
  /// account's email.
  _ida.Future<void> deleteOnRequest(
    _isc.UuidValue userId,
    String confirmEmail,
  ) => caller.callServerEndpoint<void>(
    'userAdmin',
    'deleteOnRequest',
    {
      'userId': userId,
      'confirmEmail': confirmEmail,
    },
  );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _iaic.Caller(client);
    serverpod_auth_core = _iacc.Caller(client);
  }

  late final _iaic.Caller serverpod_auth_idp;

  late final _iacc.Caller serverpod_auth_core;
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    account = EndpointAccount(this);
    adAdmin = EndpointAdAdmin(this);
    ai = EndpointAi(this);
    auditAdmin = EndpointAuditAdmin(this);
    emailIdp = EndpointEmailIdp(this);
    jwtRefresh = EndpointJwtRefresh(this);
    googleIdp = EndpointGoogleIdp(this);
    appleIdp = EndpointAppleIdp(this);
    consent = EndpointConsent(this);
    contentAdmin = EndpointContentAdmin(this);
    content = EndpointContent(this);
    mediaAdmin = EndpointMediaAdmin(this);
    partnerAdmin = EndpointPartnerAdmin(this);
    product = EndpointProduct(this);
    profile = EndpointProfile(this);
    push = EndpointPush(this);
    quiz = EndpointQuiz(this);
    careList = EndpointCareList(this);
    nutrition = EndpointNutrition(this);
    routine = EndpointRoutine(this);
    sport = EndpointSport(this);
    shopAdmin = EndpointShopAdmin(this);
    shop = EndpointShop(this);
    siteStatsAdmin = EndpointSiteStatsAdmin(this);
    staffAdmin = EndpointStaffAdmin(this);
    staff = EndpointStaff(this);
    activity = EndpointActivity(this);
    dashboardAdmin = EndpointDashboardAdmin(this);
    statsAdmin = EndpointStatsAdmin(this);
    supportAdmin = EndpointSupportAdmin(this);
    support = EndpointSupport(this);
    userAdmin = EndpointUserAdmin(this);
    modules = Modules(this);
  }

  late final EndpointAccount account;

  late final EndpointAdAdmin adAdmin;

  late final EndpointAi ai;

  late final EndpointAuditAdmin auditAdmin;

  late final EndpointEmailIdp emailIdp;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointGoogleIdp googleIdp;

  late final EndpointAppleIdp appleIdp;

  late final EndpointConsent consent;

  late final EndpointContentAdmin contentAdmin;

  late final EndpointContent content;

  late final EndpointMediaAdmin mediaAdmin;

  late final EndpointPartnerAdmin partnerAdmin;

  late final EndpointProduct product;

  late final EndpointProfile profile;

  late final EndpointPush push;

  late final EndpointQuiz quiz;

  late final EndpointCareList careList;

  late final EndpointNutrition nutrition;

  late final EndpointRoutine routine;

  late final EndpointSport sport;

  late final EndpointShopAdmin shopAdmin;

  late final EndpointShop shop;

  late final EndpointSiteStatsAdmin siteStatsAdmin;

  late final EndpointStaffAdmin staffAdmin;

  late final EndpointStaff staff;

  late final EndpointActivity activity;

  late final EndpointDashboardAdmin dashboardAdmin;

  late final EndpointStatsAdmin statsAdmin;

  late final EndpointSupportAdmin supportAdmin;

  late final EndpointSupport support;

  late final EndpointUserAdmin userAdmin;

  late final Modules modules;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'account': account,
    'adAdmin': adAdmin,
    'ai': ai,
    'auditAdmin': auditAdmin,
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'googleIdp': googleIdp,
    'appleIdp': appleIdp,
    'consent': consent,
    'contentAdmin': contentAdmin,
    'content': content,
    'mediaAdmin': mediaAdmin,
    'partnerAdmin': partnerAdmin,
    'product': product,
    'profile': profile,
    'push': push,
    'quiz': quiz,
    'careList': careList,
    'nutrition': nutrition,
    'routine': routine,
    'sport': sport,
    'shopAdmin': shopAdmin,
    'shop': shop,
    'siteStatsAdmin': siteStatsAdmin,
    'staffAdmin': staffAdmin,
    'staff': staff,
    'activity': activity,
    'dashboardAdmin': dashboardAdmin,
    'statsAdmin': statsAdmin,
    'supportAdmin': supportAdmin,
    'support': support,
    'userAdmin': userAdmin,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
