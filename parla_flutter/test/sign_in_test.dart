import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parla/app.dart';
import 'package:parla/state/app_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_api.dart';
import 'support/fake_reminders.dart';
import 'support/sign_in_steps.dart';

/// Opens the sign-in screen from "I already have an account".
Future<FakeApi> _openSignIn(
  WidgetTester tester, {
  ({bool google, bool apple}) social = (google: false, apple: false),
}) async {
  SharedPreferences.setMockInitialValues({'language': 'en'});
  final settings = await AppSettings.load();
  final api = FakeApi()..social = social;
  await tester.pumpWidget(
    ParlaApp(
      api: api,
      settings: settings,
      clock: () => DateTime(2026, 12, 14),
      reminderScheduler: FakeReminderScheduler(),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('I already have an account'));
  await tester.pumpAndSettle();
  return api;
}

Future<void> _tapKey(WidgetTester tester, String key) async {
  final finder = find.byKey(ValueKey(key));
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

String _error(WidgetTester tester) =>
    tester.widget<Text>(find.byKey(const ValueKey('auth-error'))).data!;

void main() {
  testWidgets('an existing account signs in with email and password, and '
      'the screen points earlier code users to the reset', (tester) async {
    final api = await _openSignIn(tester);
    expect(find.text('Sign in with your email and password.'), findsOneWidget);
    expect(find.byKey(const ValueKey('auth-old-user')), findsOneWidget);
    expect(find.byKey(const ValueKey('auth-code')), findsNothing);

    await loginOnSignIn(tester, password: 'wrong-password');
    expect(_error(tester), 'Wrong email or password.');
    expect(api.signedIn, isFalse);

    await loginOnSignIn(tester);
    expect(api.signedIn, isTrue);
    expect(api.authCalls, ['login:old@example.com', 'login:old@example.com']);
  });

  testWidgets('the password is hidden until shown', (tester) async {
    await _openSignIn(tester);
    TextField field() =>
        tester.widget<TextField>(find.byKey(const ValueKey('auth-password')));
    expect(field().obscureText, isTrue);
    await _tapKey(tester, 'auth-password-show');
    expect(field().obscureText, isFalse);
  });

  testWidgets('a bad email is caught before anything is sent', (tester) async {
    final api = await _openSignIn(tester);
    await _tapKey(tester, 'auth-forgot');
    await enterAuth(tester, 'auth-email', 'not-an-email');
    await tapAuthPrimary(tester);
    expect(_error(tester), 'Enter a valid email address.');
    expect(api.authCalls, isEmpty);
  });

  testWidgets('forgot password: code, new password, then sign in with it', (
    tester,
  ) async {
    final api = await _openSignIn(tester);
    await _tapKey(tester, 'auth-forgot');
    expect(find.text('Reset your password'), findsOneWidget);

    await enterAuth(tester, 'auth-email', 'old@example.com');
    await tapAuthPrimary(tester);
    expect(
      find.text(
        'We sent a code to old@example.com. It is valid for 15 minutes.',
      ),
      findsOneWidget,
    );

    await enterAuth(tester, 'auth-code', '000000');
    await tapAuthPrimary(tester);
    expect(_error(tester), 'The code is wrong or has expired.');

    await enterAuth(tester, 'auth-code', FakeApi.fakeCode);
    await tapAuthPrimary(tester);

    await enterAuth(tester, 'auth-new-password', 'short');
    await enterAuth(tester, 'auth-repeat', 'short');
    await tapAuthPrimary(tester);
    expect(_error(tester), 'The password needs at least 8 characters.');

    await enterAuth(tester, 'auth-new-password', 'newpassword');
    await enterAuth(tester, 'auth-repeat', 'newpassword!');
    await tapAuthPrimary(tester);
    expect(_error(tester), 'The passwords do not match.');

    await enterAuth(tester, 'auth-repeat', 'newpassword');
    await tapAuthPrimary(tester);
    expect(api.accounts['old@example.com'], 'newpassword');
    expect(api.signedIn, isFalse);
    // Back on the sign-in form with the email kept.
    expect(find.byKey(const ValueKey('auth-password')), findsOneWidget);

    await enterAuth(tester, 'auth-password', 'newpassword');
    await tapAuthPrimary(tester);
    expect(api.signedIn, isTrue);
  });

  testWidgets('creating an account from the sign-in screen', (tester) async {
    final api = await _openSignIn(tester);
    await _tapKey(tester, 'auth-to-register');
    expect(find.text('Create an account'), findsOneWidget);
    expect(find.byKey(const ValueKey('sign-in-legal')), findsOneWidget);

    await registerOnSignIn(tester);
    expect(api.signedIn, isTrue);
    expect(api.accounts['new@example.com'], 'password8');
    // No profile yet and no age: the age gate runs next.
    expect(find.text('What year were you born?'), findsOneWidget);
  });

  testWidgets('too many attempts is said plainly', (tester) async {
    final api = await _openSignIn(tester);
    api.authError = 'auth.too_many_attempts';
    await loginOnSignIn(tester);
    expect(_error(tester), 'Too many attempts. Try again in a few minutes.');
  });

  testWidgets('no Google or Apple buttons in a build without them', (
    tester,
  ) async {
    await _openSignIn(tester);
    expect(find.byKey(const ValueKey('auth-google')), findsNothing);
    expect(find.byKey(const ValueKey('auth-apple')), findsNothing);
    expect(find.text('or with email'), findsNothing);
  });

  testWidgets('Google sign-in: a new account goes to the age gate, with '
      'the terms shown before', (tester) async {
    final api = await _openSignIn(tester, social: (google: true, apple: false));
    expect(find.byKey(const ValueKey('auth-apple')), findsNothing);
    expect(find.text('or with email'), findsOneWidget);
    // The account may be created here, so the terms are one tap away.
    expect(
      find.byKey(const ValueKey('sign-in-legal'), skipOffstage: false),
      findsOneWidget,
    );

    await _tapKey(tester, 'auth-google');
    expect(api.authCalls, ['google']);
    expect(api.signedIn, isTrue);
    expect(find.text('What year were you born?'), findsOneWidget);
  });

  testWidgets('Apple sign-in, and closing the sheet is not an error', (
    tester,
  ) async {
    final api = await _openSignIn(tester, social: (google: true, apple: true));
    api.authError = 'auth.cancelled';
    await _tapKey(tester, 'auth-apple');
    expect(find.byKey(const ValueKey('auth-error')), findsNothing);
    expect(api.signedIn, isFalse);

    api.authError = 'auth.staff_use_password';
    await _tapKey(tester, 'auth-apple');
    expect(
      _error(tester),
      'Team members sign in with email and password only.',
    );

    api.authError = null;
    await _tapKey(tester, 'auth-apple');
    expect(api.signedIn, isTrue);
  });

  testWidgets('the provider buttons are not shown while resetting a '
      'password', (tester) async {
    // A phone-sized screen, so the link is not under the bottom button.
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await _openSignIn(tester, social: (google: true, apple: true));
    await _tapKey(tester, 'auth-forgot');
    expect(find.text('Reset your password'), findsOneWidget);
    expect(find.byKey(const ValueKey('auth-google')), findsNothing);
    expect(find.byKey(const ValueKey('auth-apple')), findsNothing);
  });
}
