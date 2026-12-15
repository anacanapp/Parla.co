import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parla_admin/api/admin_api.dart';
import 'package:parla_admin/app.dart';

import 'fake_admin_api.dart';

Future<FakeAdminApi> _pump(WidgetTester tester, StaffRole role) async {
  tester.view.physicalSize = const Size(1400, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final api = FakeAdminApi()
    ..signedIn = true
    ..meValue = StaffMe(
      role: role,
      signInExpiresAt: DateTime.now().toUtc().add(const Duration(hours: 12)),
    );
  await tester.pumpWidget(AdminApp(api: api));
  await tester.pumpAndSettle();
  return api;
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Finder _nav(String label) => find.descendant(
  of: find.byKey(const ValueKey('admin-nav')),
  matching: find.text(label),
);

void main() {
  testWidgets('editors and support do not see partner products', (
    tester,
  ) async {
    await _pump(tester, StaffRole.editor);
    expect(_nav('Partnyor məhsulları'), findsNothing);
  });

  testWidgets('an expert approves a category for a section and a brand', (
    tester,
  ) async {
    final api = await _pump(tester, StaffRole.expert);
    await _tap(tester, _nav('Partnyor məhsulları'));
    expect(find.byKey(const ValueKey('partner-not-configured')), findsOne);
    // Only admins start an import.
    expect(find.byKey(const ValueKey('partner-run')), findsNothing);

    const category = 'category-kozmetik > makyaj';
    await _tap(tester, find.byKey(const ValueKey('partner-section-$category')));
    await _tap(tester, find.text('Makiyaj').last);
    expect(
      api.calls,
      contains('partnerApprove:category:Kozmetik > Makyaj:makeup'),
    );
    expect(find.byKey(const ValueKey('partner-revoke-$category')), findsOne);

    await _tap(tester, find.byKey(const ValueKey('partner-tab-brands')));
    await _tap(
      tester,
      find.byKey(const ValueKey('partner-approve-brand-maybelline')),
    );
    expect(api.calls, contains('partnerApprove:brand:Maybelline:null'));
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('partner-shown'))).data,
      '7',
    );

    await _tap(
      tester,
      find.byKey(const ValueKey('partner-revoke-brand-maybelline')),
    );
    expect(api.calls, contains('partnerRevoke:brand:Maybelline'));
  });

  testWidgets('an admin starts an import when the feed is configured', (
    tester,
  ) async {
    final api = await _pump(tester, StaffRole.admin);
    api.partnerConfigured = true;
    await _tap(tester, _nav('Partnyor məhsulları'));
    await _tap(tester, find.byKey(const ValueKey('partner-run')));
    expect(api.calls, contains('partnerRunNow:trendyol'));
  });
}
