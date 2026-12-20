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

abstract class Outbox implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Outbox._({this.id, required this.eventKey, this.sentAt, int? revision})
    : revision = revision ?? 1;

  factory Outbox({
    int? id,
    required String eventKey,
    DateTime? sentAt,
    int? revision,
  }) = _OutboxImpl;

  factory Outbox.fromJson(Map<String, dynamic> jsonSerialization) {
    return Outbox(
      id: jsonSerialization['id'] as int?,
      eventKey: jsonSerialization['eventKey'] as String,
      sentAt: jsonSerialization['sentAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['sentAt']),
      revision: jsonSerialization['revision'] as int?,
    );
  }

  static final t = OutboxTable();

  static const db = OutboxRepository._();

  @override
  int? id;

  String eventKey;

  DateTime? sentAt;

  int revision;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Outbox]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Outbox copyWith({
    int? id,
    String? eventKey,
    DateTime? sentAt = const _is.$UndefinedDateTime(),
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Outbox',
      if (id != null) 'id': id,
      'eventKey': eventKey,
      if (sentAt != null) 'sentAt': sentAt?.toJson(),
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Outbox',
      if (id != null) 'id': id,
      'eventKey': eventKey,
      if (sentAt != null) 'sentAt': sentAt?.toJson(),
      'revision': revision,
    };
  }

  static OutboxInclude include() {
    return OutboxInclude._();
  }

  static OutboxIncludeList includeList({
    _is.WhereExpressionBuilder<OutboxTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OutboxTable>? orderBy,
    _is.OrderByListBuilder<OutboxTable>? orderByList,
    OutboxInclude? include,
  }) {
    return OutboxIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Outbox.t),
      orderByList: orderByList?.call(Outbox.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OutboxImpl extends Outbox {
  _OutboxImpl({
    int? id,
    required String eventKey,
    DateTime? sentAt,
    int? revision,
  }) : super._(id: id, eventKey: eventKey, sentAt: sentAt, revision: revision);

  /// Returns a shallow copy of this [Outbox]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Outbox copyWith({
    Object? id = _Undefined,
    String? eventKey,
    DateTime? sentAt = const _is.$UndefinedDateTime(),
    int? revision,
  }) {
    return Outbox(
      id: id is int? ? id : this.id,
      eventKey: eventKey ?? this.eventKey,
      sentAt: sentAt is _is.UndefinedSentinel ? this.sentAt : sentAt,
      revision: revision ?? this.revision,
    );
  }
}

class OutboxUpdateTable extends _is.UpdateTable<OutboxTable> {
  OutboxUpdateTable(super.table);

  _is.ColumnValue<String, String> eventKey(String value) =>
      _is.ColumnValue(table.eventKey, value);

  _is.ColumnValue<DateTime, DateTime> sentAt(DateTime? value) =>
      _is.ColumnValue(table.sentAt, value);

  _is.ColumnValue<int, int> revision(int value) =>
      _is.ColumnValue(table.revision, value);
}

class OutboxTable extends _is.Table<int?> {
  OutboxTable({super.tableRelation}) : super(tableName: 't2t_outbox') {
    updateTable = OutboxUpdateTable(this);
    eventKey = _is.ColumnString('eventKey', this);
    sentAt = _is.ColumnDateTime('sentAt', this);
    revision = _is.ColumnInt('revision', this, hasDefault: true);
  }

  late final OutboxUpdateTable updateTable;

  late final _is.ColumnString eventKey;

  late final _is.ColumnDateTime sentAt;

  late final _is.ColumnInt revision;

  @override
  List<_is.Column> get columns => [id, eventKey, sentAt, revision];
}

class OutboxInclude extends _is.IncludeObject {
  OutboxInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Outbox.t;
}

