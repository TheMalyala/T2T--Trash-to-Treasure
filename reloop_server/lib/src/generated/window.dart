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

abstract class BidWindow
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  BidWindow._({
    this.id,
    required this.code,
    required this.owner,
    required this.demand,
    required this.reserve,
    required this.minimum,
    required this.grade,
    required this.opens,
    required this.closes,
    required this.revision,
  });

  factory BidWindow({
    int? id,
    required String code,
    required String owner,
    required String demand,
    required int reserve,
    required int minimum,
    required String grade,
    required DateTime opens,
    required DateTime closes,
    required int revision,
  }) = _BidWindowImpl;

  factory BidWindow.fromJson(Map<String, dynamic> jsonSerialization) {
    return BidWindow(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      owner: jsonSerialization['owner'] as String,
      demand: jsonSerialization['demand'] as String,
      reserve: jsonSerialization['reserve'] as int,
      minimum: jsonSerialization['minimum'] as int,
      grade: jsonSerialization['grade'] as String,
      opens: _is.DateTimeJsonExtension.fromJson(jsonSerialization['opens']),
      closes: _is.DateTimeJsonExtension.fromJson(jsonSerialization['closes']),
      revision: jsonSerialization['revision'] as int,
    );
  }

  static final t = BidWindowTable();

  static const db = BidWindowRepository._();

  @override
  int? id;

  String code;

  String owner;

  String demand;

  int reserve;

  int minimum;

  String grade;

  DateTime opens;

  DateTime closes;

  int revision;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [BidWindow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  BidWindow copyWith({
    int? id,
    String? code,
    String? owner,
    String? demand,
    int? reserve,
    int? minimum,
    String? grade,
    DateTime? opens,
    DateTime? closes,
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BidWindow',
      if (id != null) 'id': id,
      'code': code,
      'owner': owner,
      'demand': demand,
      'reserve': reserve,
      'minimum': minimum,
      'grade': grade,
      'opens': opens.toJson(),
      'closes': closes.toJson(),
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BidWindow',
      if (id != null) 'id': id,
      'code': code,
      'owner': owner,
      'demand': demand,
      'reserve': reserve,
      'minimum': minimum,
      'grade': grade,
      'opens': opens.toJson(),
      'closes': closes.toJson(),
      'revision': revision,
    };
  }

  static BidWindowInclude include() {
    return BidWindowInclude._();
  }

  static BidWindowIncludeList includeList({
    _is.WhereExpressionBuilder<BidWindowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BidWindowTable>? orderBy,
    _is.OrderByListBuilder<BidWindowTable>? orderByList,
    BidWindowInclude? include,
  }) {
    return BidWindowIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BidWindow.t),
      orderByList: orderByList?.call(BidWindow.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BidWindowImpl extends BidWindow {
  _BidWindowImpl({
    int? id,
    required String code,
    required String owner,
    required String demand,
    required int reserve,
    required int minimum,
    required String grade,
    required DateTime opens,
    required DateTime closes,
    required int revision,
  }) : super._(
         id: id,
         code: code,
         owner: owner,
         demand: demand,
         reserve: reserve,
         minimum: minimum,
         grade: grade,
         opens: opens,
         closes: closes,
         revision: revision,
       );

  /// Returns a shallow copy of this [BidWindow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  BidWindow copyWith({
    Object? id = _Undefined,
    String? code,
    String? owner,
    String? demand,
    int? reserve,
    int? minimum,
    String? grade,
    DateTime? opens,
    DateTime? closes,
    int? revision,
  }) {
    return BidWindow(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      owner: owner ?? this.owner,
      demand: demand ?? this.demand,
      reserve: reserve ?? this.reserve,
      minimum: minimum ?? this.minimum,
      grade: grade ?? this.grade,
      opens: opens ?? this.opens,
      closes: closes ?? this.closes,
      revision: revision ?? this.revision,
    );
  }
}

