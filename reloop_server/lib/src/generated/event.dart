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

abstract class ExchangeEvent
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ExchangeEvent._({
    this.id,
    required this.eventKey,
    required this.memberId,
    required this.action,
    required this.createdAt,
    required this.data,
  });

  factory ExchangeEvent({
    int? id,
    required String eventKey,
    required int memberId,
    required String action,
    required DateTime createdAt,
    required String data,
  }) = _ExchangeEventImpl;

  factory ExchangeEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExchangeEvent(
      id: jsonSerialization['id'] as int?,
      eventKey: jsonSerialization['eventKey'] as String,
      memberId: jsonSerialization['memberId'] as int,
      action: jsonSerialization['action'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      data: jsonSerialization['data'] as String,
    );
  }

  static final t = ExchangeEventTable();

  static const db = ExchangeEventRepository._();

  @override
  int? id;

  String eventKey;

  int memberId;

  String action;

  DateTime createdAt;

  String data;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ExchangeEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ExchangeEvent copyWith({
    int? id,
    String? eventKey,
    int? memberId,
    String? action,
    DateTime? createdAt,
    String? data,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExchangeEvent',
      if (id != null) 'id': id,
      'eventKey': eventKey,
      'memberId': memberId,
      'action': action,
      'createdAt': createdAt.toJson(),
      'data': data,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExchangeEvent',
      if (id != null) 'id': id,
      'eventKey': eventKey,
      'memberId': memberId,
      'action': action,
      'createdAt': createdAt.toJson(),
      'data': data,
    };
  }

  static ExchangeEventInclude include() {
    return ExchangeEventInclude._();
  }

  static ExchangeEventIncludeList includeList({
    _is.WhereExpressionBuilder<ExchangeEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExchangeEventTable>? orderBy,
    _is.OrderByListBuilder<ExchangeEventTable>? orderByList,
    ExchangeEventInclude? include,
  }) {
    return ExchangeEventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExchangeEvent.t),
      orderByList: orderByList?.call(ExchangeEvent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExchangeEventImpl extends ExchangeEvent {
  _ExchangeEventImpl({
    int? id,
    required String eventKey,
    required int memberId,
    required String action,
    required DateTime createdAt,
    required String data,
  }) : super._(
         id: id,
         eventKey: eventKey,
         memberId: memberId,
         action: action,
         createdAt: createdAt,
         data: data,
       );

  /// Returns a shallow copy of this [ExchangeEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ExchangeEvent copyWith({
    Object? id = _Undefined,
    String? eventKey,
    int? memberId,
    String? action,
    DateTime? createdAt,
    String? data,
  }) {
    return ExchangeEvent(
      id: id is int? ? id : this.id,
      eventKey: eventKey ?? this.eventKey,
      memberId: memberId ?? this.memberId,
      action: action ?? this.action,
      createdAt: createdAt ?? this.createdAt,
      data: data ?? this.data,
    );
  }
}

class ExchangeEventUpdateTable extends _is.UpdateTable<ExchangeEventTable> {
  ExchangeEventUpdateTable(super.table);

  _is.ColumnValue<String, String> eventKey(String value) =>
      _is.ColumnValue(table.eventKey, value);

  _is.ColumnValue<int, int> memberId(int value) =>
      _is.ColumnValue(table.memberId, value);

  _is.ColumnValue<String, String> action(String value) =>
      _is.ColumnValue(table.action, value);

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(table.createdAt, value);

  _is.ColumnValue<String, String> data(String value) =>
      _is.ColumnValue(table.data, value);
}

class ExchangeEventTable extends _is.Table<int?> {
  ExchangeEventTable({super.tableRelation}) : super(tableName: 't2t_event') {
    updateTable = ExchangeEventUpdateTable(this);
    eventKey = _is.ColumnString('eventKey', this);
    memberId = _is.ColumnInt('memberId', this);
    action = _is.ColumnString('action', this);
    createdAt = _is.ColumnDateTime('createdAt', this);
    data = _is.ColumnString('data', this);
  }

  late final ExchangeEventUpdateTable updateTable;

  late final _is.ColumnString eventKey;

  late final _is.ColumnInt memberId;

  late final _is.ColumnString action;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnString data;

  @override
  List<_is.Column> get columns => [
    id,
    eventKey,
    memberId,
    action,
    createdAt,
    data,
  ];
}

class ExchangeEventInclude extends _is.IncludeObject {
  ExchangeEventInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ExchangeEvent.t;
}

