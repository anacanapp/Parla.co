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

/// A product from a partner shop's feed (affiliate, e.g. Trendyol through
/// AWIN). Public shop data only: nothing about any user. Shown in
/// "Sənə özəl" when its brand and category are approved by an expert
/// (`partner_approval`) and it has a cleaned picture.
abstract class PartnerProduct
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      inStock: _is.BoolJsonExtension.fromJson(jsonSerialization['inStock']),
      seenAt: _is.DateTimeJsonExtension.fromJson(jsonSerialization['seenAt']),
    );
  }

  static final t = PartnerProductTable();

  static const db = PartnerProductRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PartnerProduct]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static PartnerProductInclude include() {
    return PartnerProductInclude._();
  }

  static PartnerProductIncludeList includeList({
    _is.WhereExpressionBuilder<PartnerProductTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PartnerProductTable>? orderBy,
    _is.OrderByListBuilder<PartnerProductTable>? orderByList,
    PartnerProductInclude? include,
  }) {
    return PartnerProductIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PartnerProduct.t),
      orderByList: orderByList?.call(PartnerProduct.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class PartnerProductUpdateTable extends _is.UpdateTable<PartnerProductTable> {
  PartnerProductUpdateTable(super.table);

  _is.ColumnValue<String, String> partner(String value) => _is.ColumnValue(
    table.partner,
    value,
  );

  _is.ColumnValue<String, String> externalId(String value) => _is.ColumnValue(
    table.externalId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> brand(String value) => _is.ColumnValue(
    table.brand,
    value,
  );

  _is.ColumnValue<String, String> brandKey(String value) => _is.ColumnValue(
    table.brandKey,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> categoryKey(String value) => _is.ColumnValue(
    table.categoryKey,
    value,
  );

  _is.ColumnValue<String, String> price(String value) => _is.ColumnValue(
    table.price,
    value,
  );

  _is.ColumnValue<String, String> currency(String value) => _is.ColumnValue(
    table.currency,
    value,
  );

  _is.ColumnValue<String, String> url(String value) => _is.ColumnValue(
    table.url,
    value,
  );

  _is.ColumnValue<String, String> imageSource(String value) => _is.ColumnValue(
    table.imageSource,
    value,
  );

  _is.ColumnValue<String, String> imageId(String? value) => _is.ColumnValue(
    table.imageId,
    value,
  );

  _is.ColumnValue<bool, bool> inStock(bool value) => _is.ColumnValue(
    table.inStock,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> seenAt(DateTime value) => _is.ColumnValue(
    table.seenAt,
    value,
  );
}

class PartnerProductTable extends _is.Table<int?> {
  PartnerProductTable({super.tableRelation})
    : super(tableName: 'partner_product') {
    updateTable = PartnerProductUpdateTable(this);
    partner = _is.ColumnString(
      'partner',
      this,
    );
    externalId = _is.ColumnString(
      'externalId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    brand = _is.ColumnString(
      'brand',
      this,
    );
    brandKey = _is.ColumnString(
      'brandKey',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    categoryKey = _is.ColumnString(
      'categoryKey',
      this,
    );
    price = _is.ColumnString(
      'price',
      this,
    );
    currency = _is.ColumnString(
      'currency',
      this,
    );
    url = _is.ColumnString(
      'url',
      this,
    );
    imageSource = _is.ColumnString(
      'imageSource',
      this,
    );
    imageId = _is.ColumnString(
      'imageId',
      this,
    );
    inStock = _is.ColumnBool(
      'inStock',
      this,
    );
    seenAt = _is.ColumnDateTime(
      'seenAt',
      this,
    );
  }

  late final PartnerProductUpdateTable updateTable;

  /// `trendyol` (PartnerFeed.partners).
  late final _is.ColumnString partner;

  /// The product's id in the feed.
  late final _is.ColumnString externalId;

  /// The product's name in the feed.
  late final _is.ColumnString title;

  late final _is.ColumnString brand;

  /// [brand] lower-cased and trimmed, for approvals.
  late final _is.ColumnString brandKey;

  /// The feed's category path, as written there.
  late final _is.ColumnString category;

  /// [category] lower-cased and trimmed, for approvals.
  late final _is.ColumnString categoryKey;

  /// Price as written for people, e.g. "24.90".
  late final _is.ColumnString price;

  /// ISO currency code, e.g. AZN.
  late final _is.ColumnString currency;

  /// The partner's tracked link (https).
  late final _is.ColumnString url;

  /// Where the feed's picture is; downloaded and re-encoded once.
  late final _is.ColumnString imageSource;

  /// Media id of the cleaned copy (`partner/<hash>`), or null.
  late final _is.ColumnString imageId;

  late final _is.ColumnBool inStock;

  /// When the last import saw it.
  late final _is.ColumnDateTime seenAt;

  @override
  List<_is.Column> get columns => [
    id,
    partner,
    externalId,
    title,
    brand,
    brandKey,
    category,
    categoryKey,
    price,
    currency,
    url,
    imageSource,
    imageId,
    inStock,
    seenAt,
  ];
}

class PartnerProductInclude extends _is.IncludeObject {
  PartnerProductInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PartnerProduct.t;
}

class PartnerProductIncludeList extends _is.IncludeList {
  PartnerProductIncludeList._({
    _is.WhereExpressionBuilder<PartnerProductTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PartnerProduct.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PartnerProduct.t;
}

class PartnerProductRepository {
  const PartnerProductRepository._();

  /// Returns a list of [PartnerProduct]s matching the given query parameters.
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
  Future<List<PartnerProduct>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PartnerProductTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PartnerProductTable>? orderBy,
    _is.OrderByListBuilder<PartnerProductTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PartnerProduct>(
      where: where?.call(PartnerProduct.t),
      orderBy: orderBy?.call(PartnerProduct.t),
      orderByList: orderByList?.call(PartnerProduct.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PartnerProduct]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PartnerProduct.t`.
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
  _ida.Stream<List<PartnerProduct>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PartnerProductTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PartnerProductTable>? orderBy,
    _is.OrderByListBuilder<PartnerProductTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PartnerProduct>(
      where: where?.call(PartnerProduct.t),
      orderBy: orderBy?.call(PartnerProduct.t),
      orderByList: orderByList?.call(PartnerProduct.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PartnerProduct] matching the given query parameters.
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
  Future<PartnerProduct?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PartnerProductTable>? where,
    int? offset,
    _is.OrderByBuilder<PartnerProductTable>? orderBy,
    _is.OrderByListBuilder<PartnerProductTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PartnerProduct>(
      where: where?.call(PartnerProduct.t),
      orderBy: orderBy?.call(PartnerProduct.t),
      orderByList: orderByList?.call(PartnerProduct.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PartnerProduct] by its [id] or null if no such row exists.
  Future<PartnerProduct?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PartnerProduct>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PartnerProduct]s in the list and returns the inserted rows.
  ///
  /// The returned [PartnerProduct]s will have their `id` fields set.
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
  Future<List<PartnerProduct>> insert(
    _is.DatabaseSession session,
    List<PartnerProduct> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PartnerProduct>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PartnerProduct] and returns the inserted row.
  ///
  /// The returned [PartnerProduct] will have its `id` field set.
  Future<PartnerProduct> insertRow(
    _is.DatabaseSession session,
    PartnerProduct row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PartnerProduct>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PartnerProduct]s in the list and returns the resulting rows.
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
  /// The returned [PartnerProduct]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PartnerProduct>> upsert(
    _is.DatabaseSession session,
    List<PartnerProduct> rows, {
    required _is.ColumnSelections<PartnerProductTable> conflictColumns,
    _is.ColumnSelections<PartnerProductTable>? updateColumns,
    _is.WhereExpressionBuilder<PartnerProductTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PartnerProduct>(
      rows,
      conflictColumns: conflictColumns(PartnerProduct.t),
      updateColumns: updateColumns?.call(PartnerProduct.t),
      updateWhere: updateWhere?.call(PartnerProduct.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PartnerProduct] and returns the resulting row.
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
  /// The returned [PartnerProduct] will have its `id` field set.
  Future<PartnerProduct?> upsertRow(
    _is.DatabaseSession session,
    PartnerProduct row, {
    required _is.ColumnSelections<PartnerProductTable> conflictColumns,
    _is.ColumnSelections<PartnerProductTable>? updateColumns,
    _is.WhereExpressionBuilder<PartnerProductTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PartnerProduct>(
      row,
      conflictColumns: conflictColumns(PartnerProduct.t),
      updateColumns: updateColumns?.call(PartnerProduct.t),
      updateWhere: updateWhere?.call(PartnerProduct.t),
      transaction: transaction,
    );
  }

  /// Updates all [PartnerProduct]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PartnerProduct>> update(
    _is.DatabaseSession session,
    List<PartnerProduct> rows, {
    _is.ColumnSelections<PartnerProductTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PartnerProduct>(
      rows,
      columns: columns?.call(PartnerProduct.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PartnerProduct]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PartnerProduct> updateRow(
    _is.DatabaseSession session,
    PartnerProduct row, {
    _is.ColumnSelections<PartnerProductTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PartnerProduct>(
      row,
      columns: columns?.call(PartnerProduct.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PartnerProduct] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PartnerProduct?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PartnerProductUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PartnerProduct>(
      id,
      columnValues: columnValues(PartnerProduct.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PartnerProduct]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PartnerProduct>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PartnerProductUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PartnerProductTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PartnerProductTable>? orderBy,
    _is.OrderByListBuilder<PartnerProductTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PartnerProduct>(
      columnValues: columnValues(PartnerProduct.t.updateTable),
      where: where(PartnerProduct.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PartnerProduct.t),
      orderByList: orderByList?.call(PartnerProduct.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PartnerProduct]s in the list and returns the deleted rows.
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
  Future<List<PartnerProduct>> delete(
    _is.DatabaseSession session,
    List<PartnerProduct> rows, {
    _is.OrderByBuilder<PartnerProductTable>? orderBy,
    _is.OrderByListBuilder<PartnerProductTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PartnerProduct>(
      rows,
      orderBy: orderBy?.call(PartnerProduct.t),
      orderByList: orderByList?.call(PartnerProduct.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PartnerProduct].
  Future<PartnerProduct> deleteRow(
    _is.DatabaseSession session,
    PartnerProduct row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PartnerProduct>(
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
  Future<List<PartnerProduct>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PartnerProductTable> where,
    _is.OrderByBuilder<PartnerProductTable>? orderBy,
    _is.OrderByListBuilder<PartnerProductTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PartnerProduct>(
      where: where(PartnerProduct.t),
      orderBy: orderBy?.call(PartnerProduct.t),
      orderByList: orderByList?.call(PartnerProduct.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PartnerProductTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PartnerProduct>(
      where: where?.call(PartnerProduct.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PartnerProduct] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PartnerProductTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PartnerProduct>(
      where: where(PartnerProduct.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
