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

/// Immutable reward points ledger entry.
abstract class RewardTransaction
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RewardTransaction._({
    this.id,
    required this.rewardId,
    required this.userId,
    required this.pointsDelta,
    required this.reason,
    this.referenceType,
    this.referenceId,
    required this.createdAt,
  });

  factory RewardTransaction({
    int? id,
    required int rewardId,
    required int userId,
    required int pointsDelta,
    required String reason,
    String? referenceType,
    int? referenceId,
    required DateTime createdAt,
  }) = _RewardTransactionImpl;

  factory RewardTransaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return RewardTransaction(
      id: jsonSerialization['id'] as int?,
      rewardId: jsonSerialization['rewardId'] as int,
      userId: jsonSerialization['userId'] as int,
      pointsDelta: jsonSerialization['pointsDelta'] as int,
      reason: jsonSerialization['reason'] as String,
      referenceType: jsonSerialization['referenceType'] as String?,
      referenceId: jsonSerialization['referenceId'] as int?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RewardTransactionTable();

  static const db = RewardTransactionRepository._();

  @override
  int? id;

  int rewardId;

  int userId;

  int pointsDelta;

  String reason;

  String? referenceType;

  int? referenceId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RewardTransaction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RewardTransaction copyWith({
    int? id,
    int? rewardId,
    int? userId,
    int? pointsDelta,
    String? reason,
    String? referenceType,
    int? referenceId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RewardTransaction',
      if (id != null) 'id': id,
      'rewardId': rewardId,
      'userId': userId,
      'pointsDelta': pointsDelta,
      'reason': reason,
      if (referenceType != null) 'referenceType': referenceType,
      if (referenceId != null) 'referenceId': referenceId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RewardTransaction',
      if (id != null) 'id': id,
      'rewardId': rewardId,
      'userId': userId,
      'pointsDelta': pointsDelta,
      'reason': reason,
      if (referenceType != null) 'referenceType': referenceType,
      if (referenceId != null) 'referenceId': referenceId,
      'createdAt': createdAt.toJson(),
    };
  }

  static RewardTransactionInclude include() {
    return RewardTransactionInclude._();
  }

  static RewardTransactionIncludeList includeList({
    _is.WhereExpressionBuilder<RewardTransactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardTransactionTable>? orderBy,
    _is.OrderByListBuilder<RewardTransactionTable>? orderByList,
    RewardTransactionInclude? include,
  }) {
    return RewardTransactionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RewardTransaction.t),
      orderByList: orderByList?.call(RewardTransaction.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RewardTransactionImpl extends RewardTransaction {
  _RewardTransactionImpl({
    int? id,
    required int rewardId,
    required int userId,
    required int pointsDelta,
    required String reason,
    String? referenceType,
    int? referenceId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         rewardId: rewardId,
         userId: userId,
         pointsDelta: pointsDelta,
         reason: reason,
         referenceType: referenceType,
         referenceId: referenceId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RewardTransaction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RewardTransaction copyWith({
    Object? id = _Undefined,
    int? rewardId,
    int? userId,
    int? pointsDelta,
    String? reason,
    Object? referenceType = _Undefined,
    Object? referenceId = _Undefined,
    DateTime? createdAt,
  }) {
    return RewardTransaction(
      id: id is int? ? id : this.id,
      rewardId: rewardId ?? this.rewardId,
      userId: userId ?? this.userId,
      pointsDelta: pointsDelta ?? this.pointsDelta,
      reason: reason ?? this.reason,
      referenceType: referenceType is String?
          ? referenceType
          : this.referenceType,
      referenceId: referenceId is int? ? referenceId : this.referenceId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RewardTransactionUpdateTable
    extends _is.UpdateTable<RewardTransactionTable> {
  RewardTransactionUpdateTable(super.table);

  _is.ColumnValue<int, int> rewardId(int value) => _is.ColumnValue(
    table.rewardId,
    value,
  );

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> pointsDelta(int value) => _is.ColumnValue(
    table.pointsDelta,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<String, String> referenceType(String? value) =>
      _is.ColumnValue(
        table.referenceType,
        value,
      );

  _is.ColumnValue<int, int> referenceId(int? value) => _is.ColumnValue(
    table.referenceId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RewardTransactionTable extends _is.Table<int?> {
  RewardTransactionTable({super.tableRelation})
    : super(tableName: 'reward_transactions') {
    updateTable = RewardTransactionUpdateTable(this);
    rewardId = _is.ColumnInt(
      'rewardId',
      this,
    );
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    pointsDelta = _is.ColumnInt(
      'pointsDelta',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    referenceType = _is.ColumnString(
      'referenceType',
      this,
    );
    referenceId = _is.ColumnInt(
      'referenceId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RewardTransactionUpdateTable updateTable;

  late final _is.ColumnInt rewardId;

  late final _is.ColumnInt userId;

  late final _is.ColumnInt pointsDelta;

  late final _is.ColumnString reason;

  late final _is.ColumnString referenceType;

  late final _is.ColumnInt referenceId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    rewardId,
    userId,
    pointsDelta,
    reason,
    referenceType,
    referenceId,
    createdAt,
  ];
}

class RewardTransactionInclude extends _is.IncludeObject {
  RewardTransactionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RewardTransaction.t;
}

class RewardTransactionIncludeList extends _is.IncludeList {
  RewardTransactionIncludeList._({
    _is.WhereExpressionBuilder<RewardTransactionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RewardTransaction.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RewardTransaction.t;
}

class RewardTransactionRepository {
  const RewardTransactionRepository._();

  /// Returns a list of [RewardTransaction]s matching the given query parameters.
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
  Future<List<RewardTransaction>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardTransactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardTransactionTable>? orderBy,
    _is.OrderByListBuilder<RewardTransactionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RewardTransaction>(
      where: where?.call(RewardTransaction.t),
      orderBy: orderBy?.call(RewardTransaction.t),
      orderByList: orderByList?.call(RewardTransaction.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RewardTransaction]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RewardTransaction.t`.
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
  _ida.Stream<List<RewardTransaction>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardTransactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardTransactionTable>? orderBy,
    _is.OrderByListBuilder<RewardTransactionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RewardTransaction>(
      where: where?.call(RewardTransaction.t),
      orderBy: orderBy?.call(RewardTransaction.t),
      orderByList: orderByList?.call(RewardTransaction.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RewardTransaction] matching the given query parameters.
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
  Future<RewardTransaction?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardTransactionTable>? where,
    int? offset,
    _is.OrderByBuilder<RewardTransactionTable>? orderBy,
    _is.OrderByListBuilder<RewardTransactionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RewardTransaction>(
      where: where?.call(RewardTransaction.t),
      orderBy: orderBy?.call(RewardTransaction.t),
      orderByList: orderByList?.call(RewardTransaction.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RewardTransaction] by its [id] or null if no such row exists.
  Future<RewardTransaction?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RewardTransaction>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RewardTransaction]s in the list and returns the inserted rows.
  ///
  /// The returned [RewardTransaction]s will have their `id` fields set.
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
  Future<List<RewardTransaction>> insert(
    _is.DatabaseSession session,
    List<RewardTransaction> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RewardTransaction>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RewardTransaction] and returns the inserted row.
  ///
  /// The returned [RewardTransaction] will have its `id` field set.
  Future<RewardTransaction> insertRow(
    _is.DatabaseSession session,
    RewardTransaction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RewardTransaction>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RewardTransaction]s in the list and returns the resulting rows.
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
  /// The returned [RewardTransaction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RewardTransaction>> upsert(
    _is.DatabaseSession session,
    List<RewardTransaction> rows, {
    required _is.ColumnSelections<RewardTransactionTable> conflictColumns,
    _is.ColumnSelections<RewardTransactionTable>? updateColumns,
    _is.WhereExpressionBuilder<RewardTransactionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RewardTransaction>(
      rows,
      conflictColumns: conflictColumns(RewardTransaction.t),
      updateColumns: updateColumns?.call(RewardTransaction.t),
      updateWhere: updateWhere?.call(RewardTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RewardTransaction] and returns the resulting row.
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
  /// The returned [RewardTransaction] will have its `id` field set.
  Future<RewardTransaction?> upsertRow(
    _is.DatabaseSession session,
    RewardTransaction row, {
    required _is.ColumnSelections<RewardTransactionTable> conflictColumns,
    _is.ColumnSelections<RewardTransactionTable>? updateColumns,
    _is.WhereExpressionBuilder<RewardTransactionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RewardTransaction>(
      row,
      conflictColumns: conflictColumns(RewardTransaction.t),
      updateColumns: updateColumns?.call(RewardTransaction.t),
      updateWhere: updateWhere?.call(RewardTransaction.t),
      transaction: transaction,
    );
  }

  /// Updates all [RewardTransaction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RewardTransaction>> update(
    _is.DatabaseSession session,
    List<RewardTransaction> rows, {
    _is.ColumnSelections<RewardTransactionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RewardTransaction>(
      rows,
      columns: columns?.call(RewardTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RewardTransaction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RewardTransaction> updateRow(
    _is.DatabaseSession session,
    RewardTransaction row, {
    _is.ColumnSelections<RewardTransactionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RewardTransaction>(
      row,
      columns: columns?.call(RewardTransaction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RewardTransaction] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RewardTransaction?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RewardTransactionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RewardTransaction>(
      id,
      columnValues: columnValues(RewardTransaction.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RewardTransaction]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RewardTransaction>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RewardTransactionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RewardTransactionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardTransactionTable>? orderBy,
    _is.OrderByListBuilder<RewardTransactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RewardTransaction>(
      columnValues: columnValues(RewardTransaction.t.updateTable),
      where: where(RewardTransaction.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RewardTransaction.t),
      orderByList: orderByList?.call(RewardTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RewardTransaction]s in the list and returns the deleted rows.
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
  Future<List<RewardTransaction>> delete(
    _is.DatabaseSession session,
    List<RewardTransaction> rows, {
    _is.OrderByBuilder<RewardTransactionTable>? orderBy,
    _is.OrderByListBuilder<RewardTransactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RewardTransaction>(
      rows,
      orderBy: orderBy?.call(RewardTransaction.t),
      orderByList: orderByList?.call(RewardTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RewardTransaction].
  Future<RewardTransaction> deleteRow(
    _is.DatabaseSession session,
    RewardTransaction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RewardTransaction>(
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
  Future<List<RewardTransaction>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RewardTransactionTable> where,
    _is.OrderByBuilder<RewardTransactionTable>? orderBy,
    _is.OrderByListBuilder<RewardTransactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RewardTransaction>(
      where: where(RewardTransaction.t),
      orderBy: orderBy?.call(RewardTransaction.t),
      orderByList: orderByList?.call(RewardTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardTransactionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RewardTransaction>(
      where: where?.call(RewardTransaction.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RewardTransaction] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RewardTransactionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RewardTransaction>(
      where: where(RewardTransaction.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
