import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_api.dart';

/// Taps the main button of the sign-in screen.
Future<void> tapAuthPrimary(WidgetTester tester) async {
  final button = find.byType(FilledButton).last;
  await tester.ensureVisible(button);
  await tester.tap(button);
  await tester.pumpAndSettle();
}

Future<void> enterAuth(WidgetTester tester, String key, String text) async {
  final field = find.byKey(ValueKey(key));
  await tester.ensureVisible(field);
  await tester.enterText(field, text);
  await tester.pumpAndSettle();
}

/// Creates an account on the sign-in screen (it opens in this mode after
/// the age gate): email, emailed code, password twice.
Future<void> registerOnSignIn(
  WidgetTester tester, {
  String email = 'new@example.com',
  String password = 'password8',
}) async {
  await enterAuth(tester, 'auth-email', email);
  await tapAuthPrimary(tester);
  await enterAuth(tester, 'auth-code', FakeApi.fakeCode);
  await tapAuthPrimary(tester);
  await enterAuth(tester, 'auth-new-password', password);
  await enterAuth(tester, 'auth-repeat', password);
  await tapAuthPrimary(tester);
}

/// Signs in with email and password on the sign-in screen.
Future<void> loginOnSignIn(
  WidgetTester tester, {
  String email = 'old@example.com',
  String password = 'oldpassword',
}) async {
  await enterAuth(tester, 'auth-email', email);
  await enterAuth(tester, 'auth-password', password);
  await tapAuthPrimary(tester);
}
