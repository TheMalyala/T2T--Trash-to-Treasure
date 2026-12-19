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

/// Live aerial network map node persisted in PostgreSQL.
abstract class NetworkNode
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  NetworkNode._({
    this.id,
    required this.nodeKey,
    required this.role,
    required this.name,
    required this.zone,
    required this.coordX,
    required this.coordY,
    required this.accent,
    required this.materialsJson,
    required this.summary,
    required this.capacityLabel,
    required this.status,
    required this.detailsJson,
    required this.icon,
    bool? isPrimary,
    required this.updatedAt,
  }) : isPrimary = isPrimary ?? false;

  factory NetworkNode({
    int? id,
    required String nodeKey,
    required String role,
    required String name,
    required String zone,
    required double coordX,
    required double coordY,
    required String accent,
    required String materialsJson,
    required String summary,
    required String capacityLabel,
    required String status,
    required String detailsJson,
    required String icon,
    bool? isPrimary,
    required DateTime updatedAt,
  }) = _NetworkNodeImpl;

  factory NetworkNode.fromJson(Map<String, dynamic> jsonSerialization) {
    return NetworkNode(
      id: jsonSerialization['id'] as int?,
      nodeKey: jsonSerialization['nodeKey'] as String,
      role: jsonSerialization['role'] as String,
      name: jsonSerialization['name'] as String,
      zone: jsonSerialization['zone'] as String,
      coordX: (jsonSerialization['coordX'] as num).toDouble(),
      coordY: (jsonSerialization['coordY'] as num).toDouble(),
      accent: jsonSerialization['accent'] as String,
      materialsJson: jsonSerialization['materialsJson'] as String,
      summary: jsonSerialization['summary'] as String,
      capacityLabel: jsonSerialization['capacityLabel'] as String,
      status: jsonSerialization['status'] as String,
      detailsJson: jsonSerialization['detailsJson'] as String,
      icon: jsonSerialization['icon'] as String,
      isPrimary: jsonSerialization['isPrimary'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPrimary']),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = NetworkNodeTable();

  static const db = NetworkNodeRepository._();

  @override
  int? id;

  String nodeKey;

  String role;

  String name;

  String zone;

  double coordX;

  double coordY;

  String accent;

  String materialsJson;

  String summary;

  String capacityLabel;

  String status;

  String detailsJson;

  String icon;

  bool isPrimary;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [NetworkNode]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NetworkNode copyWith({
    int? id,
    String? nodeKey,
    String? role,
    String? name,
    String? zone,
    double? coordX,
    double? coordY,
    String? accent,
    String? materialsJson,
    String? summary,
    String? capacityLabel,
    String? status,
    String? detailsJson,
    String? icon,
    bool? isPrimary,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NetworkNode',
      if (id != null) 'id': id,
      'nodeKey': nodeKey,
      'role': role,
      'name': name,
      'zone': zone,
      'coordX': coordX,
      'coordY': coordY,
      'accent': accent,
      'materialsJson': materialsJson,
      'summary': summary,
      'capacityLabel': capacityLabel,
      'status': status,
      'detailsJson': detailsJson,
      'icon': icon,
      'isPrimary': isPrimary,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NetworkNode',
      if (id != null) 'id': id,
      'nodeKey': nodeKey,
      'role': role,
      'name': name,
      'zone': zone,
      'coordX': coordX,
      'coordY': coordY,
      'accent': accent,
      'materialsJson': materialsJson,
      'summary': summary,
      'capacityLabel': capacityLabel,
      'status': status,
      'detailsJson': detailsJson,
      'icon': icon,
      'isPrimary': isPrimary,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static NetworkNodeInclude include() {
    return NetworkNodeInclude._();
  }

  static NetworkNodeIncludeList includeList({
    _is.WhereExpressionBuilder<NetworkNodeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NetworkNodeTable>? orderBy,
    _is.OrderByListBuilder<NetworkNodeTable>? orderByList,
    NetworkNodeInclude? include,
  }) {
    return NetworkNodeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NetworkNode.t),
      orderByList: orderByList?.call(NetworkNode.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NetworkNodeImpl extends NetworkNode {
  _NetworkNodeImpl({
    int? id,
    required String nodeKey,
    required String role,
    required String name,
    required String zone,
    required double coordX,
    required double coordY,
    required String accent,
    required String materialsJson,
    required String summary,
    required String capacityLabel,
    required String status,
    required String detailsJson,
    required String icon,
    bool? isPrimary,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         nodeKey: nodeKey,
         role: role,
         name: name,
         zone: zone,
         coordX: coordX,
         coordY: coordY,
         accent: accent,
         materialsJson: materialsJson,
         summary: summary,
         capacityLabel: capacityLabel,
         status: status,
         detailsJson: detailsJson,
         icon: icon,
         isPrimary: isPrimary,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [NetworkNode]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NetworkNode copyWith({
    Object? id = _Undefined,
    String? nodeKey,
    String? role,
    String? name,
    String? zone,
    double? coordX,
    double? coordY,
    String? accent,
    String? materialsJson,
    String? summary,
    String? capacityLabel,
    String? status,
    String? detailsJson,
    String? icon,
    bool? isPrimary,
    DateTime? updatedAt,
  }) {
    return NetworkNode(
      id: id is int? ? id : this.id,
      nodeKey: nodeKey ?? this.nodeKey,
      role: role ?? this.role,
      name: name ?? this.name,
      zone: zone ?? this.zone,
      coordX: coordX ?? this.coordX,
      coordY: coordY ?? this.coordY,
      accent: accent ?? this.accent,
      materialsJson: materialsJson ?? this.materialsJson,
      summary: summary ?? this.summary,
      capacityLabel: capacityLabel ?? this.capacityLabel,
      status: status ?? this.status,
      detailsJson: detailsJson ?? this.detailsJson,
      icon: icon ?? this.icon,
      isPrimary: isPrimary ?? this.isPrimary,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class NetworkNodeUpdateTable extends _is.UpdateTable<NetworkNodeTable> {
  NetworkNodeUpdateTable(super.table);

  _is.ColumnValue<String, String> nodeKey(String value) => _is.ColumnValue(
    table.nodeKey,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> zone(String value) => _is.ColumnValue(
    table.zone,
    value,
  );

  _is.ColumnValue<double, double> coordX(double value) => _is.ColumnValue(
    table.coordX,
    value,
  );

  _is.ColumnValue<double, double> coordY(double value) => _is.ColumnValue(
    table.coordY,
    value,
  );

  _is.ColumnValue<String, String> accent(String value) => _is.ColumnValue(
    table.accent,
    value,
  );

  _is.ColumnValue<String, String> materialsJson(String value) =>
      _is.ColumnValue(
        table.materialsJson,
        value,
      );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<String, String> capacityLabel(String value) =>
      _is.ColumnValue(
        table.capacityLabel,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> detailsJson(String value) => _is.ColumnValue(
    table.detailsJson,
    value,
  );

  _is.ColumnValue<String, String> icon(String value) => _is.ColumnValue(
    table.icon,
    value,
  );

  _is.ColumnValue<bool, bool> isPrimary(bool value) => _is.ColumnValue(
    table.isPrimary,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class NetworkNodeTable extends _is.Table<int?> {
  NetworkNodeTable({super.tableRelation}) : super(tableName: 'network_nodes') {
    updateTable = NetworkNodeUpdateTable(this);
    nodeKey = _is.ColumnString(
      'nodeKey',
      this,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    zone = _is.ColumnString(
      'zone',
      this,
    );
    coordX = _is.ColumnDouble(
      'coordX',
      this,
    );
    coordY = _is.ColumnDouble(
      'coordY',
      this,
    );
    accent = _is.ColumnString(
      'accent',
      this,
    );
    materialsJson = _is.ColumnString(
      'materialsJson',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    capacityLabel = _is.ColumnString(
      'capacityLabel',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    detailsJson = _is.ColumnString(
      'detailsJson',
      this,
    );
    icon = _is.ColumnString(
      'icon',
      this,
    );
    isPrimary = _is.ColumnBool(
      'isPrimary',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final NetworkNodeUpdateTable updateTable;

  late final _is.ColumnString nodeKey;

  late final _is.ColumnString role;

  late final _is.ColumnString name;

  late final _is.ColumnString zone;

  late final _is.ColumnDouble coordX;

  late final _is.ColumnDouble coordY;

  late final _is.ColumnString accent;

  late final _is.ColumnString materialsJson;

  late final _is.ColumnString summary;

  late final _is.ColumnString capacityLabel;

  late final _is.ColumnString status;

  late final _is.ColumnString detailsJson;

  late final _is.ColumnString icon;

  late final _is.ColumnBool isPrimary;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    nodeKey,
    role,
    name,
    zone,
    coordX,
    coordY,
    accent,
    materialsJson,
    summary,
    capacityLabel,
    status,
    detailsJson,
    icon,
    isPrimary,
    updatedAt,
  ];
}

class NetworkNodeInclude extends _is.IncludeObject {
  NetworkNodeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => NetworkNode.t;
}

class NetworkNodeIncludeList extends _is.IncludeList {
  NetworkNodeIncludeList._({
    _is.WhereExpressionBuilder<NetworkNodeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NetworkNode.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => NetworkNode.t;
}

class NetworkNodeRepository {
  const NetworkNodeRepository._();

  /// Returns a list of [NetworkNode]s matching the given query parameters.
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
  Future<List<NetworkNode>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NetworkNodeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NetworkNodeTable>? orderBy,
    _is.OrderByListBuilder<NetworkNodeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<NetworkNode>(
      where: where?.call(NetworkNode.t),
      orderBy: orderBy?.call(NetworkNode.t),
      orderByList: orderByList?.call(NetworkNode.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [NetworkNode]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `NetworkNode.t`.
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
  _ida.Stream<List<NetworkNode>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NetworkNodeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NetworkNodeTable>? orderBy,
    _is.OrderByListBuilder<NetworkNodeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<NetworkNode>(
      where: where?.call(NetworkNode.t),
      orderBy: orderBy?.call(NetworkNode.t),
      orderByList: orderByList?.call(NetworkNode.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [NetworkNode] matching the given query parameters.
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
  Future<NetworkNode?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NetworkNodeTable>? where,
    int? offset,
    _is.OrderByBuilder<NetworkNodeTable>? orderBy,
    _is.OrderByListBuilder<NetworkNodeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<NetworkNode>(
      where: where?.call(NetworkNode.t),
      orderBy: orderBy?.call(NetworkNode.t),
      orderByList: orderByList?.call(NetworkNode.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [NetworkNode] by its [id] or null if no such row exists.
  Future<NetworkNode?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<NetworkNode>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [NetworkNode]s in the list and returns the inserted rows.
  ///
  /// The returned [NetworkNode]s will have their `id` fields set.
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
  Future<List<NetworkNode>> insert(
    _is.DatabaseSession session,
    List<NetworkNode> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<NetworkNode>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [NetworkNode] and returns the inserted row.
  ///
  /// The returned [NetworkNode] will have its `id` field set.
  Future<NetworkNode> insertRow(
    _is.DatabaseSession session,
    NetworkNode row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<NetworkNode>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [NetworkNode]s in the list and returns the resulting rows.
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
  /// The returned [NetworkNode]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NetworkNode>> upsert(
    _is.DatabaseSession session,
    List<NetworkNode> rows, {
    required _is.ColumnSelections<NetworkNodeTable> conflictColumns,
    _is.ColumnSelections<NetworkNodeTable>? updateColumns,
    _is.WhereExpressionBuilder<NetworkNodeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<NetworkNode>(
      rows,
      conflictColumns: conflictColumns(NetworkNode.t),
      updateColumns: updateColumns?.call(NetworkNode.t),
      updateWhere: updateWhere?.call(NetworkNode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [NetworkNode] and returns the resulting row.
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
  /// The returned [NetworkNode] will have its `id` field set.
  Future<NetworkNode?> upsertRow(
    _is.DatabaseSession session,
    NetworkNode row, {
    required _is.ColumnSelections<NetworkNodeTable> conflictColumns,
    _is.ColumnSelections<NetworkNodeTable>? updateColumns,
    _is.WhereExpressionBuilder<NetworkNodeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<NetworkNode>(
      row,
      conflictColumns: conflictColumns(NetworkNode.t),
      updateColumns: updateColumns?.call(NetworkNode.t),
      updateWhere: updateWhere?.call(NetworkNode.t),
      transaction: transaction,
    );
  }

  /// Updates all [NetworkNode]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NetworkNode>> update(
    _is.DatabaseSession session,
    List<NetworkNode> rows, {
    _is.ColumnSelections<NetworkNodeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<NetworkNode>(
      rows,
      columns: columns?.call(NetworkNode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [NetworkNode]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NetworkNode> updateRow(
    _is.DatabaseSession session,
    NetworkNode row, {
    _is.ColumnSelections<NetworkNodeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<NetworkNode>(
      row,
      columns: columns?.call(NetworkNode.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NetworkNode] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NetworkNode?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NetworkNodeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<NetworkNode>(
      id,
      columnValues: columnValues(NetworkNode.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NetworkNode]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NetworkNode>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NetworkNodeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<NetworkNodeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NetworkNodeTable>? orderBy,
    _is.OrderByListBuilder<NetworkNodeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<NetworkNode>(
      columnValues: columnValues(NetworkNode.t.updateTable),
      where: where(NetworkNode.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NetworkNode.t),
      orderByList: orderByList?.call(NetworkNode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [NetworkNode]s in the list and returns the deleted rows.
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
  Future<List<NetworkNode>> delete(
    _is.DatabaseSession session,
    List<NetworkNode> rows, {
    _is.OrderByBuilder<NetworkNodeTable>? orderBy,
    _is.OrderByListBuilder<NetworkNodeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<NetworkNode>(
      rows,
      orderBy: orderBy?.call(NetworkNode.t),
      orderByList: orderByList?.call(NetworkNode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [NetworkNode].
  Future<NetworkNode> deleteRow(
    _is.DatabaseSession session,
    NetworkNode row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NetworkNode>(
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
  Future<List<NetworkNode>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NetworkNodeTable> where,
    _is.OrderByBuilder<NetworkNodeTable>? orderBy,
    _is.OrderByListBuilder<NetworkNodeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<NetworkNode>(
      where: where(NetworkNode.t),
      orderBy: orderBy?.call(NetworkNode.t),
      orderByList: orderByList?.call(NetworkNode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NetworkNodeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<NetworkNode>(
      where: where?.call(NetworkNode.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [NetworkNode] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NetworkNodeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<NetworkNode>(
      where: where(NetworkNode.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
