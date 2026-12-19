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

/// Immutable audit trail of every event affecting a tracked material batch.
abstract class MaterialHistory
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MaterialHistory._({
    this.id,
    required this.qrTrackingId,
    this.actorUserId,
    required this.eventType,
    required this.description,
    this.location,
    this.weightKg,
    this.metadataJson,
    required this.createdAt,
  });

  factory MaterialHistory({
    int? id,
    required int qrTrackingId,
    int? actorUserId,
    required String eventType,
    required String description,
    String? location,
    double? weightKg,
    String? metadataJson,
    required DateTime createdAt,
  }) = _MaterialHistoryImpl;

  factory MaterialHistory.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialHistory(
      id: jsonSerialization['id'] as int?,
      qrTrackingId: jsonSerialization['qrTrackingId'] as int,
      actorUserId: jsonSerialization['actorUserId'] as int?,
      eventType: jsonSerialization['eventType'] as String,
      description: jsonSerialization['description'] as String,
      location: jsonSerialization['location'] as String?,
      weightKg: (jsonSerialization['weightKg'] as num?)?.toDouble(),
      metadataJson: jsonSerialization['metadataJson'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = MaterialHistoryTable();

  static const db = MaterialHistoryRepository._();

  @override
  int? id;

  int qrTrackingId;

  int? actorUserId;

  String eventType;

  String description;

  String? location;

  double? weightKg;

  String? metadataJson;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MaterialHistory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MaterialHistory copyWith({
    int? id,
    int? qrTrackingId,
    int? actorUserId,
    String? eventType,
    String? description,
    String? location,
    double? weightKg,
    String? metadataJson,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialHistory',
      if (id != null) 'id': id,
      'qrTrackingId': qrTrackingId,
      if (actorUserId != null) 'actorUserId': actorUserId,
      'eventType': eventType,
      'description': description,
      if (location != null) 'location': location,
      if (weightKg != null) 'weightKg': weightKg,
      if (metadataJson != null) 'metadataJson': metadataJson,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialHistory',
      if (id != null) 'id': id,
      'qrTrackingId': qrTrackingId,
      if (actorUserId != null) 'actorUserId': actorUserId,
      'eventType': eventType,
      'description': description,
      if (location != null) 'location': location,
      if (weightKg != null) 'weightKg': weightKg,
      if (metadataJson != null) 'metadataJson': metadataJson,
      'createdAt': createdAt.toJson(),
    };
  }

  static MaterialHistoryInclude include() {
    return MaterialHistoryInclude._();
  }

  static MaterialHistoryIncludeList includeList({
    _is.WhereExpressionBuilder<MaterialHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialHistoryTable>? orderBy,
    _is.OrderByListBuilder<MaterialHistoryTable>? orderByList,
    MaterialHistoryInclude? include,
  }) {
    return MaterialHistoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialHistory.t),
      orderByList: orderByList?.call(MaterialHistory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialHistoryImpl extends MaterialHistory {
  _MaterialHistoryImpl({
    int? id,
    required int qrTrackingId,
    int? actorUserId,
    required String eventType,
    required String description,
    String? location,
    double? weightKg,
    String? metadataJson,
    required DateTime createdAt,
  }) : super._(
         id: id,
         qrTrackingId: qrTrackingId,
         actorUserId: actorUserId,
         eventType: eventType,
         description: description,
         location: location,
         weightKg: weightKg,
         metadataJson: metadataJson,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [MaterialHistory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MaterialHistory copyWith({
    Object? id = _Undefined,
    int? qrTrackingId,
    Object? actorUserId = _Undefined,
    String? eventType,
    String? description,
    Object? location = _Undefined,
    Object? weightKg = _Undefined,
    Object? metadataJson = _Undefined,
    DateTime? createdAt,
  }) {
    return MaterialHistory(
      id: id is int? ? id : this.id,
      qrTrackingId: qrTrackingId ?? this.qrTrackingId,
      actorUserId: actorUserId is int? ? actorUserId : this.actorUserId,
      eventType: eventType ?? this.eventType,
      description: description ?? this.description,
      location: location is String? ? location : this.location,
      weightKg: weightKg is double? ? weightKg : this.weightKg,
      metadataJson: metadataJson is String? ? metadataJson : this.metadataJson,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class MaterialHistoryUpdateTable extends _is.UpdateTable<MaterialHistoryTable> {
  MaterialHistoryUpdateTable(super.table);

  _is.ColumnValue<int, int> qrTrackingId(int value) => _is.ColumnValue(
    table.qrTrackingId,
    value,
  );

  _is.ColumnValue<int, int> actorUserId(int? value) => _is.ColumnValue(
    table.actorUserId,
    value,
  );

  _is.ColumnValue<String, String> eventType(String value) => _is.ColumnValue(
    table.eventType,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> location(String? value) => _is.ColumnValue(
    table.location,
    value,
  );

  _is.ColumnValue<double, double> weightKg(double? value) => _is.ColumnValue(
    table.weightKg,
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

class MaterialHistoryTable extends _is.Table<int?> {
  MaterialHistoryTable({super.tableRelation})
    : super(tableName: 'material_histories') {
    updateTable = MaterialHistoryUpdateTable(this);
    qrTrackingId = _is.ColumnInt(
      'qrTrackingId',
      this,
    );
    actorUserId = _is.ColumnInt(
      'actorUserId',
      this,
    );
    eventType = _is.ColumnString(
      'eventType',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    location = _is.ColumnString(
      'location',
      this,
    );
    weightKg = _is.ColumnDouble(
      'weightKg',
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

  late final MaterialHistoryUpdateTable updateTable;

  late final _is.ColumnInt qrTrackingId;

  late final _is.ColumnInt actorUserId;

  late final _is.ColumnString eventType;

  late final _is.ColumnString description;

  late final _is.ColumnString location;

  late final _is.ColumnDouble weightKg;

  late final _is.ColumnString metadataJson;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    qrTrackingId,
    actorUserId,
    eventType,
    description,
    location,
    weightKg,
    metadataJson,
    createdAt,
  ];
}

class MaterialHistoryInclude extends _is.IncludeObject {
  MaterialHistoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MaterialHistory.t;
}

class MaterialHistoryIncludeList extends _is.IncludeList {
  MaterialHistoryIncludeList._({
    _is.WhereExpressionBuilder<MaterialHistoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MaterialHistory.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MaterialHistory.t;
}

class MaterialHistoryRepository {
  const MaterialHistoryRepository._();

  /// Returns a list of [MaterialHistory]s matching the given query parameters.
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
  Future<List<MaterialHistory>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialHistoryTable>? orderBy,
    _is.OrderByListBuilder<MaterialHistoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MaterialHistory>(
      where: where?.call(MaterialHistory.t),
      orderBy: orderBy?.call(MaterialHistory.t),
      orderByList: orderByList?.call(MaterialHistory.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MaterialHistory]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MaterialHistory.t`.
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
  _ida.Stream<List<MaterialHistory>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialHistoryTable>? orderBy,
    _is.OrderByListBuilder<MaterialHistoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MaterialHistory>(
      where: where?.call(MaterialHistory.t),
      orderBy: orderBy?.call(MaterialHistory.t),
      orderByList: orderByList?.call(MaterialHistory.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MaterialHistory] matching the given query parameters.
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
  Future<MaterialHistory?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialHistoryTable>? where,
    int? offset,
    _is.OrderByBuilder<MaterialHistoryTable>? orderBy,
    _is.OrderByListBuilder<MaterialHistoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MaterialHistory>(
      where: where?.call(MaterialHistory.t),
      orderBy: orderBy?.call(MaterialHistory.t),
      orderByList: orderByList?.call(MaterialHistory.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MaterialHistory] by its [id] or null if no such row exists.
  Future<MaterialHistory?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MaterialHistory>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MaterialHistory]s in the list and returns the inserted rows.
  ///
  /// The returned [MaterialHistory]s will have their `id` fields set.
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
  Future<List<MaterialHistory>> insert(
    _is.DatabaseSession session,
    List<MaterialHistory> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MaterialHistory>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MaterialHistory] and returns the inserted row.
  ///
  /// The returned [MaterialHistory] will have its `id` field set.
  Future<MaterialHistory> insertRow(
    _is.DatabaseSession session,
    MaterialHistory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MaterialHistory>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MaterialHistory]s in the list and returns the resulting rows.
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
  /// The returned [MaterialHistory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialHistory>> upsert(
    _is.DatabaseSession session,
    List<MaterialHistory> rows, {
    required _is.ColumnSelections<MaterialHistoryTable> conflictColumns,
    _is.ColumnSelections<MaterialHistoryTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialHistoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MaterialHistory>(
      rows,
      conflictColumns: conflictColumns(MaterialHistory.t),
      updateColumns: updateColumns?.call(MaterialHistory.t),
      updateWhere: updateWhere?.call(MaterialHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MaterialHistory] and returns the resulting row.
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
  /// The returned [MaterialHistory] will have its `id` field set.
  Future<MaterialHistory?> upsertRow(
    _is.DatabaseSession session,
    MaterialHistory row, {
    required _is.ColumnSelections<MaterialHistoryTable> conflictColumns,
    _is.ColumnSelections<MaterialHistoryTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialHistoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MaterialHistory>(
      row,
      conflictColumns: conflictColumns(MaterialHistory.t),
      updateColumns: updateColumns?.call(MaterialHistory.t),
      updateWhere: updateWhere?.call(MaterialHistory.t),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialHistory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialHistory>> update(
    _is.DatabaseSession session,
    List<MaterialHistory> rows, {
    _is.ColumnSelections<MaterialHistoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MaterialHistory>(
      rows,
      columns: columns?.call(MaterialHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MaterialHistory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MaterialHistory> updateRow(
    _is.DatabaseSession session,
    MaterialHistory row, {
    _is.ColumnSelections<MaterialHistoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MaterialHistory>(
      row,
      columns: columns?.call(MaterialHistory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MaterialHistory] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MaterialHistory?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MaterialHistoryUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MaterialHistory>(
      id,
      columnValues: columnValues(MaterialHistory.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialHistory]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialHistory>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MaterialHistoryUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<MaterialHistoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialHistoryTable>? orderBy,
    _is.OrderByListBuilder<MaterialHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MaterialHistory>(
      columnValues: columnValues(MaterialHistory.t.updateTable),
      where: where(MaterialHistory.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialHistory.t),
      orderByList: orderByList?.call(MaterialHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MaterialHistory]s in the list and returns the deleted rows.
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
  Future<List<MaterialHistory>> delete(
    _is.DatabaseSession session,
    List<MaterialHistory> rows, {
    _is.OrderByBuilder<MaterialHistoryTable>? orderBy,
    _is.OrderByListBuilder<MaterialHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MaterialHistory>(
      rows,
      orderBy: orderBy?.call(MaterialHistory.t),
      orderByList: orderByList?.call(MaterialHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MaterialHistory].
  Future<MaterialHistory> deleteRow(
    _is.DatabaseSession session,
    MaterialHistory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MaterialHistory>(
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
  Future<List<MaterialHistory>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialHistoryTable> where,
    _is.OrderByBuilder<MaterialHistoryTable>? orderBy,
    _is.OrderByListBuilder<MaterialHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MaterialHistory>(
      where: where(MaterialHistory.t),
      orderBy: orderBy?.call(MaterialHistory.t),
      orderByList: orderByList?.call(MaterialHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialHistoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MaterialHistory>(
      where: where?.call(MaterialHistory.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MaterialHistory] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialHistoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MaterialHistory>(
      where: where(MaterialHistory.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
