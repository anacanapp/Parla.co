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

/// A brand or category of a partner feed with its product count, for the
/// approvals in the admin panel.
abstract class PartnerGroup
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PartnerGroup._({
    required this.kind,
    required this.value,
    required this.label,
    required this.count,
    required this.approved,
    this.section,
  });

  factory PartnerGroup({
    required String kind,
    required String value,
    required String label,
    required int count,
    required bool approved,
    String? section,
  }) = _PartnerGroupImpl;

  factory PartnerGroup.fromJson(Map<String, dynamic> jsonSerialization) {
    return PartnerGroup(
      kind: jsonSerialization['kind'] as String,
      value: jsonSerialization['value'] as String,
      label: jsonSerialization['label'] as String,
      count: jsonSerialization['count'] as int,
      approved: _isc.BoolJsonExtension.fromJson(jsonSerialization['approved']),
      section: jsonSerialization['section'] as String?,
    );
  }

  String kind;

  String value;

  /// How it is written in the feed (the first product's spelling).
  String label;

  int count;

  bool approved;

  String? section;

  /// Returns a shallow copy of this [PartnerGroup]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PartnerGroup copyWith({
    String? kind,
    String? value,
    String? label,
    int? count,
    bool? approved,
    String? section,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PartnerGroup',
      'kind': kind,
      'value': value,
      'label': label,
      'count': count,
      'approved': approved,
      if (section != null) 'section': section,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PartnerGroup',
      'kind': kind,
      'value': value,
      'label': label,
      'count': count,
      'approved': approved,
      if (section != null) 'section': section,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PartnerGroupImpl extends PartnerGroup {
  _PartnerGroupImpl({
    required String kind,
    required String value,
    required String label,
    required int count,
    required bool approved,
    String? section,
  }) : super._(
         kind: kind,
         value: value,
         label: label,
         count: count,
         approved: approved,
         section: section,
       );

  /// Returns a shallow copy of this [PartnerGroup]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PartnerGroup copyWith({
    String? kind,
    String? value,
    String? label,
    int? count,
    bool? approved,
    Object? section = _Undefined,
  }) {
    return PartnerGroup(
      kind: kind ?? this.kind,
      value: value ?? this.value,
      label: label ?? this.label,
      count: count ?? this.count,
      approved: approved ?? this.approved,
      section: section is String? ? section : this.section,
    );
  }
}
