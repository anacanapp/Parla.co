import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:parla_shared/parla_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../media/image_processing.dart';
import '../media/media_store.dart';

/// Opens a partner feed; replaced in tests.
typedef OpenFeed = Future<Stream<List<int>>> Function(Uri uri);

/// Downloads a picture (at most `maxBytes`), or `null`; replaced in tests.
typedef DownloadImage = Future<Uint8List?> Function(Uri uri, int maxBytes);

/// Partner shop feeds (affiliate product lists, e.g. Trendyol through
/// AWIN). The feed's address is a server password, set only in Secrets
/// Manager; it is never logged or shown. The feed holds public shop data
/// only, and nothing about any user is ever sent to the partner.
abstract final class PartnerFeed {
  /// Partner id → server password holding its feed URL.
  static const partners = {'trendyol': 'partnerFeedTrendyol'};

  /// Partner id → name shown in the app.
  static const names = ForYouOffer.partnerNames;

  /// Most feed rows read in one import, and beauty rows kept.
  static const maxRows = 3000000;
  static const maxKept = 100000;

  /// Pictures cleaned per run, their largest download and longest side.
  static const imagesPerRun = 400;
  static const maxImageBytes = 5 * 1024 * 1024;
  static const imageSide = 600;

  /// Category words of beauty and care products (Turkish, Azerbaijani,
  /// English, Russian). Other rows (clothes, home…) are skipped.
  static const beautyWords = [
    'kozmetik',
    'makyaj',
    'cilt',
    'saç',
    'sac bakım',
    'kişisel bakım',
    'kisisel bakim',
    'güzellik',
    'guzellik',
    'parfüm',
    'kosmetika',
    'makiyaj',
    'dəri',
    'beauty',
    'makeup',
    'make-up',
    'skin',
    'hair care',
    'personal care',
    'косметик',
    'макияж',
    'уход',
  ];

  static bool isBeauty(String categoryKey) =>
      beautyWords.any(categoryKey.contains);

