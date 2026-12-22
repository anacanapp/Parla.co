import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:parla_client/parla_client.dart';
import 'package:parla_shared/parla_shared.dart';
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import 'parla_api.dart';

/// [ParlaApi] backed by the Parla Serverpod server.
class ServerpodParlaApi implements ParlaApi {
  ServerpodParlaApi(this._client);

  final Client _client;

  @override
  bool get isSignedIn => _client.auth.isAuthenticated;

  @override
  String? get accountId => _client.auth.authInfo?.authUserId.toString();

  @override
  Future<ProfileSummary?> myProfile() => _guard(() async {
    final profile = await _client.profile.me();
    if (profile == null) return null;
    return ProfileSummary(
      countryCode: profile.countryCode,
      language: profile.language,
      birthYear: profile.birthYear,
      email: await _client.profile.email(),
    );
  });

  @override
  Future<void> createProfile({
    required int birthYear,
    bool? birthdayPassedThisYear,
    required String countryCode,
    required String language,
  }) => _guard(
    () => _client.profile.create(
      birthYear: birthYear,
      birthdayPassedThisYear: birthdayPassedThisYear,
      countryCode: countryCode,
      language: language,
    ),
  );

  @override
  Future<void> decideConsent({
    required ConsentKind kind,
    required bool granted,
    required String textVersion,
    required String language,
  }) => _guard(
    () => _client.consent.decide(
      consentType: ConsentType.values.byName(kind.name),
      granted: granted,
      textVersion: textVersion,
      language: language,
      source: kIsWeb ? 'web' : 'app',
    ),
  );

  @override
  Future<String?> grantedHealthVersion() => _guard(() async {
    final states = await _client.consent.current();
    for (final s in states) {
      if (s.consentType == ConsentType.health && s.granted) {
        return s.textVersion;
      }
    }
    return null;
  });

  @override
  Future<bool> hasHealthConsent() => _guard(() async {
    final states = await _client.consent.current();
    return states.any(
      (s) => s.consentType == ConsentType.health && s.granted,
    );
  });

  @override
  Future<void> saveQuizAnswers(QuizAnswers answers) => _guard(() async {
    final inputs = <QuizAnswerInput>[];
    for (final question in quizQuestions.where((q) => q.stored)) {
      if (answers.answered(question.id)) {
        inputs.add(
          QuizAnswerInput(
            questionId: question.id,
            optionIds: answers.of(question.id),
            declined: false,
          ),
        );
      } else if (answers.declined.contains(question.id)) {
        inputs.add(
          QuizAnswerInput(
            questionId: question.id,
            optionIds: const [],
            declined: true,
          ),
        );
      }
    }
    if (inputs.isNotEmpty) await _client.quiz.saveAnswers(inputs);
  });

  @override
  Future<String?> myRoutines() => _guard(_client.routine.myRoutines);

  @override
  Future<void> saveRoutines(String json) =>
      _guard(() => _client.routine.saveRoutines(json));

  @override
  Future<String?> myCareList() => _guard(_client.careList.myCareList);

  @override
  Future<void> saveCareList(String json) =>
      _guard(() => _client.careList.saveCareList(json));

  static ContentImageRef? _image(PublicImage? i) =>
      i == null || !i.url.startsWith('https://')
      ? null
      : ContentImageRef(
          id: i.id,
          url: i.url,
          width: i.pixelWidth,
          height: i.pixelHeight,
          alt: (jsonDecode(i.altJson) as Map).cast<String, Object?>(),
        );

  @override
  Future<List<PublishedItem>> publishedContent(String kind) => _guard(() async {
    final rows = await _client.content.published(kind);
    return [
      for (final r in rows)
        PublishedItem(
          id: r.id,
          kind: r.kind,
          slug: r.slug,
          category: r.category,
          data: (jsonDecode(r.json) as Map).cast<String, Object?>(),
          publishedAt: r.publishedAt,
          reviewedAt: r.reviewedAt,
          image: _image(r.image),
          video: _image(r.video),
          inlineImages: [
            for (final i in r.inlineImages ?? const <PublicImage>[]) ?_image(i),
          ],
          hidden: r.hidden,
        ),
    ];
  });

  @override
  Future<String?> myNutrition() => _guard(_client.nutrition.myNutrition);

  @override
  Future<bool> reportUsage(String platform, Map<String, int> counts) => _guard(
    () => _client.activity.report(
      UsageReport(platform: platform, counts: counts),
    ),
  );

  @override
  Future<List<SupportItem>> supportMessages() => _guard(() async {
    final rows = await _client.support.myMessages();
    return [
      for (final r in rows)
        SupportItem(fromTeam: r.fromStaff, text: r.text, at: r.createdAt),
    ];
  });

  @override
  Future<void> registerPush(String token, String platform) =>
      _guard(() => _client.push.register(token, platform));

  @override
  Future<void> unregisterPush(String token) =>
      _guard(() => _client.push.unregister(token));

  @override
  Future<void> sendSupport(String text) =>
      _guard(() => _client.support.send(text));

