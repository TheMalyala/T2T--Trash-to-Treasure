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

abstract class Plan implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Plan._({
    this.id,
    required this.code,
    required this.owner,
    required this.demand,
    required this.terms,
    required this.state,
    required this.expires,
    required this.revision,
  });

  factory Plan({
    int? id,
    required String code,
    required String owner,
    required String demand,
    required String terms,
    required String state,
    required DateTime expires,
    required int revision,
  }) = _PlanImpl;

  factory Plan.fromJson(Map<String, dynamic> jsonSerialization) {
    return Plan(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      owner: jsonSerialization['owner'] as String,
      demand: jsonSerialization['demand'] as String,
      terms: jsonSerialization['terms'] as String,
      state: jsonSerialization['state'] as String,
      expires: _is.DateTimeJsonExtension.fromJson(jsonSerialization['expires']),
      revision: jsonSerialization['revision'] as int,
    );
  }

  static final t = PlanTable();

  static const db = PlanRepository._();

  @override
  int? id;

  String code;

  String owner;

  String demand;

  String terms;

  String state;

  DateTime expires;

  int revision;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Plan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Plan copyWith({
    int? id,
    String? code,
    String? owner,
    String? demand,
    String? terms,
    String? state,
    DateTime? expires,
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Plan',
      if (id != null) 'id': id,
      'code': code,
      'owner': owner,
      'demand': demand,
      'terms': terms,
      'state': state,
      'expires': expires.toJson(),
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Plan',
      if (id != null) 'id': id,
      'code': code,
      'owner': owner,
      'demand': demand,
      'terms': terms,
      'state': state,
      'expires': expires.toJson(),
      'revision': revision,
    };
  }

  static PlanInclude include() {
    return PlanInclude._();
  }

  static PlanIncludeList includeList({
    _is.WhereExpressionBuilder<PlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanTable>? orderBy,
    _is.OrderByListBuilder<PlanTable>? orderByList,
    PlanInclude? include,
  }) {
    return PlanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Plan.t),
      orderByList: orderByList?.call(Plan.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlanImpl extends Plan {
  _PlanImpl({
    int? id,
    required String code,
    required String owner,
    required String demand,
    required String terms,
    required String state,
    required DateTime expires,
    required int revision,
  }) : super._(
         id: id,
         code: code,
         owner: owner,
         demand: demand,
         terms: terms,
         state: state,
         expires: expires,
         revision: revision,
       );

  /// Returns a shallow copy of this [Plan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Plan copyWith({
    Object? id = _Undefined,
    String? code,
    String? owner,
    String? demand,
    String? terms,
    String? state,
    DateTime? expires,
    int? revision,
  }) {
    return Plan(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      owner: owner ?? this.owner,
      demand: demand ?? this.demand,
      terms: terms ?? this.terms,
      state: state ?? this.state,
      expires: expires ?? this.expires,
      revision: revision ?? this.revision,
    );
  }
}

class PlanUpdateTable extends _is.UpdateTable<PlanTable> {
  PlanUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) =>
      _is.ColumnValue(table.code, value);

  _is.ColumnValue<String, String> owner(String value) =>
      _is.ColumnValue(table.owner, value);

  _is.ColumnValue<String, String> demand(String value) =>
      _is.ColumnValue(table.demand, value);

  _is.ColumnValue<String, String> terms(String value) =>
      _is.ColumnValue(table.terms, value);

  _is.ColumnValue<String, String> state(String value) =>
      _is.ColumnValue(table.state, value);

  _is.ColumnValue<DateTime, DateTime> expires(DateTime value) =>
      _is.ColumnValue(table.expires, value);

  _is.ColumnValue<int, int> revision(int value) =>
      _is.ColumnValue(table.revision, value);
}

class PlanTable extends _is.Table<int?> {
  PlanTable({super.tableRelation}) : super(tableName: 't2t_plan') {
    updateTable = PlanUpdateTable(this);
    code = _is.ColumnString('code', this);
    owner = _is.ColumnString('owner', this);
    demand = _is.ColumnString('demand', this);
    terms = _is.ColumnString('terms', this);
    state = _is.ColumnString('state', this);
    expires = _is.ColumnDateTime('expires', this);
    revision = _is.ColumnInt('revision', this);
  }

  late final PlanUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnString owner;

  late final _is.ColumnString demand;

  late final _is.ColumnString terms;

  late final _is.ColumnString state;

  late final _is.ColumnDateTime expires;

  late final _is.ColumnInt revision;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    owner,
    demand,
    terms,
    state,
    expires,
    revision,
  ];
}

class PlanInclude extends _is.IncludeObject {
  PlanInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Plan.t;
}

