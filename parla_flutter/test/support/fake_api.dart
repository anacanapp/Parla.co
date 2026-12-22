import 'dart:convert';

import 'package:parla/services/parla_api.dart';
import 'package:parla_shared/parla_shared.dart';

/// In-memory backend: records what the app sends.
class FakeApi implements ParlaApi {
  bool signedIn = false;
  ProfileSummary? profile;
  final createdProfiles = <Map<String, Object?>>[];
  final consentCalls = <(ConsentKind, bool, String, String)>[];

  @override
  bool get isSignedIn => signedIn;

  String userId = 'user-1';

  @override
  String? get accountId => signedIn ? userId : null;

  @override
  Future<ProfileSummary?> myProfile() async => profile;

  @override
  Future<void> createProfile({
    required int birthYear,
    bool? birthdayPassedThisYear,
    required String countryCode,
    required String language,
  }) async {
    createdProfiles.add({
      'birthYear': birthYear,
      'birthdayPassedThisYear': birthdayPassedThisYear,
      'countryCode': countryCode,
      'language': language,
    });
    profile = ProfileSummary(countryCode: countryCode, language: language);
  }

  @override
  Future<void> decideConsent({
    required ConsentKind kind,
    required bool granted,
    required String textVersion,
    required String language,
  }) async {
    consentCalls.add((kind, granted, textVersion, language));
    consents[kind] = granted;
    if (kind == ConsentKind.health) {
      healthConsent = granted;
      healthVersion = granted ? textVersion : null;
      if (!granted) {
        quizAnswers = null; // Mirrors the server's erase.
        routines = null;
        careList = null;
        sport = null;
        nutrition = null;
      }
    }
  }

  bool healthConsent = false;
  QuizAnswers? quizAnswers;

  /// The month the fake server gives saved health answers.
  String answerMonth = '2026-11';
  final savedQuizAnswers = <QuizAnswers>[];

  @override
  Future<bool> hasHealthConsent() async => healthConsent;

  /// The granted health text version; the current one unless a test sets
  /// an older one.
  String? healthVersion;

  @override
  Future<String?> grantedHealthVersion() async => healthConsent
      ? healthVersion ?? currentConsentText(ConsentKind.health).version
      : null;

  @override
  Future<void> saveQuizAnswers(QuizAnswers answers) async {
    // Mirror the real API: drop answers that must never leave the device,
    // and health answers without consent.
    bool keep(String id) {
      final q = quizQuestion(id)!;
      return q.stored && (!q.sensitive || healthConsent);
    }

    final sent = QuizAnswers(
      chosen: {
        for (final e in answers.chosen.entries)
          if (keep(e.key)) e.key: e.value,
      },
      declined: answers.declined.where(keep).toSet(),
      // Like the server: kept health answers get this month.
      months: {
        for (final id in answers.chosen.keys)
          if (keep(id) && quizQuestion(id)!.sensitive) id: answerMonth,
      },
    );
    savedQuizAnswers.add(sent);
    quizAnswers = sent;
  }

  @override
  Future<QuizAnswers?> myQuizAnswers() async => quizAnswers;

  /// Own routines as the server keeps them; [routineError] makes the
  /// calls fail like an offline phone.
  String? routines;
  int routineSaves = 0;
  Object? routineError;

  /// The care list as the server keeps it.
  String? careList;
  int careListSaves = 0;

  @override
  Future<String?> myCareList() async {
    if (routineError != null) throw routineError!;
    return healthConsent ? careList : null;
  }

  @override
  Future<void> saveCareList(String json) async {
    if (routineError != null) throw routineError!;
    if (!healthConsent) throw const ApiError('consent.health_required');
    if (!CareListRules.isValid(json)) {
      throw const ApiError('care_list.invalid');
    }
    careListSaves++;
    careList = json;
  }

  /// Published content per kind.
  final published = <String, List<PublishedItem>>{};
  Object? contentError;

  bool salesOpen = false;
  final shopOrders = <ShopOrderItem>[];
  final startedOrders = <String>[];

  @override
  Future<bool> shopSalesOpen() async => salesOpen;

