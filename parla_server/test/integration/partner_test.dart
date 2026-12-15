import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:image/image.dart' as img;
import 'package:parla_server/src/ai/ai_endpoint.dart';
import 'package:parla_server/src/ai/ai_gateway.dart';
import 'package:parla_server/src/auth/verification_code_sender.dart';
import 'package:parla_server/src/generated/protocol.dart';
import 'package:parla_server/src/media/media_store.dart';
import 'package:parla_server/src/partners/partner_admin_endpoint.dart';
import 'package:parla_server/src/partners/partner_feed.dart';
import 'package:parla_server/src/staff/staff_guard.dart';
import 'package:parla_shared/parla_shared.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'staff_sign_in.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _error(String code) =>
    isA<ParlaException>().having((e) => e.code, 'code', code);

const _header =
    'aw_product_id,product_name,brand_name,merchant_category,search_price,'
    'currency,aw_deep_link,merchant_image_url,in_stock';

String _row(String id, String name, String brand, String category) =>
    '$id,"$name",$brand,"$category",24.90,AZN,'
    'https://www.trendyol.com/p/$id,https://cdn.trendyol.com/$id.jpg,1';

Stream<List<int>> _feed(List<String> rows, {bool zip = false}) {
  final bytes = utf8.encode('$_header\n${rows.join('\n')}\n');
  return Stream.value(zip ? gzip.encode(bytes) : bytes);
}

/// A JPEG carrying GPS metadata.
Uint8List _photo() {
  final image = img.Image(width: 900, height: 900);
  img.fill(image, color: img.ColorRgb8(200, 150, 120));
  image.exif.gpsIfd['GPSLatitude'] = img.IfdValueRational(40, 1);
  return img.encodeJpg(image);
}

class _FakeAi implements AiGateway {
  Map<String, Object?>? answer;
  final users = <String>[];

  @override
  Future<Map<String, Object?>?> json({
    required String system,
    required String user,
    required String schemaName,
    required Map<String, Object?> schema,
    int maxTokens = 4000,
    double temperature = 0.4,
  }) async {
    users.add(user);
    return answer;
  }
}

