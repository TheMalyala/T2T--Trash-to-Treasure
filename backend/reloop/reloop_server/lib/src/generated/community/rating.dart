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

/// Numeric rating given after a transaction, collection, or service.
abstract class Rating implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Rating._({
    this.id,
    required this.raterId,
    required this.targetUserId,
    this.transactionId,
    this.collectionRequestId,
    required this.score,
    required this.createdAt,
  });

  factory Rating({
    int? id,
    required int raterId,
    required int targetUserId,
    int? transactionId,
    int? collectionRequestId,
    required int score,
    required DateTime createdAt,
  }) = _RatingImpl;

  factory Rating.fromJson(Map<String, dynamic> jsonSerialization) {
    return Rating(
      id: jsonSerialization['id'] as int?,
      raterId: jsonSerialization['raterId'] as int,
      targetUserId: jsonSerialization['targetUserId'] as int,
      transactionId: jsonSerialization['transactionId'] as int?,
      collectionRequestId: jsonSerialization['collectionRequestId'] as int?,
      score: jsonSerialization['score'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RatingTable();

  static const db = RatingRepository._();

  @override
  int? id;

  int raterId;

  int targetUserId;

  int? transactionId;

  int? collectionRequestId;

  int score;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Rating]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Rating copyWith({
    int? id,
    int? raterId,
    int? targetUserId,
    int? transactionId,
    int? collectionRequestId,
    int? score,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Rating',
      if (id != null) 'id': id,
      'raterId': raterId,
      'targetUserId': targetUserId,
      if (transactionId != null) 'transactionId': transactionId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'score': score,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Rating',
      if (id != null) 'id': id,
      'raterId': raterId,
      'targetUserId': targetUserId,
      if (transactionId != null) 'transactionId': transactionId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'score': score,
      'createdAt': createdAt.toJson(),
    };
  }

  static RatingInclude include() {
    return RatingInclude._();
  }

  static RatingIncludeList includeList({
    _is.WhereExpressionBuilder<RatingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RatingTable>? orderBy,
    _is.OrderByListBuilder<RatingTable>? orderByList,
    RatingInclude? include,
  }) {
    return RatingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Rating.t),
      orderByList: orderByList?.call(Rating.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RatingImpl extends Rating {
  _RatingImpl({
    int? id,
    required int raterId,
    required int targetUserId,
    int? transactionId,
    int? collectionRequestId,
    required int score,
    required DateTime createdAt,
  }) : super._(
         id: id,
         raterId: raterId,
         targetUserId: targetUserId,
         transactionId: transactionId,
         collectionRequestId: collectionRequestId,
         score: score,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Rating]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Rating copyWith({
    Object? id = _Undefined,
    int? raterId,
    int? targetUserId,
    Object? transactionId = _Undefined,
    Object? collectionRequestId = _Undefined,
    int? score,
    DateTime? createdAt,
  }) {
    return Rating(
      id: id is int? ? id : this.id,
      raterId: raterId ?? this.raterId,
      targetUserId: targetUserId ?? this.targetUserId,
      transactionId: transactionId is int? ? transactionId : this.transactionId,
      collectionRequestId: collectionRequestId is int?
          ? collectionRequestId
          : this.collectionRequestId,
      score: score ?? this.score,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RatingUpdateTable extends _is.UpdateTable<RatingTable> {
  RatingUpdateTable(super.table);

  _is.ColumnValue<int, int> raterId(int value) => _is.ColumnValue(
    table.raterId,
    value,
  );

  _is.ColumnValue<int, int> targetUserId(int value) => _is.ColumnValue(
    table.targetUserId,
    value,
  );

  _is.ColumnValue<int, int> transactionId(int? value) => _is.ColumnValue(
    table.transactionId,
    value,
  );

  _is.ColumnValue<int, int> collectionRequestId(int? value) => _is.ColumnValue(
    table.collectionRequestId,
    value,
  );

  _is.ColumnValue<int, int> score(int value) => _is.ColumnValue(
    table.score,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RatingTable extends _is.Table<int?> {
  RatingTable({super.tableRelation}) : super(tableName: 'ratings') {
    updateTable = RatingUpdateTable(this);
    raterId = _is.ColumnInt(
      'raterId',
      this,
    );
    targetUserId = _is.ColumnInt(
      'targetUserId',
      this,
    );
    transactionId = _is.ColumnInt(
      'transactionId',
      this,
    );
    collectionRequestId = _is.ColumnInt(
      'collectionRequestId',
      this,
    );
    score = _is.ColumnInt(
      'score',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RatingUpdateTable updateTable;

  late final _is.ColumnInt raterId;

  late final _is.ColumnInt targetUserId;

  late final _is.ColumnInt transactionId;

  late final _is.ColumnInt collectionRequestId;

  late final _is.ColumnInt score;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    raterId,
    targetUserId,
    transactionId,
    collectionRequestId,
    score,
    createdAt,
  ];
}

class RatingInclude extends _is.IncludeObject {
  RatingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Rating.t;
}

class RatingIncludeList extends _is.IncludeList {
  RatingIncludeList._({
    _is.WhereExpressionBuilder<RatingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Rating.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Rating.t;
}

class RatingRepository {
  const RatingRepository._();

  /// Returns a list of [Rating]s matching the given query parameters.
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
  Future<List<Rating>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RatingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RatingTable>? orderBy,
    _is.OrderByListBuilder<RatingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Rating>(
      where: where?.call(Rating.t),
      orderBy: orderBy?.call(Rating.t),
      orderByList: orderByList?.call(Rating.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Rating]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Rating.t`.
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
  _ida.Stream<List<Rating>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RatingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RatingTable>? orderBy,
    _is.OrderByListBuilder<RatingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Rating>(
      where: where?.call(Rating.t),
      orderBy: orderBy?.call(Rating.t),
      orderByList: orderByList?.call(Rating.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Rating] matching the given query parameters.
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
  Future<Rating?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RatingTable>? where,
    int? offset,
    _is.OrderByBuilder<RatingTable>? orderBy,
    _is.OrderByListBuilder<RatingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Rating>(
      where: where?.call(Rating.t),
      orderBy: orderBy?.call(Rating.t),
      orderByList: orderByList?.call(Rating.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Rating] by its [id] or null if no such row exists.
  Future<Rating?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Rating>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Rating]s in the list and returns the inserted rows.
  ///
  /// The returned [Rating]s will have their `id` fields set.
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
  Future<List<Rating>> insert(
    _is.DatabaseSession session,
    List<Rating> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Rating>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Rating] and returns the inserted row.
  ///
  /// The returned [Rating] will have its `id` field set.
  Future<Rating> insertRow(
    _is.DatabaseSession session,
    Rating row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Rating>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Rating]s in the list and returns the resulting rows.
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
  /// The returned [Rating]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Rating>> upsert(
    _is.DatabaseSession session,
    List<Rating> rows, {
    required _is.ColumnSelections<RatingTable> conflictColumns,
    _is.ColumnSelections<RatingTable>? updateColumns,
    _is.WhereExpressionBuilder<RatingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Rating>(
      rows,
      conflictColumns: conflictColumns(Rating.t),
      updateColumns: updateColumns?.call(Rating.t),
      updateWhere: updateWhere?.call(Rating.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Rating] and returns the resulting row.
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
  /// The returned [Rating] will have its `id` field set.
  Future<Rating?> upsertRow(
    _is.DatabaseSession session,
    Rating row, {
    required _is.ColumnSelections<RatingTable> conflictColumns,
    _is.ColumnSelections<RatingTable>? updateColumns,
    _is.WhereExpressionBuilder<RatingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Rating>(
      row,
      conflictColumns: conflictColumns(Rating.t),
      updateColumns: updateColumns?.call(Rating.t),
      updateWhere: updateWhere?.call(Rating.t),
      transaction: transaction,
    );
  }

  /// Updates all [Rating]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Rating>> update(
    _is.DatabaseSession session,
    List<Rating> rows, {
    _is.ColumnSelections<RatingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Rating>(
      rows,
      columns: columns?.call(Rating.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Rating]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Rating> updateRow(
    _is.DatabaseSession session,
    Rating row, {
    _is.ColumnSelections<RatingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Rating>(
      row,
      columns: columns?.call(Rating.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Rating] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Rating?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RatingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Rating>(
      id,
      columnValues: columnValues(Rating.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Rating]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Rating>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RatingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RatingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RatingTable>? orderBy,
    _is.OrderByListBuilder<RatingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Rating>(
      columnValues: columnValues(Rating.t.updateTable),
      where: where(Rating.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Rating.t),
      orderByList: orderByList?.call(Rating.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Rating]s in the list and returns the deleted rows.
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
  Future<List<Rating>> delete(
    _is.DatabaseSession session,
    List<Rating> rows, {
    _is.OrderByBuilder<RatingTable>? orderBy,
    _is.OrderByListBuilder<RatingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Rating>(
      rows,
      orderBy: orderBy?.call(Rating.t),
      orderByList: orderByList?.call(Rating.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Rating].
  Future<Rating> deleteRow(
    _is.DatabaseSession session,
    Rating row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Rating>(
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
  Future<List<Rating>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RatingTable> where,
    _is.OrderByBuilder<RatingTable>? orderBy,
    _is.OrderByListBuilder<RatingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Rating>(
      where: where(Rating.t),
      orderBy: orderBy?.call(Rating.t),
      orderByList: orderByList?.call(Rating.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RatingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Rating>(
      where: where?.call(Rating.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Rating] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RatingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Rating>(
      where: where(Rating.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
