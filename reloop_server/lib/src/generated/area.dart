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

abstract class PilotArea
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PilotArea._({
    this.id,
    required this.label,
    required this.cell,
    required this.latitudeE6,
    required this.longitudeE6,
  });

  factory PilotArea({
    int? id,
    required String label,
    required String cell,
    required int latitudeE6,
    required int longitudeE6,
  }) = _PilotAreaImpl;

  factory PilotArea.fromJson(Map<String, dynamic> jsonSerialization) {
    return PilotArea(
      id: jsonSerialization['id'] as int?,
      label: jsonSerialization['label'] as String,
      cell: jsonSerialization['cell'] as String,
      latitudeE6: jsonSerialization['latitudeE6'] as int,
      longitudeE6: jsonSerialization['longitudeE6'] as int,
    );
  }

  static final t = PilotAreaTable();

  static const db = PilotAreaRepository._();

  @override
  int? id;

  String label;

  String cell;

  int latitudeE6;

  int longitudeE6;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PilotArea]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PilotArea copyWith({
    int? id,
    String? label,
    String? cell,
    int? latitudeE6,
    int? longitudeE6,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PilotArea',
      if (id != null) 'id': id,
      'label': label,
      'cell': cell,
      'latitudeE6': latitudeE6,
      'longitudeE6': longitudeE6,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PilotArea',
      if (id != null) 'id': id,
      'label': label,
      'cell': cell,
      'latitudeE6': latitudeE6,
      'longitudeE6': longitudeE6,
    };
  }

  static PilotAreaInclude include() {
    return PilotAreaInclude._();
  }

  static PilotAreaIncludeList includeList({
    _is.WhereExpressionBuilder<PilotAreaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PilotAreaTable>? orderBy,
    _is.OrderByListBuilder<PilotAreaTable>? orderByList,
    PilotAreaInclude? include,
  }) {
    return PilotAreaIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PilotArea.t),
      orderByList: orderByList?.call(PilotArea.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PilotAreaImpl extends PilotArea {
  _PilotAreaImpl({
    int? id,
    required String label,
    required String cell,
    required int latitudeE6,
    required int longitudeE6,
  }) : super._(
         id: id,
         label: label,
         cell: cell,
         latitudeE6: latitudeE6,
         longitudeE6: longitudeE6,
       );

  /// Returns a shallow copy of this [PilotArea]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PilotArea copyWith({
    Object? id = _Undefined,
    String? label,
    String? cell,
    int? latitudeE6,
    int? longitudeE6,
  }) {
    return PilotArea(
      id: id is int? ? id : this.id,
      label: label ?? this.label,
      cell: cell ?? this.cell,
      latitudeE6: latitudeE6 ?? this.latitudeE6,
      longitudeE6: longitudeE6 ?? this.longitudeE6,
    );
  }
}

class PilotAreaUpdateTable extends _is.UpdateTable<PilotAreaTable> {
  PilotAreaUpdateTable(super.table);

  _is.ColumnValue<String, String> label(String value) =>
      _is.ColumnValue(table.label, value);

  _is.ColumnValue<String, String> cell(String value) =>
      _is.ColumnValue(table.cell, value);

  _is.ColumnValue<int, int> latitudeE6(int value) =>
      _is.ColumnValue(table.latitudeE6, value);

  _is.ColumnValue<int, int> longitudeE6(int value) =>
      _is.ColumnValue(table.longitudeE6, value);
}

class PilotAreaTable extends _is.Table<int?> {
  PilotAreaTable({super.tableRelation}) : super(tableName: 't2t_area') {
    updateTable = PilotAreaUpdateTable(this);
    label = _is.ColumnString('label', this);
    cell = _is.ColumnString('cell', this);
    latitudeE6 = _is.ColumnInt('latitudeE6', this);
    longitudeE6 = _is.ColumnInt('longitudeE6', this);
  }

  late final PilotAreaUpdateTable updateTable;

  late final _is.ColumnString label;

  late final _is.ColumnString cell;

  late final _is.ColumnInt latitudeE6;

  late final _is.ColumnInt longitudeE6;

  @override
  List<_is.Column> get columns => [id, label, cell, latitudeE6, longitudeE6];
}

class PilotAreaInclude extends _is.IncludeObject {
  PilotAreaInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PilotArea.t;
}

