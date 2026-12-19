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

/// Daily or periodic platform-wide sustainability and operations analytics snapshot.
abstract class PlatformAnalytics
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PlatformAnalytics._({
    this.id,
    required this.snapshotDate,
    required this.totalUsers,
    required this.activeListings,
    required this.totalCollections,
    required this.totalMaterialKg,
    required this.totalCo2SavedKg,
    required this.totalTransactionVolume,
    required this.openDisputes,
    required this.activeFacilities,
    required this.createdAt,
  });

  factory PlatformAnalytics({
    int? id,
    required DateTime snapshotDate,
    required int totalUsers,
    required int activeListings,
    required int totalCollections,
    required double totalMaterialKg,
    required double totalCo2SavedKg,
    required double totalTransactionVolume,
    required int openDisputes,
    required int activeFacilities,
    required DateTime createdAt,
  }) = _PlatformAnalyticsImpl;

  factory PlatformAnalytics.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlatformAnalytics(
      id: jsonSerialization['id'] as int?,
      snapshotDate: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['snapshotDate'],
      ),
      totalUsers: jsonSerialization['totalUsers'] as int,
      activeListings: jsonSerialization['activeListings'] as int,
      totalCollections: jsonSerialization['totalCollections'] as int,
      totalMaterialKg: (jsonSerialization['totalMaterialKg'] as num).toDouble(),
      totalCo2SavedKg: (jsonSerialization['totalCo2SavedKg'] as num).toDouble(),
      totalTransactionVolume:
          (jsonSerialization['totalTransactionVolume'] as num).toDouble(),
      openDisputes: jsonSerialization['openDisputes'] as int,
      activeFacilities: jsonSerialization['activeFacilities'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = PlatformAnalyticsTable();

  static const db = PlatformAnalyticsRepository._();

  @override
  int? id;

  DateTime snapshotDate;

  int totalUsers;

  int activeListings;

  int totalCollections;

  double totalMaterialKg;

  double totalCo2SavedKg;

  double totalTransactionVolume;

  int openDisputes;

  int activeFacilities;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PlatformAnalytics]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PlatformAnalytics copyWith({
    int? id,
    DateTime? snapshotDate,
    int? totalUsers,
    int? activeListings,
    int? totalCollections,
    double? totalMaterialKg,
    double? totalCo2SavedKg,
    double? totalTransactionVolume,
    int? openDisputes,
    int? activeFacilities,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlatformAnalytics',
      if (id != null) 'id': id,
      'snapshotDate': snapshotDate.toJson(),
      'totalUsers': totalUsers,
      'activeListings': activeListings,
      'totalCollections': totalCollections,
      'totalMaterialKg': totalMaterialKg,
      'totalCo2SavedKg': totalCo2SavedKg,
      'totalTransactionVolume': totalTransactionVolume,
      'openDisputes': openDisputes,
      'activeFacilities': activeFacilities,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlatformAnalytics',
      if (id != null) 'id': id,
      'snapshotDate': snapshotDate.toJson(),
      'totalUsers': totalUsers,
      'activeListings': activeListings,
      'totalCollections': totalCollections,
      'totalMaterialKg': totalMaterialKg,
      'totalCo2SavedKg': totalCo2SavedKg,
      'totalTransactionVolume': totalTransactionVolume,
      'openDisputes': openDisputes,
      'activeFacilities': activeFacilities,
      'createdAt': createdAt.toJson(),
    };
  }

  static PlatformAnalyticsInclude include() {
    return PlatformAnalyticsInclude._();
  }

  static PlatformAnalyticsIncludeList includeList({
    _is.WhereExpressionBuilder<PlatformAnalyticsTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlatformAnalyticsTable>? orderBy,
    _is.OrderByListBuilder<PlatformAnalyticsTable>? orderByList,
    PlatformAnalyticsInclude? include,
  }) {
    return PlatformAnalyticsIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlatformAnalytics.t),
      orderByList: orderByList?.call(PlatformAnalytics.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlatformAnalyticsImpl extends PlatformAnalytics {
  _PlatformAnalyticsImpl({
    int? id,
    required DateTime snapshotDate,
    required int totalUsers,
    required int activeListings,
    required int totalCollections,
    required double totalMaterialKg,
    required double totalCo2SavedKg,
    required double totalTransactionVolume,
    required int openDisputes,
    required int activeFacilities,
    required DateTime createdAt,
  }) : super._(
         id: id,
         snapshotDate: snapshotDate,
         totalUsers: totalUsers,
         activeListings: activeListings,
         totalCollections: totalCollections,
         totalMaterialKg: totalMaterialKg,
         totalCo2SavedKg: totalCo2SavedKg,
         totalTransactionVolume: totalTransactionVolume,
         openDisputes: openDisputes,
         activeFacilities: activeFacilities,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PlatformAnalytics]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PlatformAnalytics copyWith({
    Object? id = _Undefined,
    DateTime? snapshotDate,
    int? totalUsers,
    int? activeListings,
    int? totalCollections,
    double? totalMaterialKg,
    double? totalCo2SavedKg,
    double? totalTransactionVolume,
    int? openDisputes,
    int? activeFacilities,
    DateTime? createdAt,
  }) {
    return PlatformAnalytics(
      id: id is int? ? id : this.id,
      snapshotDate: snapshotDate ?? this.snapshotDate,
      totalUsers: totalUsers ?? this.totalUsers,
      activeListings: activeListings ?? this.activeListings,
      totalCollections: totalCollections ?? this.totalCollections,
      totalMaterialKg: totalMaterialKg ?? this.totalMaterialKg,
      totalCo2SavedKg: totalCo2SavedKg ?? this.totalCo2SavedKg,
      totalTransactionVolume:
          totalTransactionVolume ?? this.totalTransactionVolume,
      openDisputes: openDisputes ?? this.openDisputes,
      activeFacilities: activeFacilities ?? this.activeFacilities,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class PlatformAnalyticsUpdateTable
    extends _is.UpdateTable<PlatformAnalyticsTable> {
  PlatformAnalyticsUpdateTable(super.table);

  _is.ColumnValue<DateTime, DateTime> snapshotDate(DateTime value) =>
      _is.ColumnValue(
        table.snapshotDate,
        value,
      );

  _is.ColumnValue<int, int> totalUsers(int value) => _is.ColumnValue(
    table.totalUsers,
    value,
  );

  _is.ColumnValue<int, int> activeListings(int value) => _is.ColumnValue(
    table.activeListings,
    value,
  );

  _is.ColumnValue<int, int> totalCollections(int value) => _is.ColumnValue(
    table.totalCollections,
    value,
  );

  _is.ColumnValue<double, double> totalMaterialKg(double value) =>
      _is.ColumnValue(
        table.totalMaterialKg,
        value,
      );

  _is.ColumnValue<double, double> totalCo2SavedKg(double value) =>
      _is.ColumnValue(
        table.totalCo2SavedKg,
        value,
      );

  _is.ColumnValue<double, double> totalTransactionVolume(double value) =>
      _is.ColumnValue(
        table.totalTransactionVolume,
        value,
      );

  _is.ColumnValue<int, int> openDisputes(int value) => _is.ColumnValue(
    table.openDisputes,
    value,
  );

  _is.ColumnValue<int, int> activeFacilities(int value) => _is.ColumnValue(
    table.activeFacilities,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class PlatformAnalyticsTable extends _is.Table<int?> {
  PlatformAnalyticsTable({super.tableRelation})
    : super(tableName: 'platform_analytics') {
    updateTable = PlatformAnalyticsUpdateTable(this);
    snapshotDate = _is.ColumnDateTime(
      'snapshotDate',
      this,
    );
    totalUsers = _is.ColumnInt(
      'totalUsers',
      this,
    );
    activeListings = _is.ColumnInt(
      'activeListings',
      this,
    );
    totalCollections = _is.ColumnInt(
      'totalCollections',
      this,
    );
    totalMaterialKg = _is.ColumnDouble(
      'totalMaterialKg',
      this,
    );
    totalCo2SavedKg = _is.ColumnDouble(
      'totalCo2SavedKg',
      this,
    );
    totalTransactionVolume = _is.ColumnDouble(
      'totalTransactionVolume',
      this,
    );
    openDisputes = _is.ColumnInt(
      'openDisputes',
      this,
    );
    activeFacilities = _is.ColumnInt(
      'activeFacilities',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final PlatformAnalyticsUpdateTable updateTable;

  late final _is.ColumnDateTime snapshotDate;

  late final _is.ColumnInt totalUsers;

  late final _is.ColumnInt activeListings;

  late final _is.ColumnInt totalCollections;

  late final _is.ColumnDouble totalMaterialKg;

  late final _is.ColumnDouble totalCo2SavedKg;

  late final _is.ColumnDouble totalTransactionVolume;

  late final _is.ColumnInt openDisputes;

  late final _is.ColumnInt activeFacilities;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    snapshotDate,
    totalUsers,
    activeListings,
    totalCollections,
    totalMaterialKg,
    totalCo2SavedKg,
    totalTransactionVolume,
    openDisputes,
    activeFacilities,
    createdAt,
  ];
}

class PlatformAnalyticsInclude extends _is.IncludeObject {
  PlatformAnalyticsInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PlatformAnalytics.t;
}

class PlatformAnalyticsIncludeList extends _is.IncludeList {
  PlatformAnalyticsIncludeList._({
    _is.WhereExpressionBuilder<PlatformAnalyticsTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PlatformAnalytics.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PlatformAnalytics.t;
}

class PlatformAnalyticsRepository {
  const PlatformAnalyticsRepository._();

  /// Returns a list of [PlatformAnalytics]s matching the given query parameters.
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
  Future<List<PlatformAnalytics>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlatformAnalyticsTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlatformAnalyticsTable>? orderBy,
    _is.OrderByListBuilder<PlatformAnalyticsTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PlatformAnalytics>(
      where: where?.call(PlatformAnalytics.t),
      orderBy: orderBy?.call(PlatformAnalytics.t),
      orderByList: orderByList?.call(PlatformAnalytics.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PlatformAnalytics]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PlatformAnalytics.t`.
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
  _ida.Stream<List<PlatformAnalytics>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlatformAnalyticsTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlatformAnalyticsTable>? orderBy,
    _is.OrderByListBuilder<PlatformAnalyticsTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PlatformAnalytics>(
      where: where?.call(PlatformAnalytics.t),
      orderBy: orderBy?.call(PlatformAnalytics.t),
      orderByList: orderByList?.call(PlatformAnalytics.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PlatformAnalytics] matching the given query parameters.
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
  Future<PlatformAnalytics?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlatformAnalyticsTable>? where,
    int? offset,
    _is.OrderByBuilder<PlatformAnalyticsTable>? orderBy,
    _is.OrderByListBuilder<PlatformAnalyticsTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PlatformAnalytics>(
      where: where?.call(PlatformAnalytics.t),
      orderBy: orderBy?.call(PlatformAnalytics.t),
      orderByList: orderByList?.call(PlatformAnalytics.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PlatformAnalytics] by its [id] or null if no such row exists.
  Future<PlatformAnalytics?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PlatformAnalytics>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PlatformAnalytics]s in the list and returns the inserted rows.
  ///
  /// The returned [PlatformAnalytics]s will have their `id` fields set.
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
  Future<List<PlatformAnalytics>> insert(
    _is.DatabaseSession session,
    List<PlatformAnalytics> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PlatformAnalytics>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PlatformAnalytics] and returns the inserted row.
  ///
  /// The returned [PlatformAnalytics] will have its `id` field set.
  Future<PlatformAnalytics> insertRow(
    _is.DatabaseSession session,
    PlatformAnalytics row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PlatformAnalytics>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PlatformAnalytics]s in the list and returns the resulting rows.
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
  /// The returned [PlatformAnalytics]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlatformAnalytics>> upsert(
    _is.DatabaseSession session,
    List<PlatformAnalytics> rows, {
    required _is.ColumnSelections<PlatformAnalyticsTable> conflictColumns,
    _is.ColumnSelections<PlatformAnalyticsTable>? updateColumns,
    _is.WhereExpressionBuilder<PlatformAnalyticsTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PlatformAnalytics>(
      rows,
      conflictColumns: conflictColumns(PlatformAnalytics.t),
      updateColumns: updateColumns?.call(PlatformAnalytics.t),
      updateWhere: updateWhere?.call(PlatformAnalytics.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PlatformAnalytics] and returns the resulting row.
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
  /// The returned [PlatformAnalytics] will have its `id` field set.
  Future<PlatformAnalytics?> upsertRow(
    _is.DatabaseSession session,
    PlatformAnalytics row, {
    required _is.ColumnSelections<PlatformAnalyticsTable> conflictColumns,
    _is.ColumnSelections<PlatformAnalyticsTable>? updateColumns,
    _is.WhereExpressionBuilder<PlatformAnalyticsTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PlatformAnalytics>(
      row,
      conflictColumns: conflictColumns(PlatformAnalytics.t),
      updateColumns: updateColumns?.call(PlatformAnalytics.t),
      updateWhere: updateWhere?.call(PlatformAnalytics.t),
      transaction: transaction,
    );
  }

  /// Updates all [PlatformAnalytics]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlatformAnalytics>> update(
    _is.DatabaseSession session,
    List<PlatformAnalytics> rows, {
    _is.ColumnSelections<PlatformAnalyticsTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PlatformAnalytics>(
      rows,
      columns: columns?.call(PlatformAnalytics.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PlatformAnalytics]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PlatformAnalytics> updateRow(
    _is.DatabaseSession session,
    PlatformAnalytics row, {
    _is.ColumnSelections<PlatformAnalyticsTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PlatformAnalytics>(
      row,
      columns: columns?.call(PlatformAnalytics.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PlatformAnalytics] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PlatformAnalytics?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PlatformAnalyticsUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PlatformAnalytics>(
      id,
      columnValues: columnValues(PlatformAnalytics.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PlatformAnalytics]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlatformAnalytics>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PlatformAnalyticsUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<PlatformAnalyticsTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlatformAnalyticsTable>? orderBy,
    _is.OrderByListBuilder<PlatformAnalyticsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PlatformAnalytics>(
      columnValues: columnValues(PlatformAnalytics.t.updateTable),
      where: where(PlatformAnalytics.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlatformAnalytics.t),
      orderByList: orderByList?.call(PlatformAnalytics.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PlatformAnalytics]s in the list and returns the deleted rows.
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
  Future<List<PlatformAnalytics>> delete(
    _is.DatabaseSession session,
    List<PlatformAnalytics> rows, {
    _is.OrderByBuilder<PlatformAnalyticsTable>? orderBy,
    _is.OrderByListBuilder<PlatformAnalyticsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PlatformAnalytics>(
      rows,
      orderBy: orderBy?.call(PlatformAnalytics.t),
      orderByList: orderByList?.call(PlatformAnalytics.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PlatformAnalytics].
  Future<PlatformAnalytics> deleteRow(
    _is.DatabaseSession session,
    PlatformAnalytics row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PlatformAnalytics>(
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
  Future<List<PlatformAnalytics>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlatformAnalyticsTable> where,
    _is.OrderByBuilder<PlatformAnalyticsTable>? orderBy,
    _is.OrderByListBuilder<PlatformAnalyticsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PlatformAnalytics>(
      where: where(PlatformAnalytics.t),
      orderBy: orderBy?.call(PlatformAnalytics.t),
      orderByList: orderByList?.call(PlatformAnalytics.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlatformAnalyticsTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PlatformAnalytics>(
      where: where?.call(PlatformAnalytics.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PlatformAnalytics] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlatformAnalyticsTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PlatformAnalytics>(
      where: where(PlatformAnalytics.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
