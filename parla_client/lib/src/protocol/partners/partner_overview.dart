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
import 'package:parla_client/src/protocol/protocol.dart' as _id6y4bzp;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../partners/partner_feed_run.dart' as _itt3y8w2;
import '../partners/partner_group.dart' as _izspvpgb;

/// The partner feed page of the admin panel.
abstract class PartnerOverview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PartnerOverview._({
    required this.partner,
    required this.configured,
    this.lastRun,
    required this.products,
    required this.shown,
    required this.categories,
    required this.brands,
  });

  factory PartnerOverview({
    required String partner,
    required bool configured,
    _itt3y8w2.PartnerFeedRun? lastRun,
    required int products,
    required int shown,
    required List<_izspvpgb.PartnerGroup> categories,
    required List<_izspvpgb.PartnerGroup> brands,
  }) = _PartnerOverviewImpl;

  factory PartnerOverview.fromJson(Map<String, dynamic> jsonSerialization) {
    return PartnerOverview(
      partner: jsonSerialization['partner'] as String,
      configured: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['configured'],
      ),
      lastRun: jsonSerialization['lastRun'] == null
          ? null
          : _id6y4bzp.Protocol().deserialize<_itt3y8w2.PartnerFeedRun>(
              jsonSerialization['lastRun'],
            ),
      products: jsonSerialization['products'] as int,
      shown: jsonSerialization['shown'] as int,
      categories: _id6y4bzp.Protocol()
          .deserialize<List<_izspvpgb.PartnerGroup>>(
            jsonSerialization['categories'],
          ),
      brands: _id6y4bzp.Protocol().deserialize<List<_izspvpgb.PartnerGroup>>(
        jsonSerialization['brands'],
      ),
    );
  }

  String partner;

  bool configured;

  _itt3y8w2.PartnerFeedRun? lastRun;

  int products;

  int shown;

  List<_izspvpgb.PartnerGroup> categories;

  List<_izspvpgb.PartnerGroup> brands;

  /// Returns a shallow copy of this [PartnerOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PartnerOverview copyWith({
    String? partner,
    bool? configured,
    _itt3y8w2.PartnerFeedRun? lastRun =
        const _UndefinedPartnerOverview$lastRun(),
    int? products,
    int? shown,
    List<_izspvpgb.PartnerGroup>? categories,
    List<_izspvpgb.PartnerGroup>? brands,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PartnerOverview',
      'partner': partner,
      'configured': configured,
      if (lastRun != null) 'lastRun': lastRun?.toJson(),
      'products': products,
      'shown': shown,
      'categories': categories.toJson(valueToJson: (v) => v.toJson()),
      'brands': brands.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PartnerOverview',
      'partner': partner,
      'configured': configured,
      if (lastRun != null) 'lastRun': lastRun?.toJsonForProtocol(),
      'products': products,
      'shown': shown,
      'categories': categories.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'brands': brands.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedPartnerOverview$lastRun extends _isc.UndefinedSentinel
    implements _itt3y8w2.PartnerFeedRun {
  const _UndefinedPartnerOverview$lastRun();
}

class _PartnerOverviewImpl extends PartnerOverview {
  _PartnerOverviewImpl({
    required String partner,
    required bool configured,
    _itt3y8w2.PartnerFeedRun? lastRun,
    required int products,
    required int shown,
    required List<_izspvpgb.PartnerGroup> categories,
    required List<_izspvpgb.PartnerGroup> brands,
  }) : super._(
         partner: partner,
         configured: configured,
         lastRun: lastRun,
         products: products,
         shown: shown,
         categories: categories,
         brands: brands,
       );

  /// Returns a shallow copy of this [PartnerOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PartnerOverview copyWith({
    String? partner,
    bool? configured,
    _itt3y8w2.PartnerFeedRun? lastRun =
        const _UndefinedPartnerOverview$lastRun(),
    int? products,
    int? shown,
    List<_izspvpgb.PartnerGroup>? categories,
    List<_izspvpgb.PartnerGroup>? brands,
  }) {
    return PartnerOverview(
      partner: partner ?? this.partner,
      configured: configured ?? this.configured,
      lastRun: lastRun is _isc.UndefinedSentinel
          ? this.lastRun?.copyWith()
          : lastRun,
      products: products ?? this.products,
      shown: shown ?? this.shown,
      categories:
          categories ?? this.categories.map((e0) => e0.copyWith()).toList(),
      brands: brands ?? this.brands.map((e0) => e0.copyWith()).toList(),
    );
  }
}
