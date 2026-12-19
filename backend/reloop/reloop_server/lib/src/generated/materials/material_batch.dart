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

/// Physical lot or batch of material tracked through its lifecycle.
abstract class MaterialBatch
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MaterialBatch._({
    this.id,
    required this.batchCode,
    this.materialId,
    required this.categoryId,
    required this.ownerId,
    this.parentBatchId,
    required this.weightKg,
    required this.remainingWeightKg,
    String? grade,
    double? purityPercent,
    this.moisturePercent,
    required this.originLocation,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : grade = grade ?? 'Sorted',
       purityPercent = purityPercent ?? 95.0,
       status = status ?? 'active';

  factory MaterialBatch({
    int? id,
    required String batchCode,
    int? materialId,
    required int categoryId,
    required int ownerId,
    int? parentBatchId,
    required double weightKg,
    required double remainingWeightKg,
    String? grade,
    double? purityPercent,
    double? moisturePercent,
    required String originLocation,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _MaterialBatchImpl;

  factory MaterialBatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialBatch(
      id: jsonSerialization['id'] as int?,
      batchCode: jsonSerialization['batchCode'] as String,
      materialId: jsonSerialization['materialId'] as int?,
      categoryId: jsonSerialization['categoryId'] as int,
      ownerId: jsonSerialization['ownerId'] as int,
      parentBatchId: jsonSerialization['parentBatchId'] as int?,
      weightKg: (jsonSerialization['weightKg'] as num).toDouble(),
      remainingWeightKg: (jsonSerialization['remainingWeightKg'] as num)
          .toDouble(),
      grade: jsonSerialization['grade'] as String?,
      purityPercent: (jsonSerialization['purityPercent'] as num?)?.toDouble(),
      moisturePercent: (jsonSerialization['moisturePercent'] as num?)
          ?.toDouble(),
      originLocation: jsonSerialization['originLocation'] as String,
      status: jsonSerialization['status'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = MaterialBatchTable();

  static const db = MaterialBatchRepository._();

  @override
  int? id;

  String batchCode;

  int? materialId;

  int categoryId;

  int ownerId;

  int? parentBatchId;

  double weightKg;

  double remainingWeightKg;

  String grade;

  double purityPercent;

  double? moisturePercent;

  String originLocation;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MaterialBatch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MaterialBatch copyWith({
    int? id,
    String? batchCode,
    int? materialId,
    int? categoryId,
    int? ownerId,
    int? parentBatchId,
    double? weightKg,
    double? remainingWeightKg,
    String? grade,
    double? purityPercent,
    double? moisturePercent,
    String? originLocation,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialBatch',
      if (id != null) 'id': id,
      'batchCode': batchCode,
      if (materialId != null) 'materialId': materialId,
      'categoryId': categoryId,
      'ownerId': ownerId,
      if (parentBatchId != null) 'parentBatchId': parentBatchId,
      'weightKg': weightKg,
      'remainingWeightKg': remainingWeightKg,
      'grade': grade,
      'purityPercent': purityPercent,
      if (moisturePercent != null) 'moisturePercent': moisturePercent,
      'originLocation': originLocation,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialBatch',
      if (id != null) 'id': id,
      'batchCode': batchCode,
      if (materialId != null) 'materialId': materialId,
      'categoryId': categoryId,
      'ownerId': ownerId,
      if (parentBatchId != null) 'parentBatchId': parentBatchId,
      'weightKg': weightKg,
      'remainingWeightKg': remainingWeightKg,
      'grade': grade,
      'purityPercent': purityPercent,
      if (moisturePercent != null) 'moisturePercent': moisturePercent,
      'originLocation': originLocation,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static MaterialBatchInclude include() {
    return MaterialBatchInclude._();
  }

  static MaterialBatchIncludeList includeList({
    _is.WhereExpressionBuilder<MaterialBatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialBatchTable>? orderBy,
    _is.OrderByListBuilder<MaterialBatchTable>? orderByList,
    MaterialBatchInclude? include,
  }) {
    return MaterialBatchIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialBatch.t),
      orderByList: orderByList?.call(MaterialBatch.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialBatchImpl extends MaterialBatch {
  _MaterialBatchImpl({
    int? id,
    required String batchCode,
    int? materialId,
    required int categoryId,
    required int ownerId,
    int? parentBatchId,
    required double weightKg,
    required double remainingWeightKg,
    String? grade,
    double? purityPercent,
    double? moisturePercent,
    required String originLocation,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         batchCode: batchCode,
         materialId: materialId,
         categoryId: categoryId,
         ownerId: ownerId,
         parentBatchId: parentBatchId,
         weightKg: weightKg,
         remainingWeightKg: remainingWeightKg,
         grade: grade,
         purityPercent: purityPercent,
         moisturePercent: moisturePercent,
         originLocation: originLocation,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [MaterialBatch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MaterialBatch copyWith({
    Object? id = _Undefined,
    String? batchCode,
    Object? materialId = _Undefined,
    int? categoryId,
    int? ownerId,
    Object? parentBatchId = _Undefined,
    double? weightKg,
    double? remainingWeightKg,
    String? grade,
    double? purityPercent,
    Object? moisturePercent = _Undefined,
    String? originLocation,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MaterialBatch(
      id: id is int? ? id : this.id,
      batchCode: batchCode ?? this.batchCode,
      materialId: materialId is int? ? materialId : this.materialId,
      categoryId: categoryId ?? this.categoryId,
      ownerId: ownerId ?? this.ownerId,
      parentBatchId: parentBatchId is int? ? parentBatchId : this.parentBatchId,
      weightKg: weightKg ?? this.weightKg,
      remainingWeightKg: remainingWeightKg ?? this.remainingWeightKg,
      grade: grade ?? this.grade,
      purityPercent: purityPercent ?? this.purityPercent,
      moisturePercent: moisturePercent is double?
          ? moisturePercent
          : this.moisturePercent,
      originLocation: originLocation ?? this.originLocation,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class MaterialBatchUpdateTable extends _is.UpdateTable<MaterialBatchTable> {
  MaterialBatchUpdateTable(super.table);

  _is.ColumnValue<String, String> batchCode(String value) => _is.ColumnValue(
    table.batchCode,
    value,
  );

  _is.ColumnValue<int, int> materialId(int? value) => _is.ColumnValue(
    table.materialId,
    value,
  );

  _is.ColumnValue<int, int> categoryId(int value) => _is.ColumnValue(
    table.categoryId,
    value,
  );

  _is.ColumnValue<int, int> ownerId(int value) => _is.ColumnValue(
    table.ownerId,
    value,
  );

  _is.ColumnValue<int, int> parentBatchId(int? value) => _is.ColumnValue(
    table.parentBatchId,
    value,
  );

  _is.ColumnValue<double, double> weightKg(double value) => _is.ColumnValue(
    table.weightKg,
    value,
  );

  _is.ColumnValue<double, double> remainingWeightKg(double value) =>
      _is.ColumnValue(
        table.remainingWeightKg,
        value,
      );

  _is.ColumnValue<String, String> grade(String value) => _is.ColumnValue(
    table.grade,
    value,
  );

  _is.ColumnValue<double, double> purityPercent(double value) =>
      _is.ColumnValue(
        table.purityPercent,
        value,
      );

  _is.ColumnValue<double, double> moisturePercent(double? value) =>
      _is.ColumnValue(
        table.moisturePercent,
        value,
      );

  _is.ColumnValue<String, String> originLocation(String value) =>
      _is.ColumnValue(
        table.originLocation,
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

class MaterialBatchTable extends _is.Table<int?> {
  MaterialBatchTable({super.tableRelation})
    : super(tableName: 'material_batches') {
    updateTable = MaterialBatchUpdateTable(this);
    batchCode = _is.ColumnString(
      'batchCode',
      this,
    );
    materialId = _is.ColumnInt(
      'materialId',
      this,
    );
    categoryId = _is.ColumnInt(
      'categoryId',
      this,
    );
    ownerId = _is.ColumnInt(
      'ownerId',
      this,
    );
    parentBatchId = _is.ColumnInt(
      'parentBatchId',
      this,
    );
    weightKg = _is.ColumnDouble(
      'weightKg',
      this,
    );
    remainingWeightKg = _is.ColumnDouble(
      'remainingWeightKg',
      this,
    );
    grade = _is.ColumnString(
      'grade',
      this,
      hasDefault: true,
    );
    purityPercent = _is.ColumnDouble(
      'purityPercent',
      this,
      hasDefault: true,
    );
    moisturePercent = _is.ColumnDouble(
      'moisturePercent',
      this,
    );
    originLocation = _is.ColumnString(
      'originLocation',
      this,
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

  late final MaterialBatchUpdateTable updateTable;

  late final _is.ColumnString batchCode;

  late final _is.ColumnInt materialId;

  late final _is.ColumnInt categoryId;

  late final _is.ColumnInt ownerId;

  late final _is.ColumnInt parentBatchId;

  late final _is.ColumnDouble weightKg;

  late final _is.ColumnDouble remainingWeightKg;

  late final _is.ColumnString grade;

  late final _is.ColumnDouble purityPercent;

  late final _is.ColumnDouble moisturePercent;

  late final _is.ColumnString originLocation;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    batchCode,
    materialId,
    categoryId,
    ownerId,
    parentBatchId,
    weightKg,
    remainingWeightKg,
    grade,
    purityPercent,
    moisturePercent,
    originLocation,
    status,
    createdAt,
    updatedAt,
  ];
}

class MaterialBatchInclude extends _is.IncludeObject {
  MaterialBatchInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MaterialBatch.t;
}

class MaterialBatchIncludeList extends _is.IncludeList {
  MaterialBatchIncludeList._({
    _is.WhereExpressionBuilder<MaterialBatchTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MaterialBatch.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MaterialBatch.t;
}

class MaterialBatchRepository {
  const MaterialBatchRepository._();

  /// Returns a list of [MaterialBatch]s matching the given query parameters.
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
  Future<List<MaterialBatch>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialBatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialBatchTable>? orderBy,
    _is.OrderByListBuilder<MaterialBatchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MaterialBatch>(
      where: where?.call(MaterialBatch.t),
      orderBy: orderBy?.call(MaterialBatch.t),
      orderByList: orderByList?.call(MaterialBatch.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MaterialBatch]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MaterialBatch.t`.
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
  _ida.Stream<List<MaterialBatch>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialBatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialBatchTable>? orderBy,
    _is.OrderByListBuilder<MaterialBatchTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MaterialBatch>(
      where: where?.call(MaterialBatch.t),
      orderBy: orderBy?.call(MaterialBatch.t),
      orderByList: orderByList?.call(MaterialBatch.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MaterialBatch] matching the given query parameters.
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
  Future<MaterialBatch?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialBatchTable>? where,
    int? offset,
    _is.OrderByBuilder<MaterialBatchTable>? orderBy,
    _is.OrderByListBuilder<MaterialBatchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MaterialBatch>(
      where: where?.call(MaterialBatch.t),
      orderBy: orderBy?.call(MaterialBatch.t),
      orderByList: orderByList?.call(MaterialBatch.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MaterialBatch] by its [id] or null if no such row exists.
  Future<MaterialBatch?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MaterialBatch>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MaterialBatch]s in the list and returns the inserted rows.
  ///
  /// The returned [MaterialBatch]s will have their `id` fields set.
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
  Future<List<MaterialBatch>> insert(
    _is.DatabaseSession session,
    List<MaterialBatch> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MaterialBatch>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MaterialBatch] and returns the inserted row.
  ///
  /// The returned [MaterialBatch] will have its `id` field set.
  Future<MaterialBatch> insertRow(
    _is.DatabaseSession session,
    MaterialBatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MaterialBatch>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MaterialBatch]s in the list and returns the resulting rows.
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
  /// The returned [MaterialBatch]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialBatch>> upsert(
    _is.DatabaseSession session,
    List<MaterialBatch> rows, {
    required _is.ColumnSelections<MaterialBatchTable> conflictColumns,
    _is.ColumnSelections<MaterialBatchTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialBatchTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MaterialBatch>(
      rows,
      conflictColumns: conflictColumns(MaterialBatch.t),
      updateColumns: updateColumns?.call(MaterialBatch.t),
      updateWhere: updateWhere?.call(MaterialBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MaterialBatch] and returns the resulting row.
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
  /// The returned [MaterialBatch] will have its `id` field set.
  Future<MaterialBatch?> upsertRow(
    _is.DatabaseSession session,
    MaterialBatch row, {
    required _is.ColumnSelections<MaterialBatchTable> conflictColumns,
    _is.ColumnSelections<MaterialBatchTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialBatchTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MaterialBatch>(
      row,
      conflictColumns: conflictColumns(MaterialBatch.t),
      updateColumns: updateColumns?.call(MaterialBatch.t),
      updateWhere: updateWhere?.call(MaterialBatch.t),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialBatch]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialBatch>> update(
    _is.DatabaseSession session,
    List<MaterialBatch> rows, {
    _is.ColumnSelections<MaterialBatchTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MaterialBatch>(
      rows,
      columns: columns?.call(MaterialBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MaterialBatch]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MaterialBatch> updateRow(
    _is.DatabaseSession session,
    MaterialBatch row, {
    _is.ColumnSelections<MaterialBatchTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MaterialBatch>(
      row,
      columns: columns?.call(MaterialBatch.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MaterialBatch] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MaterialBatch?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MaterialBatchUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MaterialBatch>(
      id,
      columnValues: columnValues(MaterialBatch.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialBatch]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialBatch>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MaterialBatchUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MaterialBatchTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialBatchTable>? orderBy,
    _is.OrderByListBuilder<MaterialBatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MaterialBatch>(
      columnValues: columnValues(MaterialBatch.t.updateTable),
      where: where(MaterialBatch.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialBatch.t),
      orderByList: orderByList?.call(MaterialBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MaterialBatch]s in the list and returns the deleted rows.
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
  Future<List<MaterialBatch>> delete(
    _is.DatabaseSession session,
    List<MaterialBatch> rows, {
    _is.OrderByBuilder<MaterialBatchTable>? orderBy,
    _is.OrderByListBuilder<MaterialBatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MaterialBatch>(
      rows,
      orderBy: orderBy?.call(MaterialBatch.t),
      orderByList: orderByList?.call(MaterialBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MaterialBatch].
  Future<MaterialBatch> deleteRow(
    _is.DatabaseSession session,
    MaterialBatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MaterialBatch>(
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
  Future<List<MaterialBatch>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialBatchTable> where,
    _is.OrderByBuilder<MaterialBatchTable>? orderBy,
    _is.OrderByListBuilder<MaterialBatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MaterialBatch>(
      where: where(MaterialBatch.t),
      orderBy: orderBy?.call(MaterialBatch.t),
      orderByList: orderByList?.call(MaterialBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialBatchTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MaterialBatch>(
      where: where?.call(MaterialBatch.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MaterialBatch] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialBatchTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MaterialBatch>(
      where: where(MaterialBatch.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
