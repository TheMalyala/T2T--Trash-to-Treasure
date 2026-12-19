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

/// Split event dividing a parent material batch into child sub-batches.
abstract class BatchSplit
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  BatchSplit._({
    this.id,
    required this.parentBatchId,
    required this.childBatchId,
    required this.splitWeightKg,
    required this.reason,
    required this.performedByUserId,
    required this.createdAt,
  });

  factory BatchSplit({
    int? id,
    required int parentBatchId,
    required int childBatchId,
    required double splitWeightKg,
    required String reason,
    required int performedByUserId,
    required DateTime createdAt,
  }) = _BatchSplitImpl;

  factory BatchSplit.fromJson(Map<String, dynamic> jsonSerialization) {
    return BatchSplit(
      id: jsonSerialization['id'] as int?,
      parentBatchId: jsonSerialization['parentBatchId'] as int,
      childBatchId: jsonSerialization['childBatchId'] as int,
      splitWeightKg: (jsonSerialization['splitWeightKg'] as num).toDouble(),
      reason: jsonSerialization['reason'] as String,
      performedByUserId: jsonSerialization['performedByUserId'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = BatchSplitTable();

  static const db = BatchSplitRepository._();

  @override
  int? id;

  int parentBatchId;

  int childBatchId;

  double splitWeightKg;

  String reason;

  int performedByUserId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [BatchSplit]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  BatchSplit copyWith({
    int? id,
    int? parentBatchId,
    int? childBatchId,
    double? splitWeightKg,
    String? reason,
    int? performedByUserId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BatchSplit',
      if (id != null) 'id': id,
      'parentBatchId': parentBatchId,
      'childBatchId': childBatchId,
      'splitWeightKg': splitWeightKg,
      'reason': reason,
      'performedByUserId': performedByUserId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BatchSplit',
      if (id != null) 'id': id,
      'parentBatchId': parentBatchId,
      'childBatchId': childBatchId,
      'splitWeightKg': splitWeightKg,
      'reason': reason,
      'performedByUserId': performedByUserId,
      'createdAt': createdAt.toJson(),
    };
  }

  static BatchSplitInclude include() {
    return BatchSplitInclude._();
  }

  static BatchSplitIncludeList includeList({
    _is.WhereExpressionBuilder<BatchSplitTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BatchSplitTable>? orderBy,
    _is.OrderByListBuilder<BatchSplitTable>? orderByList,
    BatchSplitInclude? include,
  }) {
    return BatchSplitIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BatchSplit.t),
      orderByList: orderByList?.call(BatchSplit.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BatchSplitImpl extends BatchSplit {
  _BatchSplitImpl({
    int? id,
    required int parentBatchId,
    required int childBatchId,
    required double splitWeightKg,
    required String reason,
    required int performedByUserId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         parentBatchId: parentBatchId,
         childBatchId: childBatchId,
         splitWeightKg: splitWeightKg,
         reason: reason,
         performedByUserId: performedByUserId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [BatchSplit]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  BatchSplit copyWith({
    Object? id = _Undefined,
    int? parentBatchId,
    int? childBatchId,
    double? splitWeightKg,
    String? reason,
    int? performedByUserId,
    DateTime? createdAt,
  }) {
    return BatchSplit(
      id: id is int? ? id : this.id,
      parentBatchId: parentBatchId ?? this.parentBatchId,
      childBatchId: childBatchId ?? this.childBatchId,
      splitWeightKg: splitWeightKg ?? this.splitWeightKg,
      reason: reason ?? this.reason,
      performedByUserId: performedByUserId ?? this.performedByUserId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class BatchSplitUpdateTable extends _is.UpdateTable<BatchSplitTable> {
  BatchSplitUpdateTable(super.table);

  _is.ColumnValue<int, int> parentBatchId(int value) => _is.ColumnValue(
    table.parentBatchId,
    value,
  );

  _is.ColumnValue<int, int> childBatchId(int value) => _is.ColumnValue(
    table.childBatchId,
    value,
  );

  _is.ColumnValue<double, double> splitWeightKg(double value) =>
      _is.ColumnValue(
        table.splitWeightKg,
        value,
      );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<int, int> performedByUserId(int value) => _is.ColumnValue(
    table.performedByUserId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class BatchSplitTable extends _is.Table<int?> {
  BatchSplitTable({super.tableRelation}) : super(tableName: 'batch_splits') {
    updateTable = BatchSplitUpdateTable(this);
    parentBatchId = _is.ColumnInt(
      'parentBatchId',
      this,
    );
    childBatchId = _is.ColumnInt(
      'childBatchId',
      this,
    );
    splitWeightKg = _is.ColumnDouble(
      'splitWeightKg',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    performedByUserId = _is.ColumnInt(
      'performedByUserId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final BatchSplitUpdateTable updateTable;

  late final _is.ColumnInt parentBatchId;

  late final _is.ColumnInt childBatchId;

  late final _is.ColumnDouble splitWeightKg;

  late final _is.ColumnString reason;

  late final _is.ColumnInt performedByUserId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    parentBatchId,
    childBatchId,
    splitWeightKg,
    reason,
    performedByUserId,
    createdAt,
  ];
}

class BatchSplitInclude extends _is.IncludeObject {
  BatchSplitInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => BatchSplit.t;
}

class BatchSplitIncludeList extends _is.IncludeList {
  BatchSplitIncludeList._({
    _is.WhereExpressionBuilder<BatchSplitTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BatchSplit.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => BatchSplit.t;
}

class BatchSplitRepository {
  const BatchSplitRepository._();

  /// Returns a list of [BatchSplit]s matching the given query parameters.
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
  Future<List<BatchSplit>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BatchSplitTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BatchSplitTable>? orderBy,
    _is.OrderByListBuilder<BatchSplitTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<BatchSplit>(
      where: where?.call(BatchSplit.t),
      orderBy: orderBy?.call(BatchSplit.t),
      orderByList: orderByList?.call(BatchSplit.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [BatchSplit]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `BatchSplit.t`.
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
  _ida.Stream<List<BatchSplit>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BatchSplitTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BatchSplitTable>? orderBy,
    _is.OrderByListBuilder<BatchSplitTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<BatchSplit>(
      where: where?.call(BatchSplit.t),
      orderBy: orderBy?.call(BatchSplit.t),
      orderByList: orderByList?.call(BatchSplit.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [BatchSplit] matching the given query parameters.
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
  Future<BatchSplit?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BatchSplitTable>? where,
    int? offset,
    _is.OrderByBuilder<BatchSplitTable>? orderBy,
    _is.OrderByListBuilder<BatchSplitTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<BatchSplit>(
      where: where?.call(BatchSplit.t),
      orderBy: orderBy?.call(BatchSplit.t),
      orderByList: orderByList?.call(BatchSplit.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [BatchSplit] by its [id] or null if no such row exists.
  Future<BatchSplit?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<BatchSplit>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [BatchSplit]s in the list and returns the inserted rows.
  ///
  /// The returned [BatchSplit]s will have their `id` fields set.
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
  Future<List<BatchSplit>> insert(
    _is.DatabaseSession session,
    List<BatchSplit> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<BatchSplit>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [BatchSplit] and returns the inserted row.
  ///
  /// The returned [BatchSplit] will have its `id` field set.
  Future<BatchSplit> insertRow(
    _is.DatabaseSession session,
    BatchSplit row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<BatchSplit>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [BatchSplit]s in the list and returns the resulting rows.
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
  /// The returned [BatchSplit]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BatchSplit>> upsert(
    _is.DatabaseSession session,
    List<BatchSplit> rows, {
    required _is.ColumnSelections<BatchSplitTable> conflictColumns,
    _is.ColumnSelections<BatchSplitTable>? updateColumns,
    _is.WhereExpressionBuilder<BatchSplitTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<BatchSplit>(
      rows,
      conflictColumns: conflictColumns(BatchSplit.t),
      updateColumns: updateColumns?.call(BatchSplit.t),
      updateWhere: updateWhere?.call(BatchSplit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [BatchSplit] and returns the resulting row.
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
  /// The returned [BatchSplit] will have its `id` field set.
  Future<BatchSplit?> upsertRow(
    _is.DatabaseSession session,
    BatchSplit row, {
    required _is.ColumnSelections<BatchSplitTable> conflictColumns,
    _is.ColumnSelections<BatchSplitTable>? updateColumns,
    _is.WhereExpressionBuilder<BatchSplitTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<BatchSplit>(
      row,
      conflictColumns: conflictColumns(BatchSplit.t),
      updateColumns: updateColumns?.call(BatchSplit.t),
      updateWhere: updateWhere?.call(BatchSplit.t),
      transaction: transaction,
    );
  }

  /// Updates all [BatchSplit]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BatchSplit>> update(
    _is.DatabaseSession session,
    List<BatchSplit> rows, {
    _is.ColumnSelections<BatchSplitTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<BatchSplit>(
      rows,
      columns: columns?.call(BatchSplit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [BatchSplit]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BatchSplit> updateRow(
    _is.DatabaseSession session,
    BatchSplit row, {
    _is.ColumnSelections<BatchSplitTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<BatchSplit>(
      row,
      columns: columns?.call(BatchSplit.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BatchSplit] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BatchSplit?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BatchSplitUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<BatchSplit>(
      id,
      columnValues: columnValues(BatchSplit.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BatchSplit]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BatchSplit>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BatchSplitUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<BatchSplitTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BatchSplitTable>? orderBy,
    _is.OrderByListBuilder<BatchSplitTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<BatchSplit>(
      columnValues: columnValues(BatchSplit.t.updateTable),
      where: where(BatchSplit.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BatchSplit.t),
      orderByList: orderByList?.call(BatchSplit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [BatchSplit]s in the list and returns the deleted rows.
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
  Future<List<BatchSplit>> delete(
    _is.DatabaseSession session,
    List<BatchSplit> rows, {
    _is.OrderByBuilder<BatchSplitTable>? orderBy,
    _is.OrderByListBuilder<BatchSplitTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<BatchSplit>(
      rows,
      orderBy: orderBy?.call(BatchSplit.t),
      orderByList: orderByList?.call(BatchSplit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [BatchSplit].
  Future<BatchSplit> deleteRow(
    _is.DatabaseSession session,
    BatchSplit row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BatchSplit>(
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
  Future<List<BatchSplit>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BatchSplitTable> where,
    _is.OrderByBuilder<BatchSplitTable>? orderBy,
    _is.OrderByListBuilder<BatchSplitTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<BatchSplit>(
      where: where(BatchSplit.t),
      orderBy: orderBy?.call(BatchSplit.t),
      orderByList: orderByList?.call(BatchSplit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BatchSplitTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<BatchSplit>(
      where: where?.call(BatchSplit.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [BatchSplit] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BatchSplitTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<BatchSplit>(
      where: where(BatchSplit.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
