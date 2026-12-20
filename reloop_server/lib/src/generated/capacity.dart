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

abstract class Capacity
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Capacity._({
    this.id,
    required this.route,
    required this.available,
    required this.revision,
  });

  factory Capacity({
    int? id,
    required String route,
    required int available,
    required int revision,
  }) = _CapacityImpl;

  factory Capacity.fromJson(Map<String, dynamic> jsonSerialization) {
    return Capacity(
      id: jsonSerialization['id'] as int?,
      route: jsonSerialization['route'] as String,
      available: jsonSerialization['available'] as int,
      revision: jsonSerialization['revision'] as int,
    );
  }

  static final t = CapacityTable();

  static const db = CapacityRepository._();

  @override
  int? id;

  String route;

  int available;

  int revision;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Capacity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Capacity copyWith({int? id, String? route, int? available, int? revision});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Capacity',
      if (id != null) 'id': id,
      'route': route,
      'available': available,
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Capacity',
      if (id != null) 'id': id,
      'route': route,
      'available': available,
      'revision': revision,
    };
  }

  static CapacityInclude include() {
    return CapacityInclude._();
  }

  static CapacityIncludeList includeList({
    _is.WhereExpressionBuilder<CapacityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CapacityTable>? orderBy,
    _is.OrderByListBuilder<CapacityTable>? orderByList,
    CapacityInclude? include,
  }) {
    return CapacityIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Capacity.t),
      orderByList: orderByList?.call(Capacity.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CapacityImpl extends Capacity {
  _CapacityImpl({
    int? id,
    required String route,
    required int available,
    required int revision,
  }) : super._(id: id, route: route, available: available, revision: revision);

  /// Returns a shallow copy of this [Capacity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Capacity copyWith({
    Object? id = _Undefined,
    String? route,
    int? available,
    int? revision,
  }) {
    return Capacity(
      id: id is int? ? id : this.id,
      route: route ?? this.route,
      available: available ?? this.available,
      revision: revision ?? this.revision,
    );
  }
}

class CapacityUpdateTable extends _is.UpdateTable<CapacityTable> {
  CapacityUpdateTable(super.table);

  _is.ColumnValue<String, String> route(String value) =>
      _is.ColumnValue(table.route, value);

  _is.ColumnValue<int, int> available(int value) =>
      _is.ColumnValue(table.available, value);

  _is.ColumnValue<int, int> revision(int value) =>
      _is.ColumnValue(table.revision, value);
}

class CapacityTable extends _is.Table<int?> {
  CapacityTable({super.tableRelation}) : super(tableName: 't2t_capacity') {
    updateTable = CapacityUpdateTable(this);
    route = _is.ColumnString('route', this);
    available = _is.ColumnInt('available', this);
    revision = _is.ColumnInt('revision', this);
  }

  late final CapacityUpdateTable updateTable;

  late final _is.ColumnString route;

  late final _is.ColumnInt available;

  late final _is.ColumnInt revision;

  @override
  List<_is.Column> get columns => [id, route, available, revision];
}

class CapacityInclude extends _is.IncludeObject {
  CapacityInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Capacity.t;
}