class ExchangeEventIncludeList extends _is.IncludeList {
  ExchangeEventIncludeList._({
    _is.WhereExpressionBuilder<ExchangeEventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ExchangeEvent.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ExchangeEvent.t;
}

class ExchangeEventRepository {
  const ExchangeEventRepository._();

  /// Returns a list of [ExchangeEvent]s matching the given query parameters.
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
  Future<List<ExchangeEvent>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExchangeEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExchangeEventTable>? orderBy,
    _is.OrderByListBuilder<ExchangeEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ExchangeEvent>(
      where: where?.call(ExchangeEvent.t),
      orderBy: orderBy?.call(ExchangeEvent.t),
      orderByList: orderByList?.call(ExchangeEvent.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ExchangeEvent]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ExchangeEvent.t`.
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
  _ida.Stream<List<ExchangeEvent>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExchangeEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExchangeEventTable>? orderBy,
    _is.OrderByListBuilder<ExchangeEventTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ExchangeEvent>(
      where: where?.call(ExchangeEvent.t),
      orderBy: orderBy?.call(ExchangeEvent.t),
      orderByList: orderByList?.call(ExchangeEvent.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ExchangeEvent] matching the given query parameters.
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
  Future<ExchangeEvent?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExchangeEventTable>? where,
    int? offset,
    _is.OrderByBuilder<ExchangeEventTable>? orderBy,
    _is.OrderByListBuilder<ExchangeEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ExchangeEvent>(
      where: where?.call(ExchangeEvent.t),
      orderBy: orderBy?.call(ExchangeEvent.t),
      orderByList: orderByList?.call(ExchangeEvent.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ExchangeEvent] by its [id] or null if no such row exists.
  Future<ExchangeEvent?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ExchangeEvent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ExchangeEvent]s in the list and returns the inserted rows.
  ///
  /// The returned [ExchangeEvent]s will have their `id` fields set.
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
  Future<List<ExchangeEvent>> insert(
    _is.DatabaseSession session,
    List<ExchangeEvent> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ExchangeEvent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ExchangeEvent] and returns the inserted row.
  ///
  /// The returned [ExchangeEvent] will have its `id` field set.
  Future<ExchangeEvent> insertRow(
    _is.DatabaseSession session,
    ExchangeEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ExchangeEvent>(row, transaction: transaction);
  }

  /// Upserts all [ExchangeEvent]s in the list and returns the resulting rows.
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
  /// The returned [ExchangeEvent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExchangeEvent>> upsert(
    _is.DatabaseSession session,
    List<ExchangeEvent> rows, {
    required _is.ColumnSelections<ExchangeEventTable> conflictColumns,
    _is.ColumnSelections<ExchangeEventTable>? updateColumns,
    _is.WhereExpressionBuilder<ExchangeEventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ExchangeEvent>(
      rows,
      conflictColumns: conflictColumns(ExchangeEvent.t),
      updateColumns: updateColumns?.call(ExchangeEvent.t),
      updateWhere: updateWhere?.call(ExchangeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ExchangeEvent] and returns the resulting row.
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
  /// The returned [ExchangeEvent] will have its `id` field set.
  Future<ExchangeEvent?> upsertRow(
    _is.DatabaseSession session,
    ExchangeEvent row, {
    required _is.ColumnSelections<ExchangeEventTable> conflictColumns,
    _is.ColumnSelections<ExchangeEventTable>? updateColumns,
    _is.WhereExpressionBuilder<ExchangeEventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ExchangeEvent>(
      row,
      conflictColumns: conflictColumns(ExchangeEvent.t),
      updateColumns: updateColumns?.call(ExchangeEvent.t),
      updateWhere: updateWhere?.call(ExchangeEvent.t),
      transaction: transaction,
    );
  }

  /// Updates all [ExchangeEvent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExchangeEvent>> update(
    _is.DatabaseSession session,
    List<ExchangeEvent> rows, {
    _is.ColumnSelections<ExchangeEventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ExchangeEvent>(
      rows,
      columns: columns?.call(ExchangeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ExchangeEvent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ExchangeEvent> updateRow(
    _is.DatabaseSession session,
    ExchangeEvent row, {
    _is.ColumnSelections<ExchangeEventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ExchangeEvent>(
      row,
      columns: columns?.call(ExchangeEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ExchangeEvent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ExchangeEvent?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ExchangeEventUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ExchangeEvent>(
      id,
      columnValues: columnValues(ExchangeEvent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ExchangeEvent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExchangeEvent>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ExchangeEventUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ExchangeEventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExchangeEventTable>? orderBy,
    _is.OrderByListBuilder<ExchangeEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ExchangeEvent>(
      columnValues: columnValues(ExchangeEvent.t.updateTable),
      where: where(ExchangeEvent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExchangeEvent.t),
      orderByList: orderByList?.call(ExchangeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ExchangeEvent]s in the list and returns the deleted rows.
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
  Future<List<ExchangeEvent>> delete(
    _is.DatabaseSession session,
    List<ExchangeEvent> rows, {
    _is.OrderByBuilder<ExchangeEventTable>? orderBy,
    _is.OrderByListBuilder<ExchangeEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ExchangeEvent>(
      rows,
      orderBy: orderBy?.call(ExchangeEvent.t),
      orderByList: orderByList?.call(ExchangeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ExchangeEvent].
  Future<ExchangeEvent> deleteRow(
    _is.DatabaseSession session,
    ExchangeEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ExchangeEvent>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExchangeEvent>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExchangeEventTable> where,
    _is.OrderByBuilder<ExchangeEventTable>? orderBy,
    _is.OrderByListBuilder<ExchangeEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ExchangeEvent>(
      where: where(ExchangeEvent.t),
      orderBy: orderBy?.call(ExchangeEvent.t),
      orderByList: orderByList?.call(ExchangeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExchangeEventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ExchangeEvent>(
      where: where?.call(ExchangeEvent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ExchangeEvent] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExchangeEventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ExchangeEvent>(
      where: where(ExchangeEvent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
