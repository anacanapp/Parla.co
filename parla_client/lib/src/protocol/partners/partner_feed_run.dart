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

/// One import of a partner feed, for the admin panel. Counts only.
abstract class PartnerFeedRun
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PartnerFeedRun._({
    this.id,
    required this.partner,
    required this.startedAt,
    this.finishedAt,
    required this.rows,
    required this.kept,
    required this.images,
    this.error,
  });

  factory PartnerFeedRun({
    int? id,
    required String partner,
    required DateTime startedAt,
    DateTime? finishedAt,
    required int rows,
    required int kept,
    required int images,
    String? error,
  }) = _PartnerFeedRunImpl;

  factory PartnerFeedRun.fromJson(Map<String, dynamic> jsonSerialization) {
    return PartnerFeedRun(
      id: jsonSerialization['id'] as int?,
      partner: jsonSerialization['partner'] as String,
      startedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startedAt'],
      ),
      finishedAt: jsonSerialization['finishedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['finishedAt'],
            ),
      rows: jsonSerialization['rows'] as int,
      kept: jsonSerialization['kept'] as int,
      images: jsonSerialization['images'] as int,
      error: jsonSerialization['error'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String partner;

  DateTime startedAt;

  DateTime? finishedAt;

  /// Rows read from the feed.
  int rows;

  /// Beauty rows kept.
  int kept;

  /// Pictures cleaned in this run.
  int images;

  /// A short error code when the run failed (never the feed's URL).
  String? error;

  /// Returns a shallow copy of this [PartnerFeedRun]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PartnerFeedRun copyWith({
    int? id,
    String? partner,
    DateTime? startedAt,
    DateTime? finishedAt = const _isc.$UndefinedDateTime(),
    int? rows,
    int? kept,
    int? images,
    String? error,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PartnerFeedRun',
      if (id != null) 'id': id,
      'partner': partner,
      'startedAt': startedAt.toJson(),
      if (finishedAt != null) 'finishedAt': finishedAt?.toJson(),
      'rows': rows,
      'kept': kept,
      'images': images,
      if (error != null) 'error': error,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PartnerFeedRun',
      if (id != null) 'id': id,
      'partner': partner,
      'startedAt': startedAt.toJson(),
      if (finishedAt != null) 'finishedAt': finishedAt?.toJson(),
      'rows': rows,
      'kept': kept,
      'images': images,
      if (error != null) 'error': error,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PartnerFeedRunImpl extends PartnerFeedRun {
  _PartnerFeedRunImpl({
    int? id,
    required String partner,
    required DateTime startedAt,
    DateTime? finishedAt,
    required int rows,
    required int kept,
    required int images,
    String? error,
  }) : super._(
         id: id,
         partner: partner,
         startedAt: startedAt,
         finishedAt: finishedAt,
         rows: rows,
         kept: kept,
         images: images,
         error: error,
       );

  /// Returns a shallow copy of this [PartnerFeedRun]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PartnerFeedRun copyWith({
    Object? id = _Undefined,
    String? partner,
    DateTime? startedAt,
    DateTime? finishedAt = const _isc.$UndefinedDateTime(),
    int? rows,
    int? kept,
    int? images,
    Object? error = _Undefined,
  }) {
    return PartnerFeedRun(
      id: id is int? ? id : this.id,
      partner: partner ?? this.partner,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt is _isc.UndefinedSentinel
          ? this.finishedAt
          : finishedAt,
      rows: rows ?? this.rows,
      kept: kept ?? this.kept,
      images: images ?? this.images,
      error: error is String? ? error : this.error,
    );
  }
}
