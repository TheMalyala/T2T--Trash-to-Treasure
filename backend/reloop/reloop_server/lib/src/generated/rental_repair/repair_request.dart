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

/// Customer repair job request linked to a repair service provider.
abstract class RepairRequest
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RepairRequest._({
    this.id,
    required this.repairServiceId,
    required this.customerId,
    required this.itemDescription,
    required this.issueDetails,
    this.estimatedCost,
    this.finalCost,
    this.scheduledDate,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? 'pending';

  factory RepairRequest({
    int? id,
    required int repairServiceId,
    required int customerId,
    required String itemDescription,
    required String issueDetails,
    double? estimatedCost,
    double? finalCost,
    DateTime? scheduledDate,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _RepairRequestImpl;

  factory RepairRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RepairRequest(
      id: jsonSerialization['id'] as int?,
      repairServiceId: jsonSerialization['repairServiceId'] as int,
      customerId: jsonSerialization['customerId'] as int,
      itemDescription: jsonSerialization['itemDescription'] as String,
      issueDetails: jsonSerialization['issueDetails'] as String,
      estimatedCost: (jsonSerialization['estimatedCost'] as num?)?.toDouble(),
      finalCost: (jsonSerialization['finalCost'] as num?)?.toDouble(),
      scheduledDate: jsonSerialization['scheduledDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['scheduledDate'],
            ),
      status: jsonSerialization['status'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = RepairRequestTable();

  static const db = RepairRequestRepository._();

  @override
  int? id;

  int repairServiceId;

  int customerId;

  String itemDescription;

  String issueDetails;

  double? estimatedCost;

  double? finalCost;

  DateTime? scheduledDate;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RepairRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RepairRequest copyWith({
    int? id,
    int? repairServiceId,
    int? customerId,
    String? itemDescription,
    String? issueDetails,
    double? estimatedCost,
    double? finalCost,
    DateTime? scheduledDate = const _is.$UndefinedDateTime(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RepairRequest',
      if (id != null) 'id': id,
      'repairServiceId': repairServiceId,
      'customerId': customerId,
      'itemDescription': itemDescription,
      'issueDetails': issueDetails,
      if (estimatedCost != null) 'estimatedCost': estimatedCost,
      if (finalCost != null) 'finalCost': finalCost,
      if (scheduledDate != null) 'scheduledDate': scheduledDate?.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RepairRequest',
      if (id != null) 'id': id,
      'repairServiceId': repairServiceId,
      'customerId': customerId,
      'itemDescription': itemDescription,
      'issueDetails': issueDetails,
      if (estimatedCost != null) 'estimatedCost': estimatedCost,
      if (finalCost != null) 'finalCost': finalCost,
      if (scheduledDate != null) 'scheduledDate': scheduledDate?.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RepairRequestInclude include() {
    return RepairRequestInclude._();
  }

  static RepairRequestIncludeList includeList({
    _is.WhereExpressionBuilder<RepairRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RepairRequestTable>? orderBy,
    _is.OrderByListBuilder<RepairRequestTable>? orderByList,
    RepairRequestInclude? include,
  }) {
    return RepairRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RepairRequest.t),
      orderByList: orderByList?.call(RepairRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RepairRequestImpl extends RepairRequest {
  _RepairRequestImpl({
    int? id,
    required int repairServiceId,
    required int customerId,
    required String itemDescription,
    required String issueDetails,
    double? estimatedCost,
    double? finalCost,
    DateTime? scheduledDate,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         repairServiceId: repairServiceId,
         customerId: customerId,
         itemDescription: itemDescription,
         issueDetails: issueDetails,
         estimatedCost: estimatedCost,
         finalCost: finalCost,
         scheduledDate: scheduledDate,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RepairRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RepairRequest copyWith({
    Object? id = _Undefined,
    int? repairServiceId,
    int? customerId,
    String? itemDescription,
    String? issueDetails,
    Object? estimatedCost = _Undefined,
    Object? finalCost = _Undefined,
    DateTime? scheduledDate = const _is.$UndefinedDateTime(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RepairRequest(
      id: id is int? ? id : this.id,
      repairServiceId: repairServiceId ?? this.repairServiceId,
      customerId: customerId ?? this.customerId,
      itemDescription: itemDescription ?? this.itemDescription,
      issueDetails: issueDetails ?? this.issueDetails,
      estimatedCost: estimatedCost is double?
          ? estimatedCost
          : this.estimatedCost,
      finalCost: finalCost is double? ? finalCost : this.finalCost,
      scheduledDate: scheduledDate is _is.UndefinedSentinel
          ? this.scheduledDate
          : scheduledDate,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RepairRequestUpdateTable extends _is.UpdateTable<RepairRequestTable> {
  RepairRequestUpdateTable(super.table);

  _is.ColumnValue<int, int> repairServiceId(int value) => _is.ColumnValue(
    table.repairServiceId,
    value,
  );

  _is.ColumnValue<int, int> customerId(int value) => _is.ColumnValue(
    table.customerId,
    value,
  );

  _is.ColumnValue<String, String> itemDescription(String value) =>
      _is.ColumnValue(
        table.itemDescription,
        value,
      );

  _is.ColumnValue<String, String> issueDetails(String value) => _is.ColumnValue(
    table.issueDetails,
    value,
  );

  _is.ColumnValue<double, double> estimatedCost(double? value) =>
      _is.ColumnValue(
        table.estimatedCost,
        value,
      );

  _is.ColumnValue<double, double> finalCost(double? value) => _is.ColumnValue(
    table.finalCost,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> scheduledDate(DateTime? value) =>
      _is.ColumnValue(
        table.scheduledDate,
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

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class RepairRequestTable extends _is.Table<int?> {
  RepairRequestTable({super.tableRelation})
    : super(tableName: 'repair_requests') {
    updateTable = RepairRequestUpdateTable(this);
    repairServiceId = _is.ColumnInt(
      'repairServiceId',
      this,
    );
    customerId = _is.ColumnInt(
      'customerId',
      this,
    );
    itemDescription = _is.ColumnString(
      'itemDescription',
      this,
    );
    issueDetails = _is.ColumnString(
      'issueDetails',
      this,
    );
    estimatedCost = _is.ColumnDouble(
      'estimatedCost',
      this,
    );
    finalCost = _is.ColumnDouble(
      'finalCost',
      this,
    );
    scheduledDate = _is.ColumnDateTime(
      'scheduledDate',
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
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final RepairRequestUpdateTable updateTable;

  late final _is.ColumnInt repairServiceId;

  late final _is.ColumnInt customerId;

  late final _is.ColumnString itemDescription;

  late final _is.ColumnString issueDetails;

  late final _is.ColumnDouble estimatedCost;

  late final _is.ColumnDouble finalCost;

  late final _is.ColumnDateTime scheduledDate;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    repairServiceId,
    customerId,
    itemDescription,
    issueDetails,
    estimatedCost,
    finalCost,
    scheduledDate,
    status,
    createdAt,
    updatedAt,
  ];
}

class RepairRequestInclude extends _is.IncludeObject {
  RepairRequestInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RepairRequest.t;
}

class RepairRequestIncludeList extends _is.IncludeList {
  RepairRequestIncludeList._({
    _is.WhereExpressionBuilder<RepairRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RepairRequest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RepairRequest.t;
}

class RepairRequestRepository {
  const RepairRequestRepository._();

  /// Returns a list of [RepairRequest]s matching the given query parameters.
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
  Future<List<RepairRequest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RepairRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RepairRequestTable>? orderBy,
    _is.OrderByListBuilder<RepairRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RepairRequest>(
      where: where?.call(RepairRequest.t),
      orderBy: orderBy?.call(RepairRequest.t),
      orderByList: orderByList?.call(RepairRequest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RepairRequest]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RepairRequest.t`.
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
  _ida.Stream<List<RepairRequest>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RepairRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RepairRequestTable>? orderBy,
    _is.OrderByListBuilder<RepairRequestTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RepairRequest>(
      where: where?.call(RepairRequest.t),
      orderBy: orderBy?.call(RepairRequest.t),
      orderByList: orderByList?.call(RepairRequest.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RepairRequest] matching the given query parameters.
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
  Future<RepairRequest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RepairRequestTable>? where,
    int? offset,
    _is.OrderByBuilder<RepairRequestTable>? orderBy,
    _is.OrderByListBuilder<RepairRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RepairRequest>(
      where: where?.call(RepairRequest.t),
      orderBy: orderBy?.call(RepairRequest.t),
      orderByList: orderByList?.call(RepairRequest.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RepairRequest] by its [id] or null if no such row exists.
  Future<RepairRequest?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RepairRequest>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RepairRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [RepairRequest]s will have their `id` fields set.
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
  Future<List<RepairRequest>> insert(
    _is.DatabaseSession session,
    List<RepairRequest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RepairRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RepairRequest] and returns the inserted row.
  ///
  /// The returned [RepairRequest] will have its `id` field set.
  Future<RepairRequest> insertRow(
    _is.DatabaseSession session,
    RepairRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RepairRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RepairRequest]s in the list and returns the resulting rows.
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
  /// The returned [RepairRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RepairRequest>> upsert(
    _is.DatabaseSession session,
    List<RepairRequest> rows, {
    required _is.ColumnSelections<RepairRequestTable> conflictColumns,
    _is.ColumnSelections<RepairRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<RepairRequestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RepairRequest>(
      rows,
      conflictColumns: conflictColumns(RepairRequest.t),
      updateColumns: updateColumns?.call(RepairRequest.t),
      updateWhere: updateWhere?.call(RepairRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RepairRequest] and returns the resulting row.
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
  /// The returned [RepairRequest] will have its `id` field set.
  Future<RepairRequest?> upsertRow(
    _is.DatabaseSession session,
    RepairRequest row, {
    required _is.ColumnSelections<RepairRequestTable> conflictColumns,
    _is.ColumnSelections<RepairRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<RepairRequestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RepairRequest>(
      row,
      conflictColumns: conflictColumns(RepairRequest.t),
      updateColumns: updateColumns?.call(RepairRequest.t),
      updateWhere: updateWhere?.call(RepairRequest.t),
      transaction: transaction,
    );
  }

  /// Updates all [RepairRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RepairRequest>> update(
    _is.DatabaseSession session,
    List<RepairRequest> rows, {
    _is.ColumnSelections<RepairRequestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RepairRequest>(
      rows,
      columns: columns?.call(RepairRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RepairRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RepairRequest> updateRow(
    _is.DatabaseSession session,
    RepairRequest row, {
    _is.ColumnSelections<RepairRequestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RepairRequest>(
      row,
      columns: columns?.call(RepairRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RepairRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RepairRequest?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RepairRequestUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RepairRequest>(
      id,
      columnValues: columnValues(RepairRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RepairRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RepairRequest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RepairRequestUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RepairRequestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RepairRequestTable>? orderBy,
    _is.OrderByListBuilder<RepairRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RepairRequest>(
      columnValues: columnValues(RepairRequest.t.updateTable),
      where: where(RepairRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RepairRequest.t),
      orderByList: orderByList?.call(RepairRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RepairRequest]s in the list and returns the deleted rows.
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
  Future<List<RepairRequest>> delete(
    _is.DatabaseSession session,
    List<RepairRequest> rows, {
    _is.OrderByBuilder<RepairRequestTable>? orderBy,
    _is.OrderByListBuilder<RepairRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RepairRequest>(
      rows,
      orderBy: orderBy?.call(RepairRequest.t),
      orderByList: orderByList?.call(RepairRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RepairRequest].
  Future<RepairRequest> deleteRow(
    _is.DatabaseSession session,
    RepairRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RepairRequest>(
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
  Future<List<RepairRequest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RepairRequestTable> where,
    _is.OrderByBuilder<RepairRequestTable>? orderBy,
    _is.OrderByListBuilder<RepairRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RepairRequest>(
      where: where(RepairRequest.t),
      orderBy: orderBy?.call(RepairRequest.t),
      orderByList: orderByList?.call(RepairRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RepairRequestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RepairRequest>(
      where: where?.call(RepairRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RepairRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RepairRequestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RepairRequest>(
      where: where(RepairRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
