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

/// Audit trail of administrative moderation, verification, and governance actions.
abstract class AdminAction
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AdminAction._({
    this.id,
    required this.adminUserId,
    required this.actionType,
    required this.targetEntity,
    required this.targetId,
    this.reason,
    this.metadataJson,
    required this.createdAt,
  });

  factory AdminAction({
    int? id,
    required int adminUserId,
    required String actionType,
    required String targetEntity,
    required int targetId,
    String? reason,
    String? metadataJson,
    required DateTime createdAt,
  }) = _AdminActionImpl;

  factory AdminAction.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminAction(
      id: jsonSerialization['id'] as int?,
      adminUserId: jsonSerialization['adminUserId'] as int,
      actionType: jsonSerialization['actionType'] as String,
      targetEntity: jsonSerialization['targetEntity'] as String,
      targetId: jsonSerialization['targetId'] as int,
      reason: jsonSerialization['reason'] as String?,
      metadataJson: jsonSerialization['metadataJson'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = AdminActionTable();

  static const db = AdminActionRepository._();

  @override
  int? id;

  int adminUserId;

  String actionType;

  String targetEntity;

  int targetId;

  String? reason;

  String? metadataJson;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AdminAction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AdminAction copyWith({
    int? id,
    int? adminUserId,
    String? actionType,
    String? targetEntity,
    int? targetId,
    String? reason,
    String? metadataJson,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminAction',
      if (id != null) 'id': id,
      'adminUserId': adminUserId,
      'actionType': actionType,
      'targetEntity': targetEntity,
      'targetId': targetId,
      if (reason != null) 'reason': reason,
      if (metadataJson != null) 'metadataJson': metadataJson,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminAction',
      if (id != null) 'id': id,
      'adminUserId': adminUserId,
      'actionType': actionType,
      'targetEntity': targetEntity,
      'targetId': targetId,
      if (reason != null) 'reason': reason,
      if (metadataJson != null) 'metadataJson': metadataJson,
      'createdAt': createdAt.toJson(),
    };
  }

  static AdminActionInclude include() {
    return AdminActionInclude._();
  }

  static AdminActionIncludeList includeList({
    _is.WhereExpressionBuilder<AdminActionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminActionTable>? orderBy,
    _is.OrderByListBuilder<AdminActionTable>? orderByList,
    AdminActionInclude? include,
  }) {
    return AdminActionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AdminAction.t),
      orderByList: orderByList?.call(AdminAction.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AdminActionImpl extends AdminAction {
  _AdminActionImpl({
    int? id,
    required int adminUserId,
    required String actionType,
    required String targetEntity,
    required int targetId,
    String? reason,
    String? metadataJson,
    required DateTime createdAt,
  }) : super._(
         id: id,
         adminUserId: adminUserId,
         actionType: actionType,
         targetEntity: targetEntity,
         targetId: targetId,
         reason: reason,
         metadataJson: metadataJson,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AdminAction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AdminAction copyWith({
    Object? id = _Undefined,
    int? adminUserId,
    String? actionType,
    String? targetEntity,
    int? targetId,
    Object? reason = _Undefined,
    Object? metadataJson = _Undefined,
    DateTime? createdAt,
  }) {
    return AdminAction(
      id: id is int? ? id : this.id,
      adminUserId: adminUserId ?? this.adminUserId,
      actionType: actionType ?? this.actionType,
      targetEntity: targetEntity ?? this.targetEntity,
      targetId: targetId ?? this.targetId,
      reason: reason is String? ? reason : this.reason,
      metadataJson: metadataJson is String? ? metadataJson : this.metadataJson,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class AdminActionUpdateTable extends _is.UpdateTable<AdminActionTable> {
  AdminActionUpdateTable(super.table);

  _is.ColumnValue<int, int> adminUserId(int value) => _is.ColumnValue(
    table.adminUserId,
    value,
  );

  _is.ColumnValue<String, String> actionType(String value) => _is.ColumnValue(
    table.actionType,
    value,
  );

  _is.ColumnValue<String, String> targetEntity(String value) => _is.ColumnValue(
    table.targetEntity,
    value,
  );

  _is.ColumnValue<int, int> targetId(int value) => _is.ColumnValue(
    table.targetId,
    value,
  );

  _is.ColumnValue<String, String> reason(String? value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<String, String> metadataJson(String? value) =>
      _is.ColumnValue(
        table.metadataJson,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class AdminActionTable extends _is.Table<int?> {
  AdminActionTable({super.tableRelation}) : super(tableName: 'admin_actions') {
    updateTable = AdminActionUpdateTable(this);
    adminUserId = _is.ColumnInt(
      'adminUserId',
      this,
    );
    actionType = _is.ColumnString(
      'actionType',
      this,
    );
    targetEntity = _is.ColumnString(
      'targetEntity',
      this,
    );
    targetId = _is.ColumnInt(
      'targetId',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    metadataJson = _is.ColumnString(
      'metadataJson',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final AdminActionUpdateTable updateTable;

  late final _is.ColumnInt adminUserId;

  late final _is.ColumnString actionType;

  late final _is.ColumnString targetEntity;

  late final _is.ColumnInt targetId;

  late final _is.ColumnString reason;

  late final _is.ColumnString metadataJson;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    adminUserId,
    actionType,
    targetEntity,
    targetId,
    reason,
    metadataJson,
    createdAt,
  ];
}

class AdminActionInclude extends _is.IncludeObject {
  AdminActionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AdminAction.t;
}

class AdminActionIncludeList extends _is.IncludeList {
  AdminActionIncludeList._({
    _is.WhereExpressionBuilder<AdminActionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AdminAction.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AdminAction.t;
}

class AdminActionRepository {
  const AdminActionRepository._();

  /// Returns a list of [AdminAction]s matching the given query parameters.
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
  Future<List<AdminAction>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminActionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminActionTable>? orderBy,
    _is.OrderByListBuilder<AdminActionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AdminAction>(
      where: where?.call(AdminAction.t),
      orderBy: orderBy?.call(AdminAction.t),
      orderByList: orderByList?.call(AdminAction.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AdminAction]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AdminAction.t`.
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
  _ida.Stream<List<AdminAction>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminActionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminActionTable>? orderBy,
    _is.OrderByListBuilder<AdminActionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AdminAction>(
      where: where?.call(AdminAction.t),
      orderBy: orderBy?.call(AdminAction.t),
      orderByList: orderByList?.call(AdminAction.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AdminAction] matching the given query parameters.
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
  Future<AdminAction?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminActionTable>? where,
    int? offset,
    _is.OrderByBuilder<AdminActionTable>? orderBy,
    _is.OrderByListBuilder<AdminActionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AdminAction>(
      where: where?.call(AdminAction.t),
      orderBy: orderBy?.call(AdminAction.t),
      orderByList: orderByList?.call(AdminAction.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AdminAction] by its [id] or null if no such row exists.
  Future<AdminAction?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AdminAction>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AdminAction]s in the list and returns the inserted rows.
  ///
  /// The returned [AdminAction]s will have their `id` fields set.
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
  Future<List<AdminAction>> insert(
    _is.DatabaseSession session,
    List<AdminAction> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AdminAction>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AdminAction] and returns the inserted row.
  ///
  /// The returned [AdminAction] will have its `id` field set.
  Future<AdminAction> insertRow(
    _is.DatabaseSession session,
    AdminAction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AdminAction>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AdminAction]s in the list and returns the resulting rows.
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
  /// The returned [AdminAction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminAction>> upsert(
    _is.DatabaseSession session,
    List<AdminAction> rows, {
    required _is.ColumnSelections<AdminActionTable> conflictColumns,
    _is.ColumnSelections<AdminActionTable>? updateColumns,
    _is.WhereExpressionBuilder<AdminActionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AdminAction>(
      rows,
      conflictColumns: conflictColumns(AdminAction.t),
      updateColumns: updateColumns?.call(AdminAction.t),
      updateWhere: updateWhere?.call(AdminAction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AdminAction] and returns the resulting row.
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
  /// The returned [AdminAction] will have its `id` field set.
  Future<AdminAction?> upsertRow(
    _is.DatabaseSession session,
    AdminAction row, {
    required _is.ColumnSelections<AdminActionTable> conflictColumns,
    _is.ColumnSelections<AdminActionTable>? updateColumns,
    _is.WhereExpressionBuilder<AdminActionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AdminAction>(
      row,
      conflictColumns: conflictColumns(AdminAction.t),
      updateColumns: updateColumns?.call(AdminAction.t),
      updateWhere: updateWhere?.call(AdminAction.t),
      transaction: transaction,
    );
  }

  /// Updates all [AdminAction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminAction>> update(
    _is.DatabaseSession session,
    List<AdminAction> rows, {
    _is.ColumnSelections<AdminActionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AdminAction>(
      rows,
      columns: columns?.call(AdminAction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AdminAction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AdminAction> updateRow(
    _is.DatabaseSession session,
    AdminAction row, {
    _is.ColumnSelections<AdminActionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AdminAction>(
      row,
      columns: columns?.call(AdminAction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AdminAction] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AdminAction?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AdminActionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AdminAction>(
      id,
      columnValues: columnValues(AdminAction.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AdminAction]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminAction>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AdminActionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AdminActionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminActionTable>? orderBy,
    _is.OrderByListBuilder<AdminActionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AdminAction>(
      columnValues: columnValues(AdminAction.t.updateTable),
      where: where(AdminAction.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AdminAction.t),
      orderByList: orderByList?.call(AdminAction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AdminAction]s in the list and returns the deleted rows.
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
  Future<List<AdminAction>> delete(
    _is.DatabaseSession session,
    List<AdminAction> rows, {
    _is.OrderByBuilder<AdminActionTable>? orderBy,
    _is.OrderByListBuilder<AdminActionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AdminAction>(
      rows,
      orderBy: orderBy?.call(AdminAction.t),
      orderByList: orderByList?.call(AdminAction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AdminAction].
  Future<AdminAction> deleteRow(
    _is.DatabaseSession session,
    AdminAction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AdminAction>(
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
  Future<List<AdminAction>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AdminActionTable> where,
    _is.OrderByBuilder<AdminActionTable>? orderBy,
    _is.OrderByListBuilder<AdminActionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AdminAction>(
      where: where(AdminAction.t),
      orderBy: orderBy?.call(AdminAction.t),
      orderByList: orderByList?.call(AdminAction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminActionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AdminAction>(
      where: where?.call(AdminAction.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AdminAction] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AdminActionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AdminAction>(
      where: where(AdminAction.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