class BidWindowUpdateTable extends _is.UpdateTable<BidWindowTable> {
  BidWindowUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) =>
      _is.ColumnValue(table.code, value);

  _is.ColumnValue<String, String> owner(String value) =>
      _is.ColumnValue(table.owner, value);

  _is.ColumnValue<String, String> demand(String value) =>
      _is.ColumnValue(table.demand, value);

  _is.ColumnValue<int, int> reserve(int value) =>
      _is.ColumnValue(table.reserve, value);

  _is.ColumnValue<int, int> minimum(int value) =>
      _is.ColumnValue(table.minimum, value);

  _is.ColumnValue<String, String> grade(String value) =>
      _is.ColumnValue(table.grade, value);

  _is.ColumnValue<DateTime, DateTime> opens(DateTime value) =>
      _is.ColumnValue(table.opens, value);

  _is.ColumnValue<DateTime, DateTime> closes(DateTime value) =>
      _is.ColumnValue(table.closes, value);

  _is.ColumnValue<int, int> revision(int value) =>
      _is.ColumnValue(table.revision, value);
}

class BidWindowTable extends _is.Table<int?> {
  BidWindowTable({super.tableRelation}) : super(tableName: 't2t_window') {
    updateTable = BidWindowUpdateTable(this);
    code = _is.ColumnString('code', this);
    owner = _is.ColumnString('owner', this);
    demand = _is.ColumnString('demand', this);
    reserve = _is.ColumnInt('reserve', this);
    minimum = _is.ColumnInt('minimum', this);
    grade = _is.ColumnString('grade', this);
    opens = _is.ColumnDateTime('opens', this);
    closes = _is.ColumnDateTime('closes', this);
    revision = _is.ColumnInt('revision', this);
  }

  late final BidWindowUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnString owner;

  late final _is.ColumnString demand;

  late final _is.ColumnInt reserve;

  late final _is.ColumnInt minimum;

  late final _is.ColumnString grade;

  late final _is.ColumnDateTime opens;

  late final _is.ColumnDateTime closes;

  late final _is.ColumnInt revision;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    owner,
    demand,
    reserve,
    minimum,
    grade,
    opens,
    closes,
    revision,
  ];
}

class BidWindowInclude extends _is.IncludeObject {
  BidWindowInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => BidWindow.t;
}