  @override
  Future<bool> hasUnreadSupportReply() =>
      _guard(_client.support.hasUnreadReply);

  @override
  Future<void> saveNutrition(String json) =>
      _guard(() => _client.nutrition.saveNutrition(json));

  @override
  Future<String?> mySport() => _guard(_client.sport.mySport);

  @override
  Future<void> saveSport(String json) =>
      _guard(() => _client.sport.saveSport(json));

  @override
  Future<QuizAnswers?> myQuizAnswers() => _guard(() async {
    final saved = await _client.quiz.myAnswers();
    if (saved.isEmpty) return null;
    return QuizAnswers(
      chosen: {
        for (final a in saved)
          if (!a.declined) a.questionId: a.optionIds,
      },
      declined: {
        for (final a in saved)
          if (a.declined) a.questionId,
      },
      months: {
        for (final a in saved)
          if (a.answeredMonth != null) a.questionId: a.answeredMonth!,
      },
    );
  });

  @override
  Future<Map<ConsentKind, bool>> consentStates() => _guard(() async {
    final states = await _client.consent.current();
    return {
      for (final s in states)
        ConsentKind.values.byName(s.consentType.name): s.granted,
    };
  });

  @override
  Future<String> exportMyData() => _guard(_client.account.exportMyData);

  @override
  Future<void> deleteAccount() => _guard(() async {
    await _client.account.deleteAccount();
    await _signOutLocally();
  });

  @override
  Future<List<ProductResult>> searchProducts(String query) => _guard(() async {
    final found = await _client.product.search(query);
    return [
      for (final p in found)
        ProductResult(
          source: p.source,
          code: p.code,
          name: p.productName,
          brand: p.brand,
          ingredientsText: p.ingredientsText,
          sourceUrl: p.sourceUrl,
        ),
    ];
  });

  @override
  Future<void> signOut() => _guard(_signOutLocally);

  Future<void> _signOutLocally() async {
    try {
      await _client.auth.signOutDevice();
    } on Object {
      // The server may already have dropped the session (deleted account);
      // the local session is cleared either way.
    }
  }

  /// Google's OAuth client ids (not secrets), set at build time:
  /// `GOOGLE_SERVER_CLIENT_ID` is the web client the server checks tokens
  /// against; iPhone also needs its own `GOOGLE_IOS_CLIENT_ID`.
  static const _googleServerClientId = String.fromEnvironment(
    'GOOGLE_SERVER_CLIENT_ID',
  );
  static const _googleIosClientId = String.fromEnvironment(
    'GOOGLE_IOS_CLIENT_ID',
  );

  /// `APPLE_SIGN_IN=true` once the app id has the Sign in with Apple
  /// capability.
  static const _appleSignIn = bool.fromEnvironment('APPLE_SIGN_IN');

  static bool get _isIos =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  @override
  ({bool google, bool apple}) get socialSignIn => (
    google:
        !kIsWeb &&
        _googleServerClientId.isNotEmpty &&
        (defaultTargetPlatform == TargetPlatform.android ||
            (_isIos && _googleIosClientId.isNotEmpty)),
    apple: _isIos && _appleSignIn,
  );

  @override
  Future<void> signInWithGoogle() => _auth(() async {
    if (!socialSignIn.google) throw const ApiError('auth.social_unavailable');
    // Also signs out of Google when the user signs out of Parla.
    await _client.auth.initializeGoogleSignIn(
      clientId: _isIos ? _googleIosClientId : null,
      serverClientId: _googleServerClientId,
    );
    final String? idToken;
    try {
      final account = await GoogleSignIn.instance.authenticate();
      idToken = account.authentication.idToken;
    } on GoogleSignInException catch (e) {
      throw ApiError(
        e.code == GoogleSignInExceptionCode.canceled ||
                e.code == GoogleSignInExceptionCode.interrupted
            ? 'auth.cancelled'
            : 'auth.failed',
      );
    }
    if (idToken == null) throw const ApiError('auth.failed');
    // The ID token only: the access token would add the name and photo.
    final success = await _client.googleIdp.login(
      idToken: idToken,
      accessToken: null,
    );
    await _client.auth.updateSignedInUser(success);
  });

  @override
  Future<void> signInWithApple() => _auth(() async {
    if (!socialSignIn.apple) throw const ApiError('auth.social_unavailable');
    final AuthorizationCredentialAppleID credential;
    try {
      // The email only; Apple's name scope is never asked for.
      credential = await SignInWithApple.getAppleIDCredential(
        scopes: [AppleIDAuthorizationScopes.email],
      );
    } on SignInWithAppleAuthorizationException catch (e) {
      throw ApiError(
        e.code == AuthorizationErrorCode.canceled
            ? 'auth.cancelled'
            : 'auth.failed',
      );
    }
    final identityToken = credential.identityToken;
    if (identityToken == null) throw const ApiError('auth.failed');
    final success = await _client.appleIdp.login(
      identityToken: identityToken,
      authorizationCode: credential.authorizationCode,
      isNativeApplePlatformSignIn: true,
    );
    await _client.auth.updateSignedInUser(success);
  });