  @override
  Future<({String number, Uri paymentPage})> startShopOrder(
    String slug,
    int quantity,
    String language,
  ) async {
    startedOrders.add('$slug:$quantity:$language');
    final number = 'P${shopOrders.length + 1}';
    shopOrders.insert(
      0,
      ShopOrderItem(
        number: number,
        productSlug: slug,
        productTitle: {'en': slug},
        brand: 'Brand',
        quantity: quantity,
        totalQepik: 1250 * quantity,
        status: 'created',
        createdAt: DateTime.utc(2026, 11, 20),
      ),
    );
    return (
      number: number,
      paymentPage: Uri.parse('https://epoint.test/$number'),
    );
  }

  @override
  Future<List<ShopOrderItem>> myShopOrders() async => List.of(shopOrders);

  /// What Epoint says when an order is refreshed.
  String refreshedStatus = 'paid';

  @override
  Future<ShopOrderItem> refreshShopOrder(String number) async {
    final i = shopOrders.indexWhere((o) => o.number == number);
    final o = shopOrders[i];
    return shopOrders[i] = ShopOrderItem(
      number: o.number,
      productSlug: o.productSlug,
      productTitle: o.productTitle,
      brand: o.brand,
      quantity: o.quantity,
      totalQepik: o.totalQepik,
      status: o.status == 'created' ? refreshedStatus : o.status,
      createdAt: o.createdAt,
    );
  }

  @override
  Future<List<PublishedItem>> publishedContent(String kind) async {
    if (contentError != null) throw contentError!;
    return published[kind] ?? const [];
  }

  /// The plate entries as the server keeps them.
  String? nutrition;

  int activeMarks = 0;
  final usageReports = <Map<String, int>>[];

  final List<SupportItem> support = [];
  bool supportUnread = false;

  @override
  Future<List<SupportItem>> supportMessages() async {
    supportUnread = false;
    return List.of(support);
  }

  @override
  Future<void> sendSupport(String text) async => support.add(
    SupportItem(fromTeam: false, text: text, at: DateTime.utc(2026, 11, 16)),
  );

  @override
  Future<bool> hasUnreadSupportReply() async => supportUnread;

  /// Push tokens registered for this account.
  final Set<String> pushTokens = {};

  @override
  Future<void> registerPush(String token, String platform) async =>
      pushTokens.add(token);

  @override
  Future<void> unregisterPush(String token) async => pushTokens.remove(token);

  @override
  Future<bool> reportUsage(String platform, Map<String, int> counts) async {
    if (!(consents[ConsentKind.analytics] ?? false)) return false;
    activeMarks++;
    usageReports.add(Map.of(counts));
    return true;
  }

  @override
  Future<String?> myNutrition() async {
    if (routineError != null) throw routineError!;
    return healthConsent ? nutrition : null;
  }

  @override
  Future<void> saveNutrition(String json) async {
    if (routineError != null) throw routineError!;
    if (!healthConsent) throw const ApiError('consent.health_required');
    if (!NutritionRules.isValid(json)) {
      throw const ApiError('nutrition.invalid');
    }
    nutrition = json;
  }

  /// The sport document as the server keeps it.
  String? sport;

  @override
  Future<String?> mySport() async {
    if (routineError != null) throw routineError!;
    return healthConsent ? sport : null;
  }

  @override
  Future<void> saveSport(String json) async {
    if (routineError != null) throw routineError!;
    if (!healthConsent) throw const ApiError('consent.health_required');
    if (!SportRules.isValid(json)) throw const ApiError('sport.invalid');
    sport = json;
  }

  @override
  Future<String?> myRoutines() async {
    if (routineError != null) throw routineError!;
    return healthConsent ? routines : null;
  }

  @override
  Future<void> saveRoutines(String json) async {
    if (routineError != null) throw routineError!;
    if (!healthConsent) throw const ApiError('consent.health_required');
    if (!CustomRoutineRules.isValid(json)) {
      throw const ApiError('routines.invalid');
    }
    routineSaves++;
    routines = json;
  }

