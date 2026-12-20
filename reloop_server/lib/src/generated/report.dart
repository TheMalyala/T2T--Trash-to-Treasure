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

abstract class HotspotReport
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  HotspotReport._({
    this.id,
    required this.code,
    required this.actor,
    required this.created,
  });

  factory HotspotReport({
    int? id,
    required String code,
    required String actor,
    required DateTime created,
  }) = _HotspotReportImpl;

  factory HotspotReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return HotspotReport(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      actor: jsonSerialization['actor'] as String,
      created: _is.DateTimeJsonExtension.fromJson(jsonSerialization['created']),
    );
  }

  static final t = HotspotReportTable();

  static const db = HotspotReportRepository._();

  @override
  int? id;

  String code;

  String actor;

  DateTime created;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HotspotReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HotspotReport copyWith({
    int? id,
    String? code,
    String? actor,
    DateTime? created,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HotspotReport',
      if (id != null) 'id': id,
      'code': code,
      'actor': actor,
      'created': created.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HotspotReport',
      if (id != null) 'id': id,
      'code': code,
      'actor': actor,
      'created': created.toJson(),
    };
  }

  static HotspotReportInclude include() {
    return HotspotReportInclude._();
  }

  static HotspotReportIncludeList includeList({
    _is.WhereExpressionBuilder<HotspotReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HotspotReportTable>? orderBy,
    _is.OrderByListBuilder<HotspotReportTable>? orderByList,
    HotspotReportInclude? include,
  }) {
    return HotspotReportIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HotspotReport.t),
      orderByList: orderByList?.call(HotspotReport.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HotspotReportImpl extends HotspotReport {
  _HotspotReportImpl({
    int? id,
    required String code,
    required String actor,
    required DateTime created,
  }) : super._(id: id, code: code, actor: actor, created: created);

  /// Returns a shallow copy of this [HotspotReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HotspotReport copyWith({
    Object? id = _Undefined,
    String? code,
    String? actor,
    DateTime? created,
  }) {
    return HotspotReport(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      actor: actor ?? this.actor,
      created: created ?? this.created,
    );
  }
}

class HotspotReportUpdateTable extends _is.UpdateTable<HotspotReportTable> {
  HotspotReportUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) =>
      _is.ColumnValue(table.code, value);

  _is.ColumnValue<String, String> actor(String value) =>
      _is.ColumnValue(table.actor, value);

  _is.ColumnValue<DateTime, DateTime> created(DateTime value) =>
      _is.ColumnValue(table.created, value);
}

class HotspotReportTable extends _is.Table<int?> {
  HotspotReportTable({super.tableRelation})
    : super(tableName: 't2t_report') {
    updateTable = HotspotReportUpdateTable(this);
    code = _is.ColumnString('code', this);
    actor = _is.ColumnString('actor', this);
    created = _is.ColumnDateTime('created', this);
  }

  late final HotspotReportUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnString actor;

  late final _is.ColumnDateTime created;

  @override
  List<_is.Column> get columns => [id, code, actor, created];
}

class HotspotReportInclude extends _is.IncludeObject {
  HotspotReportInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => HotspotReport.t;
}

