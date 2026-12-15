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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

/// An expert's approval of a partner feed brand or category. A product is
/// shown only when both its brand and its category are approved; the
/// category's approval says which "Sənə özəl" area it belongs to.
abstract class PartnerApproval
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue approvedBy,
    required DateTime approvedAt,
  }) = _PartnerApprovalImpl;

  factory PartnerApproval.fromJson(Map<String, dynamic> jsonSerialization) {
    return PartnerApproval(
      id: jsonSerialization['id'] as int?,
      partner: jsonSerialization['partner'] as String,
      kind: jsonSerialization['kind'] as String,
      value: jsonSerialization['value'] as String,
      section: jsonSerialization['section'] as String?,
      approvedBy: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['approvedBy'],
      ),
      approvedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['approvedAt'],
      ),
    );
  }

  static final t = PartnerApprovalTable();

  static const db = PartnerApprovalRepository._();

  @override
  int? id;

  String partner;

  /// `brand` or `category`.
  String kind;

  /// The brand or category key (lower-cased).
  String value;

  /// For a category: face, makeup, body, hands_feet or hair.
  String? section;

  _is.UuidValue approvedBy;

  DateTime approvedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PartnerApproval]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PartnerApproval copyWith({
    int? id,
    String? partner,
    String? kind,
    String? value,
    String? section,
    _is.UuidValue? approvedBy,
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

  static PartnerApprovalInclude include() {
    return PartnerApprovalInclude._();
  }

  static PartnerApprovalIncludeList includeList({
    _is.WhereExpressionBuilder<PartnerApprovalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PartnerApprovalTable>? orderBy,
    _is.OrderByListBuilder<PartnerApprovalTable>? orderByList,
    PartnerApprovalInclude? include,
  }) {
    return PartnerApprovalIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PartnerApproval.t),
      orderByList: orderByList?.call(PartnerApproval.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
    required _is.UuidValue approvedBy,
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
  @_is.useResult
  @override
  PartnerApproval copyWith({
    Object? id = _Undefined,
    String? partner,
    String? kind,
    String? value,
    Object? section = _Undefined,
    _is.UuidValue? approvedBy,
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

class PartnerApprovalUpdateTable extends _is.UpdateTable<PartnerApprovalTable> {
  PartnerApprovalUpdateTable(super.table);

  _is.ColumnValue<String, String> partner(String value) => _is.ColumnValue(
    table.partner,
    value,
  );

  _is.ColumnValue<String, String> kind(String value) => _is.ColumnValue(
    table.kind,
    value,
  );

  _is.ColumnValue<String, String> value(String value) => _is.ColumnValue(
    table.value,
    value,
  );

  _is.ColumnValue<String, String> section(String? value) => _is.ColumnValue(
    table.section,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> approvedBy(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.approvedBy,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> approvedAt(DateTime value) =>
      _is.ColumnValue(
        table.approvedAt,
        value,
      );
}

class PartnerApprovalTable extends _is.Table<int?> {
  PartnerApprovalTable({super.tableRelation})
    : super(tableName: 'partner_approval') {
    updateTable = PartnerApprovalUpdateTable(this);
    partner = _is.ColumnString(
      'partner',
      this,
    );
    kind = _is.ColumnString(
      'kind',
      this,
    );
    value = _is.ColumnString(
      'value',
      this,
    );
    section = _is.ColumnString(
      'section',
      this,
    );
    approvedBy = _is.ColumnUuid(
      'approvedBy',
      this,
    );
    approvedAt = _is.ColumnDateTime(
      'approvedAt',
      this,
    );
  }

  late final PartnerApprovalUpdateTable updateTable;

  late final _is.ColumnString partner;

  /// `brand` or `category`.
  late final _is.ColumnString kind;

  /// The brand or category key (lower-cased).
  late final _is.ColumnString value;

  /// For a category: face, makeup, body, hands_feet or hair.
  late final _is.ColumnString section;

  late final _is.ColumnUuid approvedBy;

  late final _is.ColumnDateTime approvedAt;

  @override
  List<_is.Column> get columns => [
    id,
    partner,
    kind,
    value,
    section,
    approvedBy,
    approvedAt,
  ];
}

class PartnerApprovalInclude extends _is.IncludeObject {
  PartnerApprovalInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PartnerApproval.t;
}

class PartnerApprovalIncludeList extends _is.IncludeList {
  PartnerApprovalIncludeList._({
    _is.WhereExpressionBuilder<PartnerApprovalTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PartnerApproval.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PartnerApproval.t;
}

class PartnerApprovalRepository {
  const PartnerApprovalRepository._();

  /// Returns a list of [PartnerApproval]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<PartnerApproval>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PartnerApprovalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PartnerApprovalTable>? orderBy,
    _is.OrderByListBuilder<PartnerApprovalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PartnerApproval>(
      where: where?.call(PartnerApproval.t),
      orderBy: orderBy?.call(PartnerApproval.t),
      orderByList: orderByList?.call(PartnerApproval.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PartnerApproval]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `PartnerApproval.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<PartnerApproval>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PartnerApprovalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PartnerApprovalTable>? orderBy,
    _is.OrderByListBuilder<PartnerApprovalTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PartnerApproval>(
      where: where?.call(PartnerApproval.t),
      orderBy: orderBy?.call(PartnerApproval.t),
      orderByList: orderByList?.call(PartnerApproval.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PartnerApproval] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<PartnerApproval?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PartnerApprovalTable>? where,
    int? offset,
    _is.OrderByBuilder<PartnerApprovalTable>? orderBy,
    _is.OrderByListBuilder<PartnerApprovalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PartnerApproval>(
      where: where?.call(PartnerApproval.t),
      orderBy: orderBy?.call(PartnerApproval.t),
      orderByList: orderByList?.call(PartnerApproval.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PartnerApproval] by its [id] or null if no such row exists.
  Future<PartnerApproval?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PartnerApproval>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PartnerApproval]s in the list and returns the inserted rows.
  ///
  /// The returned [PartnerApproval]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PartnerApproval>> insert(
    _is.DatabaseSession session,
    List<PartnerApproval> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PartnerApproval>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PartnerApproval] and returns the inserted row.
  ///
  /// The returned [PartnerApproval] will have its `id` field set.
  Future<PartnerApproval> insertRow(
    _is.DatabaseSession session,
    PartnerApproval row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PartnerApproval>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PartnerApproval]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [PartnerApproval]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PartnerApproval>> upsert(
    _is.DatabaseSession session,
    List<PartnerApproval> rows, {
    required _is.ColumnSelections<PartnerApprovalTable> conflictColumns,
    _is.ColumnSelections<PartnerApprovalTable>? updateColumns,
    _is.WhereExpressionBuilder<PartnerApprovalTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PartnerApproval>(
      rows,
      conflictColumns: conflictColumns(PartnerApproval.t),
      updateColumns: updateColumns?.call(PartnerApproval.t),
      updateWhere: updateWhere?.call(PartnerApproval.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PartnerApproval] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [PartnerApproval] will have its `id` field set.
  Future<PartnerApproval?> upsertRow(
    _is.DatabaseSession session,
    PartnerApproval row, {
    required _is.ColumnSelections<PartnerApprovalTable> conflictColumns,
    _is.ColumnSelections<PartnerApprovalTable>? updateColumns,
    _is.WhereExpressionBuilder<PartnerApprovalTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PartnerApproval>(
      row,
      conflictColumns: conflictColumns(PartnerApproval.t),
      updateColumns: updateColumns?.call(PartnerApproval.t),
      updateWhere: updateWhere?.call(PartnerApproval.t),
      transaction: transaction,
    );
  }

  /// Updates all [PartnerApproval]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PartnerApproval>> update(
    _is.DatabaseSession session,
    List<PartnerApproval> rows, {
    _is.ColumnSelections<PartnerApprovalTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PartnerApproval>(
      rows,
      columns: columns?.call(PartnerApproval.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PartnerApproval]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PartnerApproval> updateRow(
    _is.DatabaseSession session,
    PartnerApproval row, {
    _is.ColumnSelections<PartnerApprovalTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PartnerApproval>(
      row,
      columns: columns?.call(PartnerApproval.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PartnerApproval] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PartnerApproval?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PartnerApprovalUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PartnerApproval>(
      id,
      columnValues: columnValues(PartnerApproval.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PartnerApproval]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PartnerApproval>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PartnerApprovalUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<PartnerApprovalTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PartnerApprovalTable>? orderBy,
    _is.OrderByListBuilder<PartnerApprovalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PartnerApproval>(
      columnValues: columnValues(PartnerApproval.t.updateTable),
      where: where(PartnerApproval.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PartnerApproval.t),
      orderByList: orderByList?.call(PartnerApproval.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PartnerApproval]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PartnerApproval>> delete(
    _is.DatabaseSession session,
    List<PartnerApproval> rows, {
    _is.OrderByBuilder<PartnerApprovalTable>? orderBy,
    _is.OrderByListBuilder<PartnerApprovalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PartnerApproval>(
      rows,
      orderBy: orderBy?.call(PartnerApproval.t),
      orderByList: orderByList?.call(PartnerApproval.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PartnerApproval].
  Future<PartnerApproval> deleteRow(
    _is.DatabaseSession session,
    PartnerApproval row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PartnerApproval>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PartnerApproval>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PartnerApprovalTable> where,
    _is.OrderByBuilder<PartnerApprovalTable>? orderBy,
    _is.OrderByListBuilder<PartnerApprovalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PartnerApproval>(
      where: where(PartnerApproval.t),
      orderBy: orderBy?.call(PartnerApproval.t),
      orderByList: orderByList?.call(PartnerApproval.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PartnerApprovalTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PartnerApproval>(
      where: where?.call(PartnerApproval.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PartnerApproval] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PartnerApprovalTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PartnerApproval>(
      where: where(PartnerApproval.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