  @override
  Future<void> signInWithPassword(String email, String password) =>
      _auth(() async {
        final success = await _client.emailIdp.login(
          email: email.trim(),
          password: password,
        );
        await _client.auth.updateSignedInUser(success);
      });

  @override
  Future<String> startRegistration(String email) => _auth(() async {
    final id = await _client.emailIdp.startRegistration(email: email.trim());
    return id.toString();
  });

  @override
  Future<String> verifyRegistrationCode(String requestId, String code) => _auth(
    () => _client.emailIdp.verifyRegistrationCode(
      accountRequestId: UuidValue.fromString(requestId),
      verificationCode: code.trim(),
    ),
  );

  @override
  Future<void> finishRegistration(String token, String password) =>
      _auth(() async {
        final success = await _client.emailIdp.finishRegistration(
          registrationToken: token,
          password: password,
        );
        await _client.auth.updateSignedInUser(success);
      });

  @override
  Future<String> startPasswordReset(String email) => _auth(() async {
    final id = await _client.emailIdp.startPasswordReset(email: email.trim());
    return id.toString();
  });

  @override
  Future<String> verifyPasswordResetCode(String requestId, String code) =>
      _auth(
        () => _client.emailIdp.verifyPasswordResetCode(
          passwordResetRequestId: UuidValue.fromString(requestId),
          verificationCode: code.trim(),
        ),
      );

  @override
  Future<void> finishPasswordReset(String token, String password) => _auth(
    () => _client.emailIdp.finishPasswordReset(
      finishPasswordResetToken: token,
      newPassword: password,
    ),
  );

  /// Turns the sign-in errors into [ApiError] codes. The server answers a
  /// wrong password and an unknown email the same way, and so does this.
  Future<T> _auth<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on EmailAccountLoginException catch (e) {
      throw ApiError(switch (e.reason) {
        EmailAccountLoginExceptionReason.invalidCredentials =>
          'auth.invalid_credentials',
        EmailAccountLoginExceptionReason.tooManyAttempts =>
          'auth.too_many_attempts',
        _ => 'auth.failed',
      });
    } on EmailAccountRequestException catch (e) {
      throw ApiError(_requestError(e.reason.name));
    } on EmailAccountPasswordResetException catch (e) {
      throw ApiError(_requestError(e.reason.name));
    } on ApiError {
      rethrow;
    } on ParlaException catch (e) {
      throw ApiError(e.code);
    } on AuthUserBlockedException {
      throw const ApiError('auth.blocked');
    } on Object {
      throw const ApiError('auth.failed');
    }
  }

  static String _requestError(String reason) => switch (reason) {
    'expired' || 'invalid' => 'auth.code_invalid',
    'policyViolation' => 'auth.password_weak',
    'tooManyAttempts' => 'auth.too_many_attempts',
    _ => 'auth.failed',
  };

  @override
  Future<bool> shopSalesOpen() => _guard(_client.shop.salesOpen);

  @override
  Future<({String number, Uri paymentPage})> startShopOrder(
    String slug,
    int quantity,
    String language,
  ) => _guard(() async {
    final c = await _client.shop.startOrder(slug, quantity, language);
    return (number: c.number, paymentPage: Uri.parse(c.paymentUrl));
  });

  @override
  Future<List<ShopOrderItem>> myShopOrders() => _guard(() async {
    final rows = await _client.shop.myOrders();
    return [for (final r in rows) _order(r)];
  });

  @override
  Future<ShopOrderItem> refreshShopOrder(String number) =>
      _guard(() async => _order(await _client.shop.refreshOrder(number)));

  static ShopOrderItem _order(ShopOrderView v) {
    Map<String, Object?> title;
    try {
      title = (jsonDecode(v.productTitle) as Map).cast<String, Object?>();
    } on Object {
      title = {'az': v.productTitle};
    }
    return ShopOrderItem(
      number: v.number,
      productSlug: v.productSlug,
      productTitle: title,
      brand: v.brand,
      quantity: v.quantity,
      totalQepik: v.totalQepik,
      status: v.status.name,
      createdAt: v.createdAt,
    );
  }

  @override
  Future<String> aiCoachPlan(String requestJson, String language) =>
      _aiGuard(() => _client.ai.coachPlan(requestJson, language));

  @override
  Future<String> aiForYou(
    String section,
    String answersJson,
    String language,
  ) => _aiGuard(() => _client.ai.forYou(section, answersJson, language));

  /// A dropped or timed-out AI call says "try again later", not a generic
  /// error.
  Future<T> _aiGuard<T>(Future<T> Function() call) async {
    try {
      return await _guard(call);
    } on ApiError {
      rethrow;
    } on ServerpodClientHttpException catch (e) {
      // A lost session stays what it is.
      if (e.statusCode == 401 || e.statusCode == 403) rethrow;
      throw const ApiError('ai.unavailable');
    } on ServerpodClientNetworkException {
      throw const ApiError('ai.unavailable');
    } on TimeoutException {
      throw const ApiError('ai.unavailable');
    }
  }

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on ParlaException catch (e) {
      throw ApiError(e.code);
    }
  }
}