void main() {
  late MemoryMediaStore store;

  setUp(() {
    store = MemoryMediaStore();
    Media.instance = Media(store, publicBaseUrl: 'https://media.test');
  });

  withServerpod('Given a partner feed', (sessionBuilder, endpoints) {
    Future<TestSessionBuilder> staff(String email) async {
      final db = sessionBuilder.build();
      final user = await const AuthUsers().create(db);
      await EmailAccount.db.insertRow(
        db,
        EmailAccount(authUserId: user.id, email: email, passwordHash: 'x'),
      );
      final s = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          user.id.toString(),
          {},
          authId: await signInSession(db, user.id),
        ),
      );
      if (email.startsWith('first-admin')) {
        await endpoints.staff.claimFirstAdmin(s);
      } else {
        await endpoints.staff.acceptInvite(
          s,
          DevelopmentCodeSender.lastStaffInviteCode!,
        );
      }
      return s;
    }

    Future<
      ({
        TestSessionBuilder admin,
        TestSessionBuilder expert,
        TestSessionBuilder editor,
      })
    >
    team() async {
      final admin = await staff('first-admin@example.com');
      await endpoints.staffAdmin.invite(
        admin,
        'expert@example.com',
        StaffRole.expert,
      );
      final expert = await staff('expert@example.com');
      await endpoints.staffAdmin.invite(
        admin,
        'editor@example.com',
        StaffRole.editor,
      );
      final editor = await staff('editor@example.com');
      return (admin: admin, expert: expert, editor: editor);
    }

    final downloads = <Uri>[];
    PartnerImporter importer({Uint8List? Function(Uri)? image}) =>
        PartnerImporter(
          openFeed: (_) async => throw StateError('not in tests'),
          download: (uri, max) async {
            downloads.add(uri);
            return (image ?? (_) => _photo())(uri);
          },
          clock: () => DateTime.utc(2026, 12, 15, 4),
        );

    test('import keeps beauty rows; only approved products get a clean '
        'picture; approvals are for experts and admins', () async {
      final t = await team();
      final session = sessionBuilder.build();
      final (rows, kept) = await importer().importStream(
        session,
        'trendyol',
        _feed([
          _row('1', 'Fit Me Matte', 'Maybelline', 'Kozmetik > Makyaj'),
          _row('2', 'Lash Sensational', 'Maybelline', 'Kozmetik > Makyaj'),
          _row('3', 'Kulaklık', 'Sony', 'Elektronik > Ses'),
          _row('4', 'Hydro Boost', 'Neutrogena', 'Kozmetik > Cilt Bakımı'),
        ], zip: true),
      );
      expect((rows, kept), (4, 3));

      await expectLater(
        endpoints.partnerAdmin.approve(
          t.editor,
          'trendyol',
          'brand',
          'Maybelline',
          null,
        ),
        throwsA(_error(StaffErrors.forbidden)),
      );
      await expectLater(
        endpoints.partnerAdmin.approve(
          t.expert,
          'trendyol',
          'category',
          'Kozmetik > Makyaj',
          'nails-and-moon',
        ),
        throwsA(_error(PartnerErrors.invalid)),
      );
      await expectLater(
        endpoints.partnerAdmin.overview(t.expert, 'amazon'),
        throwsA(_error(PartnerErrors.unknown)),
      );
      await endpoints.partnerAdmin.approve(
        t.expert,
        'trendyol',
        'brand',
        'MAYBELLINE',
        null,
      );
      await endpoints.partnerAdmin.approve(
        t.expert,
        'trendyol',
        'category',
        'Kozmetik > Makyaj',
        'makeup',
      );

      // Neutrogena (not approved) is not downloaded.
      final stored = await importer().syncImages(session, 'trendyol');
      expect(stored, 2);
      expect(downloads.map((u) => u.path).toSet(), {'/1.jpg', '/2.jpg'});
      final one = (await PartnerProduct.db.findFirstRow(
        session,
        where: (p) => p.externalId.equals('1'),
      ))!;
      expect(one.imageId, startsWith('partner/'));
      final jpeg = store.objects[Media.publicKey(one.imageId!)]!;
      final exif = img.decodeJpgExif(jpeg);
      expect(exif == null || exif.gpsIfd.isEmpty, isTrue);
      expect(img.decodeJpg(jpeg)!.width, PartnerFeed.imageSide);

      final overview = await endpoints.partnerAdmin.overview(
        t.expert,
        'trendyol',
      );
      expect(overview.configured, isFalse);
      expect(overview.products, 3);
      expect(overview.shown, 2);
      final makeup = overview.categories.firstWhere(
        (g) => g.value == 'kozmetik > makyaj',
      );
      expect(
        (makeup.approved, makeup.section, makeup.count),
        (
          true,
          'makeup',
          2,
        ),
      );

      // Only ids are audited.
      final audit = await AuditLogEntry.db.find(
        session,
        where: (a) => a.action.like('partner.%'),
      );
      expect(audit, hasLength(2));
      expect(audit.map((a) => a.objectId).join(), isNot(contains('aybel')));

      await expectLater(
        endpoints.partnerAdmin.runNow(t.expert, 'trendyol'),
        throwsA(_error(StaffErrors.forbidden)),
      );
      await expectLater(
        endpoints.partnerAdmin.runNow(t.admin, 'trendyol'),
        throwsA(_error(PartnerErrors.notConfigured)),
      );

      // A row the feed drops goes out of stock; a revoked brand hides.
      await importer().importStream(
        session,
        'trendyol',
        _feed([_row('1', 'Fit Me Matte', 'Maybelline', 'Kozmetik > Makyaj')]),
      );
      final two = (await PartnerProduct.db.findFirstRow(
        session,
        where: (p) => p.externalId.equals('2'),
      ))!;
      expect(two.inStock, isFalse);
      await endpoints.partnerAdmin.revoke(
        t.expert,
        'trendyol',
        'brand',
        'Maybelline',
      );
      expect(
        (await endpoints.partnerAdmin.overview(t.expert, 'trendyol')).shown,
        0,
      );
    });

    test('"Sənə özəl" offers approved products with price and picture; the '
        'AI never sees the price', () async {
      final t = await team();
      final session = sessionBuilder.build();
      await importer().importStream(
        session,
        'trendyol',
        _feed([
          _row('1', 'Fit Me Matte', 'Maybelline', 'Kozmetik > Makyaj'),
          _row('2', 'Superstay Matte Ink', 'Maybelline', 'Kozmetik > Makyaj'),
        ]),
      );
      await endpoints.partnerAdmin.approve(
        t.expert,
        'trendyol',
        'brand',
        'Maybelline',
        null,
      );
      await endpoints.partnerAdmin.approve(
        t.expert,
        'trendyol',
        'category',
        'Kozmetik > Makyaj',
        'makeup',
      );
      await importer().syncImages(session, 'trendyol');
      final ids = {
        for (final p in await PartnerProduct.db.find(session))
          p.externalId: 'p${p.id}',
      };

      const alice = '0b6c1f3e-8a4d-4c7e-9f21-3d5a7e9b1c02';
      final user = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(alice, {}),
      );
      for (final (type, kind) in [
        (ConsentType.health, ConsentKind.health),
        (ConsentType.ai, ConsentKind.ai),
      ]) {
        await endpoints.consent.decide(
          user,
          consentType: type,
          granted: true,
          textVersion: currentConsentText(kind).version,
          language: 'az',
          source: 'app',
        );
      }
      Ai.reset();
      final fake = _FakeAi()
        ..answer = {
          'summary': 'Təbii görünüş.',
          'steps': [
            {
              'area': 'base',
              'when': 'as_needed',
              'productType': 'Tonal krem',
              'ingredients': <String>[],
              'why': 'Tonu bərabərləşdirir.',
              'products': [
                {'brand': 'x', 'product': 'y', 'partnerId': ids['1']},
                {'brand': 'NYX', 'product': 'Bare With Me', 'partnerId': ''},
                {'brand': 'Bad', 'product': 'Id', 'partnerId': 'p999999'},
              ],
            },
            {
              'area': 'lips',
              'when': 'as_needed',
              'productType': 'Dodaq boyası',
              'ingredients': <String>[],
              'why': 'Rəng verir.',
              'products': [
                {
                  'brand': 'Maybelline',
                  'product': 'SuperStay Matte Ink',
                  'partnerId': '',
                },
              ],
            },
          ],
          'avoid': <String>[],
          'tips': <String>[],
          'catalog': <int>[],
        };
      Ai.gatewayFor = (_) => fake;
      final answers = {
        for (final q in forYouQuestions['makeup']!) q.id: [q.options.first.id],
      };
      final advice = jsonDecode(
        await endpoints.ai.forYou(user, 'makeup', jsonEncode(answers), 'az'),
      );

      final sent = jsonDecode(fake.users.single) as Map;
      final partners = sent['partners'] as List;
      expect(partners, hasLength(2));
      expect(fake.users.single, isNot(contains('24.90')));
      expect(fake.users.single, isNot(contains('https://')));

      final base = advice['steps'][0]['products'] as List;
      expect(base[0]['brand'], 'Maybelline');
      expect(base[0]['product'], 'Fit Me Matte');
      final offer = ForYouOffer.fromJson(base[0]['offer'])!;
      expect(
        (offer.partner, offer.price, offer.currency),
        (
          'trendyol',
          '24.90',
          'AZN',
        ),
      );
      expect(offer.url, 'https://www.trendyol.com/p/1');
      expect(offer.imageUrl, startsWith('https://media.test/partner/'));
      expect(base[1]['offer'], isNull);
      // An id the AI made up is dropped, the product stays plain.
      expect(base[2]['offer'], isNull);
      // A product the AI named itself is matched by brand and name.
      final lips = advice['steps'][1]['products'] as List;
      expect(lips.single['offer']['url'], 'https://www.trendyol.com/p/2');
    });
  });
}
