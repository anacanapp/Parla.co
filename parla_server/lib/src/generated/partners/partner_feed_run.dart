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

/// One import of a partner feed, for the admin panel. Counts only.
abstract class PartnerFeedRun
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      startedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['startedAt'],
      ),
      finishedAt: jsonSerialization['finishedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['finishedAt']),
      rows: jsonSerialization['rows'] as int,
      kept: jsonSerialization['kept'] as int,
      images: jsonSerialization['images'] as int,
      error: jsonSerialization['error'] as String?,
    );
  }

  static final t = PartnerFeedRunTable();

  static const db = PartnerFeedRunRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PartnerFeedRun]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PartnerFeedRun copyWith({
    int? id,
    String? partner,
    DateTime? startedAt,
    DateTime? finishedAt = const _is.$UndefinedDateTime(),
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

  static PartnerFeedRunInclude include() {
    return PartnerFeedRunInclude._();
  }

  static PartnerFeedRunIncludeList includeList({
    _is.WhereExpressionBuilder<PartnerFeedRunTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PartnerFeedRunTable>? orderBy,
    _is.OrderByListBuilder<PartnerFeedRunTable>? orderByList,
    PartnerFeedRunInclude? include,
  }) {
    return PartnerFeedRunIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PartnerFeedRun.t),
      orderByList: orderByList?.call(PartnerFeedRun.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
  @override
  PartnerFeedRun copyWith({
    Object? id = _Undefined,
    String? partner,
    DateTime? startedAt,
    DateTime? finishedAt = const _is.$UndefinedDateTime(),
    int? rows,
    int? kept,
    int? images,
    Object? error = _Undefined,
  }) {
    return PartnerFeedRun(
      id: id is int? ? id : this.id,
      partner: partner ?? this.partner,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt is _is.UndefinedSentinel
          ? this.finishedAt
          : finishedAt,
      rows: rows ?? this.rows,
      kept: kept ?? this.kept,
      images: images ?? this.images,
      error: error is String? ? error : this.error,
    );
  }
}

class PartnerFeedRunUpdateTable extends _is.UpdateTable<PartnerFeedRunTable> {
  PartnerFeedRunUpdateTable(super.table);

  _is.ColumnValue<String, String> partner(String value) => _is.ColumnValue(
    table.partner,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> finishedAt(DateTime? value) =>
      _is.ColumnValue(
        table.finishedAt,
        value,
      );

  _is.ColumnValue<int, int> rows(int value) => _is.ColumnValue(
    table.rows,
    value,
  );

  _is.ColumnValue<int, int> kept(int value) => _is.ColumnValue(
    table.kept,
    value,
  );

  _is.ColumnValue<int, int> images(int value) => _is.ColumnValue(
    table.images,
    value,
  );

  _is.ColumnValue<String, String> error(String? value) => _is.ColumnValue(
    table.error,
    value,
  );
}

class PartnerFeedRunTable extends _is.Table<int?> {
  PartnerFeedRunTable({super.tableRelation})
    : super(tableName: 'partner_feed_run') {
    updateTable = PartnerFeedRunUpdateTable(this);
    partner = _is.ColumnString(
      'partner',
      this,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
    );
    finishedAt = _is.ColumnDateTime(
      'finishedAt',
      this,
    );
    rows = _is.ColumnInt(
      'rows',
      this,
    );
    kept = _is.ColumnInt(
      'kept',
      this,
    );
    images = _is.ColumnInt(
      'images',
      this,
    );
    error = _is.ColumnString(
      'error',
      this,
    );
  }

  late final PartnerFeedRunUpdateTable updateTable;

  late final _is.ColumnString partner;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime finishedAt;

  /// Rows read from the feed.
  late final _is.ColumnInt rows;

  /// Beauty rows kept.
  late final _is.ColumnInt kept;

  /// Pictures cleaned in this run.
  late final _is.ColumnInt images;

  /// A short error code when the run failed (never the feed's URL).
  late final _is.ColumnString error;

  @override
  List<_is.Column> get columns => [
    id,
    partner,
    startedAt,
    finishedAt,
    rows,
    kept,
    images,
    error,
  ];
}

class PartnerFeedRunInclude extends _is.IncludeObject {
  PartnerFeedRunInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PartnerFeedRun.t;
}

class PartnerFeedRunIncludeList extends _is.IncludeList {
  PartnerFeedRunIncludeList._({
    _is.WhereExpressionBuilder<PartnerFeedRunTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PartnerFeedRun.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PartnerFeedRun.t;
}

class PartnerFeedRunRepository {
  const PartnerFeedRunRepository._();

  /// Returns a list of [PartnerFeedRun]s matching the given query parameters.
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
  Future<List<PartnerFeedRun>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PartnerFeedRunTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PartnerFeedRunTable>? orderBy,
    _is.OrderByListBuilder<PartnerFeedRunTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PartnerFeedRun>(
      where: where?.call(PartnerFeedRun.t),
      orderBy: orderBy?.call(PartnerFeedRun.t),
      orderByList: orderByList?.call(PartnerFeedRun.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PartnerFeedRun]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PartnerFeedRun.t`.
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
  _ida.Stream<List<PartnerFeedRun>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PartnerFeedRunTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PartnerFeedRunTable>? orderBy,
    _is.OrderByListBuilder<PartnerFeedRunTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PartnerFeedRun>(
      where: where?.call(PartnerFeedRun.t),
      orderBy: orderBy?.call(PartnerFeedRun.t),
      orderByList: orderByList?.call(PartnerFeedRun.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PartnerFeedRun] matching the given query parameters.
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
  Future<PartnerFeedRun?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PartnerFeedRunTable>? where,
    int? offset,
    _is.OrderByBuilder<PartnerFeedRunTable>? orderBy,
    _is.OrderByListBuilder<PartnerFeedRunTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PartnerFeedRun>(
      where: where?.call(PartnerFeedRun.t),
      orderBy: orderBy?.call(PartnerFeedRun.t),
      orderByList: orderByList?.call(PartnerFeedRun.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PartnerFeedRun] by its [id] or null if no such row exists.
  Future<PartnerFeedRun?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PartnerFeedRun>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PartnerFeedRun]s in the list and returns the inserted rows.
  ///
  /// The returned [PartnerFeedRun]s will have their `id` fields set.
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
  Future<List<PartnerFeedRun>> insert(
    _is.DatabaseSession session,
    List<PartnerFeedRun> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PartnerFeedRun>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PartnerFeedRun] and returns the inserted row.
  ///
  /// The returned [PartnerFeedRun] will have its `id` field set.
  Future<PartnerFeedRun> insertRow(
    _is.DatabaseSession session,
    PartnerFeedRun row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PartnerFeedRun>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PartnerFeedRun]s in the list and returns the resulting rows.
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
  /// The returned [PartnerFeedRun]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PartnerFeedRun>> upsert(
    _is.DatabaseSession session,
    List<PartnerFeedRun> rows, {
    required _is.ColumnSelections<PartnerFeedRunTable> conflictColumns,
    _is.ColumnSelections<PartnerFeedRunTable>? updateColumns,
    _is.WhereExpressionBuilder<PartnerFeedRunTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PartnerFeedRun>(
      rows,
      conflictColumns: conflictColumns(PartnerFeedRun.t),
      updateColumns: updateColumns?.call(PartnerFeedRun.t),
      updateWhere: updateWhere?.call(PartnerFeedRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PartnerFeedRun] and returns the resulting row.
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
  /// The returned [PartnerFeedRun] will have its `id` field set.
  Future<PartnerFeedRun?> upsertRow(
    _is.DatabaseSession session,
    PartnerFeedRun row, {
    required _is.ColumnSelections<PartnerFeedRunTable> conflictColumns,
    _is.ColumnSelections<PartnerFeedRunTable>? updateColumns,
    _is.WhereExpressionBuilder<PartnerFeedRunTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PartnerFeedRun>(
      row,
      conflictColumns: conflictColumns(PartnerFeedRun.t),
      updateColumns: updateColumns?.call(PartnerFeedRun.t),
      updateWhere: updateWhere?.call(PartnerFeedRun.t),
      transaction: transaction,
    );
  }

  /// Updates all [PartnerFeedRun]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PartnerFeedRun>> update(
    _is.DatabaseSession session,
    List<PartnerFeedRun> rows, {
    _is.ColumnSelections<PartnerFeedRunTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PartnerFeedRun>(
      rows,
      columns: columns?.call(PartnerFeedRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PartnerFeedRun]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PartnerFeedRun> updateRow(
    _is.DatabaseSession session,
    PartnerFeedRun row, {
    _is.ColumnSelections<PartnerFeedRunTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PartnerFeedRun>(
      row,
      columns: columns?.call(PartnerFeedRun.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PartnerFeedRun] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PartnerFeedRun?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PartnerFeedRunUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PartnerFeedRun>(
      id,
      columnValues: columnValues(PartnerFeedRun.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PartnerFeedRun]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PartnerFeedRun>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PartnerFeedRunUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PartnerFeedRunTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PartnerFeedRunTable>? orderBy,
    _is.OrderByListBuilder<PartnerFeedRunTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PartnerFeedRun>(
      columnValues: columnValues(PartnerFeedRun.t.updateTable),
      where: where(PartnerFeedRun.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PartnerFeedRun.t),
      orderByList: orderByList?.call(PartnerFeedRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PartnerFeedRun]s in the list and returns the deleted rows.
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
  Future<List<PartnerFeedRun>> delete(
    _is.DatabaseSession session,
    List<PartnerFeedRun> rows, {
    _is.OrderByBuilder<PartnerFeedRunTable>? orderBy,
    _is.OrderByListBuilder<PartnerFeedRunTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PartnerFeedRun>(
      rows,
      orderBy: orderBy?.call(PartnerFeedRun.t),
      orderByList: orderByList?.call(PartnerFeedRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PartnerFeedRun].
  Future<PartnerFeedRun> deleteRow(
    _is.DatabaseSession session,
    PartnerFeedRun row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PartnerFeedRun>(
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
  Future<List<PartnerFeedRun>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PartnerFeedRunTable> where,
    _is.OrderByBuilder<PartnerFeedRunTable>? orderBy,
    _is.OrderByListBuilder<PartnerFeedRunTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PartnerFeedRun>(
      where: where(PartnerFeedRun.t),
      orderBy: orderBy?.call(PartnerFeedRun.t),
      orderByList: orderByList?.call(PartnerFeedRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PartnerFeedRunTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PartnerFeedRun>(
      where: where?.call(PartnerFeedRun.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PartnerFeedRun] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PartnerFeedRunTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PartnerFeedRun>(
      where: where(PartnerFeedRun.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
