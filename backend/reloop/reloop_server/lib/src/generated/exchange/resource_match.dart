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

/// Automated or AI-assisted match between a surplus material and an industry requirement.
abstract class ResourceMatch
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ResourceMatch._({
    this.id,
    required this.materialId,
    this.industryRequirementId,
    this.materialRequirementId,
    required this.matchScore,
    required this.rationale,
    double? estimatedSavingsAmount,
    double? estimatedCo2SavedKg,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : estimatedSavingsAmount = estimatedSavingsAmount ?? 0.0,
       estimatedCo2SavedKg = estimatedCo2SavedKg ?? 0.0,
       status = status ?? 'suggested';

  factory ResourceMatch({
    int? id,
    required int materialId,
    int? industryRequirementId,
    int? materialRequirementId,
    required double matchScore,
    required String rationale,
    double? estimatedSavingsAmount,
    double? estimatedCo2SavedKg,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ResourceMatchImpl;

  factory ResourceMatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResourceMatch(
      id: jsonSerialization['id'] as int?,
      materialId: jsonSerialization['materialId'] as int,
      industryRequirementId: jsonSerialization['industryRequirementId'] as int?,
      materialRequirementId: jsonSerialization['materialRequirementId'] as int?,
      matchScore: (jsonSerialization['matchScore'] as num).toDouble(),
      rationale: jsonSerialization['rationale'] as String,
      estimatedSavingsAmount:
          (jsonSerialization['estimatedSavingsAmount'] as num?)?.toDouble(),
      estimatedCo2SavedKg: (jsonSerialization['estimatedCo2SavedKg'] as num?)
          ?.toDouble(),
      status: jsonSerialization['status'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ResourceMatchTable();

  static const db = ResourceMatchRepository._();

  @override
  int? id;

  int materialId;

  int? industryRequirementId;

  int? materialRequirementId;

  double matchScore;

  String rationale;

  double estimatedSavingsAmount;

  double estimatedCo2SavedKg;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ResourceMatch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ResourceMatch copyWith({
    int? id,
    int? materialId,
    int? industryRequirementId,
    int? materialRequirementId,
    double? matchScore,
    String? rationale,
    double? estimatedSavingsAmount,
    double? estimatedCo2SavedKg,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResourceMatch',
      if (id != null) 'id': id,
      'materialId': materialId,
      if (industryRequirementId != null)
        'industryRequirementId': industryRequirementId,
      if (materialRequirementId != null)
        'materialRequirementId': materialRequirementId,
      'matchScore': matchScore,
      'rationale': rationale,
      'estimatedSavingsAmount': estimatedSavingsAmount,
      'estimatedCo2SavedKg': estimatedCo2SavedKg,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ResourceMatch',
      if (id != null) 'id': id,
      'materialId': materialId,
      if (industryRequirementId != null)
        'industryRequirementId': industryRequirementId,
      if (materialRequirementId != null)
        'materialRequirementId': materialRequirementId,
      'matchScore': matchScore,
      'rationale': rationale,
      'estimatedSavingsAmount': estimatedSavingsAmount,
      'estimatedCo2SavedKg': estimatedCo2SavedKg,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ResourceMatchInclude include() {
    return ResourceMatchInclude._();
  }

  static ResourceMatchIncludeList includeList({
    _is.WhereExpressionBuilder<ResourceMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResourceMatchTable>? orderBy,
    _is.OrderByListBuilder<ResourceMatchTable>? orderByList,
    ResourceMatchInclude? include,
  }) {
    return ResourceMatchIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ResourceMatch.t),
      orderByList: orderByList?.call(ResourceMatch.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ResourceMatchImpl extends ResourceMatch {
  _ResourceMatchImpl({
    int? id,
    required int materialId,
    int? industryRequirementId,
    int? materialRequirementId,
    required double matchScore,
    required String rationale,
    double? estimatedSavingsAmount,
    double? estimatedCo2SavedKg,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         materialId: materialId,
         industryRequirementId: industryRequirementId,
         materialRequirementId: materialRequirementId,
         matchScore: matchScore,
         rationale: rationale,
         estimatedSavingsAmount: estimatedSavingsAmount,
         estimatedCo2SavedKg: estimatedCo2SavedKg,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ResourceMatch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ResourceMatch copyWith({
    Object? id = _Undefined,
    int? materialId,
    Object? industryRequirementId = _Undefined,
    Object? materialRequirementId = _Undefined,
    double? matchScore,
    String? rationale,
    double? estimatedSavingsAmount,
    double? estimatedCo2SavedKg,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ResourceMatch(
      id: id is int? ? id : this.id,
      materialId: materialId ?? this.materialId,
      industryRequirementId: industryRequirementId is int?
          ? industryRequirementId
          : this.industryRequirementId,
      materialRequirementId: materialRequirementId is int?
          ? materialRequirementId
          : this.materialRequirementId,
      matchScore: matchScore ?? this.matchScore,
      rationale: rationale ?? this.rationale,
      estimatedSavingsAmount:
          estimatedSavingsAmount ?? this.estimatedSavingsAmount,
      estimatedCo2SavedKg: estimatedCo2SavedKg ?? this.estimatedCo2SavedKg,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ResourceMatchUpdateTable extends _is.UpdateTable<ResourceMatchTable> {
  ResourceMatchUpdateTable(super.table);

  _is.ColumnValue<int, int> materialId(int value) => _is.ColumnValue(
    table.materialId,
    value,
  );

  _is.ColumnValue<int, int> industryRequirementId(int? value) =>
      _is.ColumnValue(
        table.industryRequirementId,
        value,
      );

  _is.ColumnValue<int, int> materialRequirementId(int? value) =>
      _is.ColumnValue(
        table.materialRequirementId,
        value,
      );

  _is.ColumnValue<double, double> matchScore(double value) => _is.ColumnValue(
    table.matchScore,
    value,
  );

  _is.ColumnValue<String, String> rationale(String value) => _is.ColumnValue(
    table.rationale,
    value,
  );

  _is.ColumnValue<double, double> estimatedSavingsAmount(double value) =>
      _is.ColumnValue(
        table.estimatedSavingsAmount,
        value,
      );

  _is.ColumnValue<double, double> estimatedCo2SavedKg(double value) =>
      _is.ColumnValue(
        table.estimatedCo2SavedKg,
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

class ResourceMatchTable extends _is.Table<int?> {
  ResourceMatchTable({super.tableRelation})
    : super(tableName: 'resource_matches') {
    updateTable = ResourceMatchUpdateTable(this);
    materialId = _is.ColumnInt(
      'materialId',
      this,
    );
    industryRequirementId = _is.ColumnInt(
      'industryRequirementId',
      this,
    );
    materialRequirementId = _is.ColumnInt(
      'materialRequirementId',
      this,
    );
    matchScore = _is.ColumnDouble(
      'matchScore',
      this,
    );
    rationale = _is.ColumnString(
      'rationale',
      this,
    );
    estimatedSavingsAmount = _is.ColumnDouble(
      'estimatedSavingsAmount',
      this,
      hasDefault: true,
    );
    estimatedCo2SavedKg = _is.ColumnDouble(
      'estimatedCo2SavedKg',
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

  late final ResourceMatchUpdateTable updateTable;

  late final _is.ColumnInt materialId;

  late final _is.ColumnInt industryRequirementId;

  late final _is.ColumnInt materialRequirementId;

  late final _is.ColumnDouble matchScore;

  late final _is.ColumnString rationale;

  late final _is.ColumnDouble estimatedSavingsAmount;

  late final _is.ColumnDouble estimatedCo2SavedKg;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    materialId,
    industryRequirementId,
    materialRequirementId,
    matchScore,
    rationale,
    estimatedSavingsAmount,
    estimatedCo2SavedKg,
    status,
    createdAt,
    updatedAt,
  ];
}

class ResourceMatchInclude extends _is.IncludeObject {
  ResourceMatchInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ResourceMatch.t;
}

class ResourceMatchIncludeList extends _is.IncludeList {
  ResourceMatchIncludeList._({
    _is.WhereExpressionBuilder<ResourceMatchTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ResourceMatch.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ResourceMatch.t;
}

class ResourceMatchRepository {
  const ResourceMatchRepository._();

  /// Returns a list of [ResourceMatch]s matching the given query parameters.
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
  Future<List<ResourceMatch>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResourceMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResourceMatchTable>? orderBy,
    _is.OrderByListBuilder<ResourceMatchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ResourceMatch>(
      where: where?.call(ResourceMatch.t),
      orderBy: orderBy?.call(ResourceMatch.t),
      orderByList: orderByList?.call(ResourceMatch.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ResourceMatch]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ResourceMatch.t`.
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
  _ida.Stream<List<ResourceMatch>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResourceMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResourceMatchTable>? orderBy,
    _is.OrderByListBuilder<ResourceMatchTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ResourceMatch>(
      where: where?.call(ResourceMatch.t),
      orderBy: orderBy?.call(ResourceMatch.t),
      orderByList: orderByList?.call(ResourceMatch.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ResourceMatch] matching the given query parameters.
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
  Future<ResourceMatch?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResourceMatchTable>? where,
    int? offset,
    _is.OrderByBuilder<ResourceMatchTable>? orderBy,
    _is.OrderByListBuilder<ResourceMatchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ResourceMatch>(
      where: where?.call(ResourceMatch.t),
      orderBy: orderBy?.call(ResourceMatch.t),
      orderByList: orderByList?.call(ResourceMatch.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ResourceMatch] by its [id] or null if no such row exists.
  Future<ResourceMatch?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ResourceMatch>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ResourceMatch]s in the list and returns the inserted rows.
  ///
  /// The returned [ResourceMatch]s will have their `id` fields set.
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
  Future<List<ResourceMatch>> insert(
    _is.DatabaseSession session,
    List<ResourceMatch> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ResourceMatch>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ResourceMatch] and returns the inserted row.
  ///
  /// The returned [ResourceMatch] will have its `id` field set.
  Future<ResourceMatch> insertRow(
    _is.DatabaseSession session,
    ResourceMatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ResourceMatch>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ResourceMatch]s in the list and returns the resulting rows.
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
  /// The returned [ResourceMatch]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResourceMatch>> upsert(
    _is.DatabaseSession session,
    List<ResourceMatch> rows, {
    required _is.ColumnSelections<ResourceMatchTable> conflictColumns,
    _is.ColumnSelections<ResourceMatchTable>? updateColumns,
    _is.WhereExpressionBuilder<ResourceMatchTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ResourceMatch>(
      rows,
      conflictColumns: conflictColumns(ResourceMatch.t),
      updateColumns: updateColumns?.call(ResourceMatch.t),
      updateWhere: updateWhere?.call(ResourceMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ResourceMatch] and returns the resulting row.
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
  /// The returned [ResourceMatch] will have its `id` field set.
  Future<ResourceMatch?> upsertRow(
    _is.DatabaseSession session,
    ResourceMatch row, {
    required _is.ColumnSelections<ResourceMatchTable> conflictColumns,
    _is.ColumnSelections<ResourceMatchTable>? updateColumns,
    _is.WhereExpressionBuilder<ResourceMatchTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ResourceMatch>(
      row,
      conflictColumns: conflictColumns(ResourceMatch.t),
      updateColumns: updateColumns?.call(ResourceMatch.t),
      updateWhere: updateWhere?.call(ResourceMatch.t),
      transaction: transaction,
    );
  }

  /// Updates all [ResourceMatch]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResourceMatch>> update(
    _is.DatabaseSession session,
    List<ResourceMatch> rows, {
    _is.ColumnSelections<ResourceMatchTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ResourceMatch>(
      rows,
      columns: columns?.call(ResourceMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ResourceMatch]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ResourceMatch> updateRow(
    _is.DatabaseSession session,
    ResourceMatch row, {
    _is.ColumnSelections<ResourceMatchTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ResourceMatch>(
      row,
      columns: columns?.call(ResourceMatch.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ResourceMatch] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ResourceMatch?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ResourceMatchUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ResourceMatch>(
      id,
      columnValues: columnValues(ResourceMatch.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ResourceMatch]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResourceMatch>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ResourceMatchUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ResourceMatchTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResourceMatchTable>? orderBy,
    _is.OrderByListBuilder<ResourceMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ResourceMatch>(
      columnValues: columnValues(ResourceMatch.t.updateTable),
      where: where(ResourceMatch.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ResourceMatch.t),
      orderByList: orderByList?.call(ResourceMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ResourceMatch]s in the list and returns the deleted rows.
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
  Future<List<ResourceMatch>> delete(
    _is.DatabaseSession session,
    List<ResourceMatch> rows, {
    _is.OrderByBuilder<ResourceMatchTable>? orderBy,
    _is.OrderByListBuilder<ResourceMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ResourceMatch>(
      rows,
      orderBy: orderBy?.call(ResourceMatch.t),
      orderByList: orderByList?.call(ResourceMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ResourceMatch].
  Future<ResourceMatch> deleteRow(
    _is.DatabaseSession session,
    ResourceMatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ResourceMatch>(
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
  Future<List<ResourceMatch>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ResourceMatchTable> where,
    _is.OrderByBuilder<ResourceMatchTable>? orderBy,
    _is.OrderByListBuilder<ResourceMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ResourceMatch>(
      where: where(ResourceMatch.t),
      orderBy: orderBy?.call(ResourceMatch.t),
      orderByList: orderByList?.call(ResourceMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResourceMatchTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ResourceMatch>(
      where: where?.call(ResourceMatch.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ResourceMatch] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ResourceMatchTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ResourceMatch>(
      where: where(ResourceMatch.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