class PlanIncludeList extends _is.IncludeList {
  PlanIncludeList._({
    _is.WhereExpressionBuilder<PlanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Plan.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Plan.t;
}

class PlanRepository {
  const PlanRepository._();

  /// Returns a list of [Plan]s matching the given query parameters.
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
  Future<List<Plan>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanTable>? orderBy,
    _is.OrderByListBuilder<PlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Plan>(
      where: where?.call(Plan.t),
      orderBy: orderBy?.call(Plan.t),
      orderByList: orderByList?.call(Plan.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Plan]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Plan.t`.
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
  _ida.Stream<List<Plan>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanTable>? orderBy,
    _is.OrderByListBuilder<PlanTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Plan>(
      where: where?.call(Plan.t),
      orderBy: orderBy?.call(Plan.t),
      orderByList: orderByList?.call(Plan.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Plan] matching the given query parameters.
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
  Future<Plan?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanTable>? where,
    int? offset,
    _is.OrderByBuilder<PlanTable>? orderBy,
    _is.OrderByListBuilder<PlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Plan>(
      where: where?.call(Plan.t),
      orderBy: orderBy?.call(Plan.t),
      orderByList: orderByList?.call(Plan.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Plan] by its [id] or null if no such row exists.
  Future<Plan?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Plan>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Plan]s in the list and returns the inserted rows.
  ///
  /// The returned [Plan]s will have their `id` fields set.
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
  Future<List<Plan>> insert(
    _is.DatabaseSession session,
    List<Plan> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Plan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Plan] and returns the inserted row.
  ///
  /// The returned [Plan] will have its `id` field set.
  Future<Plan> insertRow(
    _is.DatabaseSession session,
    Plan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Plan>(row, transaction: transaction);
  }

  /// Upserts all [Plan]s in the list and returns the resulting rows.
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
  /// The returned [Plan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Plan>> upsert(
    _is.DatabaseSession session,
    List<Plan> rows, {
    required _is.ColumnSelections<PlanTable> conflictColumns,
    _is.ColumnSelections<PlanTable>? updateColumns,
    _is.WhereExpressionBuilder<PlanTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Plan>(
      rows,
      conflictColumns: conflictColumns(Plan.t),
      updateColumns: updateColumns?.call(Plan.t),
      updateWhere: updateWhere?.call(Plan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Plan] and returns the resulting row.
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
  /// The returned [Plan] will have its `id` field set.
  Future<Plan?> upsertRow(
    _is.DatabaseSession session,
    Plan row, {
    required _is.ColumnSelections<PlanTable> conflictColumns,
    _is.ColumnSelections<PlanTable>? updateColumns,
    _is.WhereExpressionBuilder<PlanTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Plan>(
      row,
      conflictColumns: conflictColumns(Plan.t),
      updateColumns: updateColumns?.call(Plan.t),
      updateWhere: updateWhere?.call(Plan.t),
      transaction: transaction,
    );
  }

  /// Updates all [Plan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Plan>> update(
    _is.DatabaseSession session,
    List<Plan> rows, {
    _is.ColumnSelections<PlanTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Plan>(
      rows,
      columns: columns?.call(Plan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Plan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Plan> updateRow(
    _is.DatabaseSession session,
    Plan row, {
    _is.ColumnSelections<PlanTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Plan>(
      row,
      columns: columns?.call(Plan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Plan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Plan?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PlanUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Plan>(
      id,
      columnValues: columnValues(Plan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Plan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Plan>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PlanUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PlanTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanTable>? orderBy,
    _is.OrderByListBuilder<PlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Plan>(
      columnValues: columnValues(Plan.t.updateTable),
      where: where(Plan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Plan.t),
      orderByList: orderByList?.call(Plan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Plan]s in the list and returns the deleted rows.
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
  Future<List<Plan>> delete(
    _is.DatabaseSession session,
    List<Plan> rows, {
    _is.OrderByBuilder<PlanTable>? orderBy,
    _is.OrderByListBuilder<PlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Plan>(
      rows,
      orderBy: orderBy?.call(Plan.t),
      orderByList: orderByList?.call(Plan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Plan].
  Future<Plan> deleteRow(
    _is.DatabaseSession session,
    Plan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Plan>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Plan>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlanTable> where,
    _is.OrderByBuilder<PlanTable>? orderBy,
    _is.OrderByListBuilder<PlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Plan>(
      where: where(Plan.t),
      orderBy: orderBy?.call(Plan.t),
      orderByList: orderByList?.call(Plan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Plan>(
      where: where?.call(Plan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Plan] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlanTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Plan>(
      where: where(Plan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
