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

/// Live aerial network corridor route persisted in PostgreSQL.
abstract class NetworkRoute
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  NetworkRoute._({
    this.id,
    required this.routeKey,
    required this.fromNodeKey,
    required this.toNodeKey,
    required this.materialSlug,
    required this.pathSvg,
    this.trailPathSvg,
    required this.volumeKg,
    required this.eta,
    required this.co2SavedKg,
    bool? isPrimary,
    this.waypointsJson,
    required this.updatedAt,
  }) : isPrimary = isPrimary ?? false;

  factory NetworkRoute({
    int? id,
    required String routeKey,
    required String fromNodeKey,
    required String toNodeKey,
    required String materialSlug,
    required String pathSvg,
    String? trailPathSvg,
    required double volumeKg,
    required String eta,
    required double co2SavedKg,
    bool? isPrimary,
    String? waypointsJson,
    required DateTime updatedAt,
  }) = _NetworkRouteImpl;

  factory NetworkRoute.fromJson(Map<String, dynamic> jsonSerialization) {
    return NetworkRoute(
      id: jsonSerialization['id'] as int?,
      routeKey: jsonSerialization['routeKey'] as String,
      fromNodeKey: jsonSerialization['fromNodeKey'] as String,
      toNodeKey: jsonSerialization['toNodeKey'] as String,
      materialSlug: jsonSerialization['materialSlug'] as String,
      pathSvg: jsonSerialization['pathSvg'] as String,
      trailPathSvg: jsonSerialization['trailPathSvg'] as String?,
      volumeKg: (jsonSerialization['volumeKg'] as num).toDouble(),
      eta: jsonSerialization['eta'] as String,
      co2SavedKg: (jsonSerialization['co2SavedKg'] as num).toDouble(),
      isPrimary: jsonSerialization['isPrimary'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPrimary']),
      waypointsJson: jsonSerialization['waypointsJson'] as String?,
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = NetworkRouteTable();

  static const db = NetworkRouteRepository._();

  @override
  int? id;

  String routeKey;

  String fromNodeKey;

  String toNodeKey;

  String materialSlug;

  String pathSvg;

  String? trailPathSvg;

  double volumeKg;

  String eta;

  double co2SavedKg;

  bool isPrimary;

  String? waypointsJson;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [NetworkRoute]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NetworkRoute copyWith({
    int? id,
    String? routeKey,
    String? fromNodeKey,
    String? toNodeKey,
    String? materialSlug,
    String? pathSvg,
    String? trailPathSvg,
    double? volumeKg,
    String? eta,
    double? co2SavedKg,
    bool? isPrimary,
    String? waypointsJson,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NetworkRoute',
      if (id != null) 'id': id,
      'routeKey': routeKey,
      'fromNodeKey': fromNodeKey,
      'toNodeKey': toNodeKey,
      'materialSlug': materialSlug,
      'pathSvg': pathSvg,
      if (trailPathSvg != null) 'trailPathSvg': trailPathSvg,
      'volumeKg': volumeKg,
      'eta': eta,
      'co2SavedKg': co2SavedKg,
      'isPrimary': isPrimary,
      if (waypointsJson != null) 'waypointsJson': waypointsJson,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NetworkRoute',
      if (id != null) 'id': id,
      'routeKey': routeKey,
      'fromNodeKey': fromNodeKey,
      'toNodeKey': toNodeKey,
      'materialSlug': materialSlug,
      'pathSvg': pathSvg,
      if (trailPathSvg != null) 'trailPathSvg': trailPathSvg,
      'volumeKg': volumeKg,
      'eta': eta,
      'co2SavedKg': co2SavedKg,
      'isPrimary': isPrimary,
      if (waypointsJson != null) 'waypointsJson': waypointsJson,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static NetworkRouteInclude include() {
    return NetworkRouteInclude._();
  }

  static NetworkRouteIncludeList includeList({
    _is.WhereExpressionBuilder<NetworkRouteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NetworkRouteTable>? orderBy,
    _is.OrderByListBuilder<NetworkRouteTable>? orderByList,
    NetworkRouteInclude? include,
  }) {
    return NetworkRouteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NetworkRoute.t),
      orderByList: orderByList?.call(NetworkRoute.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NetworkRouteImpl extends NetworkRoute {
  _NetworkRouteImpl({
    int? id,
    required String routeKey,
    required String fromNodeKey,
    required String toNodeKey,
    required String materialSlug,
    required String pathSvg,
    String? trailPathSvg,
    required double volumeKg,
    required String eta,
    required double co2SavedKg,
    bool? isPrimary,
    String? waypointsJson,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         routeKey: routeKey,
         fromNodeKey: fromNodeKey,
         toNodeKey: toNodeKey,
         materialSlug: materialSlug,
         pathSvg: pathSvg,
         trailPathSvg: trailPathSvg,
         volumeKg: volumeKg,
         eta: eta,
         co2SavedKg: co2SavedKg,
         isPrimary: isPrimary,
         waypointsJson: waypointsJson,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [NetworkRoute]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NetworkRoute copyWith({
    Object? id = _Undefined,
    String? routeKey,
    String? fromNodeKey,
    String? toNodeKey,
    String? materialSlug,
    String? pathSvg,
    Object? trailPathSvg = _Undefined,
    double? volumeKg,
    String? eta,
    double? co2SavedKg,
    bool? isPrimary,
    Object? waypointsJson = _Undefined,
    DateTime? updatedAt,
  }) {
    return NetworkRoute(
      id: id is int? ? id : this.id,
      routeKey: routeKey ?? this.routeKey,
      fromNodeKey: fromNodeKey ?? this.fromNodeKey,
      toNodeKey: toNodeKey ?? this.toNodeKey,
      materialSlug: materialSlug ?? this.materialSlug,
      pathSvg: pathSvg ?? this.pathSvg,
      trailPathSvg: trailPathSvg is String? ? trailPathSvg : this.trailPathSvg,
      volumeKg: volumeKg ?? this.volumeKg,
      eta: eta ?? this.eta,
      co2SavedKg: co2SavedKg ?? this.co2SavedKg,
      isPrimary: isPrimary ?? this.isPrimary,
      waypointsJson: waypointsJson is String?
          ? waypointsJson
          : this.waypointsJson,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class NetworkRouteUpdateTable extends _is.UpdateTable<NetworkRouteTable> {
  NetworkRouteUpdateTable(super.table);

  _is.ColumnValue<String, String> routeKey(String value) => _is.ColumnValue(
    table.routeKey,
    value,
  );

  _is.ColumnValue<String, String> fromNodeKey(String value) => _is.ColumnValue(
    table.fromNodeKey,
    value,
  );

  _is.ColumnValue<String, String> toNodeKey(String value) => _is.ColumnValue(
    table.toNodeKey,
    value,
  );

  _is.ColumnValue<String, String> materialSlug(String value) => _is.ColumnValue(
    table.materialSlug,
    value,
  );

  _is.ColumnValue<String, String> pathSvg(String value) => _is.ColumnValue(
    table.pathSvg,
    value,
  );

  _is.ColumnValue<String, String> trailPathSvg(String? value) =>
      _is.ColumnValue(
        table.trailPathSvg,
        value,
      );

  _is.ColumnValue<double, double> volumeKg(double value) => _is.ColumnValue(
    table.volumeKg,
    value,
  );

  _is.ColumnValue<String, String> eta(String value) => _is.ColumnValue(
    table.eta,
    value,
  );

  _is.ColumnValue<double, double> co2SavedKg(double value) => _is.ColumnValue(
    table.co2SavedKg,
    value,
  );

  _is.ColumnValue<bool, bool> isPrimary(bool value) => _is.ColumnValue(
    table.isPrimary,
    value,
  );

  _is.ColumnValue<String, String> waypointsJson(String? value) =>
      _is.ColumnValue(
        table.waypointsJson,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class NetworkRouteTable extends _is.Table<int?> {
  NetworkRouteTable({super.tableRelation})
    : super(tableName: 'network_routes') {
    updateTable = NetworkRouteUpdateTable(this);
    routeKey = _is.ColumnString(
      'routeKey',
      this,
    );
    fromNodeKey = _is.ColumnString(
      'fromNodeKey',
      this,
    );
    toNodeKey = _is.ColumnString(
      'toNodeKey',
      this,
    );
    materialSlug = _is.ColumnString(
      'materialSlug',
      this,
    );
    pathSvg = _is.ColumnString(
      'pathSvg',
      this,
    );
    trailPathSvg = _is.ColumnString(
      'trailPathSvg',
      this,
    );
    volumeKg = _is.ColumnDouble(
      'volumeKg',
      this,
    );
    eta = _is.ColumnString(
      'eta',
      this,
    );
    co2SavedKg = _is.ColumnDouble(
      'co2SavedKg',
      this,
    );
    isPrimary = _is.ColumnBool(
      'isPrimary',
      this,
      hasDefault: true,
    );
    waypointsJson = _is.ColumnString(
      'waypointsJson',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final NetworkRouteUpdateTable updateTable;

  late final _is.ColumnString routeKey;

  late final _is.ColumnString fromNodeKey;

  late final _is.ColumnString toNodeKey;

  late final _is.ColumnString materialSlug;

  late final _is.ColumnString pathSvg;

  late final _is.ColumnString trailPathSvg;

  late final _is.ColumnDouble volumeKg;

  late final _is.ColumnString eta;

  late final _is.ColumnDouble co2SavedKg;

  late final _is.ColumnBool isPrimary;

  late final _is.ColumnString waypointsJson;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    routeKey,
    fromNodeKey,
    toNodeKey,
    materialSlug,
    pathSvg,
    trailPathSvg,
    volumeKg,
    eta,
    co2SavedKg,
    isPrimary,
    waypointsJson,
    updatedAt,
  ];
}

class NetworkRouteInclude extends _is.IncludeObject {
  NetworkRouteInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => NetworkRoute.t;
}

class NetworkRouteIncludeList extends _is.IncludeList {
  NetworkRouteIncludeList._({
    _is.WhereExpressionBuilder<NetworkRouteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NetworkRoute.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => NetworkRoute.t;
}

class NetworkRouteRepository {
  const NetworkRouteRepository._();

  /// Returns a list of [NetworkRoute]s matching the given query parameters.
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
  Future<List<NetworkRoute>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NetworkRouteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NetworkRouteTable>? orderBy,
    _is.OrderByListBuilder<NetworkRouteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<NetworkRoute>(
      where: where?.call(NetworkRoute.t),
      orderBy: orderBy?.call(NetworkRoute.t),
      orderByList: orderByList?.call(NetworkRoute.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [NetworkRoute]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `NetworkRoute.t`.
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
  _ida.Stream<List<NetworkRoute>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NetworkRouteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NetworkRouteTable>? orderBy,
    _is.OrderByListBuilder<NetworkRouteTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<NetworkRoute>(
      where: where?.call(NetworkRoute.t),
      orderBy: orderBy?.call(NetworkRoute.t),
      orderByList: orderByList?.call(NetworkRoute.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [NetworkRoute] matching the given query parameters.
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
  Future<NetworkRoute?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NetworkRouteTable>? where,
    int? offset,
    _is.OrderByBuilder<NetworkRouteTable>? orderBy,
    _is.OrderByListBuilder<NetworkRouteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<NetworkRoute>(
      where: where?.call(NetworkRoute.t),
      orderBy: orderBy?.call(NetworkRoute.t),
      orderByList: orderByList?.call(NetworkRoute.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [NetworkRoute] by its [id] or null if no such row exists.
  Future<NetworkRoute?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<NetworkRoute>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [NetworkRoute]s in the list and returns the inserted rows.
  ///
  /// The returned [NetworkRoute]s will have their `id` fields set.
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
  Future<List<NetworkRoute>> insert(
    _is.DatabaseSession session,
    List<NetworkRoute> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<NetworkRoute>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [NetworkRoute] and returns the inserted row.
  ///
  /// The returned [NetworkRoute] will have its `id` field set.
  Future<NetworkRoute> insertRow(
    _is.DatabaseSession session,
    NetworkRoute row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<NetworkRoute>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [NetworkRoute]s in the list and returns the resulting rows.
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
  /// The returned [NetworkRoute]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NetworkRoute>> upsert(
    _is.DatabaseSession session,
    List<NetworkRoute> rows, {
    required _is.ColumnSelections<NetworkRouteTable> conflictColumns,
    _is.ColumnSelections<NetworkRouteTable>? updateColumns,
    _is.WhereExpressionBuilder<NetworkRouteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<NetworkRoute>(
      rows,
      conflictColumns: conflictColumns(NetworkRoute.t),
      updateColumns: updateColumns?.call(NetworkRoute.t),
      updateWhere: updateWhere?.call(NetworkRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [NetworkRoute] and returns the resulting row.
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
  /// The returned [NetworkRoute] will have its `id` field set.
  Future<NetworkRoute?> upsertRow(
    _is.DatabaseSession session,
    NetworkRoute row, {
    required _is.ColumnSelections<NetworkRouteTable> conflictColumns,
    _is.ColumnSelections<NetworkRouteTable>? updateColumns,
    _is.WhereExpressionBuilder<NetworkRouteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<NetworkRoute>(
      row,
      conflictColumns: conflictColumns(NetworkRoute.t),
      updateColumns: updateColumns?.call(NetworkRoute.t),
      updateWhere: updateWhere?.call(NetworkRoute.t),
      transaction: transaction,
    );
  }

  /// Updates all [NetworkRoute]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NetworkRoute>> update(
    _is.DatabaseSession session,
    List<NetworkRoute> rows, {
    _is.ColumnSelections<NetworkRouteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<NetworkRoute>(
      rows,
      columns: columns?.call(NetworkRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [NetworkRoute]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NetworkRoute> updateRow(
    _is.DatabaseSession session,
    NetworkRoute row, {
    _is.ColumnSelections<NetworkRouteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<NetworkRoute>(
      row,
      columns: columns?.call(NetworkRoute.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NetworkRoute] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NetworkRoute?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NetworkRouteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<NetworkRoute>(
      id,
      columnValues: columnValues(NetworkRoute.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NetworkRoute]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NetworkRoute>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NetworkRouteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<NetworkRouteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NetworkRouteTable>? orderBy,
    _is.OrderByListBuilder<NetworkRouteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<NetworkRoute>(
      columnValues: columnValues(NetworkRoute.t.updateTable),
      where: where(NetworkRoute.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NetworkRoute.t),
      orderByList: orderByList?.call(NetworkRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [NetworkRoute]s in the list and returns the deleted rows.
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
  Future<List<NetworkRoute>> delete(
    _is.DatabaseSession session,
    List<NetworkRoute> rows, {
    _is.OrderByBuilder<NetworkRouteTable>? orderBy,
    _is.OrderByListBuilder<NetworkRouteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<NetworkRoute>(
      rows,
      orderBy: orderBy?.call(NetworkRoute.t),
      orderByList: orderByList?.call(NetworkRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [NetworkRoute].
  Future<NetworkRoute> deleteRow(
    _is.DatabaseSession session,
    NetworkRoute row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NetworkRoute>(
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
  Future<List<NetworkRoute>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NetworkRouteTable> where,
    _is.OrderByBuilder<NetworkRouteTable>? orderBy,
    _is.OrderByListBuilder<NetworkRouteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<NetworkRoute>(
      where: where(NetworkRoute.t),
      orderBy: orderBy?.call(NetworkRoute.t),
      orderByList: orderByList?.call(NetworkRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NetworkRouteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<NetworkRoute>(
      where: where?.call(NetworkRoute.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [NetworkRoute] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NetworkRouteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<NetworkRoute>(
      where: where(NetworkRoute.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