class OutboxIncludeList extends _is.IncludeList {
  OutboxIncludeList._({
    _is.WhereExpressionBuilder<OutboxTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Outbox.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Outbox.t;
}

class OutboxRepository {
  const OutboxRepository._();

  /// Returns a list of [Outbox]s matching the given query parameters.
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
  Future<List<Outbox>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OutboxTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OutboxTable>? orderBy,
    _is.OrderByListBuilder<OutboxTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Outbox>(
      where: where?.call(Outbox.t),
      orderBy: orderBy?.call(Outbox.t),
      orderByList: orderByList?.call(Outbox.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Outbox]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Outbox.t`.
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
  _ida.Stream<List<Outbox>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OutboxTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OutboxTable>? orderBy,
    _is.OrderByListBuilder<OutboxTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Outbox>(
      where: where?.call(Outbox.t),
      orderBy: orderBy?.call(Outbox.t),
      orderByList: orderByList?.call(Outbox.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Outbox] matching the given query parameters.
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
  Future<Outbox?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OutboxTable>? where,
    int? offset,
    _is.OrderByBuilder<OutboxTable>? orderBy,
    _is.OrderByListBuilder<OutboxTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Outbox>(
      where: where?.call(Outbox.t),
      orderBy: orderBy?.call(Outbox.t),
      orderByList: orderByList?.call(Outbox.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Outbox] by its [id] or null if no such row exists.
  Future<Outbox?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Outbox>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Outbox]s in the list and returns the inserted rows.
  ///
  /// The returned [Outbox]s will have their `id` fields set.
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
  Future<List<Outbox>> insert(
    _is.DatabaseSession session,
    List<Outbox> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Outbox>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Outbox] and returns the inserted row.
  ///
  /// The returned [Outbox] will have its `id` field set.
  Future<Outbox> insertRow(
    _is.DatabaseSession session,
    Outbox row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Outbox>(row, transaction: transaction);
  }

  /// Upserts all [Outbox]s in the list and returns the resulting rows.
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
  /// The returned [Outbox]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Outbox>> upsert(
    _is.DatabaseSession session,
    List<Outbox> rows, {
    required _is.ColumnSelections<OutboxTable> conflictColumns,
    _is.ColumnSelections<OutboxTable>? updateColumns,
    _is.WhereExpressionBuilder<OutboxTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Outbox>(
      rows,
      conflictColumns: conflictColumns(Outbox.t),
      updateColumns: updateColumns?.call(Outbox.t),
      updateWhere: updateWhere?.call(Outbox.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Outbox] and returns the resulting row.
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
  /// The returned [Outbox] will have its `id` field set.
  Future<Outbox?> upsertRow(
    _is.DatabaseSession session,
    Outbox row, {
    required _is.ColumnSelections<OutboxTable> conflictColumns,
    _is.ColumnSelections<OutboxTable>? updateColumns,
    _is.WhereExpressionBuilder<OutboxTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Outbox>(
      row,
      conflictColumns: conflictColumns(Outbox.t),
      updateColumns: updateColumns?.call(Outbox.t),
      updateWhere: updateWhere?.call(Outbox.t),
      transaction: transaction,
    );
  }

  /// Updates all [Outbox]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Outbox>> update(
    _is.DatabaseSession session,
    List<Outbox> rows, {
    _is.ColumnSelections<OutboxTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Outbox>(
      rows,
      columns: columns?.call(Outbox.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Outbox]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Outbox> updateRow(
    _is.DatabaseSession session,
    Outbox row, {
    _is.ColumnSelections<OutboxTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Outbox>(
      row,
      columns: columns?.call(Outbox.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Outbox] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Outbox?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OutboxUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Outbox>(
      id,
      columnValues: columnValues(Outbox.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Outbox]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Outbox>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OutboxUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<OutboxTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OutboxTable>? orderBy,
    _is.OrderByListBuilder<OutboxTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Outbox>(
      columnValues: columnValues(Outbox.t.updateTable),
      where: where(Outbox.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Outbox.t),
      orderByList: orderByList?.call(Outbox.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Outbox]s in the list and returns the deleted rows.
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
  Future<List<Outbox>> delete(
    _is.DatabaseSession session,
    List<Outbox> rows, {
    _is.OrderByBuilder<OutboxTable>? orderBy,
    _is.OrderByListBuilder<OutboxTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Outbox>(
      rows,
      orderBy: orderBy?.call(Outbox.t),
      orderByList: orderByList?.call(Outbox.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Outbox].
  Future<Outbox> deleteRow(
    _is.DatabaseSession session,
    Outbox row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Outbox>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Outbox>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OutboxTable> where,
    _is.OrderByBuilder<OutboxTable>? orderBy,
    _is.OrderByListBuilder<OutboxTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Outbox>(
      where: where(Outbox.t),
      orderBy: orderBy?.call(Outbox.t),
      orderByList: orderByList?.call(Outbox.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OutboxTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Outbox>(
      where: where?.call(Outbox.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Outbox] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OutboxTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Outbox>(
      where: where(Outbox.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
