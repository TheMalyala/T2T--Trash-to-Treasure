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

/// Actual pickup/delivery execution log supporting partial collections.
abstract class CollectionRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CollectionRecord._({
    this.id,
    required this.collectionRequestId,
    this.assignmentId,
    required this.collectorId,
    this.batchId,
    required this.collectedWeightKg,
    bool? isPartial,
    this.pickupConfirmedAt,
    this.deliveryConfirmedAt,
    double? payoutAmount,
    this.destinationFacilityId,
    this.notes,
    required this.createdAt,
  }) : isPartial = isPartial ?? false,
       payoutAmount = payoutAmount ?? 0.0;

  factory CollectionRecord({
    int? id,
    required int collectionRequestId,
    int? assignmentId,
    required int collectorId,
    int? batchId,
    required double collectedWeightKg,
    bool? isPartial,
    DateTime? pickupConfirmedAt,
    DateTime? deliveryConfirmedAt,
    double? payoutAmount,
    int? destinationFacilityId,
    String? notes,
    required DateTime createdAt,
  }) = _CollectionRecordImpl;

  factory CollectionRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return CollectionRecord(
      id: jsonSerialization['id'] as int?,
      collectionRequestId: jsonSerialization['collectionRequestId'] as int,
      assignmentId: jsonSerialization['assignmentId'] as int?,
      collectorId: jsonSerialization['collectorId'] as int,
      batchId: jsonSerialization['batchId'] as int?,
      collectedWeightKg: (jsonSerialization['collectedWeightKg'] as num)
          .toDouble(),
      isPartial: jsonSerialization['isPartial'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPartial']),
      pickupConfirmedAt: jsonSerialization['pickupConfirmedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['pickupConfirmedAt'],
            ),
      deliveryConfirmedAt: jsonSerialization['deliveryConfirmedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['deliveryConfirmedAt'],
            ),
      payoutAmount: (jsonSerialization['payoutAmount'] as num?)?.toDouble(),
      destinationFacilityId: jsonSerialization['destinationFacilityId'] as int?,
      notes: jsonSerialization['notes'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = CollectionRecordTable();

  static const db = CollectionRecordRepository._();

  @override
  int? id;

  int collectionRequestId;

  int? assignmentId;

  int collectorId;

  int? batchId;

  double collectedWeightKg;

  bool isPartial;

  DateTime? pickupConfirmedAt;

  DateTime? deliveryConfirmedAt;

  double payoutAmount;

  int? destinationFacilityId;

  String? notes;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CollectionRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CollectionRecord copyWith({
    int? id,
    int? collectionRequestId,
    int? assignmentId,
    int? collectorId,
    int? batchId,
    double? collectedWeightKg,
    bool? isPartial,
    DateTime? pickupConfirmedAt = const _is.$UndefinedDateTime(),
    DateTime? deliveryConfirmedAt = const _is.$UndefinedDateTime(),
    double? payoutAmount,
    int? destinationFacilityId,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CollectionRecord',
      if (id != null) 'id': id,
      'collectionRequestId': collectionRequestId,
      if (assignmentId != null) 'assignmentId': assignmentId,
      'collectorId': collectorId,
      if (batchId != null) 'batchId': batchId,
      'collectedWeightKg': collectedWeightKg,
      'isPartial': isPartial,
      if (pickupConfirmedAt != null)
        'pickupConfirmedAt': pickupConfirmedAt?.toJson(),
      if (deliveryConfirmedAt != null)
        'deliveryConfirmedAt': deliveryConfirmedAt?.toJson(),
      'payoutAmount': payoutAmount,
      if (destinationFacilityId != null)
        'destinationFacilityId': destinationFacilityId,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CollectionRecord',
      if (id != null) 'id': id,
      'collectionRequestId': collectionRequestId,
      if (assignmentId != null) 'assignmentId': assignmentId,
      'collectorId': collectorId,
      if (batchId != null) 'batchId': batchId,
      'collectedWeightKg': collectedWeightKg,
      'isPartial': isPartial,
      if (pickupConfirmedAt != null)
        'pickupConfirmedAt': pickupConfirmedAt?.toJson(),
      if (deliveryConfirmedAt != null)
        'deliveryConfirmedAt': deliveryConfirmedAt?.toJson(),
      'payoutAmount': payoutAmount,
      if (destinationFacilityId != null)
        'destinationFacilityId': destinationFacilityId,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  static CollectionRecordInclude include() {
    return CollectionRecordInclude._();
  }

  static CollectionRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CollectionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollectionRecordTable>? orderBy,
    _is.OrderByListBuilder<CollectionRecordTable>? orderByList,
    CollectionRecordInclude? include,
  }) {
    return CollectionRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CollectionRecord.t),
      orderByList: orderByList?.call(CollectionRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CollectionRecordImpl extends CollectionRecord {
  _CollectionRecordImpl({
    int? id,
    required int collectionRequestId,
    int? assignmentId,
    required int collectorId,
    int? batchId,
    required double collectedWeightKg,
    bool? isPartial,
    DateTime? pickupConfirmedAt,
    DateTime? deliveryConfirmedAt,
    double? payoutAmount,
    int? destinationFacilityId,
    String? notes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         collectionRequestId: collectionRequestId,
         assignmentId: assignmentId,
         collectorId: collectorId,
         batchId: batchId,
         collectedWeightKg: collectedWeightKg,
         isPartial: isPartial,
         pickupConfirmedAt: pickupConfirmedAt,
         deliveryConfirmedAt: deliveryConfirmedAt,
         payoutAmount: payoutAmount,
         destinationFacilityId: destinationFacilityId,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CollectionRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CollectionRecord copyWith({
    Object? id = _Undefined,
    int? collectionRequestId,
    Object? assignmentId = _Undefined,
    int? collectorId,
    Object? batchId = _Undefined,
    double? collectedWeightKg,
    bool? isPartial,
    DateTime? pickupConfirmedAt = const _is.$UndefinedDateTime(),
    DateTime? deliveryConfirmedAt = const _is.$UndefinedDateTime(),
    double? payoutAmount,
    Object? destinationFacilityId = _Undefined,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return CollectionRecord(
      id: id is int? ? id : this.id,
      collectionRequestId: collectionRequestId ?? this.collectionRequestId,
      assignmentId: assignmentId is int? ? assignmentId : this.assignmentId,
      collectorId: collectorId ?? this.collectorId,
      batchId: batchId is int? ? batchId : this.batchId,
      collectedWeightKg: collectedWeightKg ?? this.collectedWeightKg,
      isPartial: isPartial ?? this.isPartial,
      pickupConfirmedAt: pickupConfirmedAt is _is.UndefinedSentinel
          ? this.pickupConfirmedAt
          : pickupConfirmedAt,
      deliveryConfirmedAt: deliveryConfirmedAt is _is.UndefinedSentinel
          ? this.deliveryConfirmedAt
          : deliveryConfirmedAt,
      payoutAmount: payoutAmount ?? this.payoutAmount,
      destinationFacilityId: destinationFacilityId is int?
          ? destinationFacilityId
          : this.destinationFacilityId,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CollectionRecordUpdateTable
    extends _is.UpdateTable<CollectionRecordTable> {
  CollectionRecordUpdateTable(super.table);

  _is.ColumnValue<int, int> collectionRequestId(int value) => _is.ColumnValue(
    table.collectionRequestId,
    value,
  );

  _is.ColumnValue<int, int> assignmentId(int? value) => _is.ColumnValue(
    table.assignmentId,
    value,
  );

  _is.ColumnValue<int, int> collectorId(int value) => _is.ColumnValue(
    table.collectorId,
    value,
  );

  _is.ColumnValue<int, int> batchId(int? value) => _is.ColumnValue(
    table.batchId,
    value,
  );

  _is.ColumnValue<double, double> collectedWeightKg(double value) =>
      _is.ColumnValue(
        table.collectedWeightKg,
        value,
      );

  _is.ColumnValue<bool, bool> isPartial(bool value) => _is.ColumnValue(
    table.isPartial,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> pickupConfirmedAt(DateTime? value) =>
      _is.ColumnValue(
        table.pickupConfirmedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> deliveryConfirmedAt(DateTime? value) =>
      _is.ColumnValue(
        table.deliveryConfirmedAt,
        value,
      );

  _is.ColumnValue<double, double> payoutAmount(double value) => _is.ColumnValue(
    table.payoutAmount,
    value,
  );

  _is.ColumnValue<int, int> destinationFacilityId(int? value) =>
      _is.ColumnValue(
        table.destinationFacilityId,
        value,
      );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CollectionRecordTable extends _is.Table<int?> {
  CollectionRecordTable({super.tableRelation})
    : super(tableName: 'collection_records') {
    updateTable = CollectionRecordUpdateTable(this);
    collectionRequestId = _is.ColumnInt(
      'collectionRequestId',
      this,
    );
    assignmentId = _is.ColumnInt(
      'assignmentId',
      this,
    );
    collectorId = _is.ColumnInt(
      'collectorId',
      this,
    );
    batchId = _is.ColumnInt(
      'batchId',
      this,
    );
    collectedWeightKg = _is.ColumnDouble(
      'collectedWeightKg',
      this,
    );
    isPartial = _is.ColumnBool(
      'isPartial',
      this,
      hasDefault: true,
    );
    pickupConfirmedAt = _is.ColumnDateTime(
      'pickupConfirmedAt',
      this,
    );
    deliveryConfirmedAt = _is.ColumnDateTime(
      'deliveryConfirmedAt',
      this,
    );
    payoutAmount = _is.ColumnDouble(
      'payoutAmount',
      this,
      hasDefault: true,
    );
    destinationFacilityId = _is.ColumnInt(
      'destinationFacilityId',
      this,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final CollectionRecordUpdateTable updateTable;

  late final _is.ColumnInt collectionRequestId;

  late final _is.ColumnInt assignmentId;

  late final _is.ColumnInt collectorId;

  late final _is.ColumnInt batchId;

  late final _is.ColumnDouble collectedWeightKg;

  late final _is.ColumnBool isPartial;

  late final _is.ColumnDateTime pickupConfirmedAt;

  late final _is.ColumnDateTime deliveryConfirmedAt;

  late final _is.ColumnDouble payoutAmount;

  late final _is.ColumnInt destinationFacilityId;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    collectionRequestId,
    assignmentId,
    collectorId,
    batchId,
    collectedWeightKg,
    isPartial,
    pickupConfirmedAt,
    deliveryConfirmedAt,
    payoutAmount,
    destinationFacilityId,
    notes,
    createdAt,
  ];
}

class CollectionRecordInclude extends _is.IncludeObject {
  CollectionRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CollectionRecord.t;
}

class CollectionRecordIncludeList extends _is.IncludeList {
  CollectionRecordIncludeList._({
    _is.WhereExpressionBuilder<CollectionRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CollectionRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CollectionRecord.t;
}

class CollectionRecordRepository {
  const CollectionRecordRepository._();

  /// Returns a list of [CollectionRecord]s matching the given query parameters.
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
  Future<List<CollectionRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollectionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollectionRecordTable>? orderBy,
    _is.OrderByListBuilder<CollectionRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CollectionRecord>(
      where: where?.call(CollectionRecord.t),
      orderBy: orderBy?.call(CollectionRecord.t),
      orderByList: orderByList?.call(CollectionRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CollectionRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CollectionRecord.t`.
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
  _ida.Stream<List<CollectionRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollectionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollectionRecordTable>? orderBy,
    _is.OrderByListBuilder<CollectionRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CollectionRecord>(
      where: where?.call(CollectionRecord.t),
      orderBy: orderBy?.call(CollectionRecord.t),
      orderByList: orderByList?.call(CollectionRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CollectionRecord] matching the given query parameters.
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
  Future<CollectionRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollectionRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<CollectionRecordTable>? orderBy,
    _is.OrderByListBuilder<CollectionRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CollectionRecord>(
      where: where?.call(CollectionRecord.t),
      orderBy: orderBy?.call(CollectionRecord.t),
      orderByList: orderByList?.call(CollectionRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CollectionRecord] by its [id] or null if no such row exists.
  Future<CollectionRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CollectionRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CollectionRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CollectionRecord]s will have their `id` fields set.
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
  Future<List<CollectionRecord>> insert(
    _is.DatabaseSession session,
    List<CollectionRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CollectionRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CollectionRecord] and returns the inserted row.
  ///
  /// The returned [CollectionRecord] will have its `id` field set.
  Future<CollectionRecord> insertRow(
    _is.DatabaseSession session,
    CollectionRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CollectionRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CollectionRecord]s in the list and returns the resulting rows.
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
  /// The returned [CollectionRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CollectionRecord>> upsert(
    _is.DatabaseSession session,
    List<CollectionRecord> rows, {
    required _is.ColumnSelections<CollectionRecordTable> conflictColumns,
    _is.ColumnSelections<CollectionRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CollectionRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CollectionRecord>(
      rows,
      conflictColumns: conflictColumns(CollectionRecord.t),
      updateColumns: updateColumns?.call(CollectionRecord.t),
      updateWhere: updateWhere?.call(CollectionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CollectionRecord] and returns the resulting row.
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
  /// The returned [CollectionRecord] will have its `id` field set.
  Future<CollectionRecord?> upsertRow(
    _is.DatabaseSession session,
    CollectionRecord row, {
    required _is.ColumnSelections<CollectionRecordTable> conflictColumns,
    _is.ColumnSelections<CollectionRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CollectionRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CollectionRecord>(
      row,
      conflictColumns: conflictColumns(CollectionRecord.t),
      updateColumns: updateColumns?.call(CollectionRecord.t),
      updateWhere: updateWhere?.call(CollectionRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CollectionRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CollectionRecord>> update(
    _is.DatabaseSession session,
    List<CollectionRecord> rows, {
    _is.ColumnSelections<CollectionRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CollectionRecord>(
      rows,
      columns: columns?.call(CollectionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CollectionRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CollectionRecord> updateRow(
    _is.DatabaseSession session,
    CollectionRecord row, {
    _is.ColumnSelections<CollectionRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CollectionRecord>(
      row,
      columns: columns?.call(CollectionRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CollectionRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CollectionRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CollectionRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CollectionRecord>(
      id,
      columnValues: columnValues(CollectionRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CollectionRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CollectionRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CollectionRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CollectionRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollectionRecordTable>? orderBy,
    _is.OrderByListBuilder<CollectionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CollectionRecord>(
      columnValues: columnValues(CollectionRecord.t.updateTable),
      where: where(CollectionRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CollectionRecord.t),
      orderByList: orderByList?.call(CollectionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CollectionRecord]s in the list and returns the deleted rows.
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
  Future<List<CollectionRecord>> delete(
    _is.DatabaseSession session,
    List<CollectionRecord> rows, {
    _is.OrderByBuilder<CollectionRecordTable>? orderBy,
    _is.OrderByListBuilder<CollectionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CollectionRecord>(
      rows,
      orderBy: orderBy?.call(CollectionRecord.t),
      orderByList: orderByList?.call(CollectionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CollectionRecord].
  Future<CollectionRecord> deleteRow(
    _is.DatabaseSession session,
    CollectionRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CollectionRecord>(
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
  Future<List<CollectionRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CollectionRecordTable> where,
    _is.OrderByBuilder<CollectionRecordTable>? orderBy,
    _is.OrderByListBuilder<CollectionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CollectionRecord>(
      where: where(CollectionRecord.t),
      orderBy: orderBy?.call(CollectionRecord.t),
      orderByList: orderByList?.call(CollectionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollectionRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CollectionRecord>(
      where: where?.call(CollectionRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CollectionRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CollectionRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CollectionRecord>(
      where: where(CollectionRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
