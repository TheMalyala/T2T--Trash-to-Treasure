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

/// Lifecycle stage record tracking a batch from source to remanufacture.
abstract class MaterialLifecycle
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MaterialLifecycle._({
    this.id,
    required this.qrTrackingId,
    required this.stepNumber,
    required this.stageKey,
    required this.title,
    required this.location,
    required this.timestampLabel,
    required this.note,
    bool? isCompleted,
    this.updatedByUserId,
    this.completedAt,
    required this.createdAt,
  }) : isCompleted = isCompleted ?? false;

  factory MaterialLifecycle({
    int? id,
    required int qrTrackingId,
    required int stepNumber,
    required String stageKey,
    required String title,
    required String location,
    required String timestampLabel,
    required String note,
    bool? isCompleted,
    int? updatedByUserId,
    DateTime? completedAt,
    required DateTime createdAt,
  }) = _MaterialLifecycleImpl;

  factory MaterialLifecycle.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialLifecycle(
      id: jsonSerialization['id'] as int?,
      qrTrackingId: jsonSerialization['qrTrackingId'] as int,
      stepNumber: jsonSerialization['stepNumber'] as int,
      stageKey: jsonSerialization['stageKey'] as String,
      title: jsonSerialization['title'] as String,
      location: jsonSerialization['location'] as String,
      timestampLabel: jsonSerialization['timestampLabel'] as String,
      note: jsonSerialization['note'] as String,
      isCompleted: jsonSerialization['isCompleted'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isCompleted']),
      updatedByUserId: jsonSerialization['updatedByUserId'] as int?,
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = MaterialLifecycleTable();

  static const db = MaterialLifecycleRepository._();

  @override
  int? id;

  int qrTrackingId;

  int stepNumber;

  String stageKey;

  String title;

  String location;

  String timestampLabel;

  String note;

  bool isCompleted;

  int? updatedByUserId;

  DateTime? completedAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MaterialLifecycle]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MaterialLifecycle copyWith({
    int? id,
    int? qrTrackingId,
    int? stepNumber,
    String? stageKey,
    String? title,
    String? location,
    String? timestampLabel,
    String? note,
    bool? isCompleted,
    int? updatedByUserId,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialLifecycle',
      if (id != null) 'id': id,
      'qrTrackingId': qrTrackingId,
      'stepNumber': stepNumber,
      'stageKey': stageKey,
      'title': title,
      'location': location,
      'timestampLabel': timestampLabel,
      'note': note,
      'isCompleted': isCompleted,
      if (updatedByUserId != null) 'updatedByUserId': updatedByUserId,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialLifecycle',
      if (id != null) 'id': id,
      'qrTrackingId': qrTrackingId,
      'stepNumber': stepNumber,
      'stageKey': stageKey,
      'title': title,
      'location': location,
      'timestampLabel': timestampLabel,
      'note': note,
      'isCompleted': isCompleted,
      if (updatedByUserId != null) 'updatedByUserId': updatedByUserId,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static MaterialLifecycleInclude include() {
    return MaterialLifecycleInclude._();
  }

  static MaterialLifecycleIncludeList includeList({
    _is.WhereExpressionBuilder<MaterialLifecycleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialLifecycleTable>? orderBy,
    _is.OrderByListBuilder<MaterialLifecycleTable>? orderByList,
    MaterialLifecycleInclude? include,
  }) {
    return MaterialLifecycleIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialLifecycle.t),
      orderByList: orderByList?.call(MaterialLifecycle.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialLifecycleImpl extends MaterialLifecycle {
  _MaterialLifecycleImpl({
    int? id,
    required int qrTrackingId,
    required int stepNumber,
    required String stageKey,
    required String title,
    required String location,
    required String timestampLabel,
    required String note,
    bool? isCompleted,
    int? updatedByUserId,
    DateTime? completedAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         qrTrackingId: qrTrackingId,
         stepNumber: stepNumber,
         stageKey: stageKey,
         title: title,
         location: location,
         timestampLabel: timestampLabel,
         note: note,
         isCompleted: isCompleted,
         updatedByUserId: updatedByUserId,
         completedAt: completedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [MaterialLifecycle]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MaterialLifecycle copyWith({
    Object? id = _Undefined,
    int? qrTrackingId,
    int? stepNumber,
    String? stageKey,
    String? title,
    String? location,
    String? timestampLabel,
    String? note,
    bool? isCompleted,
    Object? updatedByUserId = _Undefined,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return MaterialLifecycle(
      id: id is int? ? id : this.id,
      qrTrackingId: qrTrackingId ?? this.qrTrackingId,
      stepNumber: stepNumber ?? this.stepNumber,
      stageKey: stageKey ?? this.stageKey,
      title: title ?? this.title,
      location: location ?? this.location,
      timestampLabel: timestampLabel ?? this.timestampLabel,
      note: note ?? this.note,
      isCompleted: isCompleted ?? this.isCompleted,
      updatedByUserId: updatedByUserId is int?
          ? updatedByUserId
          : this.updatedByUserId,
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class MaterialLifecycleUpdateTable
    extends _is.UpdateTable<MaterialLifecycleTable> {
  MaterialLifecycleUpdateTable(super.table);

  _is.ColumnValue<int, int> qrTrackingId(int value) => _is.ColumnValue(
    table.qrTrackingId,
    value,
  );

  _is.ColumnValue<int, int> stepNumber(int value) => _is.ColumnValue(
    table.stepNumber,
    value,
  );

  _is.ColumnValue<String, String> stageKey(String value) => _is.ColumnValue(
    table.stageKey,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> location(String value) => _is.ColumnValue(
    table.location,
    value,
  );

  _is.ColumnValue<String, String> timestampLabel(String value) =>
      _is.ColumnValue(
        table.timestampLabel,
        value,
      );

  _is.ColumnValue<String, String> note(String value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<bool, bool> isCompleted(bool value) => _is.ColumnValue(
    table.isCompleted,
    value,
  );

  _is.ColumnValue<int, int> updatedByUserId(int? value) => _is.ColumnValue(
    table.updatedByUserId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class MaterialLifecycleTable extends _is.Table<int?> {
  MaterialLifecycleTable({super.tableRelation})
    : super(tableName: 'material_lifecycles') {
    updateTable = MaterialLifecycleUpdateTable(this);
    qrTrackingId = _is.ColumnInt(
      'qrTrackingId',
      this,
    );
    stepNumber = _is.ColumnInt(
      'stepNumber',
      this,
    );
    stageKey = _is.ColumnString(
      'stageKey',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    location = _is.ColumnString(
      'location',
      this,
    );
    timestampLabel = _is.ColumnString(
      'timestampLabel',
      this,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    isCompleted = _is.ColumnBool(
      'isCompleted',
      this,
      hasDefault: true,
    );
    updatedByUserId = _is.ColumnInt(
      'updatedByUserId',
      this,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final MaterialLifecycleUpdateTable updateTable;

  late final _is.ColumnInt qrTrackingId;

  late final _is.ColumnInt stepNumber;

  late final _is.ColumnString stageKey;

  late final _is.ColumnString title;

  late final _is.ColumnString location;

  late final _is.ColumnString timestampLabel;

  late final _is.ColumnString note;

  late final _is.ColumnBool isCompleted;

  late final _is.ColumnInt updatedByUserId;

  late final _is.ColumnDateTime completedAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    qrTrackingId,
    stepNumber,
    stageKey,
    title,
    location,
    timestampLabel,
    note,
    isCompleted,
    updatedByUserId,
    completedAt,
    createdAt,
  ];
}

class MaterialLifecycleInclude extends _is.IncludeObject {
  MaterialLifecycleInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MaterialLifecycle.t;
}

class MaterialLifecycleIncludeList extends _is.IncludeList {
  MaterialLifecycleIncludeList._({
    _is.WhereExpressionBuilder<MaterialLifecycleTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MaterialLifecycle.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MaterialLifecycle.t;
}

class MaterialLifecycleRepository {
  const MaterialLifecycleRepository._();

  /// Returns a list of [MaterialLifecycle]s matching the given query parameters.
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
  Future<List<MaterialLifecycle>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialLifecycleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialLifecycleTable>? orderBy,
    _is.OrderByListBuilder<MaterialLifecycleTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MaterialLifecycle>(
      where: where?.call(MaterialLifecycle.t),
      orderBy: orderBy?.call(MaterialLifecycle.t),
      orderByList: orderByList?.call(MaterialLifecycle.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MaterialLifecycle]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MaterialLifecycle.t`.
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
  _ida.Stream<List<MaterialLifecycle>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialLifecycleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialLifecycleTable>? orderBy,
    _is.OrderByListBuilder<MaterialLifecycleTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MaterialLifecycle>(
      where: where?.call(MaterialLifecycle.t),
      orderBy: orderBy?.call(MaterialLifecycle.t),
      orderByList: orderByList?.call(MaterialLifecycle.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MaterialLifecycle] matching the given query parameters.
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
  Future<MaterialLifecycle?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialLifecycleTable>? where,
    int? offset,
    _is.OrderByBuilder<MaterialLifecycleTable>? orderBy,
    _is.OrderByListBuilder<MaterialLifecycleTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MaterialLifecycle>(
      where: where?.call(MaterialLifecycle.t),
      orderBy: orderBy?.call(MaterialLifecycle.t),
      orderByList: orderByList?.call(MaterialLifecycle.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MaterialLifecycle] by its [id] or null if no such row exists.
  Future<MaterialLifecycle?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MaterialLifecycle>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MaterialLifecycle]s in the list and returns the inserted rows.
  ///
  /// The returned [MaterialLifecycle]s will have their `id` fields set.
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
  Future<List<MaterialLifecycle>> insert(
    _is.DatabaseSession session,
    List<MaterialLifecycle> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MaterialLifecycle>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MaterialLifecycle] and returns the inserted row.
  ///
  /// The returned [MaterialLifecycle] will have its `id` field set.
  Future<MaterialLifecycle> insertRow(
    _is.DatabaseSession session,
    MaterialLifecycle row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MaterialLifecycle>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MaterialLifecycle]s in the list and returns the resulting rows.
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
  /// The returned [MaterialLifecycle]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialLifecycle>> upsert(
    _is.DatabaseSession session,
    List<MaterialLifecycle> rows, {
    required _is.ColumnSelections<MaterialLifecycleTable> conflictColumns,
    _is.ColumnSelections<MaterialLifecycleTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialLifecycleTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MaterialLifecycle>(
      rows,
      conflictColumns: conflictColumns(MaterialLifecycle.t),
      updateColumns: updateColumns?.call(MaterialLifecycle.t),
      updateWhere: updateWhere?.call(MaterialLifecycle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MaterialLifecycle] and returns the resulting row.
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
  /// The returned [MaterialLifecycle] will have its `id` field set.
  Future<MaterialLifecycle?> upsertRow(
    _is.DatabaseSession session,
    MaterialLifecycle row, {
    required _is.ColumnSelections<MaterialLifecycleTable> conflictColumns,
    _is.ColumnSelections<MaterialLifecycleTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialLifecycleTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MaterialLifecycle>(
      row,
      conflictColumns: conflictColumns(MaterialLifecycle.t),
      updateColumns: updateColumns?.call(MaterialLifecycle.t),
      updateWhere: updateWhere?.call(MaterialLifecycle.t),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialLifecycle]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialLifecycle>> update(
    _is.DatabaseSession session,
    List<MaterialLifecycle> rows, {
    _is.ColumnSelections<MaterialLifecycleTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MaterialLifecycle>(
      rows,
      columns: columns?.call(MaterialLifecycle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MaterialLifecycle]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MaterialLifecycle> updateRow(
    _is.DatabaseSession session,
    MaterialLifecycle row, {
    _is.ColumnSelections<MaterialLifecycleTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MaterialLifecycle>(
      row,
      columns: columns?.call(MaterialLifecycle.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MaterialLifecycle] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MaterialLifecycle?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MaterialLifecycleUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MaterialLifecycle>(
      id,
      columnValues: columnValues(MaterialLifecycle.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialLifecycle]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialLifecycle>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MaterialLifecycleUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<MaterialLifecycleTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialLifecycleTable>? orderBy,
    _is.OrderByListBuilder<MaterialLifecycleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MaterialLifecycle>(
      columnValues: columnValues(MaterialLifecycle.t.updateTable),
      where: where(MaterialLifecycle.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialLifecycle.t),
      orderByList: orderByList?.call(MaterialLifecycle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MaterialLifecycle]s in the list and returns the deleted rows.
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
  Future<List<MaterialLifecycle>> delete(
    _is.DatabaseSession session,
    List<MaterialLifecycle> rows, {
    _is.OrderByBuilder<MaterialLifecycleTable>? orderBy,
    _is.OrderByListBuilder<MaterialLifecycleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MaterialLifecycle>(
      rows,
      orderBy: orderBy?.call(MaterialLifecycle.t),
      orderByList: orderByList?.call(MaterialLifecycle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MaterialLifecycle].
  Future<MaterialLifecycle> deleteRow(
    _is.DatabaseSession session,
    MaterialLifecycle row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MaterialLifecycle>(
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
  Future<List<MaterialLifecycle>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialLifecycleTable> where,
    _is.OrderByBuilder<MaterialLifecycleTable>? orderBy,
    _is.OrderByListBuilder<MaterialLifecycleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MaterialLifecycle>(
      where: where(MaterialLifecycle.t),
      orderBy: orderBy?.call(MaterialLifecycle.t),
      orderByList: orderByList?.call(MaterialLifecycle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialLifecycleTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MaterialLifecycle>(
      where: where?.call(MaterialLifecycle.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MaterialLifecycle] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialLifecycleTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MaterialLifecycle>(
      where: where(MaterialLifecycle.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
