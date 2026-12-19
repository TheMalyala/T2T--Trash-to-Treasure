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

/// Unique QR-based batch tracking identity for chain-of-custody verification.
abstract class QRTracking
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  QRTracking._({
    this.id,
    required this.trackingId,
    required this.qrPayload,
    this.batchId,
    this.materialId,
    this.collectionRequestId,
    required this.currentOwnerId,
    required this.materialSlug,
    required this.weightKg,
    required this.origin,
    required this.collectorName,
    required this.destination,
    int? currentStep,
    double? co2SavedKg,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : currentStep = currentStep ?? 0,
       co2SavedKg = co2SavedKg ?? 0.0,
       status = status ?? 'active';

  factory QRTracking({
    int? id,
    required String trackingId,
    required String qrPayload,
    int? batchId,
    int? materialId,
    int? collectionRequestId,
    required int currentOwnerId,
    required String materialSlug,
    required double weightKg,
    required String origin,
    required String collectorName,
    required String destination,
    int? currentStep,
    double? co2SavedKg,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _QRTrackingImpl;

  factory QRTracking.fromJson(Map<String, dynamic> jsonSerialization) {
    return QRTracking(
      id: jsonSerialization['id'] as int?,
      trackingId: jsonSerialization['trackingId'] as String,
      qrPayload: jsonSerialization['qrPayload'] as String,
      batchId: jsonSerialization['batchId'] as int?,
      materialId: jsonSerialization['materialId'] as int?,
      collectionRequestId: jsonSerialization['collectionRequestId'] as int?,
      currentOwnerId: jsonSerialization['currentOwnerId'] as int,
      materialSlug: jsonSerialization['materialSlug'] as String,
      weightKg: (jsonSerialization['weightKg'] as num).toDouble(),
      origin: jsonSerialization['origin'] as String,
      collectorName: jsonSerialization['collectorName'] as String,
      destination: jsonSerialization['destination'] as String,
      currentStep: jsonSerialization['currentStep'] as int?,
      co2SavedKg: (jsonSerialization['co2SavedKg'] as num?)?.toDouble(),
      status: jsonSerialization['status'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = QRTrackingTable();

  static const db = QRTrackingRepository._();

  @override
  int? id;

  String trackingId;

  String qrPayload;

  int? batchId;

  int? materialId;

  int? collectionRequestId;

  int currentOwnerId;

  String materialSlug;

  double weightKg;

  String origin;

  String collectorName;

  String destination;

  int currentStep;

  double co2SavedKg;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [QRTracking]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QRTracking copyWith({
    int? id,
    String? trackingId,
    String? qrPayload,
    int? batchId,
    int? materialId,
    int? collectionRequestId,
    int? currentOwnerId,
    String? materialSlug,
    double? weightKg,
    String? origin,
    String? collectorName,
    String? destination,
    int? currentStep,
    double? co2SavedKg,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QRTracking',
      if (id != null) 'id': id,
      'trackingId': trackingId,
      'qrPayload': qrPayload,
      if (batchId != null) 'batchId': batchId,
      if (materialId != null) 'materialId': materialId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'currentOwnerId': currentOwnerId,
      'materialSlug': materialSlug,
      'weightKg': weightKg,
      'origin': origin,
      'collectorName': collectorName,
      'destination': destination,
      'currentStep': currentStep,
      'co2SavedKg': co2SavedKg,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QRTracking',
      if (id != null) 'id': id,
      'trackingId': trackingId,
      'qrPayload': qrPayload,
      if (batchId != null) 'batchId': batchId,
      if (materialId != null) 'materialId': materialId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'currentOwnerId': currentOwnerId,
      'materialSlug': materialSlug,
      'weightKg': weightKg,
      'origin': origin,
      'collectorName': collectorName,
      'destination': destination,
      'currentStep': currentStep,
      'co2SavedKg': co2SavedKg,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static QRTrackingInclude include() {
    return QRTrackingInclude._();
  }

  static QRTrackingIncludeList includeList({
    _is.WhereExpressionBuilder<QRTrackingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QRTrackingTable>? orderBy,
    _is.OrderByListBuilder<QRTrackingTable>? orderByList,
    QRTrackingInclude? include,
  }) {
    return QRTrackingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QRTracking.t),
      orderByList: orderByList?.call(QRTracking.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QRTrackingImpl extends QRTracking {
  _QRTrackingImpl({
    int? id,
    required String trackingId,
    required String qrPayload,
    int? batchId,
    int? materialId,
    int? collectionRequestId,
    required int currentOwnerId,
    required String materialSlug,
    required double weightKg,
    required String origin,
    required String collectorName,
    required String destination,
    int? currentStep,
    double? co2SavedKg,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         trackingId: trackingId,
         qrPayload: qrPayload,
         batchId: batchId,
         materialId: materialId,
         collectionRequestId: collectionRequestId,
         currentOwnerId: currentOwnerId,
         materialSlug: materialSlug,
         weightKg: weightKg,
         origin: origin,
         collectorName: collectorName,
         destination: destination,
         currentStep: currentStep,
         co2SavedKg: co2SavedKg,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QRTracking]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QRTracking copyWith({
    Object? id = _Undefined,
    String? trackingId,
    String? qrPayload,
    Object? batchId = _Undefined,
    Object? materialId = _Undefined,
    Object? collectionRequestId = _Undefined,
    int? currentOwnerId,
    String? materialSlug,
    double? weightKg,
    String? origin,
    String? collectorName,
    String? destination,
    int? currentStep,
    double? co2SavedKg,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QRTracking(
      id: id is int? ? id : this.id,
      trackingId: trackingId ?? this.trackingId,
      qrPayload: qrPayload ?? this.qrPayload,
      batchId: batchId is int? ? batchId : this.batchId,
      materialId: materialId is int? ? materialId : this.materialId,
      collectionRequestId: collectionRequestId is int?
          ? collectionRequestId
          : this.collectionRequestId,
      currentOwnerId: currentOwnerId ?? this.currentOwnerId,
      materialSlug: materialSlug ?? this.materialSlug,
      weightKg: weightKg ?? this.weightKg,
      origin: origin ?? this.origin,
      collectorName: collectorName ?? this.collectorName,
      destination: destination ?? this.destination,
      currentStep: currentStep ?? this.currentStep,
      co2SavedKg: co2SavedKg ?? this.co2SavedKg,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class QRTrackingUpdateTable extends _is.UpdateTable<QRTrackingTable> {
  QRTrackingUpdateTable(super.table);

  _is.ColumnValue<String, String> trackingId(String value) => _is.ColumnValue(
    table.trackingId,
    value,
  );

  _is.ColumnValue<String, String> qrPayload(String value) => _is.ColumnValue(
    table.qrPayload,
    value,
  );

  _is.ColumnValue<int, int> batchId(int? value) => _is.ColumnValue(
    table.batchId,
    value,
  );

  _is.ColumnValue<int, int> materialId(int? value) => _is.ColumnValue(
    table.materialId,
    value,
  );

  _is.ColumnValue<int, int> collectionRequestId(int? value) => _is.ColumnValue(
    table.collectionRequestId,
    value,
  );

  _is.ColumnValue<int, int> currentOwnerId(int value) => _is.ColumnValue(
    table.currentOwnerId,
    value,
  );

  _is.ColumnValue<String, String> materialSlug(String value) => _is.ColumnValue(
    table.materialSlug,
    value,
  );

  _is.ColumnValue<double, double> weightKg(double value) => _is.ColumnValue(
    table.weightKg,
    value,
  );

  _is.ColumnValue<String, String> origin(String value) => _is.ColumnValue(
    table.origin,
    value,
  );

  _is.ColumnValue<String, String> collectorName(String value) =>
      _is.ColumnValue(
        table.collectorName,
        value,
      );

  _is.ColumnValue<String, String> destination(String value) => _is.ColumnValue(
    table.destination,
    value,
  );

  _is.ColumnValue<int, int> currentStep(int value) => _is.ColumnValue(
    table.currentStep,
    value,
  );

  _is.ColumnValue<double, double> co2SavedKg(double value) => _is.ColumnValue(
    table.co2SavedKg,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class QRTrackingTable extends _is.Table<int?> {
  QRTrackingTable({super.tableRelation}) : super(tableName: 'qr_trackings') {
    updateTable = QRTrackingUpdateTable(this);
    trackingId = _is.ColumnString(
      'trackingId',
      this,
    );
    qrPayload = _is.ColumnString(
      'qrPayload',
      this,
    );
    batchId = _is.ColumnInt(
      'batchId',
      this,
    );
    materialId = _is.ColumnInt(
      'materialId',
      this,
    );
    collectionRequestId = _is.ColumnInt(
      'collectionRequestId',
      this,
    );
    currentOwnerId = _is.ColumnInt(
      'currentOwnerId',
      this,
    );
    materialSlug = _is.ColumnString(
      'materialSlug',
      this,
    );
    weightKg = _is.ColumnDouble(
      'weightKg',
      this,
    );
    origin = _is.ColumnString(
      'origin',
      this,
    );
    collectorName = _is.ColumnString(
      'collectorName',
      this,
    );
    destination = _is.ColumnString(
      'destination',
      this,
    );
    currentStep = _is.ColumnInt(
      'currentStep',
      this,
      hasDefault: true,
    );
    co2SavedKg = _is.ColumnDouble(
      'co2SavedKg',
      this,
      hasDefault: true,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final QRTrackingUpdateTable updateTable;

  late final _is.ColumnString trackingId;

  late final _is.ColumnString qrPayload;

  late final _is.ColumnInt batchId;

  late final _is.ColumnInt materialId;

  late final _is.ColumnInt collectionRequestId;

  late final _is.ColumnInt currentOwnerId;

  late final _is.ColumnString materialSlug;

  late final _is.ColumnDouble weightKg;

  late final _is.ColumnString origin;

  late final _is.ColumnString collectorName;

  late final _is.ColumnString destination;

  late final _is.ColumnInt currentStep;

  late final _is.ColumnDouble co2SavedKg;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    trackingId,
    qrPayload,
    batchId,
    materialId,
    collectionRequestId,
    currentOwnerId,
    materialSlug,
    weightKg,
    origin,
    collectorName,
    destination,
    currentStep,
    co2SavedKg,
    status,
    createdAt,
    updatedAt,
  ];
}

class QRTrackingInclude extends _is.IncludeObject {
  QRTrackingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => QRTracking.t;
}

class QRTrackingIncludeList extends _is.IncludeList {
  QRTrackingIncludeList._({
    _is.WhereExpressionBuilder<QRTrackingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QRTracking.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => QRTracking.t;
}

class QRTrackingRepository {
  const QRTrackingRepository._();

  /// Returns a list of [QRTracking]s matching the given query parameters.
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
  Future<List<QRTracking>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QRTrackingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QRTrackingTable>? orderBy,
    _is.OrderByListBuilder<QRTrackingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QRTracking>(
      where: where?.call(QRTracking.t),
      orderBy: orderBy?.call(QRTracking.t),
      orderByList: orderByList?.call(QRTracking.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [QRTracking]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `QRTracking.t`.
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
  _ida.Stream<List<QRTracking>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QRTrackingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QRTrackingTable>? orderBy,
    _is.OrderByListBuilder<QRTrackingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<QRTracking>(
      where: where?.call(QRTracking.t),
      orderBy: orderBy?.call(QRTracking.t),
      orderByList: orderByList?.call(QRTracking.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [QRTracking] matching the given query parameters.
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
  Future<QRTracking?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QRTrackingTable>? where,
    int? offset,
    _is.OrderByBuilder<QRTrackingTable>? orderBy,
    _is.OrderByListBuilder<QRTrackingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QRTracking>(
      where: where?.call(QRTracking.t),
      orderBy: orderBy?.call(QRTracking.t),
      orderByList: orderByList?.call(QRTracking.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QRTracking] by its [id] or null if no such row exists.
  Future<QRTracking?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QRTracking>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QRTracking]s in the list and returns the inserted rows.
  ///
  /// The returned [QRTracking]s will have their `id` fields set.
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
  Future<List<QRTracking>> insert(
    _is.DatabaseSession session,
    List<QRTracking> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QRTracking>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QRTracking] and returns the inserted row.
  ///
  /// The returned [QRTracking] will have its `id` field set.
  Future<QRTracking> insertRow(
    _is.DatabaseSession session,
    QRTracking row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QRTracking>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QRTracking]s in the list and returns the resulting rows.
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
  /// The returned [QRTracking]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QRTracking>> upsert(
    _is.DatabaseSession session,
    List<QRTracking> rows, {
    required _is.ColumnSelections<QRTrackingTable> conflictColumns,
    _is.ColumnSelections<QRTrackingTable>? updateColumns,
    _is.WhereExpressionBuilder<QRTrackingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QRTracking>(
      rows,
      conflictColumns: conflictColumns(QRTracking.t),
      updateColumns: updateColumns?.call(QRTracking.t),
      updateWhere: updateWhere?.call(QRTracking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QRTracking] and returns the resulting row.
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
  /// The returned [QRTracking] will have its `id` field set.
  Future<QRTracking?> upsertRow(
    _is.DatabaseSession session,
    QRTracking row, {
    required _is.ColumnSelections<QRTrackingTable> conflictColumns,
    _is.ColumnSelections<QRTrackingTable>? updateColumns,
    _is.WhereExpressionBuilder<QRTrackingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QRTracking>(
      row,
      conflictColumns: conflictColumns(QRTracking.t),
      updateColumns: updateColumns?.call(QRTracking.t),
      updateWhere: updateWhere?.call(QRTracking.t),
      transaction: transaction,
    );
  }

  /// Updates all [QRTracking]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QRTracking>> update(
    _is.DatabaseSession session,
    List<QRTracking> rows, {
    _is.ColumnSelections<QRTrackingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QRTracking>(
      rows,
      columns: columns?.call(QRTracking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QRTracking]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QRTracking> updateRow(
    _is.DatabaseSession session,
    QRTracking row, {
    _is.ColumnSelections<QRTrackingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QRTracking>(
      row,
      columns: columns?.call(QRTracking.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QRTracking] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QRTracking?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<QRTrackingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QRTracking>(
      id,
      columnValues: columnValues(QRTracking.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QRTracking]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QRTracking>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QRTrackingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QRTrackingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QRTrackingTable>? orderBy,
    _is.OrderByListBuilder<QRTrackingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QRTracking>(
      columnValues: columnValues(QRTracking.t.updateTable),
      where: where(QRTracking.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QRTracking.t),
      orderByList: orderByList?.call(QRTracking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QRTracking]s in the list and returns the deleted rows.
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
  Future<List<QRTracking>> delete(
    _is.DatabaseSession session,
    List<QRTracking> rows, {
    _is.OrderByBuilder<QRTrackingTable>? orderBy,
    _is.OrderByListBuilder<QRTrackingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QRTracking>(
      rows,
      orderBy: orderBy?.call(QRTracking.t),
      orderByList: orderByList?.call(QRTracking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QRTracking].
  Future<QRTracking> deleteRow(
    _is.DatabaseSession session,
    QRTracking row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QRTracking>(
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
  Future<List<QRTracking>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QRTrackingTable> where,
    _is.OrderByBuilder<QRTrackingTable>? orderBy,
    _is.OrderByListBuilder<QRTrackingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QRTracking>(
      where: where(QRTracking.t),
      orderBy: orderBy?.call(QRTracking.t),
      orderByList: orderByList?.call(QRTracking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QRTrackingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QRTracking>(
      where: where?.call(QRTracking.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QRTracking] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QRTrackingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QRTracking>(
      where: where(QRTracking.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
