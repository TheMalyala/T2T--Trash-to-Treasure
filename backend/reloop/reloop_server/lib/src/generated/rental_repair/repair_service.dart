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

/// Repair or refurbishment service offered on the circular platform.
abstract class RepairService
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RepairService._({
    this.id,
    required this.providerId,
    required this.title,
    required this.description,
    required this.specialty,
    required this.supportedCategoriesJson,
    required this.baseFee,
    required this.location,
    int? turnaroundDays,
    double? ratingAvg,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : turnaroundDays = turnaroundDays ?? 3,
       ratingAvg = ratingAvg ?? 5.0,
       status = status ?? 'active';

  factory RepairService({
    int? id,
    required int providerId,
    required String title,
    required String description,
    required String specialty,
    required String supportedCategoriesJson,
    required double baseFee,
    required String location,
    int? turnaroundDays,
    double? ratingAvg,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _RepairServiceImpl;

  factory RepairService.fromJson(Map<String, dynamic> jsonSerialization) {
    return RepairService(
      id: jsonSerialization['id'] as int?,
      providerId: jsonSerialization['providerId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      specialty: jsonSerialization['specialty'] as String,
      supportedCategoriesJson:
          jsonSerialization['supportedCategoriesJson'] as String,
      baseFee: (jsonSerialization['baseFee'] as num).toDouble(),
      location: jsonSerialization['location'] as String,
      turnaroundDays: jsonSerialization['turnaroundDays'] as int?,
      ratingAvg: (jsonSerialization['ratingAvg'] as num?)?.toDouble(),
      status: jsonSerialization['status'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = RepairServiceTable();

  static const db = RepairServiceRepository._();

  @override
  int? id;

  int providerId;

  String title;

  String description;

  String specialty;

  String supportedCategoriesJson;

  double baseFee;

  String location;

  int turnaroundDays;

  double ratingAvg;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RepairService]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RepairService copyWith({
    int? id,
    int? providerId,
    String? title,
    String? description,
    String? specialty,
    String? supportedCategoriesJson,
    double? baseFee,
    String? location,
    int? turnaroundDays,
    double? ratingAvg,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RepairService',
      if (id != null) 'id': id,
      'providerId': providerId,
      'title': title,
      'description': description,
      'specialty': specialty,
      'supportedCategoriesJson': supportedCategoriesJson,
      'baseFee': baseFee,
      'location': location,
      'turnaroundDays': turnaroundDays,
      'ratingAvg': ratingAvg,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RepairService',
      if (id != null) 'id': id,
      'providerId': providerId,
      'title': title,
      'description': description,
      'specialty': specialty,
      'supportedCategoriesJson': supportedCategoriesJson,
      'baseFee': baseFee,
      'location': location,
      'turnaroundDays': turnaroundDays,
      'ratingAvg': ratingAvg,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RepairServiceInclude include() {
    return RepairServiceInclude._();
  }

  static RepairServiceIncludeList includeList({
    _is.WhereExpressionBuilder<RepairServiceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RepairServiceTable>? orderBy,
    _is.OrderByListBuilder<RepairServiceTable>? orderByList,
    RepairServiceInclude? include,
  }) {
    return RepairServiceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RepairService.t),
      orderByList: orderByList?.call(RepairService.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RepairServiceImpl extends RepairService {
  _RepairServiceImpl({
    int? id,
    required int providerId,
    required String title,
    required String description,
    required String specialty,
    required String supportedCategoriesJson,
    required double baseFee,
    required String location,
    int? turnaroundDays,
    double? ratingAvg,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         providerId: providerId,
         title: title,
         description: description,
         specialty: specialty,
         supportedCategoriesJson: supportedCategoriesJson,
         baseFee: baseFee,
         location: location,
         turnaroundDays: turnaroundDays,
         ratingAvg: ratingAvg,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RepairService]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RepairService copyWith({
    Object? id = _Undefined,
    int? providerId,
    String? title,
    String? description,
    String? specialty,
    String? supportedCategoriesJson,
    double? baseFee,
    String? location,
    int? turnaroundDays,
    double? ratingAvg,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RepairService(
      id: id is int? ? id : this.id,
      providerId: providerId ?? this.providerId,
      title: title ?? this.title,
      description: description ?? this.description,
      specialty: specialty ?? this.specialty,
      supportedCategoriesJson:
          supportedCategoriesJson ?? this.supportedCategoriesJson,
      baseFee: baseFee ?? this.baseFee,
      location: location ?? this.location,
      turnaroundDays: turnaroundDays ?? this.turnaroundDays,
      ratingAvg: ratingAvg ?? this.ratingAvg,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RepairServiceUpdateTable extends _is.UpdateTable<RepairServiceTable> {
  RepairServiceUpdateTable(super.table);

  _is.ColumnValue<int, int> providerId(int value) => _is.ColumnValue(
    table.providerId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> specialty(String value) => _is.ColumnValue(
    table.specialty,
    value,
  );

  _is.ColumnValue<String, String> supportedCategoriesJson(String value) =>
      _is.ColumnValue(
        table.supportedCategoriesJson,
        value,
      );

  _is.ColumnValue<double, double> baseFee(double value) => _is.ColumnValue(
    table.baseFee,
    value,
  );

  _is.ColumnValue<String, String> location(String value) => _is.ColumnValue(
    table.location,
    value,
  );

  _is.ColumnValue<int, int> turnaroundDays(int value) => _is.ColumnValue(
    table.turnaroundDays,
    value,
  );

  _is.ColumnValue<double, double> ratingAvg(double value) => _is.ColumnValue(
    table.ratingAvg,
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

class RepairServiceTable extends _is.Table<int?> {
  RepairServiceTable({super.tableRelation})
    : super(tableName: 'repair_services') {
    updateTable = RepairServiceUpdateTable(this);
    providerId = _is.ColumnInt(
      'providerId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    specialty = _is.ColumnString(
      'specialty',
      this,
    );
    supportedCategoriesJson = _is.ColumnString(
      'supportedCategoriesJson',
      this,
    );
    baseFee = _is.ColumnDouble(
      'baseFee',
      this,
    );
    location = _is.ColumnString(
      'location',
      this,
    );
    turnaroundDays = _is.ColumnInt(
      'turnaroundDays',
      this,
      hasDefault: true,
    );
    ratingAvg = _is.ColumnDouble(
      'ratingAvg',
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

  late final RepairServiceUpdateTable updateTable;

  late final _is.ColumnInt providerId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString specialty;

  late final _is.ColumnString supportedCategoriesJson;

  late final _is.ColumnDouble baseFee;

  late final _is.ColumnString location;

  late final _is.ColumnInt turnaroundDays;

  late final _is.ColumnDouble ratingAvg;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    providerId,
    title,
    description,
    specialty,
    supportedCategoriesJson,
    baseFee,
    location,
    turnaroundDays,
    ratingAvg,
    status,
    createdAt,
    updatedAt,
  ];
}

class RepairServiceInclude extends _is.IncludeObject {
  RepairServiceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RepairService.t;
}

class RepairServiceIncludeList extends _is.IncludeList {
  RepairServiceIncludeList._({
    _is.WhereExpressionBuilder<RepairServiceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RepairService.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RepairService.t;
}

class RepairServiceRepository {
  const RepairServiceRepository._();

  /// Returns a list of [RepairService]s matching the given query parameters.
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
  Future<List<RepairService>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RepairServiceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RepairServiceTable>? orderBy,
    _is.OrderByListBuilder<RepairServiceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RepairService>(
      where: where?.call(RepairService.t),
      orderBy: orderBy?.call(RepairService.t),
      orderByList: orderByList?.call(RepairService.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RepairService]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RepairService.t`.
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
  _ida.Stream<List<RepairService>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RepairServiceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RepairServiceTable>? orderBy,
    _is.OrderByListBuilder<RepairServiceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RepairService>(
      where: where?.call(RepairService.t),
      orderBy: orderBy?.call(RepairService.t),
      orderByList: orderByList?.call(RepairService.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RepairService] matching the given query parameters.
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
  Future<RepairService?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RepairServiceTable>? where,
    int? offset,
    _is.OrderByBuilder<RepairServiceTable>? orderBy,
    _is.OrderByListBuilder<RepairServiceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RepairService>(
      where: where?.call(RepairService.t),
      orderBy: orderBy?.call(RepairService.t),
      orderByList: orderByList?.call(RepairService.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RepairService] by its [id] or null if no such row exists.
  Future<RepairService?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RepairService>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RepairService]s in the list and returns the inserted rows.
  ///
  /// The returned [RepairService]s will have their `id` fields set.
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
  Future<List<RepairService>> insert(
    _is.DatabaseSession session,
    List<RepairService> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RepairService>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RepairService] and returns the inserted row.
  ///
  /// The returned [RepairService] will have its `id` field set.
  Future<RepairService> insertRow(
    _is.DatabaseSession session,
    RepairService row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RepairService>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RepairService]s in the list and returns the resulting rows.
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
  /// The returned [RepairService]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RepairService>> upsert(
    _is.DatabaseSession session,
    List<RepairService> rows, {
    required _is.ColumnSelections<RepairServiceTable> conflictColumns,
    _is.ColumnSelections<RepairServiceTable>? updateColumns,
    _is.WhereExpressionBuilder<RepairServiceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RepairService>(
      rows,
      conflictColumns: conflictColumns(RepairService.t),
      updateColumns: updateColumns?.call(RepairService.t),
      updateWhere: updateWhere?.call(RepairService.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RepairService] and returns the resulting row.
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
  /// The returned [RepairService] will have its `id` field set.
  Future<RepairService?> upsertRow(
    _is.DatabaseSession session,
    RepairService row, {
    required _is.ColumnSelections<RepairServiceTable> conflictColumns,
    _is.ColumnSelections<RepairServiceTable>? updateColumns,
    _is.WhereExpressionBuilder<RepairServiceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RepairService>(
      row,
      conflictColumns: conflictColumns(RepairService.t),
      updateColumns: updateColumns?.call(RepairService.t),
      updateWhere: updateWhere?.call(RepairService.t),
      transaction: transaction,
    );
  }

  /// Updates all [RepairService]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RepairService>> update(
    _is.DatabaseSession session,
    List<RepairService> rows, {
    _is.ColumnSelections<RepairServiceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RepairService>(
      rows,
      columns: columns?.call(RepairService.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RepairService]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RepairService> updateRow(
    _is.DatabaseSession session,
    RepairService row, {
    _is.ColumnSelections<RepairServiceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RepairService>(
      row,
      columns: columns?.call(RepairService.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RepairService] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RepairService?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RepairServiceUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RepairService>(
      id,
      columnValues: columnValues(RepairService.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RepairService]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RepairService>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RepairServiceUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RepairServiceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RepairServiceTable>? orderBy,
    _is.OrderByListBuilder<RepairServiceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RepairService>(
      columnValues: columnValues(RepairService.t.updateTable),
      where: where(RepairService.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RepairService.t),
      orderByList: orderByList?.call(RepairService.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RepairService]s in the list and returns the deleted rows.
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
  Future<List<RepairService>> delete(
    _is.DatabaseSession session,
    List<RepairService> rows, {
    _is.OrderByBuilder<RepairServiceTable>? orderBy,
    _is.OrderByListBuilder<RepairServiceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RepairService>(
      rows,
      orderBy: orderBy?.call(RepairService.t),
      orderByList: orderByList?.call(RepairService.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RepairService].
  Future<RepairService> deleteRow(
    _is.DatabaseSession session,
    RepairService row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RepairService>(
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
  Future<List<RepairService>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RepairServiceTable> where,
    _is.OrderByBuilder<RepairServiceTable>? orderBy,
    _is.OrderByListBuilder<RepairServiceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RepairService>(
      where: where(RepairService.t),
      orderBy: orderBy?.call(RepairService.t),
      orderByList: orderByList?.call(RepairService.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RepairServiceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RepairService>(
      where: where?.call(RepairService.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RepairService] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RepairServiceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RepairService>(
      where: where(RepairService.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