class CapacityIncludeList extends _is.IncludeList {
  CapacityIncludeList._({
    _is.WhereExpressionBuilder<CapacityTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Capacity.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Capacity.t;
}

class CapacityRepository {
  const CapacityRepository._();

  /// Returns a list of [Capacity]s matching the given query parameters.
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
  Future<List<Capacity>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CapacityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CapacityTable>? orderBy,
    _is.OrderByListBuilder<CapacityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Capacity>(
      where: where?.call(Capacity.t),
      orderBy: orderBy?.call(Capacity.t),
      orderByList: orderByList?.call(Capacity.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Capacity]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Capacity.t`.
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
  _ida.Stream<List<Capacity>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CapacityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CapacityTable>? orderBy,
    _is.OrderByListBuilder<CapacityTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Capacity>(
      where: where?.call(Capacity.t),
      orderBy: orderBy?.call(Capacity.t),
      orderByList: orderByList?.call(Capacity.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Capacity] matching the given query parameters.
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
  Future<Capacity?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CapacityTable>? where,
    int? offset,
    _is.OrderByBuilder<CapacityTable>? orderBy,
    _is.OrderByListBuilder<CapacityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Capacity>(
      where: where?.call(Capacity.t),
      orderBy: orderBy?.call(Capacity.t),
      orderByList: orderByList?.call(Capacity.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Capacity] by its [id] or null if no such row exists.
  Future<Capacity?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Capacity>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Capacity]s in the list and returns the inserted rows.
  ///
  /// The returned [Capacity]s will have their `id` fields set.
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
  Future<List<Capacity>> insert(
    _is.DatabaseSession session,
    List<Capacity> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Capacity>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Capacity] and returns the inserted row.
  ///
  /// The returned [Capacity] will have its `id` field set.
  Future<Capacity> insertRow(
    _is.DatabaseSession session,
    Capacity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Capacity>(row, transaction: transaction);
  }

  /// Upserts all [Capacity]s in the list and returns the resulting rows.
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
  /// The returned [Capacity]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Capacity>> upsert(
    _is.DatabaseSession session,
    List<Capacity> rows, {
    required _is.ColumnSelections<CapacityTable> conflictColumns,
    _is.ColumnSelections<CapacityTable>? updateColumns,
    _is.WhereExpressionBuilder<CapacityTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Capacity>(
      rows,
      conflictColumns: conflictColumns(Capacity.t),
      updateColumns: updateColumns?.call(Capacity.t),
      updateWhere: updateWhere?.call(Capacity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Capacity] and returns the resulting row.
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
  /// The returned [Capacity] will have its `id` field set.
  Future<Capacity?> upsertRow(
    _is.DatabaseSession session,
    Capacity row, {
    required _is.ColumnSelections<CapacityTable> conflictColumns,
    _is.ColumnSelections<CapacityTable>? updateColumns,
    _is.WhereExpressionBuilder<CapacityTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Capacity>(
      row,
      conflictColumns: conflictColumns(Capacity.t),
      updateColumns: updateColumns?.call(Capacity.t),
      updateWhere: updateWhere?.call(Capacity.t),
      transaction: transaction,
    );
  }

  /// Updates all [Capacity]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Capacity>> update(
    _is.DatabaseSession session,
    List<Capacity> rows, {
    _is.ColumnSelections<CapacityTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Capacity>(
      rows,
      columns: columns?.call(Capacity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Capacity]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Capacity> updateRow(
    _is.DatabaseSession session,
    Capacity row, {
    _is.ColumnSelections<CapacityTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Capacity>(
      row,
      columns: columns?.call(Capacity.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Capacity] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Capacity?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CapacityUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Capacity>(
      id,
      columnValues: columnValues(Capacity.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Capacity]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Capacity>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CapacityUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CapacityTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CapacityTable>? orderBy,
    _is.OrderByListBuilder<CapacityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Capacity>(
      columnValues: columnValues(Capacity.t.updateTable),
      where: where(Capacity.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Capacity.t),
      orderByList: orderByList?.call(Capacity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Capacity]s in the list and returns the deleted rows.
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
  Future<List<Capacity>> delete(
    _is.DatabaseSession session,
    List<Capacity> rows, {
    _is.OrderByBuilder<CapacityTable>? orderBy,
    _is.OrderByListBuilder<CapacityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Capacity>(
      rows,
      orderBy: orderBy?.call(Capacity.t),
      orderByList: orderByList?.call(Capacity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Capacity].
  Future<Capacity> deleteRow(
    _is.DatabaseSession session,
    Capacity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Capacity>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Capacity>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CapacityTable> where,
    _is.OrderByBuilder<CapacityTable>? orderBy,
    _is.OrderByListBuilder<CapacityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Capacity>(
      where: where(Capacity.t),
      orderBy: orderBy?.call(Capacity.t),
      orderByList: orderByList?.call(Capacity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CapacityTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Capacity>(
      where: where?.call(Capacity.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Capacity] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CapacityTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Capacity>(
      where: where(Capacity.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
