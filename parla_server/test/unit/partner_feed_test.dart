import 'dart:convert';
import 'dart:io';

import 'package:parla_server/src/generated/protocol.dart';
import 'package:parla_server/src/partners/partner_feed.dart';
import 'package:parla_server/src/partners/partner_offers.dart';
import 'package:test/test.dart';

const _header =
    'aw_product_id,product_name,brand_name,merchant_category,search_price,'
    'currency,aw_deep_link,merchant_image_url,in_stock';

PartnerProduct _product(int id, String brand, String name) => PartnerProduct(
  id: id,
  partner: 'trendyol',
  externalId: '$id',
  title: name,
  brand: brand,
  brandKey: PartnerFeed.key(brand),
  category: 'Kozmetik > Makyaj',
  categoryKey: 'kozmetik > makyaj',
  price: '10.00',
  currency: 'AZN',
  url: 'https://www.trendyol.com/p/$id',
  imageSource: 'https://cdn.trendyol.com/$id.jpg',
  imageId: 'partner/$id',
  inStock: true,
  seenAt: DateTime.utc(2026, 12, 15),
);

void main() {
  group('CsvReader', () {
    test('reads quotes, doubled quotes and line breaks in any chunks', () {
      const text = 'a;b;c\r\n1;"x; ""y""";"two\nlines"\n2;plain;last';
      for (final size in [1, 3, 7, text.length]) {
        final reader = CsvReader();
        final rows = <List<String>>[];
        for (var i = 0; i < text.length; i += size) {
          rows.addAll(
            reader.add(text.substring(i, (i + size).clamp(0, text.length))),
          );
        }
        rows.addAll(reader.close());
        expect(rows, [
          ['a', 'b', 'c'],
          ['1', 'x; "y"', 'two\nlines'],
          ['2', 'plain', 'last'],
        ], reason: 'chunk $size');
      }
    });

    test('guesses tab and pipe delimiters', () {
      expect(CsvReader().add('a\tb,c\tx\n'), [
        ['a', 'b,c', 'x'],
      ]);
      final r = CsvReader();
      expect(r.add('a|b|c\n1|2|3\n'), [
        ['a', 'b', 'c'],
        ['1', '2', '3'],
      ]);
    });
  });

  test('prices are read in either notation, zero is refused', () {
    expect(PartnerFeed.price('24,9'), ('24.90', null));
    expect(PartnerFeed.price('24.90 AZN'), ('24.90', 'AZN'));
    expect(PartnerFeed.price('TRY 1299'), ('1299.00', 'TRY'));
    expect(PartnerFeed.price('0.00'), isNull);
    expect(PartnerFeed.price('free'), isNull);
  });

  group('FeedColumns', () {
    final columns = FeedColumns.of(_header.split(','))!;

    test('keeps beauty rows with https links and a price only', () {
      final item = columns.item([
        '17',
        '  Fit Me   Matte\u0007 ',
        'Maybelline',
        'Kozmetik > Makyaj > Fondöten',
        '24,90',
        'azn',
        'https://www.trendyol.com/p/17',
        'https://cdn.trendyol.com/17.jpg',
        '0',
      ])!;
      expect(item.name, 'Fit Me Matte');
      expect(item.price, '24.90');
      expect(item.currency, 'AZN');
      expect(item.inStock, isFalse);

      List<String> row({
        String category = 'Makyaj',
        String url = 'https://www.trendyol.com/p/1',
        String image = 'https://cdn.trendyol.com/1.jpg',
        String price = '5',
      }) => ['1', 'N', 'B', category, price, 'AZN', url, image, '1'];
      expect(columns.item(row()), isNotNull);
      expect(columns.item(row(category: 'Elektronik > Telefon')), isNull);
      expect(columns.item(row(url: 'http://www.trendyol.com/p/1')), isNull);
      expect(columns.item(row(image: 'javascript:alert(1)')), isNull);
      expect(columns.item(row(price: '')), isNull);
    });

    test('a feed without a needed column is refused', () {
      expect(FeedColumns.of(['id', 'title', 'brand', 'price']), isNull);
      expect(
        FeedColumns.of([
          '﻿id',
          'title',
          'brand',
          'product_type',
          'price',
          'link',
          'image_link',
        ]),
        isNotNull,
      );
    });
  });

  test('gzip feeds are unzipped, plain ones pass', () async {
    final plain = utf8.encode('$_header\n');
    Future<String> read(List<int> bytes) =>
        utf8.decodeStream(maybeGunzip(Stream.value(bytes)));
    expect(await read(gzip.encode(plain)), '$_header\n');
    expect(await read(plain), '$_header\n');
  });

  group('PartnerOffers', () {
    test('mix takes brands in turn and stays within the limit', () {
      final many = [
        for (var i = 0; i < 200; i++) _product(i, 'Big', 'Big $i'),
        _product(500, 'Small', 'Small one'),
      ];
      final mixed = PartnerOffers.mix(many, seed: 3);
      expect(mixed, hasLength(PartnerOffers.maxCandidates));
      expect(mixed.take(2).map((p) => p.brand).toSet(), {'Big', 'Small'});
      expect(
        PartnerOffers.mix(many, seed: 3).map((p) => p.id),
        mixed.map((p) => p.id),
      );
    });

    test('match needs the same brand and most of the words', () {
      final list = [
        _product(1, 'Maybelline', 'Fit Me Matte + Poreless Fondöten 30 ml'),
        _product(2, 'NYX', 'Fit Me Matte'),
      ];
      expect(
        PartnerOffers.match('maybelline', 'Fit Me Matte', list)?.id,
        1,
      );
      expect(PartnerOffers.match('Maybelline', 'Superstay', list), isNull);
      expect(PartnerOffers.match('L\'Oréal', 'Fit Me Matte', list), isNull);
    });

    test('the AI sees no price, link or picture', () {
      final sent = PartnerOffers.forPrompt([_product(1, 'B', 'N')]).single;
      expect(sent.keys, ['id', 'brand', 'name', 'category']);
      expect(sent['id'], 'p1');
    });
  });
}
