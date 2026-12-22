import 'dart:convert';

import 'package:parla_server/src/auth/social_sign_in.dart';
import 'package:test/test.dart';

void main() {
  final google = {
    'web': {
      'client_id': 'web-client.apps.googleusercontent.com',
      'client_secret': 'not-a-real-secret',
      'redirect_uris': ['https://parla.anacan.az/auth/google/callback'],
    },
  };
  final apple = {
    'bundleId': 'com.atlasoon.parla',
    'teamId': 'TEAM123456',
    'keyId': 'KEY1234567',
    // Not a key: the setting only has to be present.
    'key': 'test-placeholder',
  };

  group('SocialSignIn.fromPassword', () {
    test('no setting or the placeholder turns both providers off', () {
      for (final raw in [null, '', 'unset', ' unset ']) {
        final s = SocialSignIn.fromPassword(raw);
        expect(s.google, isNull);
        expect(s.apple, isNull);
        expect(s.builders, isEmpty);
      }
    });

    test('broken JSON turns both off and logs no value', () {
      final logs = <String>[];
      final s = SocialSignIn.fromPassword('{oops', log: logs.add);
      expect(s.builders, isEmpty);
      expect(logs.single, isNot(contains('oops')));
    });

    test('both providers from a full setting', () {
      final s = SocialSignIn.fromPassword(
        jsonEncode({'google': google, 'apple': apple}),
      );
      expect(s.google!.clientSecret.clientId, google['web']!['client_id']);
      expect(s.apple!.bundleIdentifier, 'com.atlasoon.parla');
      // Native sign-in only: the service id falls back to the bundle id.
      expect(s.apple!.serviceIdentifier, 'com.atlasoon.parla');
      expect(s.builders, hasLength(2));
    });

    test('one provider alone', () {
      final s = SocialSignIn.fromPassword(jsonEncode({'google': google}));
      expect(s.google, isNotNull);
      expect(s.apple, isNull);
    });

    test('an incomplete part is off and its values are not logged', () {
      final logs = <String>[];
      final s = SocialSignIn.fromPassword(
        jsonEncode({
          'google': {
            'web': {'client_id': 'x'},
          },
          'apple': {...apple}..remove('key'),
        }),
        log: logs.add,
      );
      expect(s.builders, isEmpty);
      expect(logs, hasLength(2));
      expect(logs.join(), isNot(contains('TEAM123456')));
    });

    test('Google needs only a confirmed address, not a name or photo', () {
      final s = SocialSignIn.fromPassword(jsonEncode({'google': google}));
      final validate = s.google!.googleAccountDetailsValidation;
      expect(
        () => validate((
          userIdentifier: '1',
          email: 'a@example.com',
          name: null,
          fullName: null,
          image: null,
          verifiedEmail: true,
        )),
        returnsNormally,
      );
      expect(
        () => validate((
          userIdentifier: '1',
          email: 'a@example.com',
          name: 'A',
          fullName: 'A B',
          image: null,
          verifiedEmail: false,
        )),
        throwsA(anything),
      );
    });
  });
}
