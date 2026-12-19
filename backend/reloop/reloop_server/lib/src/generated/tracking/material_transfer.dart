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

/// Custody transfer event moving a tracked batch between parties.
abstract class MaterialTransfer
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MaterialTransfer._({
    this.id,
    required this.qrTrackingId,
    required this.fromUserId,
    required this.toUserId,
    required this.quantityKg,
    required this.fromLocation,
    required this.toLocation,
    String? transferType,
    bool? verified,
    this.notes,
    required this.transferredAt,
  }) : transferType = transferType ?? 'pickup',
       verified = verified ?? true;

  factory MaterialTransfer({
    int? id,
    required int qrTrackingId,
    required int fromUserId,
    required int toUserId,
    required double quantityKg,
    required String fromLocation,
    required String toLocation,
    String? transferType,
    bool? verified,
    String? notes,
    required DateTime transferredAt,
  }) = _MaterialTransferImpl;

  factory MaterialTransfer.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialTransfer(
      id: jsonSerialization['id'] as int?,
      qrTrackingId: jsonSerialization['qrTrackingId'] as int,
      fromUserId: jsonSerialization['fromUserId'] as int,
      toUserId: jsonSerialization['toUserId'] as int,
      quantityKg: (jsonSerialization['quantityKg'] as num).toDouble(),
      fromLocation: jsonSerialization['fromLocation'] as String,
      toLocation: jsonSerialization['toLocation'] as String,
      transferType: jsonSerialization['transferType'] as String?,
      verified: jsonSerialization['verified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['verified']),
      notes: jsonSerialization['notes'] as String?,
      transferredAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['transferredAt'],
      ),
    );
  }

  static final t = MaterialTransferTable();

  static const db = MaterialTransferRepository._();

  @override
  int? id;

  int qrTrackingId;

  int fromUserId;

  int toUserId;

  double quantityKg;

  String fromLocation;

  String toLocation;

  String transferType;

  bool verified;

  String? notes;

  DateTime transferredAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MaterialTransfer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MaterialTransfer copyWith({
    int? id,
    int? qrTrackingId,
    int? fromUserId,
    int? toUserId,
    double? quantityKg,
    String? fromLocation,
    String? toLocation,
    String? transferType,
    bool? verified,
    String? notes,
    DateTime? transferredAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialTransfer',
      if (id != null) 'id': id,
      'qrTrackingId': qrTrackingId,
      'fromUserId': fromUserId,
      'toUserId': toUserId,
      'quantityKg': quantityKg,
      'fromLocation': fromLocation,
      'toLocation': toLocation,
      'transferType': transferType,
      'verified': verified,
      if (notes != null) 'notes': notes,
      'transferredAt': transferredAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialTransfer',
      if (id != null) 'id': id,
      'qrTrackingId': qrTrackingId,
      'fromUserId': fromUserId,
      'toUserId': toUserId,
      'quantityKg': quantityKg,
      'fromLocation': fromLocation,
      'toLocation': toLocation,
      'transferType': transferType,
      'verified': verified,
      if (notes != null) 'notes': notes,
      'transferredAt': transferredAt.toJson(),
    };
  }

  static MaterialTransferInclude include() {
    return MaterialTransferInclude._();
  }

  static MaterialTransferIncludeList includeList({
    _is.WhereExpressionBuilder<MaterialTransferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialTransferTable>? orderBy,
    _is.OrderByListBuilder<MaterialTransferTable>? orderByList,
    MaterialTransferInclude? include,
  }) {
    return MaterialTransferIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialTransfer.t),
      orderByList: orderByList?.call(MaterialTransfer.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialTransferImpl extends MaterialTransfer {
  _MaterialTransferImpl({
    int? id,
    required int qrTrackingId,
    required int fromUserId,
    required int toUserId,
    required double quantityKg,
    required String fromLocation,
    required String toLocation,
    String? transferType,
    bool? verified,
    String? notes,
    required DateTime transferredAt,
  }) : super._(
         id: id,
         qrTrackingId: qrTrackingId,
         fromUserId: fromUserId,
         toUserId: toUserId,
         quantityKg: quantityKg,
         fromLocation: fromLocation,
         toLocation: toLocation,
         transferType: transferType,
         verified: verified,
         notes: notes,
         transferredAt: transferredAt,
       );

  /// Returns a shallow copy of this [MaterialTransfer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MaterialTransfer copyWith({
    Object? id = _Undefined,
    int? qrTrackingId,
    int? fromUserId,
    int? toUserId,
    double? quantityKg,
    String? fromLocation,
    String? toLocation,
    String? transferType,
    bool? verified,
    Object? notes = _Undefined,
    DateTime? transferredAt,
  }) {
    return MaterialTransfer(
      id: id is int? ? id : this.id,
      qrTrackingId: qrTrackingId ?? this.qrTrackingId,
      fromUserId: fromUserId ?? this.fromUserId,
      toUserId: toUserId ?? this.toUserId,
      quantityKg: quantityKg ?? this.quantityKg,
      fromLocation: fromLocation ?? this.fromLocation,
      toLocation: toLocation ?? this.toLocation,
      transferType: transferType ?? this.transferType,
      verified: verified ?? this.verified,
      notes: notes is String? ? notes : this.notes,
      transferredAt: transferredAt ?? this.transferredAt,
    );
  }
}

