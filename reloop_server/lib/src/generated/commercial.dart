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

abstract class CommercialRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CommercialRecord._({
    this.id,
    required this.category,
    required this.reference,
    required this.actor,
    required this.revision,
    required this.payload,
    required this.createdAt,
  });

  factory CommercialRecord({
    int? id,
    required String category,
    required String reference,
    required String actor,
    required int revision,
    required String payload,
    required DateTime createdAt,
  }) = _CommercialRecordImpl;

  factory CommercialRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommercialRecord(
      id: jsonSerialization['id'] as int?,
      category: jsonSerialization['category'] as String,
      reference: jsonSerialization['reference'] as String,
      actor: jsonSerialization['actor'] as String,
      revision: jsonSerialization['revision'] as int,
      payload: jsonSerialization['payload'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = CommercialRecordTable();

  static const db = CommercialRecordRepository._();

  @override
  int? id;

  String category;

  String reference;

  String actor;

  int revision;

  String payload;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CommercialRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CommercialRecord copyWith({
    int? id,
    String? category,
    String? reference,
    String? actor,
    int? revision,
    String? payload,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommercialRecord',
      if (id != null) 'id': id,
      'category': category,
      'reference': reference,
      'actor': actor,
      'revision': revision,
      'payload': payload,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommercialRecord',
      if (id != null) 'id': id,
      'category': category,
      'reference': reference,
      'actor': actor,
      'revision': revision,
      'payload': payload,
      'createdAt': createdAt.toJson(),
    };
  }

  static CommercialRecordInclude include() {
    return CommercialRecordInclude._();
  }

  static CommercialRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CommercialRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommercialRecordTable>? orderBy,
    _is.OrderByListBuilder<CommercialRecordTable>? orderByList,
    CommercialRecordInclude? include,
  }) {
    return CommercialRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommercialRecord.t),
      orderByList: orderByList?.call(CommercialRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommercialRecordImpl extends CommercialRecord {
  _CommercialRecordImpl({
    int? id,
    required String category,
    required String reference,
    required String actor,
    required int revision,
    required String payload,
    required DateTime createdAt,
  }) : super._(
         id: id,
         category: category,
         reference: reference,
         actor: actor,
         revision: revision,
         payload: payload,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CommercialRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CommercialRecord copyWith({
    Object? id = _Undefined,
    String? category,
    String? reference,
    String? actor,
    int? revision,
    String? payload,
    DateTime? createdAt,
  }) {
    return CommercialRecord(
      id: id is int? ? id : this.id,
      category: category ?? this.category,
      reference: reference ?? this.reference,
      actor: actor ?? this.actor,
      revision: revision ?? this.revision,
      payload: payload ?? this.payload,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CommercialRecordUpdateTable
    extends _is.UpdateTable<CommercialRecordTable> {
  CommercialRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> category(String value) =>
      _is.ColumnValue(table.category, value);

  _is.ColumnValue<String, String> reference(String value) =>
      _is.ColumnValue(table.reference, value);

  _is.ColumnValue<String, String> actor(String value) =>
      _is.ColumnValue(table.actor, value);

  _is.ColumnValue<int, int> revision(int value) =>
      _is.ColumnValue(table.revision, value);

  _is.ColumnValue<String, String> payload(String value) =>
      _is.ColumnValue(table.payload, value);

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(table.createdAt, value);
}

class CommercialRecordTable extends _is.Table<int?> {
  CommercialRecordTable({super.tableRelation})
    : super(tableName: 't2t_commercial') {
    updateTable = CommercialRecordUpdateTable(this);
    category = _is.ColumnString('category', this);
    reference = _is.ColumnString('reference', this);
    actor = _is.ColumnString('actor', this);
    revision = _is.ColumnInt('revision', this);
    payload = _is.ColumnString('payload', this);
    createdAt = _is.ColumnDateTime('createdAt', this);
  }

  late final CommercialRecordUpdateTable updateTable;

  late final _is.ColumnString category;

  late final _is.ColumnString reference;

  late final _is.ColumnString actor;

  late final _is.ColumnInt revision;

  late final _is.ColumnString payload;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    category,
    reference,
    actor,
    revision,
    payload,
    createdAt,
  ];
}

class CommercialRecordInclude extends _is.IncludeObject {
  CommercialRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CommercialRecord.t;
}

class CommercialRecordIncludeList extends _is.IncludeList {
  CommercialRecordIncludeList._({
    _is.WhereExpressionBuilder<CommercialRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CommercialRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CommercialRecord.t;
}

class CommercialRecordRepository {
  const CommercialRecordRepository._();

  /// Returns a list of [CommercialRecord]s matching the given query parameters.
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
  Future<List<CommercialRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommercialRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommercialRecordTable>? orderBy,
    _is.OrderByListBuilder<CommercialRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CommercialRecord>(
      where: where?.call(CommercialRecord.t),
      orderBy: orderBy?.call(CommercialRecord.t),
      orderByList: orderByList?.call(CommercialRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CommercialRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CommercialRecord.t`.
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
  _ida.Stream<List<CommercialRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommercialRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommercialRecordTable>? orderBy,
    _is.OrderByListBuilder<CommercialRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CommercialRecord>(
      where: where?.call(CommercialRecord.t),
      orderBy: orderBy?.call(CommercialRecord.t),
      orderByList: orderByList?.call(CommercialRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CommercialRecord] matching the given query parameters.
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
  Future<CommercialRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommercialRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<CommercialRecordTable>? orderBy,
    _is.OrderByListBuilder<CommercialRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CommercialRecord>(
      where: where?.call(CommercialRecord.t),
      orderBy: orderBy?.call(CommercialRecord.t),
      orderByList: orderByList?.call(CommercialRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CommercialRecord] by its [id] or null if no such row exists.
  Future<CommercialRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CommercialRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CommercialRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CommercialRecord]s will have their `id` fields set.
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
  Future<List<CommercialRecord>> insert(
    _is.DatabaseSession session,
    List<CommercialRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CommercialRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CommercialRecord] and returns the inserted row.
  ///
  /// The returned [CommercialRecord] will have its `id` field set.
  Future<CommercialRecord> insertRow(
    _is.DatabaseSession session,
    CommercialRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CommercialRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CommercialRecord]s in the list and returns the resulting rows.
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
  /// The returned [CommercialRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommercialRecord>> upsert(
    _is.DatabaseSession session,
    List<CommercialRecord> rows, {
    required _is.ColumnSelections<CommercialRecordTable> conflictColumns,
    _is.ColumnSelections<CommercialRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CommercialRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CommercialRecord>(
      rows,
      conflictColumns: conflictColumns(CommercialRecord.t),
      updateColumns: updateColumns?.call(CommercialRecord.t),
      updateWhere: updateWhere?.call(CommercialRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CommercialRecord] and returns the resulting row.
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
  /// The returned [CommercialRecord] will have its `id` field set.
  Future<CommercialRecord?> upsertRow(
    _is.DatabaseSession session,
    CommercialRecord row, {
    required _is.ColumnSelections<CommercialRecordTable> conflictColumns,
    _is.ColumnSelections<CommercialRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CommercialRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CommercialRecord>(
      row,
      conflictColumns: conflictColumns(CommercialRecord.t),
      updateColumns: updateColumns?.call(CommercialRecord.t),
      updateWhere: updateWhere?.call(CommercialRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CommercialRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommercialRecord>> update(
    _is.DatabaseSession session,
    List<CommercialRecord> rows, {
    _is.ColumnSelections<CommercialRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CommercialRecord>(
      rows,
      columns: columns?.call(CommercialRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CommercialRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CommercialRecord> updateRow(
    _is.DatabaseSession session,
    CommercialRecord row, {
    _is.ColumnSelections<CommercialRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CommercialRecord>(
      row,
      columns: columns?.call(CommercialRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CommercialRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CommercialRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CommercialRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CommercialRecord>(
      id,
      columnValues: columnValues(CommercialRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CommercialRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommercialRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CommercialRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CommercialRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommercialRecordTable>? orderBy,
    _is.OrderByListBuilder<CommercialRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CommercialRecord>(
      columnValues: columnValues(CommercialRecord.t.updateTable),
      where: where(CommercialRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommercialRecord.t),
      orderByList: orderByList?.call(CommercialRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CommercialRecord]s in the list and returns the deleted rows.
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
  Future<List<CommercialRecord>> delete(
    _is.DatabaseSession session,
    List<CommercialRecord> rows, {
    _is.OrderByBuilder<CommercialRecordTable>? orderBy,
    _is.OrderByListBuilder<CommercialRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CommercialRecord>(
      rows,
      orderBy: orderBy?.call(CommercialRecord.t),
      orderByList: orderByList?.call(CommercialRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CommercialRecord].
  Future<CommercialRecord> deleteRow(
    _is.DatabaseSession session,
    CommercialRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CommercialRecord>(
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
  Future<List<CommercialRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommercialRecordTable> where,
    _is.OrderByBuilder<CommercialRecordTable>? orderBy,
    _is.OrderByListBuilder<CommercialRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CommercialRecord>(
      where: where(CommercialRecord.t),
      orderBy: orderBy?.call(CommercialRecord.t),
      orderByList: orderByList?.call(CommercialRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommercialRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CommercialRecord>(
      where: where?.call(CommercialRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CommercialRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommercialRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CommercialRecord>(
      where: where(CommercialRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