  /// [text] without control characters, single-spaced, at most [max].
  static String clean(String text, {int max = 200}) {
    final t = text
        .replaceAll(RegExp(r'[\u0000-\u001f\u007f]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return t.length > max ? t.substring(0, max).trim() : t;
  }

  static String key(String text) => clean(text, max: 300).toLowerCase();

  /// "24,9", "24.90 AZN" or "AZN 24.90" as ("24.90", "AZN"), or `null`.
  static (String, String?)? price(String raw) {
    final m = RegExp(r'(\d{1,6})(?:[.,](\d{1,2}))?').firstMatch(raw);
    if (m == null) return null;
    final whole = int.parse(m.group(1)!);
    final cents = (m.group(2) ?? '0').padRight(2, '0');
    if (whole == 0 && cents == '00') return null;
    final code = RegExp(r'\b([A-Z]{3})\b').firstMatch(raw)?.group(1);
    return ('$whole.$cents', code);
  }
}

/// The columns of a feed, found by their header names (AWIN "Create-a-Feed"
/// and Google Shopping names).
class FeedColumns {
  FeedColumns._(this._at);

  final Map<String, int> _at;

  static const _aliases = {
    'id': ['aw_product_id', 'merchant_product_id', 'id', 'product_id'],
    'name': ['product_name', 'title', 'name'],
    'brand': ['brand_name', 'brand'],
    'category': [
      'merchant_category',
      'category_name',
      'product_type',
      'google_product_category',
      'category',
    ],
    'price': ['search_price', 'sale_price', 'price', 'store_price'],
    'currency': ['currency'],
    'url': ['aw_deep_link', 'link', 'deep_link', 'url'],
    'image': [
      'merchant_image_url',
      'large_image',
      'aw_image_url',
      'image_link',
      'image_url',
    ],
    'stock': ['in_stock', 'availability', 'stock_status'],
  };

  /// The columns of [header], or `null` when a needed one is missing.
  static FeedColumns? of(List<String> header) {
    final names = [
      for (final h in header) h.replaceFirst('﻿', '').trim().toLowerCase(),
    ];
    final at = <String, int>{};
    for (final MapEntry(:key, :value) in _aliases.entries) {
      for (final alias in value) {
        final i = names.indexOf(alias);
        if (i >= 0) {
          at[key] = i;
          break;
        }
      }
    }
    const needed = ['id', 'name', 'brand', 'category', 'price', 'url', 'image'];
    return needed.every(at.containsKey) ? FeedColumns._(at) : null;
  }

  String _get(List<String> row, String field) {
    final i = _at[field];
    return i == null || i >= row.length ? '' : row[i];
  }

  /// One beauty product of [row], or `null` when it is not one or is not
  /// usable (no https link or picture, no price, too long a link).
  FeedItem? item(List<String> row) {
    final category = PartnerFeed.clean(_get(row, 'category'), max: 300);
    final categoryKey = category.toLowerCase();
    if (!PartnerFeed.isBeauty(categoryKey)) return null;
    final id = PartnerFeed.clean(_get(row, 'id'), max: 80);
    final name = PartnerFeed.clean(_get(row, 'name'));
    final brand = PartnerFeed.clean(_get(row, 'brand'), max: 80);
    final url = _get(row, 'url').trim();
    final image = _get(row, 'image').trim();
    final price = PartnerFeed.price(_get(row, 'price'));
    if (id.isEmpty || name.isEmpty || brand.isEmpty || price == null) {
      return null;
    }
    if (!ContentRules.isAdUrl(url) || !ContentRules.isAdUrl(image)) {
      return null;
    }
    final currency = PartnerFeed.clean(_get(row, 'currency'), max: 3);
    final stock = _get(row, 'stock').trim().toLowerCase();
    return FeedItem(
      externalId: id,
      name: name,
      brand: brand,
      category: category,
      price: price.$1,
      currency: RegExp(r'^[A-Za-z]{3}$').hasMatch(currency)
          ? currency.toUpperCase()
          : price.$2 ?? 'AZN',
      url: url,
      imageSource: image,
      inStock: !const {
        '0',
        'false',
        'no',
        'out of stock',
        'out_of_stock',
      }.contains(stock),
    );
  }
}

/// One usable product row of a feed.
class FeedItem {
  const FeedItem({
    required this.externalId,
    required this.name,
    required this.brand,
    required this.category,
    required this.price,
    required this.currency,
    required this.url,
    required this.imageSource,
    required this.inStock,
  });

  final String externalId;
  final String name;
  final String brand;
  final String category;
  final String price;
  final String currency;
  final String url;
  final String imageSource;
  final bool inStock;
}

/// Reads CSV (comma, tab, pipe or semicolon, found from the header line)
/// chunk by chunk, so a large feed is never held in memory at once.
/// Quoted fields may hold the delimiter, quotes ("") and line breaks.
class CsvReader {
  String? _delimiter;
  final _field = StringBuffer();
  var _row = <String>[];
  var _quoted = false;
  var _quoteSeen = false;
  final _pending = StringBuffer();

  /// Rows completed by [chunk].
  List<List<String>> add(String chunk) {
    if (_delimiter == null) {
      _pending.write(chunk);
      final text = _pending.toString();
      final end = text.indexOf('\n');
      if (end < 0) return const [];
      _delimiter = _guess(text.substring(0, end));
      _pending.clear();
      return _feed(text);
    }
    return _feed(chunk);
  }

  /// The last row, when the input does not end with a line break.
  List<List<String>> close() {
    if (_delimiter == null) {
      final text = _pending.toString();
      if (text.isEmpty) return const [];
      _delimiter = _guess(text);
      _pending.clear();
      final rows = _feed(text);
      return [...rows, ..._finish()];
    }
    return _finish();
  }

  List<List<String>> _finish() {
    if (_field.isEmpty && _row.isEmpty) return const [];
    _row.add(_field.toString());
    _field.clear();
    final last = _row;
    _row = [];
    return [last];
  }

  static String _guess(String line) {
    var best = ',';
    var count = 0;
    for (final d in [',', '\t', '|', ';']) {
      final n = d.allMatches(line).length;
      if (n > count) {
        best = d;
        count = n;
      }
    }
    return best;
  }

  List<List<String>> _feed(String text) {
    final rows = <List<String>>[];
    final d = _delimiter!;
    for (var i = 0; i < text.length; i++) {
      final c = text[i];
      if (_quoted) {
        if (_quoteSeen) {
          _quoteSeen = false;
          if (c == '"') {
            _field.write('"');
            continue;
          }
          _quoted = false;
          // Falls through: the character after a closing quote.
        } else if (c == '"') {
          _quoteSeen = true;
          continue;
        } else {
          _field.write(c);
          continue;
        }
      }
      if (c == '"' && _field.isEmpty) {
        _quoted = true;
      } else if (c == d) {
        _row.add(_field.toString());
        _field.clear();
      } else if (c == '\n') {
        _row.add(_field.toString());
        _field.clear();
        rows.add(_row);
        _row = [];
      } else if (c != '\r') {
        _field.write(c);
      }
    }
    return rows;
  }
}

/// [input] unzipped when it is gzip, as it is.
Stream<List<int>> maybeGunzip(Stream<List<int>> input) async* {
  final it = StreamIterator(input);
  if (!await it.moveNext()) return;
  final first = it.current;
  Stream<List<int>> all() async* {
    yield first;
    while (await it.moveNext()) {
      yield it.current;
    }
  }

  final gz = first.length >= 2 && first[0] == 0x1f && first[1] == 0x8b;
  yield* gz ? all().transform(gzip.decoder) : all();
}

/// The approved brands and categories (category key → section) of a
/// partner.
class PartnerApprovals {
  const PartnerApprovals(this.brands, this.categories);

  final Set<String> brands;
  final Map<String, String> categories;

  static Future<PartnerApprovals> load(Session session, String partner) async {
    final rows = await PartnerApproval.db.find(
      session,
      where: (t) => t.partner.equals(partner),
    );
    return PartnerApprovals(
      {
        for (final r in rows)
          if (r.kind == 'brand') r.value,
      },
      {
        for (final r in rows)
          if (r.kind == 'category' && r.section != null) r.value: r.section!,
      },
    );
  }

  bool shows(PartnerProduct p) =>
      p.inStock &&
      brands.contains(p.brandKey) &&
      categories.containsKey(p.categoryKey) &&
      (p.imageId ?? '').isNotEmpty;
}

/// Imports partner feeds and cleans their pictures.
class PartnerImporter {
  PartnerImporter({
    OpenFeed? openFeed,
    DownloadImage? download,
    DateTime Function()? clock,
  }) : _open = openFeed ?? _httpOpen,
       _download = download ?? _httpDownload,
       _clock = clock ?? (() => DateTime.now().toUtc());

  final OpenFeed _open;
  final DownloadImage _download;
  final DateTime Function() _clock;

  static var _running = false;

  /// Whether an import is running now (one at a time per server).
  static bool get running => _running;

  /// Reads [partner]'s feed (its URL from the server passwords), stores
  /// its beauty products and cleans the pictures of the approved ones.
  /// `null` when the feed is not configured or an import is running.
  Future<PartnerFeedRun?> run(Session session, String partner) async {
    final password = PartnerFeed.partners[partner];
    final address = password == null ? null : session.passwords[password];
    final uri = address == null || address == 'unset'
        ? null
        : Uri.tryParse(address);
    if (uri == null || uri.scheme != 'https' || _running) return null;
    _running = true;
    var run = await PartnerFeedRun.db.insertRow(
      session,
      PartnerFeedRun(
        partner: partner,
        startedAt: _clock(),
        rows: 0,
        kept: 0,
        images: 0,
      ),
    );
    try {
      final (rows, kept) = await importStream(
        session,
        partner,
        await _open(uri),
      );
      run = run.copyWith(rows: rows, kept: kept);
      final images = await syncImages(session, partner);
      run = run.copyWith(images: images, finishedAt: _clock());
    } on FormatException {
      run = run.copyWith(error: 'format', finishedAt: _clock());
    } on Object catch (e) {
      // The error's text may hold the feed's address: only its kind is
      // kept.
      run = run.copyWith(
        error: e is IOException || e is TimeoutException ? 'download' : 'other',
        finishedAt: _clock(),
      );
    } finally {
      _running = false;
    }
    return PartnerFeedRun.db.updateRow(session, run);
  }

  /// Stores the beauty rows of [bytes] (CSV, maybe gzip); rows of
  /// [partner] the feed no longer has are marked out of stock. Returns the
  /// rows read and the rows kept.
  Future<(int, int)> importStream(
    Session session,
    String partner,
    Stream<List<int>> bytes,
  ) async {
    final now = _clock();
    final existing = {
      for (final p in await PartnerProduct.db.find(
        session,
        where: (t) => t.partner.equals(partner),
      ))
        p.externalId: p,
    };
    final seen = <String>{};
    final inserts = <PartnerProduct>[];
    final updates = <PartnerProduct>[];
    FeedColumns? columns;
    var rows = 0;
    var kept = 0;

    void take(List<String> row) {
      if (columns == null) {
        columns = FeedColumns.of(row);
        if (columns == null) throw const FormatException('feed columns');
        return;
      }
      rows++;
      if (rows > PartnerFeed.maxRows || kept >= PartnerFeed.maxKept) return;
      final item = columns!.item(row);
      if (item == null || !seen.add(item.externalId)) return;
      kept++;
      final old = existing[item.externalId];
      final next = PartnerProduct(
        id: old?.id,
        partner: partner,
        externalId: item.externalId,
        title: item.name,
        brand: item.brand,
        brandKey: PartnerFeed.key(item.brand),
        category: item.category,
        categoryKey: PartnerFeed.key(item.category),
        price: item.price,
        currency: item.currency,
        url: item.url,
        imageSource: item.imageSource,
        imageId: old != null && old.imageSource == item.imageSource
            ? old.imageId
            : null,
        inStock: item.inStock,
        seenAt: now,
      );
      if (old == null) {
        inserts.add(next);
      } else if (_changed(old, next)) {
        updates.add(next);
      }
    }

    final reader = CsvReader();
    await for (final chunk in maybeGunzip(
      bytes,
    ).transform(const Utf8Decoder(allowMalformed: true))) {
      reader.add(chunk).forEach(take);
    }
    reader.close().forEach(take);
    if (columns == null) throw const FormatException('empty feed');

    for (final p in existing.values) {
      if (!seen.contains(p.externalId) && p.inStock) {
        updates.add(p.copyWith(inStock: false, seenAt: now));
      }
    }
    for (var i = 0; i < inserts.length; i += 500) {
      await PartnerProduct.db.insert(
        session,
        inserts.sublist(i, min(i + 500, inserts.length)),
      );
    }
    for (var i = 0; i < updates.length; i += 500) {
      await PartnerProduct.db.update(
        session,
        updates.sublist(i, min(i + 500, updates.length)),
      );
    }
    return (rows, kept);
  }

  static bool _changed(PartnerProduct a, PartnerProduct b) =>
      a.title != b.title ||
      a.brand != b.brand ||
      a.category != b.category ||
      a.price != b.price ||
      a.currency != b.currency ||
      a.url != b.url ||
      a.imageSource != b.imageSource ||
      a.inStock != b.inStock;

  /// Downloads and re-encodes (no metadata, at most [PartnerFeed.imageSide]
  /// pixels) the pictures of approved products that have none yet, and
  /// stores them with the public media. The app loads them from Parla, so
  /// the user's address never reaches the partner. Returns how many were
  /// stored.
  Future<int> syncImages(Session session, String partner) async {
    final approvals = await PartnerApprovals.load(session, partner);
    if (approvals.brands.isEmpty || approvals.categories.isEmpty) return 0;
    final todo = await PartnerProduct.db.find(
      session,
      where: (t) =>
          t.partner.equals(partner) &
          t.imageId.equals(null) &
          t.inStock.equals(true) &
          t.brandKey.inSet(approvals.brands) &
          t.categoryKey.inSet(approvals.categories.keys.toSet()),
      limit: PartnerFeed.imagesPerRun,
    );
    var stored = 0;
    for (final p in todo) {
      var id = '';
      try {
        final bytes = await _download(
          Uri.parse(p.imageSource),
          PartnerFeed.maxImageBytes,
        );
        final clean = bytes == null
            ? null
            : cleanImage(
                bytes,
                maxBytes: PartnerFeed.maxImageBytes,
                maxSide: PartnerFeed.imageSide,
              );
        if (clean != null) {
          id = 'partner/${sha1.convert(utf8.encode(p.imageSource))}';
          await Media.instance.store.put(
            Media.publicKey(id),
            clean.jpeg,
            'image/jpeg',
          );
          stored++;
        }
      } on Object {
        // An unreadable picture is skipped ('' = tried) until it changes.
      }
      await PartnerProduct.db.updateRow(session, p.copyWith(imageId: id));
    }
    return stored;
  }

  static Future<Stream<List<int>>> _httpOpen(Uri uri) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 20);
    final request = await client.getUrl(uri);
    final response = await request.close().timeout(
      const Duration(minutes: 2),
    );
    if (response.statusCode != 200) {
      client.close(force: true);
      throw const HttpException('feed status');
    }
    return response
        .timeout(const Duration(minutes: 2))
        .transform(
          StreamTransformer.fromHandlers(
            handleDone: (sink) {
              client.close();
              sink.close();
            },
          ),
        );
  }