class HotspotReportIncludeList extends _is.IncludeList {
  HotspotReportIncludeList._({
    _is.WhereExpressionBuilder<HotspotReportTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HotspotReport.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HotspotReport.t;
}

class HotspotReportRepository {
  const HotspotReportRepository._();

  /// Returns a list of [HotspotReport]s matching the given query parameters.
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
  Future<List<HotspotReport>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HotspotReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HotspotReportTable>? orderBy,
    _is.OrderByListBuilder<HotspotReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HotspotReport>(
      where: where?.call(HotspotReport.t),
      orderBy: orderBy?.call(HotspotReport.t),
      orderByList: orderByList?.call(HotspotReport.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HotspotReport]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `HotspotReport.t`.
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
  _ida.Stream<List<HotspotReport>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HotspotReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HotspotReportTable>? orderBy,
    _is.OrderByListBuilder<HotspotReportTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HotspotReport>(
      where: where?.call(HotspotReport.t),
      orderBy: orderBy?.call(HotspotReport.t),
      orderByList: orderByList?.call(HotspotReport.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HotspotReport] matching the given query parameters.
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
  Future<HotspotReport?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HotspotReportTable>? where,
    int? offset,
    _is.OrderByBuilder<HotspotReportTable>? orderBy,
    _is.OrderByListBuilder<HotspotReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HotspotReport>(
      where: where?.call(HotspotReport.t),
      orderBy: orderBy?.call(HotspotReport.t),
      orderByList: orderByList?.call(HotspotReport.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HotspotReport] by its [id] or null if no such row exists.
  Future<HotspotReport?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HotspotReport>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HotspotReport]s in the list and returns the inserted rows.
  ///
  /// The returned [HotspotReport]s will have their `id` fields set.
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
  Future<List<HotspotReport>> insert(
    _is.DatabaseSession session,
    List<HotspotReport> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HotspotReport>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HotspotReport] and returns the inserted row.
  ///
  /// The returned [HotspotReport] will have its `id` field set.
  Future<HotspotReport> insertRow(
    _is.DatabaseSession session,
    HotspotReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HotspotReport>(row, transaction: transaction);
  }

  /// Upserts all [HotspotReport]s in the list and returns the resulting rows.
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
  /// The returned [HotspotReport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HotspotReport>> upsert(
    _is.DatabaseSession session,
    List<HotspotReport> rows, {
    required _is.ColumnSelections<HotspotReportTable> conflictColumns,
    _is.ColumnSelections<HotspotReportTable>? updateColumns,
    _is.WhereExpressionBuilder<HotspotReportTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HotspotReport>(
      rows,
      conflictColumns: conflictColumns(HotspotReport.t),
      updateColumns: updateColumns?.call(HotspotReport.t),
      updateWhere: updateWhere?.call(HotspotReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HotspotReport] and returns the resulting row.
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
  /// The returned [HotspotReport] will have its `id` field set.
  Future<HotspotReport?> upsertRow(
    _is.DatabaseSession session,
    HotspotReport row, {
    required _is.ColumnSelections<HotspotReportTable> conflictColumns,
    _is.ColumnSelections<HotspotReportTable>? updateColumns,
    _is.WhereExpressionBuilder<HotspotReportTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HotspotReport>(
      row,
      conflictColumns: conflictColumns(HotspotReport.t),
      updateColumns: updateColumns?.call(HotspotReport.t),
      updateWhere: updateWhere?.call(HotspotReport.t),
      transaction: transaction,
    );
  }

  /// Updates all [HotspotReport]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HotspotReport>> update(
    _is.DatabaseSession session,
    List<HotspotReport> rows, {
    _is.ColumnSelections<HotspotReportTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HotspotReport>(
      rows,
      columns: columns?.call(HotspotReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HotspotReport]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HotspotReport> updateRow(
    _is.DatabaseSession session,
    HotspotReport row, {
    _is.ColumnSelections<HotspotReportTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HotspotReport>(
      row,
      columns: columns?.call(HotspotReport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HotspotReport] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HotspotReport?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HotspotReportUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HotspotReport>(
      id,
      columnValues: columnValues(HotspotReport.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HotspotReport]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HotspotReport>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HotspotReportUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HotspotReportTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HotspotReportTable>? orderBy,
    _is.OrderByListBuilder<HotspotReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HotspotReport>(
      columnValues: columnValues(HotspotReport.t.updateTable),
      where: where(HotspotReport.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HotspotReport.t),
      orderByList: orderByList?.call(HotspotReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HotspotReport]s in the list and returns the deleted rows.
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
  Future<List<HotspotReport>> delete(
    _is.DatabaseSession session,
    List<HotspotReport> rows, {
    _is.OrderByBuilder<HotspotReportTable>? orderBy,
    _is.OrderByListBuilder<HotspotReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HotspotReport>(
      rows,
      orderBy: orderBy?.call(HotspotReport.t),
      orderByList: orderByList?.call(HotspotReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HotspotReport].
  Future<HotspotReport> deleteRow(
    _is.DatabaseSession session,
    HotspotReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HotspotReport>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HotspotReport>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HotspotReportTable> where,
    _is.OrderByBuilder<HotspotReportTable>? orderBy,
    _is.OrderByListBuilder<HotspotReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HotspotReport>(
      where: where(HotspotReport.t),
      orderBy: orderBy?.call(HotspotReport.t),
      orderByList: orderByList?.call(HotspotReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HotspotReportTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HotspotReport>(
      where: where?.call(HotspotReport.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HotspotReport] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HotspotReportTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HotspotReport>(
      where: where(HotspotReport.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
