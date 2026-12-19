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

/// Counter-offer negotiated on top of an existing offer.
abstract class CounterOffer
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CounterOffer._({
    this.id,
    required this.offerId,
    required this.senderId,
    required this.proposedPricePerKg,
    required this.proposedQuantityKg,
    this.message,
    String? status,
    required this.createdAt,
  }) : status = status ?? 'pending';

  factory CounterOffer({
    int? id,
    required int offerId,
    required int senderId,
    required double proposedPricePerKg,
    required double proposedQuantityKg,
    String? message,
    String? status,
    required DateTime createdAt,
  }) = _CounterOfferImpl;

  factory CounterOffer.fromJson(Map<String, dynamic> jsonSerialization) {
    return CounterOffer(
      id: jsonSerialization['id'] as int?,
      offerId: jsonSerialization['offerId'] as int,
      senderId: jsonSerialization['senderId'] as int,
      proposedPricePerKg: (jsonSerialization['proposedPricePerKg'] as num)
          .toDouble(),
      proposedQuantityKg: (jsonSerialization['proposedQuantityKg'] as num)
          .toDouble(),
      message: jsonSerialization['message'] as String?,
      status: jsonSerialization['status'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = CounterOfferTable();

  static const db = CounterOfferRepository._();

  @override
  int? id;

  int offerId;

  int senderId;

  double proposedPricePerKg;

  double proposedQuantityKg;

  String? message;

  String status;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CounterOffer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CounterOffer copyWith({
    int? id,
    int? offerId,
    int? senderId,
    double? proposedPricePerKg,
    double? proposedQuantityKg,
    String? message,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CounterOffer',
      if (id != null) 'id': id,
      'offerId': offerId,
      'senderId': senderId,
      'proposedPricePerKg': proposedPricePerKg,
      'proposedQuantityKg': proposedQuantityKg,
      if (message != null) 'message': message,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CounterOffer',
      if (id != null) 'id': id,
      'offerId': offerId,
      'senderId': senderId,
      'proposedPricePerKg': proposedPricePerKg,
      'proposedQuantityKg': proposedQuantityKg,
      if (message != null) 'message': message,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  static CounterOfferInclude include() {
    return CounterOfferInclude._();
  }

  static CounterOfferIncludeList includeList({
    _is.WhereExpressionBuilder<CounterOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CounterOfferTable>? orderBy,
    _is.OrderByListBuilder<CounterOfferTable>? orderByList,
    CounterOfferInclude? include,
  }) {
    return CounterOfferIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CounterOffer.t),
      orderByList: orderByList?.call(CounterOffer.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CounterOfferImpl extends CounterOffer {
  _CounterOfferImpl({
    int? id,
    required int offerId,
    required int senderId,
    required double proposedPricePerKg,
    required double proposedQuantityKg,
    String? message,
    String? status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         offerId: offerId,
         senderId: senderId,
         proposedPricePerKg: proposedPricePerKg,
         proposedQuantityKg: proposedQuantityKg,
         message: message,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CounterOffer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CounterOffer copyWith({
    Object? id = _Undefined,
    int? offerId,
    int? senderId,
    double? proposedPricePerKg,
    double? proposedQuantityKg,
    Object? message = _Undefined,
    String? status,
    DateTime? createdAt,
  }) {
    return CounterOffer(
      id: id is int? ? id : this.id,
      offerId: offerId ?? this.offerId,
      senderId: senderId ?? this.senderId,
      proposedPricePerKg: proposedPricePerKg ?? this.proposedPricePerKg,
      proposedQuantityKg: proposedQuantityKg ?? this.proposedQuantityKg,
      message: message is String? ? message : this.message,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CounterOfferUpdateTable extends _is.UpdateTable<CounterOfferTable> {
  CounterOfferUpdateTable(super.table);

  _is.ColumnValue<int, int> offerId(int value) => _is.ColumnValue(
    table.offerId,
    value,
  );

  _is.ColumnValue<int, int> senderId(int value) => _is.ColumnValue(
    table.senderId,
    value,
  );

  _is.ColumnValue<double, double> proposedPricePerKg(double value) =>
      _is.ColumnValue(
        table.proposedPricePerKg,
        value,
      );

  _is.ColumnValue<double, double> proposedQuantityKg(double value) =>
      _is.ColumnValue(
        table.proposedQuantityKg,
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

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CounterOfferTable extends _is.Table<int?> {
  CounterOfferTable({super.tableRelation})
    : super(tableName: 'counter_offers') {
    updateTable = CounterOfferUpdateTable(this);
    offerId = _is.ColumnInt(
      'offerId',
      this,
    );
    senderId = _is.ColumnInt(
      'senderId',
      this,
    );
    proposedPricePerKg = _is.ColumnDouble(
      'proposedPricePerKg',
      this,
    );
    proposedQuantityKg = _is.ColumnDouble(
      'proposedQuantityKg',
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
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final CounterOfferUpdateTable updateTable;

  late final _is.ColumnInt offerId;

  late final _is.ColumnInt senderId;

  late final _is.ColumnDouble proposedPricePerKg;

  late final _is.ColumnDouble proposedQuantityKg;

  late final _is.ColumnString message;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    offerId,
    senderId,
    proposedPricePerKg,
    proposedQuantityKg,
    message,
    status,
    createdAt,
  ];
}

class CounterOfferInclude extends _is.IncludeObject {
  CounterOfferInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CounterOffer.t;
}

class CounterOfferIncludeList extends _is.IncludeList {
  CounterOfferIncludeList._({
    _is.WhereExpressionBuilder<CounterOfferTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CounterOffer.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CounterOffer.t;
}

class CounterOfferRepository {
  const CounterOfferRepository._();

  /// Returns a list of [CounterOffer]s matching the given query parameters.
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
  Future<List<CounterOffer>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CounterOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CounterOfferTable>? orderBy,
    _is.OrderByListBuilder<CounterOfferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CounterOffer>(
      where: where?.call(CounterOffer.t),
      orderBy: orderBy?.call(CounterOffer.t),
      orderByList: orderByList?.call(CounterOffer.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CounterOffer]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CounterOffer.t`.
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
  _ida.Stream<List<CounterOffer>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CounterOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CounterOfferTable>? orderBy,
    _is.OrderByListBuilder<CounterOfferTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CounterOffer>(
      where: where?.call(CounterOffer.t),
      orderBy: orderBy?.call(CounterOffer.t),
      orderByList: orderByList?.call(CounterOffer.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CounterOffer] matching the given query parameters.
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
  Future<CounterOffer?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CounterOfferTable>? where,
    int? offset,
    _is.OrderByBuilder<CounterOfferTable>? orderBy,
    _is.OrderByListBuilder<CounterOfferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CounterOffer>(
      where: where?.call(CounterOffer.t),
      orderBy: orderBy?.call(CounterOffer.t),
      orderByList: orderByList?.call(CounterOffer.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CounterOffer] by its [id] or null if no such row exists.
  Future<CounterOffer?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CounterOffer>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CounterOffer]s in the list and returns the inserted rows.
  ///
  /// The returned [CounterOffer]s will have their `id` fields set.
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
  Future<List<CounterOffer>> insert(
    _is.DatabaseSession session,
    List<CounterOffer> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CounterOffer>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CounterOffer] and returns the inserted row.
  ///
  /// The returned [CounterOffer] will have its `id` field set.
  Future<CounterOffer> insertRow(
    _is.DatabaseSession session,
    CounterOffer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CounterOffer>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CounterOffer]s in the list and returns the resulting rows.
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
  /// The returned [CounterOffer]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CounterOffer>> upsert(
    _is.DatabaseSession session,
    List<CounterOffer> rows, {
    required _is.ColumnSelections<CounterOfferTable> conflictColumns,
    _is.ColumnSelections<CounterOfferTable>? updateColumns,
    _is.WhereExpressionBuilder<CounterOfferTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CounterOffer>(
      rows,
      conflictColumns: conflictColumns(CounterOffer.t),
      updateColumns: updateColumns?.call(CounterOffer.t),
      updateWhere: updateWhere?.call(CounterOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CounterOffer] and returns the resulting row.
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
  /// The returned [CounterOffer] will have its `id` field set.
  Future<CounterOffer?> upsertRow(
    _is.DatabaseSession session,
    CounterOffer row, {
    required _is.ColumnSelections<CounterOfferTable> conflictColumns,
    _is.ColumnSelections<CounterOfferTable>? updateColumns,
    _is.WhereExpressionBuilder<CounterOfferTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CounterOffer>(
      row,
      conflictColumns: conflictColumns(CounterOffer.t),
      updateColumns: updateColumns?.call(CounterOffer.t),
      updateWhere: updateWhere?.call(CounterOffer.t),
      transaction: transaction,
    );
  }

  /// Updates all [CounterOffer]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CounterOffer>> update(
    _is.DatabaseSession session,
    List<CounterOffer> rows, {
    _is.ColumnSelections<CounterOfferTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CounterOffer>(
      rows,
      columns: columns?.call(CounterOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CounterOffer]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CounterOffer> updateRow(
    _is.DatabaseSession session,
    CounterOffer row, {
    _is.ColumnSelections<CounterOfferTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CounterOffer>(
      row,
      columns: columns?.call(CounterOffer.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CounterOffer] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CounterOffer?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CounterOfferUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CounterOffer>(
      id,
      columnValues: columnValues(CounterOffer.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CounterOffer]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CounterOffer>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CounterOfferUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CounterOfferTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CounterOfferTable>? orderBy,
    _is.OrderByListBuilder<CounterOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CounterOffer>(
      columnValues: columnValues(CounterOffer.t.updateTable),
      where: where(CounterOffer.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CounterOffer.t),
      orderByList: orderByList?.call(CounterOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CounterOffer]s in the list and returns the deleted rows.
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
  Future<List<CounterOffer>> delete(
    _is.DatabaseSession session,
    List<CounterOffer> rows, {
    _is.OrderByBuilder<CounterOfferTable>? orderBy,
    _is.OrderByListBuilder<CounterOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CounterOffer>(
      rows,
      orderBy: orderBy?.call(CounterOffer.t),
      orderByList: orderByList?.call(CounterOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CounterOffer].
  Future<CounterOffer> deleteRow(
    _is.DatabaseSession session,
    CounterOffer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CounterOffer>(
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
  Future<List<CounterOffer>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CounterOfferTable> where,
    _is.OrderByBuilder<CounterOfferTable>? orderBy,
    _is.OrderByListBuilder<CounterOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CounterOffer>(
      where: where(CounterOffer.t),
      orderBy: orderBy?.call(CounterOffer.t),
      orderByList: orderByList?.call(CounterOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CounterOfferTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CounterOffer>(
      where: where?.call(CounterOffer.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CounterOffer] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CounterOfferTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CounterOffer>(
      where: where(CounterOffer.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
