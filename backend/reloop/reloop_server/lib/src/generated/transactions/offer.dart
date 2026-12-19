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

/// Offer placed by a consumer or buyer against a material listing.
abstract class Offer implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Offer._({
    this.id,
    required this.materialId,
    required this.buyerId,
    required this.sellerId,
    required this.quantityKg,
    required this.offeredPricePerKg,
    required this.totalAmount,
    this.message,
    String? status,
    this.expiresAt,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? 'pending';

  factory Offer({
    int? id,
    required int materialId,
    required int buyerId,
    required int sellerId,
    required double quantityKg,
    required double offeredPricePerKg,
    required double totalAmount,
    String? message,
    String? status,
    DateTime? expiresAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _OfferImpl;

  factory Offer.fromJson(Map<String, dynamic> jsonSerialization) {
    return Offer(
      id: jsonSerialization['id'] as int?,
      materialId: jsonSerialization['materialId'] as int,
      buyerId: jsonSerialization['buyerId'] as int,
      sellerId: jsonSerialization['sellerId'] as int,
      quantityKg: (jsonSerialization['quantityKg'] as num).toDouble(),
      offeredPricePerKg: (jsonSerialization['offeredPricePerKg'] as num)
          .toDouble(),
      totalAmount: (jsonSerialization['totalAmount'] as num).toDouble(),
      message: jsonSerialization['message'] as String?,
      status: jsonSerialization['status'] as String?,
      expiresAt: jsonSerialization['expiresAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['expiresAt']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = OfferTable();

  static const db = OfferRepository._();

  @override
  int? id;

  int materialId;

  int buyerId;

  int sellerId;

  double quantityKg;

  double offeredPricePerKg;

  double totalAmount;

  String? message;

  String status;

  DateTime? expiresAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Offer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Offer copyWith({
    int? id,
    int? materialId,
    int? buyerId,
    int? sellerId,
    double? quantityKg,
    double? offeredPricePerKg,
    double? totalAmount,
    String? message,
    String? status,
    DateTime? expiresAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Offer',
      if (id != null) 'id': id,
      'materialId': materialId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      'quantityKg': quantityKg,
      'offeredPricePerKg': offeredPricePerKg,
      'totalAmount': totalAmount,
      if (message != null) 'message': message,
      'status': status,
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Offer',
      if (id != null) 'id': id,
      'materialId': materialId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      'quantityKg': quantityKg,
      'offeredPricePerKg': offeredPricePerKg,
      'totalAmount': totalAmount,
      if (message != null) 'message': message,
      'status': status,
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static OfferInclude include() {
    return OfferInclude._();
  }

  static OfferIncludeList includeList({
    _is.WhereExpressionBuilder<OfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OfferTable>? orderBy,
    _is.OrderByListBuilder<OfferTable>? orderByList,
    OfferInclude? include,
  }) {
    return OfferIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Offer.t),
      orderByList: orderByList?.call(Offer.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OfferImpl extends Offer {
  _OfferImpl({
    int? id,
    required int materialId,
    required int buyerId,
    required int sellerId,
    required double quantityKg,
    required double offeredPricePerKg,
    required double totalAmount,
    String? message,
    String? status,
    DateTime? expiresAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         materialId: materialId,
         buyerId: buyerId,
         sellerId: sellerId,
         quantityKg: quantityKg,
         offeredPricePerKg: offeredPricePerKg,
         totalAmount: totalAmount,
         message: message,
         status: status,
         expiresAt: expiresAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Offer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Offer copyWith({
    Object? id = _Undefined,
    int? materialId,
    int? buyerId,
    int? sellerId,
    double? quantityKg,
    double? offeredPricePerKg,
    double? totalAmount,
    Object? message = _Undefined,
    String? status,
    DateTime? expiresAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Offer(
      id: id is int? ? id : this.id,
      materialId: materialId ?? this.materialId,
      buyerId: buyerId ?? this.buyerId,
      sellerId: sellerId ?? this.sellerId,
      quantityKg: quantityKg ?? this.quantityKg,
      offeredPricePerKg: offeredPricePerKg ?? this.offeredPricePerKg,
      totalAmount: totalAmount ?? this.totalAmount,
      message: message is String? ? message : this.message,
      status: status ?? this.status,
      expiresAt: expiresAt is _is.UndefinedSentinel
          ? this.expiresAt
          : expiresAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class OfferUpdateTable extends _is.UpdateTable<OfferTable> {
  OfferUpdateTable(super.table);

  _is.ColumnValue<int, int> materialId(int value) => _is.ColumnValue(
    table.materialId,
    value,
  );

  _is.ColumnValue<int, int> buyerId(int value) => _is.ColumnValue(
    table.buyerId,
    value,
  );

  _is.ColumnValue<int, int> sellerId(int value) => _is.ColumnValue(
    table.sellerId,
    value,
  );

  _is.ColumnValue<double, double> quantityKg(double value) => _is.ColumnValue(
    table.quantityKg,
    value,
  );

  _is.ColumnValue<double, double> offeredPricePerKg(double value) =>
      _is.ColumnValue(
        table.offeredPricePerKg,
        value,
      );

  _is.ColumnValue<double, double> totalAmount(double value) => _is.ColumnValue(
    table.totalAmount,
    value,
  );

  _is.ColumnValue<String, String> message(String? value) => _is.ColumnValue(
    table.message,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime? value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class OfferTable extends _is.Table<int?> {
  OfferTable({super.tableRelation}) : super(tableName: 'offers') {
    updateTable = OfferUpdateTable(this);
    materialId = _is.ColumnInt(
      'materialId',
      this,
    );
    buyerId = _is.ColumnInt(
      'buyerId',
      this,
    );
    sellerId = _is.ColumnInt(
      'sellerId',
      this,
    );
    quantityKg = _is.ColumnDouble(
      'quantityKg',
      this,
    );
    offeredPricePerKg = _is.ColumnDouble(
      'offeredPricePerKg',
      this,
    );
    totalAmount = _is.ColumnDouble(
      'totalAmount',
      this,
    );
    message = _is.ColumnString(
      'message',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final OfferUpdateTable updateTable;

  late final _is.ColumnInt materialId;

  late final _is.ColumnInt buyerId;

  late final _is.ColumnInt sellerId;

  late final _is.ColumnDouble quantityKg;

  late final _is.ColumnDouble offeredPricePerKg;

  late final _is.ColumnDouble totalAmount;

  late final _is.ColumnString message;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    materialId,
    buyerId,
    sellerId,
    quantityKg,
    offeredPricePerKg,
    totalAmount,
    message,
    status,
    expiresAt,
    createdAt,
    updatedAt,
  ];
}

class OfferInclude extends _is.IncludeObject {
  OfferInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Offer.t;
}

class OfferIncludeList extends _is.IncludeList {
  OfferIncludeList._({
    _is.WhereExpressionBuilder<OfferTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Offer.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Offer.t;
}

class OfferRepository {
  const OfferRepository._();

  /// Returns a list of [Offer]s matching the given query parameters.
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
  Future<List<Offer>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OfferTable>? orderBy,
    _is.OrderByListBuilder<OfferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Offer>(
      where: where?.call(Offer.t),
      orderBy: orderBy?.call(Offer.t),
      orderByList: orderByList?.call(Offer.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Offer]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Offer.t`.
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
  _ida.Stream<List<Offer>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OfferTable>? orderBy,
    _is.OrderByListBuilder<OfferTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Offer>(
      where: where?.call(Offer.t),
      orderBy: orderBy?.call(Offer.t),
      orderByList: orderByList?.call(Offer.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Offer] matching the given query parameters.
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
  Future<Offer?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OfferTable>? where,
    int? offset,
    _is.OrderByBuilder<OfferTable>? orderBy,
    _is.OrderByListBuilder<OfferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Offer>(
      where: where?.call(Offer.t),
      orderBy: orderBy?.call(Offer.t),
      orderByList: orderByList?.call(Offer.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Offer] by its [id] or null if no such row exists.
  Future<Offer?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Offer>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Offer]s in the list and returns the inserted rows.
  ///
  /// The returned [Offer]s will have their `id` fields set.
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
  Future<List<Offer>> insert(
    _is.DatabaseSession session,
    List<Offer> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Offer>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Offer] and returns the inserted row.
  ///
  /// The returned [Offer] will have its `id` field set.
  Future<Offer> insertRow(
    _is.DatabaseSession session,
    Offer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Offer>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Offer]s in the list and returns the resulting rows.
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
  /// The returned [Offer]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Offer>> upsert(
    _is.DatabaseSession session,
    List<Offer> rows, {
    required _is.ColumnSelections<OfferTable> conflictColumns,
    _is.ColumnSelections<OfferTable>? updateColumns,
    _is.WhereExpressionBuilder<OfferTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Offer>(
      rows,
      conflictColumns: conflictColumns(Offer.t),
      updateColumns: updateColumns?.call(Offer.t),
      updateWhere: updateWhere?.call(Offer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Offer] and returns the resulting row.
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
  /// The returned [Offer] will have its `id` field set.
  Future<Offer?> upsertRow(
    _is.DatabaseSession session,
    Offer row, {
    required _is.ColumnSelections<OfferTable> conflictColumns,
    _is.ColumnSelections<OfferTable>? updateColumns,
    _is.WhereExpressionBuilder<OfferTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Offer>(
      row,
      conflictColumns: conflictColumns(Offer.t),
      updateColumns: updateColumns?.call(Offer.t),
      updateWhere: updateWhere?.call(Offer.t),
      transaction: transaction,
    );
  }

  /// Updates all [Offer]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Offer>> update(
    _is.DatabaseSession session,
    List<Offer> rows, {
    _is.ColumnSelections<OfferTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Offer>(
      rows,
      columns: columns?.call(Offer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Offer]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Offer> updateRow(
    _is.DatabaseSession session,
    Offer row, {
    _is.ColumnSelections<OfferTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Offer>(
      row,
      columns: columns?.call(Offer.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Offer] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Offer?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OfferUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Offer>(
      id,
      columnValues: columnValues(Offer.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Offer]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Offer>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OfferUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<OfferTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OfferTable>? orderBy,
    _is.OrderByListBuilder<OfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Offer>(
      columnValues: columnValues(Offer.t.updateTable),
      where: where(Offer.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Offer.t),
      orderByList: orderByList?.call(Offer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Offer]s in the list and returns the deleted rows.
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
  Future<List<Offer>> delete(
    _is.DatabaseSession session,
    List<Offer> rows, {
    _is.OrderByBuilder<OfferTable>? orderBy,
    _is.OrderByListBuilder<OfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Offer>(
      rows,
      orderBy: orderBy?.call(Offer.t),
      orderByList: orderByList?.call(Offer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Offer].
  Future<Offer> deleteRow(
    _is.DatabaseSession session,
    Offer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Offer>(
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
  Future<List<Offer>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OfferTable> where,
    _is.OrderByBuilder<OfferTable>? orderBy,
    _is.OrderByListBuilder<OfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Offer>(
      where: where(Offer.t),
      orderBy: orderBy?.call(Offer.t),
      orderByList: orderByList?.call(Offer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OfferTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Offer>(
      where: where?.call(Offer.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Offer] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OfferTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Offer>(
      where: where(Offer.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