class PilotAreaIncludeList extends _is.IncludeList {
  PilotAreaIncludeList._({
    _is.WhereExpressionBuilder<PilotAreaTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PilotArea.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PilotArea.t;
}

class PilotAreaRepository {
  const PilotAreaRepository._();

  /// Returns a list of [PilotArea]s matching the given query parameters.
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
  Future<List<PilotArea>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PilotAreaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PilotAreaTable>? orderBy,
    _is.OrderByListBuilder<PilotAreaTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PilotArea>(
      where: where?.call(PilotArea.t),
      orderBy: orderBy?.call(PilotArea.t),
      orderByList: orderByList?.call(PilotArea.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PilotArea]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PilotArea.t`.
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
  _ida.Stream<List<PilotArea>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PilotAreaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PilotAreaTable>? orderBy,
    _is.OrderByListBuilder<PilotAreaTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PilotArea>(
      where: where?.call(PilotArea.t),
      orderBy: orderBy?.call(PilotArea.t),
      orderByList: orderByList?.call(PilotArea.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PilotArea] matching the given query parameters.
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
  Future<PilotArea?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PilotAreaTable>? where,
    int? offset,
    _is.OrderByBuilder<PilotAreaTable>? orderBy,
    _is.OrderByListBuilder<PilotAreaTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PilotArea>(
      where: where?.call(PilotArea.t),
      orderBy: orderBy?.call(PilotArea.t),
      orderByList: orderByList?.call(PilotArea.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PilotArea] by its [id] or null if no such row exists.
  Future<PilotArea?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PilotArea>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PilotArea]s in the list and returns the inserted rows.
  ///
  /// The returned [PilotArea]s will have their `id` fields set.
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
  Future<List<PilotArea>> insert(
    _is.DatabaseSession session,
    List<PilotArea> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PilotArea>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PilotArea] and returns the inserted row.
  ///
  /// The returned [PilotArea] will have its `id` field set.
  Future<PilotArea> insertRow(
    _is.DatabaseSession session,
    PilotArea row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PilotArea>(row, transaction: transaction);
  }

  /// Upserts all [PilotArea]s in the list and returns the resulting rows.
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
  /// The returned [PilotArea]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PilotArea>> upsert(
    _is.DatabaseSession session,
    List<PilotArea> rows, {
    required _is.ColumnSelections<PilotAreaTable> conflictColumns,
    _is.ColumnSelections<PilotAreaTable>? updateColumns,
    _is.WhereExpressionBuilder<PilotAreaTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PilotArea>(
      rows,
      conflictColumns: conflictColumns(PilotArea.t),
      updateColumns: updateColumns?.call(PilotArea.t),
      updateWhere: updateWhere?.call(PilotArea.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PilotArea] and returns the resulting row.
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
  /// The returned [PilotArea] will have its `id` field set.
  Future<PilotArea?> upsertRow(
    _is.DatabaseSession session,
    PilotArea row, {
    required _is.ColumnSelections<PilotAreaTable> conflictColumns,
    _is.ColumnSelections<PilotAreaTable>? updateColumns,
    _is.WhereExpressionBuilder<PilotAreaTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PilotArea>(
      row,
      conflictColumns: conflictColumns(PilotArea.t),
      updateColumns: updateColumns?.call(PilotArea.t),
      updateWhere: updateWhere?.call(PilotArea.t),
      transaction: transaction,
    );
  }

  /// Updates all [PilotArea]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PilotArea>> update(
    _is.DatabaseSession session,
    List<PilotArea> rows, {
    _is.ColumnSelections<PilotAreaTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PilotArea>(
      rows,
      columns: columns?.call(PilotArea.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PilotArea]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PilotArea> updateRow(
    _is.DatabaseSession session,
    PilotArea row, {
    _is.ColumnSelections<PilotAreaTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PilotArea>(
      row,
      columns: columns?.call(PilotArea.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PilotArea] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PilotArea?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PilotAreaUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PilotArea>(
      id,
      columnValues: columnValues(PilotArea.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PilotArea]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PilotArea>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PilotAreaUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PilotAreaTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PilotAreaTable>? orderBy,
    _is.OrderByListBuilder<PilotAreaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PilotArea>(
      columnValues: columnValues(PilotArea.t.updateTable),
      where: where(PilotArea.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PilotArea.t),
      orderByList: orderByList?.call(PilotArea.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PilotArea]s in the list and returns the deleted rows.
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
  Future<List<PilotArea>> delete(
    _is.DatabaseSession session,
    List<PilotArea> rows, {
    _is.OrderByBuilder<PilotAreaTable>? orderBy,
    _is.OrderByListBuilder<PilotAreaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PilotArea>(
      rows,
      orderBy: orderBy?.call(PilotArea.t),
      orderByList: orderByList?.call(PilotArea.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PilotArea].
  Future<PilotArea> deleteRow(
    _is.DatabaseSession session,
    PilotArea row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PilotArea>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PilotArea>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PilotAreaTable> where,
    _is.OrderByBuilder<PilotAreaTable>? orderBy,
    _is.OrderByListBuilder<PilotAreaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PilotArea>(
      where: where(PilotArea.t),
      orderBy: orderBy?.call(PilotArea.t),
      orderByList: orderByList?.call(PilotArea.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PilotAreaTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PilotArea>(
      where: where?.call(PilotArea.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PilotArea] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PilotAreaTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PilotArea>(
      where: where(PilotArea.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