class MaterialTransferUpdateTable
    extends _is.UpdateTable<MaterialTransferTable> {
  MaterialTransferUpdateTable(super.table);

  _is.ColumnValue<int, int> qrTrackingId(int value) => _is.ColumnValue(
    table.qrTrackingId,
    value,
  );

  _is.ColumnValue<int, int> fromUserId(int value) => _is.ColumnValue(
    table.fromUserId,
    value,
  );

  _is.ColumnValue<int, int> toUserId(int value) => _is.ColumnValue(
    table.toUserId,
    value,
  );

  _is.ColumnValue<double, double> quantityKg(double value) => _is.ColumnValue(
    table.quantityKg,
    value,
  );

  _is.ColumnValue<String, String> fromLocation(String value) => _is.ColumnValue(
    table.fromLocation,
    value,
  );

  _is.ColumnValue<String, String> toLocation(String value) => _is.ColumnValue(
    table.toLocation,
    value,
  );

  _is.ColumnValue<String, String> transferType(String value) => _is.ColumnValue(
    table.transferType,
    value,
  );

  _is.ColumnValue<bool, bool> verified(bool value) => _is.ColumnValue(
    table.verified,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> transferredAt(DateTime value) =>
      _is.ColumnValue(
        table.transferredAt,
        value,
      );
}

class MaterialTransferTable extends _is.Table<int?> {
  MaterialTransferTable({super.tableRelation})
    : super(tableName: 'material_transfers') {
    updateTable = MaterialTransferUpdateTable(this);
    qrTrackingId = _is.ColumnInt(
      'qrTrackingId',
      this,
    );
    fromUserId = _is.ColumnInt(
      'fromUserId',
      this,
    );
    toUserId = _is.ColumnInt(
      'toUserId',
      this,
    );
    quantityKg = _is.ColumnDouble(
      'quantityKg',
      this,
    );
    fromLocation = _is.ColumnString(
      'fromLocation',
      this,
    );
    toLocation = _is.ColumnString(
      'toLocation',
      this,
    );
    transferType = _is.ColumnString(
      'transferType',
      this,
      hasDefault: true,
    );
    verified = _is.ColumnBool(
      'verified',
      this,
      hasDefault: true,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    transferredAt = _is.ColumnDateTime(
      'transferredAt',
      this,
    );
  }

  late final MaterialTransferUpdateTable updateTable;

  late final _is.ColumnInt qrTrackingId;

  late final _is.ColumnInt fromUserId;

  late final _is.ColumnInt toUserId;

  late final _is.ColumnDouble quantityKg;

  late final _is.ColumnString fromLocation;

  late final _is.ColumnString toLocation;

  late final _is.ColumnString transferType;

  late final _is.ColumnBool verified;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime transferredAt;

  @override
  List<_is.Column> get columns => [
    id,
    qrTrackingId,
    fromUserId,
    toUserId,
    quantityKg,
    fromLocation,
    toLocation,
    transferType,
    verified,
    notes,
    transferredAt,
  ];
}

class MaterialTransferInclude extends _is.IncludeObject {
  MaterialTransferInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MaterialTransfer.t;
}

class MaterialTransferIncludeList extends _is.IncludeList {
  MaterialTransferIncludeList._({
    _is.WhereExpressionBuilder<MaterialTransferTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MaterialTransfer.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MaterialTransfer.t;
}

class MaterialTransferRepository {
  const MaterialTransferRepository._();

  /// Returns a list of [MaterialTransfer]s matching the given query parameters.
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
  Future<List<MaterialTransfer>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialTransferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialTransferTable>? orderBy,
    _is.OrderByListBuilder<MaterialTransferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MaterialTransfer>(
      where: where?.call(MaterialTransfer.t),
      orderBy: orderBy?.call(MaterialTransfer.t),
      orderByList: orderByList?.call(MaterialTransfer.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MaterialTransfer]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MaterialTransfer.t`.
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
  _ida.Stream<List<MaterialTransfer>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialTransferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialTransferTable>? orderBy,
    _is.OrderByListBuilder<MaterialTransferTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MaterialTransfer>(
      where: where?.call(MaterialTransfer.t),
      orderBy: orderBy?.call(MaterialTransfer.t),
      orderByList: orderByList?.call(MaterialTransfer.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MaterialTransfer] matching the given query parameters.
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
  Future<MaterialTransfer?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialTransferTable>? where,
    int? offset,
    _is.OrderByBuilder<MaterialTransferTable>? orderBy,
    _is.OrderByListBuilder<MaterialTransferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MaterialTransfer>(
      where: where?.call(MaterialTransfer.t),
      orderBy: orderBy?.call(MaterialTransfer.t),
      orderByList: orderByList?.call(MaterialTransfer.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MaterialTransfer] by its [id] or null if no such row exists.
  Future<MaterialTransfer?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MaterialTransfer>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MaterialTransfer]s in the list and returns the inserted rows.
  ///
  /// The returned [MaterialTransfer]s will have their `id` fields set.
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
  Future<List<MaterialTransfer>> insert(
    _is.DatabaseSession session,
    List<MaterialTransfer> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MaterialTransfer>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MaterialTransfer] and returns the inserted row.
  ///
  /// The returned [MaterialTransfer] will have its `id` field set.
  Future<MaterialTransfer> insertRow(
    _is.DatabaseSession session,
    MaterialTransfer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MaterialTransfer>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MaterialTransfer]s in the list and returns the resulting rows.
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
  /// The returned [MaterialTransfer]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialTransfer>> upsert(
    _is.DatabaseSession session,
    List<MaterialTransfer> rows, {
    required _is.ColumnSelections<MaterialTransferTable> conflictColumns,
    _is.ColumnSelections<MaterialTransferTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialTransferTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MaterialTransfer>(
      rows,
      conflictColumns: conflictColumns(MaterialTransfer.t),
      updateColumns: updateColumns?.call(MaterialTransfer.t),
      updateWhere: updateWhere?.call(MaterialTransfer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MaterialTransfer] and returns the resulting row.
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
  /// The returned [MaterialTransfer] will have its `id` field set.
  Future<MaterialTransfer?> upsertRow(
    _is.DatabaseSession session,
    MaterialTransfer row, {
    required _is.ColumnSelections<MaterialTransferTable> conflictColumns,
    _is.ColumnSelections<MaterialTransferTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialTransferTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MaterialTransfer>(
      row,
      conflictColumns: conflictColumns(MaterialTransfer.t),
      updateColumns: updateColumns?.call(MaterialTransfer.t),
      updateWhere: updateWhere?.call(MaterialTransfer.t),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialTransfer]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialTransfer>> update(
    _is.DatabaseSession session,
    List<MaterialTransfer> rows, {
    _is.ColumnSelections<MaterialTransferTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MaterialTransfer>(
      rows,
      columns: columns?.call(MaterialTransfer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MaterialTransfer]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MaterialTransfer> updateRow(
    _is.DatabaseSession session,
    MaterialTransfer row, {
    _is.ColumnSelections<MaterialTransferTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MaterialTransfer>(
      row,
      columns: columns?.call(MaterialTransfer.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MaterialTransfer] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MaterialTransfer?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MaterialTransferUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MaterialTransfer>(
      id,
      columnValues: columnValues(MaterialTransfer.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialTransfer]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialTransfer>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MaterialTransferUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<MaterialTransferTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialTransferTable>? orderBy,
    _is.OrderByListBuilder<MaterialTransferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MaterialTransfer>(
      columnValues: columnValues(MaterialTransfer.t.updateTable),
      where: where(MaterialTransfer.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialTransfer.t),
      orderByList: orderByList?.call(MaterialTransfer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MaterialTransfer]s in the list and returns the deleted rows.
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
  Future<List<MaterialTransfer>> delete(
    _is.DatabaseSession session,
    List<MaterialTransfer> rows, {
    _is.OrderByBuilder<MaterialTransferTable>? orderBy,
    _is.OrderByListBuilder<MaterialTransferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MaterialTransfer>(
      rows,
      orderBy: orderBy?.call(MaterialTransfer.t),
      orderByList: orderByList?.call(MaterialTransfer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MaterialTransfer].
  Future<MaterialTransfer> deleteRow(
    _is.DatabaseSession session,
    MaterialTransfer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MaterialTransfer>(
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
  Future<List<MaterialTransfer>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialTransferTable> where,
    _is.OrderByBuilder<MaterialTransferTable>? orderBy,
    _is.OrderByListBuilder<MaterialTransferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MaterialTransfer>(
      where: where(MaterialTransfer.t),
      orderBy: orderBy?.call(MaterialTransfer.t),
      orderByList: orderByList?.call(MaterialTransfer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialTransferTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MaterialTransfer>(
      where: where?.call(MaterialTransfer.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MaterialTransfer] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialTransferTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MaterialTransfer>(
      where: where(MaterialTransfer.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