  final consents = <ConsentKind, bool>{
    for (final kind in ConsentKind.values) kind: false,
  };
  int exports = 0;
  bool deleted = false;

  @override
  Future<Map<ConsentKind, bool>> consentStates() async => {
    ...consents,
    ConsentKind.health: healthConsent,
  };

  @override
  Future<String> exportMyData() async {
    exports++;
    return '{"format":"parla-export-v1"}';
  }

  @override
  Future<void> deleteAccount() async {
    deleted = true;
    signedIn = false;
    profile = null;
    quizAnswers = null;
    routines = null;
    careList = null;
    sport = null;
    nutrition = null;
  }

  /// Products every search returns; [productError] makes search fail.
  List<ProductResult> products = const [];
  String? productError;
  final productQueries = <String>[];

  @override
  Future<List<ProductResult>> searchProducts(String query) async {
    productQueries.add(query);
    if (productError != null) throw ApiError(productError!);
    return products;
  }

  @override
  Future<void> signOut() async => signedIn = false;

  /// Accounts the fake knows (email → password). The emailed code is
  /// always [fakeCode].
  final accounts = <String, String>{'old@example.com': 'oldpassword'};
  static const fakeCode = '123456';
  final authCalls = <String>[];
  String? authError;

  void _authFails() {
    if (authError != null) throw ApiError(authError!);
  }

  /// What [socialSignIn] offers; both off by default, like a build without
  /// client ids.
  ({bool google, bool apple}) social = (google: false, apple: false);

  @override
  ({bool google, bool apple}) get socialSignIn => social;

  @override
  Future<void> signInWithGoogle() async {
    authCalls.add('google');
    _authFails();
    signedIn = true;
  }

  @override
  Future<void> signInWithApple() async {
    authCalls.add('apple');
    _authFails();
    signedIn = true;
  }

  @override
  Future<void> signInWithPassword(String email, String password) async {
    authCalls.add('login:${email.trim()}');
    _authFails();
    if (accounts[email.trim().toLowerCase()] != password) {
      throw const ApiError('auth.invalid_credentials');
    }
    signedIn = true;
  }

  @override
  Future<String> startRegistration(String email) async {
    authCalls.add('register:${email.trim()}');
    _authFails();
    return 'reg:${email.trim().toLowerCase()}';
  }

  @override
  Future<String> verifyRegistrationCode(String requestId, String code) async {
    authCalls.add('register-code:$code');
    if (code.trim() != fakeCode) throw const ApiError('auth.code_invalid');
    return requestId;
  }

  @override
  Future<void> finishRegistration(String token, String password) async {
    authCalls.add('register-finish');
    if (password.length < 8) throw const ApiError('auth.password_weak');
    accounts[token.substring(4)] = password;
    signedIn = true;
  }

  @override
  Future<String> startPasswordReset(String email) async {
    authCalls.add('reset:${email.trim()}');
    _authFails();
    return 'reset:${email.trim().toLowerCase()}';
  }

  @override
  Future<String> verifyPasswordResetCode(String requestId, String code) async {
    authCalls.add('reset-code:$code');
    if (code.trim() != fakeCode) throw const ApiError('auth.code_invalid');
    return requestId;
  }

  @override
  Future<void> finishPasswordReset(String token, String password) async {
    authCalls.add('reset-finish');
    if (password.length < 8) throw const ApiError('auth.password_weak');
    accounts[token.substring(6)] = password;
  }

  /// What the fake AI answers (decoded JSON), or the error code it throws.
  Object? aiCoachAnswer;
  Object? aiForYouAnswer;
  String? aiError;
  final aiCalls = <(String, String)>[];

  @override
  Future<String> aiCoachPlan(String requestJson, String language) async {
    aiCalls.add(('coach', requestJson));
    if (aiError != null) throw ApiError(aiError!);
    return jsonEncode(aiCoachAnswer);
  }

  @override
  Future<String> aiForYou(
    String section,
    String answersJson,
    String language,
  ) async {
    aiCalls.add((section, answersJson));
    if (aiError != null) throw ApiError(aiError!);
    return jsonEncode(aiForYouAnswer);
  }
}
