/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// A product from a partner shop's feed (affiliate, e.g. Trendyol through
/// AWIN). Public shop data only: nothing about any user. Shown in
/// "Sənə özəl" when its brand and category are approved by an expert
/// (`partner_approval`) and it has a cleaned picture.
abstract class PartnerProduct
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PartnerProduct._({
    this.id,
    required this.partner,
    required this.externalId,
    required this.title,
    required this.brand,
    required this.brandKey,
    required this.category,
    required this.categoryKey,
    required this.price,
    required this.currency,
    required this.url,
    required this.imageSource,
    this.imageId,
    required this.inStock,
    required this.seenAt,
  });

  factory PartnerProduct({
    int? id,
    required String partner,
    required String externalId,
    required String title,
    required String brand,
    required String brandKey,
    required String category,
    required String categoryKey,
    required String price,
    required String currency,
    required String url,
    required String imageSource,
    String? imageId,
    required bool inStock,
    required DateTime seenAt,
  }) = _PartnerProductImpl;

  factory PartnerProduct.fromJson(Map<String, dynamic> jsonSerialization) {
    return PartnerProduct(
      id: jsonSerialization['id'] as int?,
      partner: jsonSerialization['partner'] as String,
      externalId: jsonSerialization['externalId'] as String,
      title: jsonSerialization['title'] as String,
      brand: jsonSerialization['brand'] as String,
      brandKey: jsonSerialization['brandKey'] as String,
      category: jsonSerialization['category'] as String,
      categoryKey: jsonSerialization['categoryKey'] as String,
      price: jsonSerialization['price'] as String,
      currency: jsonSerialization['currency'] as String,
      url: jsonSerialization['url'] as String,
      imageSource: jsonSerialization['imageSource'] as String,
      imageId: jsonSerialization['imageId'] as String?,
      inStock: _isc.BoolJsonExtension.fromJson(jsonSerialization['inStock']),
      seenAt: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['seenAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// `trendyol` (PartnerFeed.partners).
  String partner;

  /// The product's id in the feed.
  String externalId;

  /// The product's name in the feed.
  String title;

  String brand;

  /// [brand] lower-cased and trimmed, for approvals.
  String brandKey;

  /// The feed's category path, as written there.
  String category;

  /// [category] lower-cased and trimmed, for approvals.
  String categoryKey;

  /// Price as written for people, e.g. "24.90".
  String price;

  /// ISO currency code, e.g. AZN.
  String currency;

  /// The partner's tracked link (https).
  String url;

  /// Where the feed's picture is; downloaded and re-encoded once.
  String imageSource;

  /// Media id of the cleaned copy (`partner/<hash>`), or null.
  String? imageId;

  bool inStock;

  /// When the last import saw it.
  DateTime seenAt;

  /// Returns a shallow copy of this [PartnerProduct]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PartnerProduct copyWith({
    int? id,
    String? partner,
    String? externalId,
    String? title,
    String? brand,
    String? brandKey,
    String? category,
    String? categoryKey,
    String? price,
    String? currency,
    String? url,
    String? imageSource,
    String? imageId,
    bool? inStock,
    DateTime? seenAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PartnerProduct',
      if (id != null) 'id': id,
      'partner': partner,
      'externalId': externalId,
      'title': title,
      'brand': brand,
      'brandKey': brandKey,
      'category': category,
      'categoryKey': categoryKey,
      'price': price,
      'currency': currency,
      'url': url,
      'imageSource': imageSource,
      if (imageId != null) 'imageId': imageId,
      'inStock': inStock,
      'seenAt': seenAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PartnerProduct',
      if (id != null) 'id': id,
      'partner': partner,
      'externalId': externalId,
      'title': title,
      'brand': brand,
      'brandKey': brandKey,
      'category': category,
      'categoryKey': categoryKey,
      'price': price,
      'currency': currency,
      'url': url,
      'imageSource': imageSource,
      if (imageId != null) 'imageId': imageId,
      'inStock': inStock,
      'seenAt': seenAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PartnerProductImpl extends PartnerProduct {
  _PartnerProductImpl({
    int? id,
    required String partner,
    required String externalId,
    required String title,
    required String brand,
    required String brandKey,
    required String category,
    required String categoryKey,
    required String price,
    required String currency,
    required String url,
    required String imageSource,
    String? imageId,
    required bool inStock,
    required DateTime seenAt,
  }) : super._(
         id: id,
         partner: partner,
         externalId: externalId,
         title: title,
         brand: brand,
         brandKey: brandKey,
         category: category,
         categoryKey: categoryKey,
         price: price,
         currency: currency,
         url: url,
         imageSource: imageSource,
         imageId: imageId,
         inStock: inStock,
         seenAt: seenAt,
       );

  /// Returns a shallow copy of this [PartnerProduct]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PartnerProduct copyWith({
    Object? id = _Undefined,
    String? partner,
    String? externalId,
    String? title,
    String? brand,
    String? brandKey,
    String? category,
    String? categoryKey,
    String? price,
    String? currency,
    String? url,
    String? imageSource,
    Object? imageId = _Undefined,
    bool? inStock,
    DateTime? seenAt,
  }) {
    return PartnerProduct(
      id: id is int? ? id : this.id,
      partner: partner ?? this.partner,
      externalId: externalId ?? this.externalId,
      title: title ?? this.title,
      brand: brand ?? this.brand,
      brandKey: brandKey ?? this.brandKey,
      category: category ?? this.category,
      categoryKey: categoryKey ?? this.categoryKey,
      price: price ?? this.price,
      currency: currency ?? this.currency,
      url: url ?? this.url,
      imageSource: imageSource ?? this.imageSource,
      imageId: imageId is String? ? imageId : this.imageId,
      inStock: inStock ?? this.inStock,
      seenAt: seenAt ?? this.seenAt,
    );
  }
}
