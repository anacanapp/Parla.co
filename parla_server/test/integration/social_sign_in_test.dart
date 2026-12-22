import 'package:parla_server/src/auth/social_sign_in.dart';
import 'package:parla_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Google and Apple sign-in', (sessionBuilder, endpoints) {
    Session db() => sessionBuilder.build();

    Future<UuidValue> emailUser(String email) async {
      final user = await const AuthUsers().create(db());
      await EmailAccount.db.insertRow(
        db(),
        EmailAccount(authUserId: user.id, email: email, passwordHash: 'x'),
      );
      return user.id;
    }

    Future<UuidValue> googleUser(String email) async {
      final user = await const AuthUsers().create(db());
      await GoogleAccount.db.insertRow(
        db(),
        GoogleAccount(authUserId: user.id, email: email, userIdentifier: 'g1'),
      );
      return user.id;
    }

    Future<UuidValue> appleUser(String? email, {bool verified = true}) async {
      final user = await const AuthUsers().create(db());
      await AppleAccount.db.insertRow(
        db(),
        AppleAccount(
          authUserId: user.id,
          userIdentifier: 'a1',
          refreshToken: 'r',
          refreshTokenRequestedWithBundleIdentifier: true,
          email: email,
          isEmailVerified: verified,
        ),
      );
      return user.id;
    }

    Future<UuidValue?> existing(String email) => db().db.transaction(
      (t) => existingUserForEmail(db(), email, transaction: t),
    );

    test(
      'a confirmed address that already signs in joins that account',
      () async {
        final byEmail = await emailUser('one@example.com');
        final byGoogle = await googleUser('two@example.com');
        final byApple = await appleUser('three@example.com');
        expect(await existing(' ONE@example.com '), byEmail);
        expect(await existing('two@example.com'), byGoogle);
        expect(await existing('three@example.com'), byApple);
        expect(await existing('new@example.com'), isNull);
      },
    );

    test('an Apple address Apple did not confirm is never joined', () async {
      await appleUser('four@example.com', verified: false);
      expect(await existing('four@example.com'), isNull);
    });

    test('staff never sign in with Google or Apple', () async {
      final staffId = await emailUser('staff@example.com');
      await StaffMember.db.insertRow(
        db(),
        StaffMember(
          authUserId: staffId,
          role: StaffRole.editor,
          active: true,
          createdAt: DateTime.now().toUtc(),
        ),
      );
      final member = await emailUser('member@example.com');
      await expectLater(
        db().db.transaction(
          (t) => refuseStaff(db(), staffId, transaction: t),
        ),
        throwsA(
          isA<ParlaException>().having(
            (e) => e.code,
            'code',
            SocialSignInErrors.staffUsePassword,
          ),
        ),
      );
      await db().db.transaction(
        (t) => refuseStaff(db(), member, transaction: t),
      );
    });

    test('the sign-in address prefers the email account', () async {
      final both = await emailUser('both@example.com');
      await GoogleAccount.db.insertRow(
        db(),
        GoogleAccount(
          authUserId: both,
          email: 'both.google@example.com',
          userIdentifier: 'g2',
        ),
      );
      final google = await googleUser('only.google@example.com');
      final hidden = await appleUser(null);
      final emails = await signInEmailsOf(db(), {both, google, hidden});
      expect(emails[both], 'both@example.com');
      expect(emails[google], 'only.google@example.com');
      expect(emails.containsKey(hidden), isFalse);
      expect(await userForSignInEmail(db(), 'only.google@example.com'), google);
    });

    test('deleting the account removes the Google and Apple links', () async {
      final user = await googleUser('gone@example.com');
      await const AuthUsers().delete(db(), authUserId: user);
      expect(
        await GoogleAccount.db.count(
          db(),
          where: (t) => t.authUserId.equals(user),
        ),
        0,
      );
    });

    test('without settings the endpoints refuse', () async {
      SocialSignIn.current = SocialSignIn.none;
      await expectLater(
        endpoints.googleIdp.login(
          sessionBuilder,
          idToken: 'x',
          accessToken: null,
        ),
        throwsA(isA<ParlaException>()),
      );
      await expectLater(
        endpoints.appleIdp.login(
          sessionBuilder,
          identityToken: 'x',
          authorizationCode: 'y',
          isNativeApplePlatformSignIn: true,
        ),
        throwsA(isA<ParlaException>()),
      );
    });
  });
}
