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

/// Assignment of a collection request to a verified collector.
abstract class CollectionAssignment
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CollectionAssignment._({
    this.id,
    required this.collectionRequestId,
    required this.collectorId,
    String? status,
    this.rejectionReason,
    this.acceptedAt,
    this.rejectedAt,
    int? estimatedArrivalMinutes,
    required this.assignedAt,
    required this.updatedAt,
  }) : status = status ?? 'assigned',
       estimatedArrivalMinutes = estimatedArrivalMinutes ?? 20;

  factory CollectionAssignment({
    int? id,
    required int collectionRequestId,
    required int collectorId,
    String? status,
    String? rejectionReason,
    DateTime? acceptedAt,
    DateTime? rejectedAt,
    int? estimatedArrivalMinutes,
    required DateTime assignedAt,
    required DateTime updatedAt,
  }) = _CollectionAssignmentImpl;

  factory CollectionAssignment.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CollectionAssignment(
      id: jsonSerialization['id'] as int?,
      collectionRequestId: jsonSerialization['collectionRequestId'] as int,
      collectorId: jsonSerialization['collectorId'] as int,
      status: jsonSerialization['status'] as String?,
      rejectionReason: jsonSerialization['rejectionReason'] as String?,
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['acceptedAt']),
      rejectedAt: jsonSerialization['rejectedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['rejectedAt']),
      estimatedArrivalMinutes:
          jsonSerialization['estimatedArrivalMinutes'] as int?,
      assignedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['assignedAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = CollectionAssignmentTable();

  static const db = CollectionAssignmentRepository._();

  @override
  int? id;

  int collectionRequestId;

  int collectorId;

  String status;

  String? rejectionReason;

  DateTime? acceptedAt;

  DateTime? rejectedAt;

  int estimatedArrivalMinutes;

  DateTime assignedAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CollectionAssignment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CollectionAssignment copyWith({
    int? id,
    int? collectionRequestId,
    int? collectorId,
    String? status,
    String? rejectionReason,
    DateTime? acceptedAt = const _is.$UndefinedDateTime(),
    DateTime? rejectedAt = const _is.$UndefinedDateTime(),
    int? estimatedArrivalMinutes,
    DateTime? assignedAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CollectionAssignment',
      if (id != null) 'id': id,
      'collectionRequestId': collectionRequestId,
      'collectorId': collectorId,
      'status': status,
      if (rejectionReason != null) 'rejectionReason': rejectionReason,
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (rejectedAt != null) 'rejectedAt': rejectedAt?.toJson(),
      'estimatedArrivalMinutes': estimatedArrivalMinutes,
      'assignedAt': assignedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CollectionAssignment',
      if (id != null) 'id': id,
      'collectionRequestId': collectionRequestId,
      'collectorId': collectorId,
      'status': status,
      if (rejectionReason != null) 'rejectionReason': rejectionReason,
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (rejectedAt != null) 'rejectedAt': rejectedAt?.toJson(),
      'estimatedArrivalMinutes': estimatedArrivalMinutes,
      'assignedAt': assignedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static CollectionAssignmentInclude include() {
    return CollectionAssignmentInclude._();
  }

  static CollectionAssignmentIncludeList includeList({
    _is.WhereExpressionBuilder<CollectionAssignmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollectionAssignmentTable>? orderBy,
    _is.OrderByListBuilder<CollectionAssignmentTable>? orderByList,
    CollectionAssignmentInclude? include,
  }) {
    return CollectionAssignmentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CollectionAssignment.t),
      orderByList: orderByList?.call(CollectionAssignment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CollectionAssignmentImpl extends CollectionAssignment {
  _CollectionAssignmentImpl({
    int? id,
    required int collectionRequestId,
    required int collectorId,
    String? status,
    String? rejectionReason,
    DateTime? acceptedAt,
    DateTime? rejectedAt,
    int? estimatedArrivalMinutes,
    required DateTime assignedAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         collectionRequestId: collectionRequestId,
         collectorId: collectorId,
         status: status,
         rejectionReason: rejectionReason,
         acceptedAt: acceptedAt,
         rejectedAt: rejectedAt,
         estimatedArrivalMinutes: estimatedArrivalMinutes,
         assignedAt: assignedAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CollectionAssignment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CollectionAssignment copyWith({
    Object? id = _Undefined,
    int? collectionRequestId,
    int? collectorId,
    String? status,
    Object? rejectionReason = _Undefined,
    DateTime? acceptedAt = const _is.$UndefinedDateTime(),
    DateTime? rejectedAt = const _is.$UndefinedDateTime(),
    int? estimatedArrivalMinutes,
    DateTime? assignedAt,
    DateTime? updatedAt,
  }) {
    return CollectionAssignment(
      id: id is int? ? id : this.id,
      collectionRequestId: collectionRequestId ?? this.collectionRequestId,
      collectorId: collectorId ?? this.collectorId,
      status: status ?? this.status,
      rejectionReason: rejectionReason is String?
          ? rejectionReason
          : this.rejectionReason,
      acceptedAt: acceptedAt is _is.UndefinedSentinel
          ? this.acceptedAt
          : acceptedAt,
      rejectedAt: rejectedAt is _is.UndefinedSentinel
          ? this.rejectedAt
          : rejectedAt,
      estimatedArrivalMinutes:
          estimatedArrivalMinutes ?? this.estimatedArrivalMinutes,
      assignedAt: assignedAt ?? this.assignedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CollectionAssignmentUpdateTable
    extends _is.UpdateTable<CollectionAssignmentTable> {
  CollectionAssignmentUpdateTable(super.table);

  _is.ColumnValue<int, int> collectionRequestId(int value) => _is.ColumnValue(
    table.collectionRequestId,
    value,
  );

  _is.ColumnValue<int, int> collectorId(int value) => _is.ColumnValue(
    table.collectorId,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> rejectionReason(String? value) =>
      _is.ColumnValue(
        table.rejectionReason,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> acceptedAt(DateTime? value) =>
      _is.ColumnValue(
        table.acceptedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> rejectedAt(DateTime? value) =>
      _is.ColumnValue(
        table.rejectedAt,
        value,
      );

  _is.ColumnValue<int, int> estimatedArrivalMinutes(int value) =>
      _is.ColumnValue(
        table.estimatedArrivalMinutes,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> assignedAt(DateTime value) =>
      _is.ColumnValue(
        table.assignedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class CollectionAssignmentTable extends _is.Table<int?> {
  CollectionAssignmentTable({super.tableRelation})
    : super(tableName: 'collection_assignments') {
    updateTable = CollectionAssignmentUpdateTable(this);
    collectionRequestId = _is.ColumnInt(
      'collectionRequestId',
      this,
    );
    collectorId = _is.ColumnInt(
      'collectorId',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    rejectionReason = _is.ColumnString(
      'rejectionReason',
      this,
    );
    acceptedAt = _is.ColumnDateTime(
      'acceptedAt',
      this,
    );
    rejectedAt = _is.ColumnDateTime(
      'rejectedAt',
      this,
    );
    estimatedArrivalMinutes = _is.ColumnInt(
      'estimatedArrivalMinutes',
      this,
      hasDefault: true,
    );
    assignedAt = _is.ColumnDateTime(
      'assignedAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final CollectionAssignmentUpdateTable updateTable;

  late final _is.ColumnInt collectionRequestId;

  late final _is.ColumnInt collectorId;

  late final _is.ColumnString status;

  late final _is.ColumnString rejectionReason;

  late final _is.ColumnDateTime acceptedAt;

  late final _is.ColumnDateTime rejectedAt;

  late final _is.ColumnInt estimatedArrivalMinutes;

  late final _is.ColumnDateTime assignedAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    collectionRequestId,
    collectorId,
    status,
    rejectionReason,
    acceptedAt,
    rejectedAt,
    estimatedArrivalMinutes,
    assignedAt,
    updatedAt,
  ];
}

class CollectionAssignmentInclude extends _is.IncludeObject {
  CollectionAssignmentInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CollectionAssignment.t;
}

class CollectionAssignmentIncludeList extends _is.IncludeList {
  CollectionAssignmentIncludeList._({
    _is.WhereExpressionBuilder<CollectionAssignmentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CollectionAssignment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CollectionAssignment.t;
}

class CollectionAssignmentRepository {
  const CollectionAssignmentRepository._();

  /// Returns a list of [CollectionAssignment]s matching the given query parameters.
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
  Future<List<CollectionAssignment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollectionAssignmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollectionAssignmentTable>? orderBy,
    _is.OrderByListBuilder<CollectionAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CollectionAssignment>(
      where: where?.call(CollectionAssignment.t),
      orderBy: orderBy?.call(CollectionAssignment.t),
      orderByList: orderByList?.call(CollectionAssignment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CollectionAssignment]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CollectionAssignment.t`.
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
  _ida.Stream<List<CollectionAssignment>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollectionAssignmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollectionAssignmentTable>? orderBy,
    _is.OrderByListBuilder<CollectionAssignmentTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CollectionAssignment>(
      where: where?.call(CollectionAssignment.t),
      orderBy: orderBy?.call(CollectionAssignment.t),
      orderByList: orderByList?.call(CollectionAssignment.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CollectionAssignment] matching the given query parameters.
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
  Future<CollectionAssignment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollectionAssignmentTable>? where,
    int? offset,
    _is.OrderByBuilder<CollectionAssignmentTable>? orderBy,
    _is.OrderByListBuilder<CollectionAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CollectionAssignment>(
      where: where?.call(CollectionAssignment.t),
      orderBy: orderBy?.call(CollectionAssignment.t),
      orderByList: orderByList?.call(CollectionAssignment.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CollectionAssignment] by its [id] or null if no such row exists.
  Future<CollectionAssignment?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CollectionAssignment>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CollectionAssignment]s in the list and returns the inserted rows.
  ///
  /// The returned [CollectionAssignment]s will have their `id` fields set.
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
  Future<List<CollectionAssignment>> insert(
    _is.DatabaseSession session,
    List<CollectionAssignment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CollectionAssignment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CollectionAssignment] and returns the inserted row.
  ///
  /// The returned [CollectionAssignment] will have its `id` field set.
  Future<CollectionAssignment> insertRow(
    _is.DatabaseSession session,
    CollectionAssignment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CollectionAssignment>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CollectionAssignment]s in the list and returns the resulting rows.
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
  /// The returned [CollectionAssignment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CollectionAssignment>> upsert(
    _is.DatabaseSession session,
    List<CollectionAssignment> rows, {
    required _is.ColumnSelections<CollectionAssignmentTable> conflictColumns,
    _is.ColumnSelections<CollectionAssignmentTable>? updateColumns,
    _is.WhereExpressionBuilder<CollectionAssignmentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CollectionAssignment>(
      rows,
      conflictColumns: conflictColumns(CollectionAssignment.t),
      updateColumns: updateColumns?.call(CollectionAssignment.t),
      updateWhere: updateWhere?.call(CollectionAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CollectionAssignment] and returns the resulting row.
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
  /// The returned [CollectionAssignment] will have its `id` field set.
  Future<CollectionAssignment?> upsertRow(
    _is.DatabaseSession session,
    CollectionAssignment row, {
    required _is.ColumnSelections<CollectionAssignmentTable> conflictColumns,
    _is.ColumnSelections<CollectionAssignmentTable>? updateColumns,
    _is.WhereExpressionBuilder<CollectionAssignmentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CollectionAssignment>(
      row,
      conflictColumns: conflictColumns(CollectionAssignment.t),
      updateColumns: updateColumns?.call(CollectionAssignment.t),
      updateWhere: updateWhere?.call(CollectionAssignment.t),
      transaction: transaction,
    );
  }

  /// Updates all [CollectionAssignment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CollectionAssignment>> update(
    _is.DatabaseSession session,
    List<CollectionAssignment> rows, {
    _is.ColumnSelections<CollectionAssignmentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CollectionAssignment>(
      rows,
      columns: columns?.call(CollectionAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CollectionAssignment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CollectionAssignment> updateRow(
    _is.DatabaseSession session,
    CollectionAssignment row, {
    _is.ColumnSelections<CollectionAssignmentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CollectionAssignment>(
      row,
      columns: columns?.call(CollectionAssignment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CollectionAssignment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CollectionAssignment?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CollectionAssignmentUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CollectionAssignment>(
      id,
      columnValues: columnValues(CollectionAssignment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CollectionAssignment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CollectionAssignment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CollectionAssignmentUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CollectionAssignmentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollectionAssignmentTable>? orderBy,
    _is.OrderByListBuilder<CollectionAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CollectionAssignment>(
      columnValues: columnValues(CollectionAssignment.t.updateTable),
      where: where(CollectionAssignment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CollectionAssignment.t),
      orderByList: orderByList?.call(CollectionAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CollectionAssignment]s in the list and returns the deleted rows.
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
  Future<List<CollectionAssignment>> delete(
    _is.DatabaseSession session,
    List<CollectionAssignment> rows, {
    _is.OrderByBuilder<CollectionAssignmentTable>? orderBy,
    _is.OrderByListBuilder<CollectionAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CollectionAssignment>(
      rows,
      orderBy: orderBy?.call(CollectionAssignment.t),
      orderByList: orderByList?.call(CollectionAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CollectionAssignment].
  Future<CollectionAssignment> deleteRow(
    _is.DatabaseSession session,
    CollectionAssignment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CollectionAssignment>(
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
  Future<List<CollectionAssignment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CollectionAssignmentTable> where,
    _is.OrderByBuilder<CollectionAssignmentTable>? orderBy,
    _is.OrderByListBuilder<CollectionAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CollectionAssignment>(
      where: where(CollectionAssignment.t),
      orderBy: orderBy?.call(CollectionAssignment.t),
      orderByList: orderByList?.call(CollectionAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollectionAssignmentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CollectionAssignment>(
      where: where?.call(CollectionAssignment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CollectionAssignment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CollectionAssignmentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CollectionAssignment>(
      where: where(CollectionAssignment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