  static Future<Uint8List?> _httpDownload(Uri uri, int maxBytes) async {
    if (uri.scheme != 'https') return null;
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final request = await client.getUrl(uri);
      final response = await request.close().timeout(
        const Duration(seconds: 15),
      );
      if (response.statusCode != 200) return null;
      final out = BytesBuilder(copy: false);
      await for (final chunk in response.timeout(const Duration(seconds: 15))) {
        out.add(chunk);
        if (out.length > maxBytes) return null;
      }
      return out.takeBytes();
    } finally {
      client.close(force: true);
    }
  }
}

/// Runs every partner's import a few minutes after start-up and then once
/// a day.
Timer schedulePartnerFeeds(Serverpod pod) {
  Future<void> runOnce() async {
    final session = await pod.createSession(enableLogging: true);
    try {
      for (final partner in PartnerFeed.partners.keys) {
        final run = await PartnerImporter().run(session, partner);
        if (run == null) continue;
        session.log(
          'Partner feed $partner: ${run.rows} rows, ${run.kept} kept, '
          '${run.images} pictures${run.error == null ? '' : ', error ${run.error}'}.',
          level: run.error == null ? LogLevel.info : LogLevel.warning,
        );
      }
    } on Object catch (error) {
      session.log(
        'Partner feed run failed: ${error.runtimeType}',
        level: LogLevel.warning,
      );
    } finally {
      await session.close();
    }
  }

  Timer(const Duration(minutes: 10), runOnce);
  return Timer.periodic(const Duration(days: 1), (_) => runOnce());
}