class BidWindowIncludeList extends _is.IncludeList {
  BidWindowIncludeList._({
    _is.WhereExpressionBuilder<BidWindowTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BidWindow.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => BidWindow.t;
}

class BidWindowRepository {
  const BidWindowRepository._();

  /// Returns a list of [BidWindow]s matching the given query parameters.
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
  Future<List<BidWindow>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BidWindowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BidWindowTable>? orderBy,
    _is.OrderByListBuilder<BidWindowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<BidWindow>(
      where: where?.call(BidWindow.t),
      orderBy: orderBy?.call(BidWindow.t),
      orderByList: orderByList?.call(BidWindow.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [BidWindow]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `BidWindow.t`.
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
  _ida.Stream<List<BidWindow>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BidWindowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BidWindowTable>? orderBy,
    _is.OrderByListBuilder<BidWindowTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<BidWindow>(
      where: where?.call(BidWindow.t),
      orderBy: orderBy?.call(BidWindow.t),
      orderByList: orderByList?.call(BidWindow.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [BidWindow] matching the given query parameters.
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
  Future<BidWindow?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BidWindowTable>? where,
    int? offset,
    _is.OrderByBuilder<BidWindowTable>? orderBy,
    _is.OrderByListBuilder<BidWindowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<BidWindow>(
      where: where?.call(BidWindow.t),
      orderBy: orderBy?.call(BidWindow.t),
      orderByList: orderByList?.call(BidWindow.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [BidWindow] by its [id] or null if no such row exists.
  Future<BidWindow?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<BidWindow>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [BidWindow]s in the list and returns the inserted rows.
  ///
  /// The returned [BidWindow]s will have their `id` fields set.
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
  Future<List<BidWindow>> insert(
    _is.DatabaseSession session,
    List<BidWindow> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<BidWindow>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [BidWindow] and returns the inserted row.
  ///
  /// The returned [BidWindow] will have its `id` field set.
  Future<BidWindow> insertRow(
    _is.DatabaseSession session,
    BidWindow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<BidWindow>(row, transaction: transaction);
  }

  /// Upserts all [BidWindow]s in the list and returns the resulting rows.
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
  /// The returned [BidWindow]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BidWindow>> upsert(
    _is.DatabaseSession session,
    List<BidWindow> rows, {
    required _is.ColumnSelections<BidWindowTable> conflictColumns,
    _is.ColumnSelections<BidWindowTable>? updateColumns,
    _is.WhereExpressionBuilder<BidWindowTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<BidWindow>(
      rows,
      conflictColumns: conflictColumns(BidWindow.t),
      updateColumns: updateColumns?.call(BidWindow.t),
      updateWhere: updateWhere?.call(BidWindow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [BidWindow] and returns the resulting row.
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
  /// The returned [BidWindow] will have its `id` field set.
  Future<BidWindow?> upsertRow(
    _is.DatabaseSession session,
    BidWindow row, {
    required _is.ColumnSelections<BidWindowTable> conflictColumns,
    _is.ColumnSelections<BidWindowTable>? updateColumns,
    _is.WhereExpressionBuilder<BidWindowTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<BidWindow>(
      row,
      conflictColumns: conflictColumns(BidWindow.t),
      updateColumns: updateColumns?.call(BidWindow.t),
      updateWhere: updateWhere?.call(BidWindow.t),
      transaction: transaction,
    );
  }

  /// Updates all [BidWindow]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BidWindow>> update(
    _is.DatabaseSession session,
    List<BidWindow> rows, {
    _is.ColumnSelections<BidWindowTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<BidWindow>(
      rows,
      columns: columns?.call(BidWindow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [BidWindow]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BidWindow> updateRow(
    _is.DatabaseSession session,
    BidWindow row, {
    _is.ColumnSelections<BidWindowTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<BidWindow>(
      row,
      columns: columns?.call(BidWindow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BidWindow] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BidWindow?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BidWindowUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<BidWindow>(
      id,
      columnValues: columnValues(BidWindow.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BidWindow]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BidWindow>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BidWindowUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<BidWindowTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BidWindowTable>? orderBy,
    _is.OrderByListBuilder<BidWindowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<BidWindow>(
      columnValues: columnValues(BidWindow.t.updateTable),
      where: where(BidWindow.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BidWindow.t),
      orderByList: orderByList?.call(BidWindow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [BidWindow]s in the list and returns the deleted rows.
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
  Future<List<BidWindow>> delete(
    _is.DatabaseSession session,
    List<BidWindow> rows, {
    _is.OrderByBuilder<BidWindowTable>? orderBy,
    _is.OrderByListBuilder<BidWindowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<BidWindow>(
      rows,
      orderBy: orderBy?.call(BidWindow.t),
      orderByList: orderByList?.call(BidWindow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [BidWindow].
  Future<BidWindow> deleteRow(
    _is.DatabaseSession session,
    BidWindow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BidWindow>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BidWindow>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BidWindowTable> where,
    _is.OrderByBuilder<BidWindowTable>? orderBy,
    _is.OrderByListBuilder<BidWindowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<BidWindow>(
      where: where(BidWindow.t),
      orderBy: orderBy?.call(BidWindow.t),
      orderByList: orderByList?.call(BidWindow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BidWindowTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<BidWindow>(
      where: where?.call(BidWindow.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [BidWindow] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BidWindowTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<BidWindow>(
      where: where(BidWindow.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
