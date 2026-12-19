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

/// Role assignment record supporting multi-role RBAC.
abstract class UserRoleAssignment
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserRoleAssignment._({
    this.id,
    required this.userId,
    required this.role,
    this.assignedByUserId,
    bool? isActive,
    required this.createdAt,
  }) : isActive = isActive ?? true;

  factory UserRoleAssignment({
    int? id,
    required int userId,
    required String role,
    int? assignedByUserId,
    bool? isActive,
    required DateTime createdAt,
  }) = _UserRoleAssignmentImpl;

  factory UserRoleAssignment.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserRoleAssignment(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      role: jsonSerialization['role'] as String,
      assignedByUserId: jsonSerialization['assignedByUserId'] as int?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = UserRoleAssignmentTable();

  static const db = UserRoleAssignmentRepository._();

  @override
  int? id;

  int userId;

  String role;

  int? assignedByUserId;

  bool isActive;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserRoleAssignment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserRoleAssignment copyWith({
    int? id,
    int? userId,
    String? role,
    int? assignedByUserId,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserRoleAssignment',
      if (id != null) 'id': id,
      'userId': userId,
      'role': role,
      if (assignedByUserId != null) 'assignedByUserId': assignedByUserId,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserRoleAssignment',
      if (id != null) 'id': id,
      'userId': userId,
      'role': role,
      if (assignedByUserId != null) 'assignedByUserId': assignedByUserId,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  static UserRoleAssignmentInclude include() {
    return UserRoleAssignmentInclude._();
  }

  static UserRoleAssignmentIncludeList includeList({
    _is.WhereExpressionBuilder<UserRoleAssignmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserRoleAssignmentTable>? orderBy,
    _is.OrderByListBuilder<UserRoleAssignmentTable>? orderByList,
    UserRoleAssignmentInclude? include,
  }) {
    return UserRoleAssignmentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserRoleAssignment.t),
      orderByList: orderByList?.call(UserRoleAssignment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserRoleAssignmentImpl extends UserRoleAssignment {
  _UserRoleAssignmentImpl({
    int? id,
    required int userId,
    required String role,
    int? assignedByUserId,
    bool? isActive,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         role: role,
         assignedByUserId: assignedByUserId,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [UserRoleAssignment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserRoleAssignment copyWith({
    Object? id = _Undefined,
    int? userId,
    String? role,
    Object? assignedByUserId = _Undefined,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return UserRoleAssignment(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      assignedByUserId: assignedByUserId is int?
          ? assignedByUserId
          : this.assignedByUserId,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class UserRoleAssignmentUpdateTable
    extends _is.UpdateTable<UserRoleAssignmentTable> {
  UserRoleAssignmentUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<int, int> assignedByUserId(int? value) => _is.ColumnValue(
    table.assignedByUserId,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class UserRoleAssignmentTable extends _is.Table<int?> {
  UserRoleAssignmentTable({super.tableRelation})
    : super(tableName: 'user_roles') {
    updateTable = UserRoleAssignmentUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    assignedByUserId = _is.ColumnInt(
      'assignedByUserId',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final UserRoleAssignmentUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnString role;

  late final _is.ColumnInt assignedByUserId;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    role,
    assignedByUserId,
    isActive,
    createdAt,
  ];
}

class UserRoleAssignmentInclude extends _is.IncludeObject {
  UserRoleAssignmentInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserRoleAssignment.t;
}

class UserRoleAssignmentIncludeList extends _is.IncludeList {
  UserRoleAssignmentIncludeList._({
    _is.WhereExpressionBuilder<UserRoleAssignmentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserRoleAssignment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserRoleAssignment.t;
}

class UserRoleAssignmentRepository {
  const UserRoleAssignmentRepository._();

  /// Returns a list of [UserRoleAssignment]s matching the given query parameters.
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
  Future<List<UserRoleAssignment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserRoleAssignmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserRoleAssignmentTable>? orderBy,
    _is.OrderByListBuilder<UserRoleAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserRoleAssignment>(
      where: where?.call(UserRoleAssignment.t),
      orderBy: orderBy?.call(UserRoleAssignment.t),
      orderByList: orderByList?.call(UserRoleAssignment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserRoleAssignment]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `UserRoleAssignment.t`.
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
  _ida.Stream<List<UserRoleAssignment>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserRoleAssignmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserRoleAssignmentTable>? orderBy,
    _is.OrderByListBuilder<UserRoleAssignmentTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserRoleAssignment>(
      where: where?.call(UserRoleAssignment.t),
      orderBy: orderBy?.call(UserRoleAssignment.t),
      orderByList: orderByList?.call(UserRoleAssignment.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserRoleAssignment] matching the given query parameters.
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
  Future<UserRoleAssignment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserRoleAssignmentTable>? where,
    int? offset,
    _is.OrderByBuilder<UserRoleAssignmentTable>? orderBy,
    _is.OrderByListBuilder<UserRoleAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserRoleAssignment>(
      where: where?.call(UserRoleAssignment.t),
      orderBy: orderBy?.call(UserRoleAssignment.t),
      orderByList: orderByList?.call(UserRoleAssignment.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserRoleAssignment] by its [id] or null if no such row exists.
  Future<UserRoleAssignment?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserRoleAssignment>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserRoleAssignment]s in the list and returns the inserted rows.
  ///
  /// The returned [UserRoleAssignment]s will have their `id` fields set.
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
  Future<List<UserRoleAssignment>> insert(
    _is.DatabaseSession session,
    List<UserRoleAssignment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserRoleAssignment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserRoleAssignment] and returns the inserted row.
  ///
  /// The returned [UserRoleAssignment] will have its `id` field set.
  Future<UserRoleAssignment> insertRow(
    _is.DatabaseSession session,
    UserRoleAssignment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserRoleAssignment>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserRoleAssignment]s in the list and returns the resulting rows.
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
  /// The returned [UserRoleAssignment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserRoleAssignment>> upsert(
    _is.DatabaseSession session,
    List<UserRoleAssignment> rows, {
    required _is.ColumnSelections<UserRoleAssignmentTable> conflictColumns,
    _is.ColumnSelections<UserRoleAssignmentTable>? updateColumns,
    _is.WhereExpressionBuilder<UserRoleAssignmentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserRoleAssignment>(
      rows,
      conflictColumns: conflictColumns(UserRoleAssignment.t),
      updateColumns: updateColumns?.call(UserRoleAssignment.t),
      updateWhere: updateWhere?.call(UserRoleAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserRoleAssignment] and returns the resulting row.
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
  /// The returned [UserRoleAssignment] will have its `id` field set.
  Future<UserRoleAssignment?> upsertRow(
    _is.DatabaseSession session,
    UserRoleAssignment row, {
    required _is.ColumnSelections<UserRoleAssignmentTable> conflictColumns,
    _is.ColumnSelections<UserRoleAssignmentTable>? updateColumns,
    _is.WhereExpressionBuilder<UserRoleAssignmentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserRoleAssignment>(
      row,
      conflictColumns: conflictColumns(UserRoleAssignment.t),
      updateColumns: updateColumns?.call(UserRoleAssignment.t),
      updateWhere: updateWhere?.call(UserRoleAssignment.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserRoleAssignment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserRoleAssignment>> update(
    _is.DatabaseSession session,
    List<UserRoleAssignment> rows, {
    _is.ColumnSelections<UserRoleAssignmentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserRoleAssignment>(
      rows,
      columns: columns?.call(UserRoleAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserRoleAssignment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserRoleAssignment> updateRow(
    _is.DatabaseSession session,
    UserRoleAssignment row, {
    _is.ColumnSelections<UserRoleAssignmentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserRoleAssignment>(
      row,
      columns: columns?.call(UserRoleAssignment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserRoleAssignment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserRoleAssignment?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserRoleAssignmentUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserRoleAssignment>(
      id,
      columnValues: columnValues(UserRoleAssignment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserRoleAssignment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserRoleAssignment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserRoleAssignmentUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<UserRoleAssignmentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserRoleAssignmentTable>? orderBy,
    _is.OrderByListBuilder<UserRoleAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserRoleAssignment>(
      columnValues: columnValues(UserRoleAssignment.t.updateTable),
      where: where(UserRoleAssignment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserRoleAssignment.t),
      orderByList: orderByList?.call(UserRoleAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserRoleAssignment]s in the list and returns the deleted rows.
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
  Future<List<UserRoleAssignment>> delete(
    _is.DatabaseSession session,
    List<UserRoleAssignment> rows, {
    _is.OrderByBuilder<UserRoleAssignmentTable>? orderBy,
    _is.OrderByListBuilder<UserRoleAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserRoleAssignment>(
      rows,
      orderBy: orderBy?.call(UserRoleAssignment.t),
      orderByList: orderByList?.call(UserRoleAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserRoleAssignment].
  Future<UserRoleAssignment> deleteRow(
    _is.DatabaseSession session,
    UserRoleAssignment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserRoleAssignment>(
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
  Future<List<UserRoleAssignment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserRoleAssignmentTable> where,
    _is.OrderByBuilder<UserRoleAssignmentTable>? orderBy,
    _is.OrderByListBuilder<UserRoleAssignmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserRoleAssignment>(
      where: where(UserRoleAssignment.t),
      orderBy: orderBy?.call(UserRoleAssignment.t),
      orderByList: orderByList?.call(UserRoleAssignment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserRoleAssignmentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserRoleAssignment>(
      where: where?.call(UserRoleAssignment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserRoleAssignment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserRoleAssignmentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserRoleAssignment>(
      where: where(UserRoleAssignment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
