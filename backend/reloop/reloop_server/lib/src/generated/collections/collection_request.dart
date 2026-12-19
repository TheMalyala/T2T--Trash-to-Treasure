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

/// Doorstep or industrial scrap collection / pickup request.
abstract class CollectionRequest
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CollectionRequest._({
    this.id,
    required this.trackingId,
    required this.requesterId,
    this.materialId,
    required this.address,
    this.zone,
    required this.materialsJson,
    required this.estimatedKg,
    double? actualCollectedKg,
    required this.estimatedPayout,
    required this.slot,
    String? status,
    int? statusStep,
    bool? isPartialAllowed,
    this.collectorName,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  }) : actualCollectedKg = actualCollectedKg ?? 0.0,
       status = status ?? 'pending',
       statusStep = statusStep ?? 0,
       isPartialAllowed = isPartialAllowed ?? true;

  factory CollectionRequest({
    int? id,
    required String trackingId,
    required int requesterId,
    int? materialId,
    required String address,
    String? zone,
    required String materialsJson,
    required double estimatedKg,
    double? actualCollectedKg,
    required double estimatedPayout,
    required String slot,
    String? status,
    int? statusStep,
    bool? isPartialAllowed,
    String? collectorName,
    String? notes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CollectionRequestImpl;

  factory CollectionRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return CollectionRequest(
      id: jsonSerialization['id'] as int?,
      trackingId: jsonSerialization['trackingId'] as String,
      requesterId: jsonSerialization['requesterId'] as int,
      materialId: jsonSerialization['materialId'] as int?,
      address: jsonSerialization['address'] as String,
      zone: jsonSerialization['zone'] as String?,
      materialsJson: jsonSerialization['materialsJson'] as String,
      estimatedKg: (jsonSerialization['estimatedKg'] as num).toDouble(),
      actualCollectedKg: (jsonSerialization['actualCollectedKg'] as num?)
          ?.toDouble(),
      estimatedPayout: (jsonSerialization['estimatedPayout'] as num).toDouble(),
      slot: jsonSerialization['slot'] as String,
      status: jsonSerialization['status'] as String?,
      statusStep: jsonSerialization['statusStep'] as int?,
      isPartialAllowed: jsonSerialization['isPartialAllowed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isPartialAllowed'],
            ),
      collectorName: jsonSerialization['collectorName'] as String?,
      notes: jsonSerialization['notes'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = CollectionRequestTable();

  static const db = CollectionRequestRepository._();

  @override
  int? id;

  String trackingId;

  int requesterId;

  int? materialId;

  String address;

  String? zone;

  String materialsJson;

  double estimatedKg;

  double actualCollectedKg;

  double estimatedPayout;

  String slot;

  String status;

  int statusStep;

  bool isPartialAllowed;

  String? collectorName;

  String? notes;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CollectionRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CollectionRequest copyWith({
    int? id,
    String? trackingId,
    int? requesterId,
    int? materialId,
    String? address,
    String? zone,
    String? materialsJson,
    double? estimatedKg,
    double? actualCollectedKg,
    double? estimatedPayout,
    String? slot,
    String? status,
    int? statusStep,
    bool? isPartialAllowed,
    String? collectorName,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CollectionRequest',
      if (id != null) 'id': id,
      'trackingId': trackingId,
      'requesterId': requesterId,
      if (materialId != null) 'materialId': materialId,
      'address': address,
      if (zone != null) 'zone': zone,
      'materialsJson': materialsJson,
      'estimatedKg': estimatedKg,
      'actualCollectedKg': actualCollectedKg,
      'estimatedPayout': estimatedPayout,
      'slot': slot,
      'status': status,
      'statusStep': statusStep,
      'isPartialAllowed': isPartialAllowed,
      if (collectorName != null) 'collectorName': collectorName,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CollectionRequest',
      if (id != null) 'id': id,
      'trackingId': trackingId,
      'requesterId': requesterId,
      if (materialId != null) 'materialId': materialId,
      'address': address,
      if (zone != null) 'zone': zone,
      'materialsJson': materialsJson,
      'estimatedKg': estimatedKg,
      'actualCollectedKg': actualCollectedKg,
      'estimatedPayout': estimatedPayout,
      'slot': slot,
      'status': status,
      'statusStep': statusStep,
      'isPartialAllowed': isPartialAllowed,
      if (collectorName != null) 'collectorName': collectorName,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static CollectionRequestInclude include() {
    return CollectionRequestInclude._();
  }

  static CollectionRequestIncludeList includeList({
    _is.WhereExpressionBuilder<CollectionRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollectionRequestTable>? orderBy,
    _is.OrderByListBuilder<CollectionRequestTable>? orderByList,
    CollectionRequestInclude? include,
  }) {
    return CollectionRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CollectionRequest.t),
      orderByList: orderByList?.call(CollectionRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CollectionRequestImpl extends CollectionRequest {
  _CollectionRequestImpl({
    int? id,
    required String trackingId,
    required int requesterId,
    int? materialId,
    required String address,
    String? zone,
    required String materialsJson,
    required double estimatedKg,
    double? actualCollectedKg,
    required double estimatedPayout,
    required String slot,
    String? status,
    int? statusStep,
    bool? isPartialAllowed,
    String? collectorName,
    String? notes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         trackingId: trackingId,
         requesterId: requesterId,
         materialId: materialId,
         address: address,
         zone: zone,
         materialsJson: materialsJson,
         estimatedKg: estimatedKg,
         actualCollectedKg: actualCollectedKg,
         estimatedPayout: estimatedPayout,
         slot: slot,
         status: status,
         statusStep: statusStep,
         isPartialAllowed: isPartialAllowed,
         collectorName: collectorName,
         notes: notes,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CollectionRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CollectionRequest copyWith({
    Object? id = _Undefined,
    String? trackingId,
    int? requesterId,
    Object? materialId = _Undefined,
    String? address,
    Object? zone = _Undefined,
    String? materialsJson,
    double? estimatedKg,
    double? actualCollectedKg,
    double? estimatedPayout,
    String? slot,
    String? status,
    int? statusStep,
    bool? isPartialAllowed,
    Object? collectorName = _Undefined,
    Object? notes = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CollectionRequest(
      id: id is int? ? id : this.id,
      trackingId: trackingId ?? this.trackingId,
      requesterId: requesterId ?? this.requesterId,
      materialId: materialId is int? ? materialId : this.materialId,
      address: address ?? this.address,
      zone: zone is String? ? zone : this.zone,
      materialsJson: materialsJson ?? this.materialsJson,
      estimatedKg: estimatedKg ?? this.estimatedKg,
      actualCollectedKg: actualCollectedKg ?? this.actualCollectedKg,
      estimatedPayout: estimatedPayout ?? this.estimatedPayout,
      slot: slot ?? this.slot,
      status: status ?? this.status,
      statusStep: statusStep ?? this.statusStep,
      isPartialAllowed: isPartialAllowed ?? this.isPartialAllowed,
      collectorName: collectorName is String?
          ? collectorName
          : this.collectorName,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CollectionRequestUpdateTable
    extends _is.UpdateTable<CollectionRequestTable> {
  CollectionRequestUpdateTable(super.table);

  _is.ColumnValue<String, String> trackingId(String value) => _is.ColumnValue(
    table.trackingId,
    value,
  );

  _is.ColumnValue<int, int> requesterId(int value) => _is.ColumnValue(
    table.requesterId,
    value,
  );

  _is.ColumnValue<int, int> materialId(int? value) => _is.ColumnValue(
    table.materialId,
    value,
  );

  _is.ColumnValue<String, String> address(String value) => _is.ColumnValue(
    table.address,
    value,
  );

  _is.ColumnValue<String, String> zone(String? value) => _is.ColumnValue(
    table.zone,
    value,
  );

  _is.ColumnValue<String, String> materialsJson(String value) =>
      _is.ColumnValue(
        table.materialsJson,
        value,
      );

  _is.ColumnValue<double, double> estimatedKg(double value) => _is.ColumnValue(
    table.estimatedKg,
    value,
  );

  _is.ColumnValue<double, double> actualCollectedKg(double value) =>
      _is.ColumnValue(
        table.actualCollectedKg,
        value,
      );

  _is.ColumnValue<double, double> estimatedPayout(double value) =>
      _is.ColumnValue(
        table.estimatedPayout,
        value,
      );

  _is.ColumnValue<String, String> slot(String value) => _is.ColumnValue(
    table.slot,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> statusStep(int value) => _is.ColumnValue(
    table.statusStep,
    value,
  );

  _is.ColumnValue<bool, bool> isPartialAllowed(bool value) => _is.ColumnValue(
    table.isPartialAllowed,
    value,
  );

  _is.ColumnValue<String, String> collectorName(String? value) =>
      _is.ColumnValue(
        table.collectorName,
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

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class CollectionRequestTable extends _is.Table<int?> {
  CollectionRequestTable({super.tableRelation})
    : super(tableName: 'collection_requests') {
    updateTable = CollectionRequestUpdateTable(this);
    trackingId = _is.ColumnString(
      'trackingId',
      this,
    );
    requesterId = _is.ColumnInt(
      'requesterId',
      this,
    );
    materialId = _is.ColumnInt(
      'materialId',
      this,
    );
    address = _is.ColumnString(
      'address',
      this,
    );
    zone = _is.ColumnString(
      'zone',
      this,
    );
    materialsJson = _is.ColumnString(
      'materialsJson',
      this,
    );
    estimatedKg = _is.ColumnDouble(
      'estimatedKg',
      this,
    );
    actualCollectedKg = _is.ColumnDouble(
      'actualCollectedKg',
      this,
      hasDefault: true,
    );
    estimatedPayout = _is.ColumnDouble(
      'estimatedPayout',
      this,
    );
    slot = _is.ColumnString(
      'slot',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    statusStep = _is.ColumnInt(
      'statusStep',
      this,
      hasDefault: true,
    );
    isPartialAllowed = _is.ColumnBool(
      'isPartialAllowed',
      this,
      hasDefault: true,
    );
    collectorName = _is.ColumnString(
      'collectorName',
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
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final CollectionRequestUpdateTable updateTable;

  late final _is.ColumnString trackingId;

  late final _is.ColumnInt requesterId;

  late final _is.ColumnInt materialId;

  late final _is.ColumnString address;

  late final _is.ColumnString zone;

  late final _is.ColumnString materialsJson;

  late final _is.ColumnDouble estimatedKg;

  late final _is.ColumnDouble actualCollectedKg;

  late final _is.ColumnDouble estimatedPayout;

  late final _is.ColumnString slot;

  late final _is.ColumnString status;

  late final _is.ColumnInt statusStep;

  late final _is.ColumnBool isPartialAllowed;

  late final _is.ColumnString collectorName;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    trackingId,
    requesterId,
    materialId,
    address,
    zone,
    materialsJson,
    estimatedKg,
    actualCollectedKg,
    estimatedPayout,
    slot,
    status,
    statusStep,
    isPartialAllowed,
    collectorName,
    notes,
    createdAt,
    updatedAt,
  ];
}

class CollectionRequestInclude extends _is.IncludeObject {
  CollectionRequestInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CollectionRequest.t;
}

class CollectionRequestIncludeList extends _is.IncludeList {
  CollectionRequestIncludeList._({
    _is.WhereExpressionBuilder<CollectionRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CollectionRequest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CollectionRequest.t;
}

class CollectionRequestRepository {
  const CollectionRequestRepository._();

  /// Returns a list of [CollectionRequest]s matching the given query parameters.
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
  Future<List<CollectionRequest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollectionRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollectionRequestTable>? orderBy,
    _is.OrderByListBuilder<CollectionRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CollectionRequest>(
      where: where?.call(CollectionRequest.t),
      orderBy: orderBy?.call(CollectionRequest.t),
      orderByList: orderByList?.call(CollectionRequest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CollectionRequest]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CollectionRequest.t`.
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
  _ida.Stream<List<CollectionRequest>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollectionRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollectionRequestTable>? orderBy,
    _is.OrderByListBuilder<CollectionRequestTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CollectionRequest>(
      where: where?.call(CollectionRequest.t),
      orderBy: orderBy?.call(CollectionRequest.t),
      orderByList: orderByList?.call(CollectionRequest.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CollectionRequest] matching the given query parameters.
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
  Future<CollectionRequest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollectionRequestTable>? where,
    int? offset,
    _is.OrderByBuilder<CollectionRequestTable>? orderBy,
    _is.OrderByListBuilder<CollectionRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CollectionRequest>(
      where: where?.call(CollectionRequest.t),
      orderBy: orderBy?.call(CollectionRequest.t),
      orderByList: orderByList?.call(CollectionRequest.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CollectionRequest] by its [id] or null if no such row exists.
  Future<CollectionRequest?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CollectionRequest>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CollectionRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [CollectionRequest]s will have their `id` fields set.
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
  Future<List<CollectionRequest>> insert(
    _is.DatabaseSession session,
    List<CollectionRequest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CollectionRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CollectionRequest] and returns the inserted row.
  ///
  /// The returned [CollectionRequest] will have its `id` field set.
  Future<CollectionRequest> insertRow(
    _is.DatabaseSession session,
    CollectionRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CollectionRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CollectionRequest]s in the list and returns the resulting rows.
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
  /// The returned [CollectionRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CollectionRequest>> upsert(
    _is.DatabaseSession session,
    List<CollectionRequest> rows, {
    required _is.ColumnSelections<CollectionRequestTable> conflictColumns,
    _is.ColumnSelections<CollectionRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<CollectionRequestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CollectionRequest>(
      rows,
      conflictColumns: conflictColumns(CollectionRequest.t),
      updateColumns: updateColumns?.call(CollectionRequest.t),
      updateWhere: updateWhere?.call(CollectionRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CollectionRequest] and returns the resulting row.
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
  /// The returned [CollectionRequest] will have its `id` field set.
  Future<CollectionRequest?> upsertRow(
    _is.DatabaseSession session,
    CollectionRequest row, {
    required _is.ColumnSelections<CollectionRequestTable> conflictColumns,
    _is.ColumnSelections<CollectionRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<CollectionRequestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CollectionRequest>(
      row,
      conflictColumns: conflictColumns(CollectionRequest.t),
      updateColumns: updateColumns?.call(CollectionRequest.t),
      updateWhere: updateWhere?.call(CollectionRequest.t),
      transaction: transaction,
    );
  }

  /// Updates all [CollectionRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CollectionRequest>> update(
    _is.DatabaseSession session,
    List<CollectionRequest> rows, {
    _is.ColumnSelections<CollectionRequestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CollectionRequest>(
      rows,
      columns: columns?.call(CollectionRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CollectionRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CollectionRequest> updateRow(
    _is.DatabaseSession session,
    CollectionRequest row, {
    _is.ColumnSelections<CollectionRequestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CollectionRequest>(
      row,
      columns: columns?.call(CollectionRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CollectionRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CollectionRequest?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CollectionRequestUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CollectionRequest>(
      id,
      columnValues: columnValues(CollectionRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CollectionRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CollectionRequest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CollectionRequestUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CollectionRequestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollectionRequestTable>? orderBy,
    _is.OrderByListBuilder<CollectionRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CollectionRequest>(
      columnValues: columnValues(CollectionRequest.t.updateTable),
      where: where(CollectionRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CollectionRequest.t),
      orderByList: orderByList?.call(CollectionRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CollectionRequest]s in the list and returns the deleted rows.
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
  Future<List<CollectionRequest>> delete(
    _is.DatabaseSession session,
    List<CollectionRequest> rows, {
    _is.OrderByBuilder<CollectionRequestTable>? orderBy,
    _is.OrderByListBuilder<CollectionRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CollectionRequest>(
      rows,
      orderBy: orderBy?.call(CollectionRequest.t),
      orderByList: orderByList?.call(CollectionRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CollectionRequest].
  Future<CollectionRequest> deleteRow(
    _is.DatabaseSession session,
    CollectionRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CollectionRequest>(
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
  Future<List<CollectionRequest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CollectionRequestTable> where,
    _is.OrderByBuilder<CollectionRequestTable>? orderBy,
    _is.OrderByListBuilder<CollectionRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CollectionRequest>(
      where: where(CollectionRequest.t),
      orderBy: orderBy?.call(CollectionRequest.t),
      orderByList: orderByList?.call(CollectionRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollectionRequestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CollectionRequest>(
      where: where?.call(CollectionRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CollectionRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CollectionRequestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CollectionRequest>(
      where: where(CollectionRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
