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

/// An expert's approval of a partner feed brand or category. A product is
/// shown only when both its brand and its category are approved; the
/// category's approval says which "Sənə özəl" area it belongs to.
abstract class PartnerApproval
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PartnerApproval._({
    this.id,
    required this.partner,
    required this.kind,
    required this.value,
    this.section,
    required this.approvedBy,
    required this.approvedAt,
  });

  factory PartnerApproval({
    int? id,
    required String partner,
    required String kind,
    required String value,
    String? section,
    required _isc.UuidValue approvedBy,
    required DateTime approvedAt,
  }) = _PartnerApprovalImpl;

  factory PartnerApproval.fromJson(Map<String, dynamic> jsonSerialization) {
    return PartnerApproval(
      id: jsonSerialization['id'] as int?,
      partner: jsonSerialization['partner'] as String,
      kind: jsonSerialization['kind'] as String,
      value: jsonSerialization['value'] as String,
      section: jsonSerialization['section'] as String?,
      approvedBy: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['approvedBy'],
      ),
      approvedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['approvedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String partner;

  /// `brand` or `category`.
  String kind;

  /// The brand or category key (lower-cased).
  String value;

  /// For a category: face, makeup, body, hands_feet or hair.
  String? section;

  _isc.UuidValue approvedBy;

  DateTime approvedAt;

  /// Returns a shallow copy of this [PartnerApproval]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PartnerApproval copyWith({
    int? id,
    String? partner,
    String? kind,
    String? value,
    String? section,
    _isc.UuidValue? approvedBy,
    DateTime? approvedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PartnerApproval',
      if (id != null) 'id': id,
      'partner': partner,
      'kind': kind,
      'value': value,
      if (section != null) 'section': section,
      'approvedBy': approvedBy.toJson(),
      'approvedAt': approvedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PartnerApproval',
      if (id != null) 'id': id,
      'partner': partner,
      'kind': kind,
      'value': value,
      if (section != null) 'section': section,
      'approvedBy': approvedBy.toJson(),
      'approvedAt': approvedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PartnerApprovalImpl extends PartnerApproval {
  _PartnerApprovalImpl({
    int? id,
    required String partner,
    required String kind,
    required String value,
    String? section,
    required _isc.UuidValue approvedBy,
    required DateTime approvedAt,
  }) : super._(
         id: id,
         partner: partner,
         kind: kind,
         value: value,
         section: section,
         approvedBy: approvedBy,
         approvedAt: approvedAt,
       );

  /// Returns a shallow copy of this [PartnerApproval]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PartnerApproval copyWith({
    Object? id = _Undefined,
    String? partner,
    String? kind,
    String? value,
    Object? section = _Undefined,
    _isc.UuidValue? approvedBy,
    DateTime? approvedAt,
  }) {
    return PartnerApproval(
      id: id is int? ? id : this.id,
      partner: partner ?? this.partner,
      kind: kind ?? this.kind,
      value: value ?? this.value,
      section: section is String? ? section : this.section,
      approvedBy: approvedBy ?? this.approvedBy,
      approvedAt: approvedAt ?? this.approvedAt,
    );
  }
}
