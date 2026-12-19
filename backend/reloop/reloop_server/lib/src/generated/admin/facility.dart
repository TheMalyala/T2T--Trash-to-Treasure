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

/// Verified recycling, sorting, or micro-hub facility managed by admins.
abstract class Facility
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Facility._({
    this.id,
    required this.code,
    required this.name,
    required this.facilityType,
    required this.zone,
    required this.address,
    required this.acceptedCategoriesJson,
    required this.dailyCapacityKg,
    double? currentLoadKg,
    bool? isCertified,
    this.certifications,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : currentLoadKg = currentLoadKg ?? 0.0,
       isCertified = isCertified ?? true,
       status = status ?? 'active';

  factory Facility({
    int? id,
    required String code,
    required String name,
    required String facilityType,
    required String zone,
    required String address,
    required String acceptedCategoriesJson,
    required double dailyCapacityKg,
    double? currentLoadKg,
    bool? isCertified,
    String? certifications,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _FacilityImpl;

  factory Facility.fromJson(Map<String, dynamic> jsonSerialization) {
    return Facility(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      facilityType: jsonSerialization['facilityType'] as String,
      zone: jsonSerialization['zone'] as String,
      address: jsonSerialization['address'] as String,
      acceptedCategoriesJson:
          jsonSerialization['acceptedCategoriesJson'] as String,
      dailyCapacityKg: (jsonSerialization['dailyCapacityKg'] as num).toDouble(),
      currentLoadKg: (jsonSerialization['currentLoadKg'] as num?)?.toDouble(),
      isCertified: jsonSerialization['isCertified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isCertified']),
      certifications: jsonSerialization['certifications'] as String?,
      status: jsonSerialization['status'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = FacilityTable();

  static const db = FacilityRepository._();

  @override
  int? id;

  String code;

  String name;

  String facilityType;

  String zone;

  String address;

  String acceptedCategoriesJson;

  double dailyCapacityKg;

  double currentLoadKg;

  bool isCertified;

  String? certifications;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Facility]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Facility copyWith({
    int? id,
    String? code,
    String? name,
    String? facilityType,
    String? zone,
    String? address,
    String? acceptedCategoriesJson,
    double? dailyCapacityKg,
    double? currentLoadKg,
    bool? isCertified,
    String? certifications,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Facility',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'facilityType': facilityType,
      'zone': zone,
      'address': address,
      'acceptedCategoriesJson': acceptedCategoriesJson,
      'dailyCapacityKg': dailyCapacityKg,
      'currentLoadKg': currentLoadKg,
      'isCertified': isCertified,
      if (certifications != null) 'certifications': certifications,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Facility',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'facilityType': facilityType,
      'zone': zone,
      'address': address,
      'acceptedCategoriesJson': acceptedCategoriesJson,
      'dailyCapacityKg': dailyCapacityKg,
      'currentLoadKg': currentLoadKg,
      'isCertified': isCertified,
      if (certifications != null) 'certifications': certifications,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static FacilityInclude include() {
    return FacilityInclude._();
  }

  static FacilityIncludeList includeList({
    _is.WhereExpressionBuilder<FacilityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FacilityTable>? orderBy,
    _is.OrderByListBuilder<FacilityTable>? orderByList,
    FacilityInclude? include,
  }) {
    return FacilityIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Facility.t),
      orderByList: orderByList?.call(Facility.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FacilityImpl extends Facility {
  _FacilityImpl({
    int? id,
    required String code,
    required String name,
    required String facilityType,
    required String zone,
    required String address,
    required String acceptedCategoriesJson,
    required double dailyCapacityKg,
    double? currentLoadKg,
    bool? isCertified,
    String? certifications,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         code: code,
         name: name,
         facilityType: facilityType,
         zone: zone,
         address: address,
         acceptedCategoriesJson: acceptedCategoriesJson,
         dailyCapacityKg: dailyCapacityKg,
         currentLoadKg: currentLoadKg,
         isCertified: isCertified,
         certifications: certifications,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Facility]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Facility copyWith({
    Object? id = _Undefined,
    String? code,
    String? name,
    String? facilityType,
    String? zone,
    String? address,
    String? acceptedCategoriesJson,
    double? dailyCapacityKg,
    double? currentLoadKg,
    bool? isCertified,
    Object? certifications = _Undefined,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Facility(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      facilityType: facilityType ?? this.facilityType,
      zone: zone ?? this.zone,
      address: address ?? this.address,
      acceptedCategoriesJson:
          acceptedCategoriesJson ?? this.acceptedCategoriesJson,
      dailyCapacityKg: dailyCapacityKg ?? this.dailyCapacityKg,
      currentLoadKg: currentLoadKg ?? this.currentLoadKg,
      isCertified: isCertified ?? this.isCertified,
      certifications: certifications is String?
          ? certifications
          : this.certifications,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class FacilityUpdateTable extends _is.UpdateTable<FacilityTable> {
  FacilityUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> facilityType(String value) => _is.ColumnValue(
    table.facilityType,
    value,
  );

  _is.ColumnValue<String, String> zone(String value) => _is.ColumnValue(
    table.zone,
    value,
  );

  _is.ColumnValue<String, String> address(String value) => _is.ColumnValue(
    table.address,
    value,
  );

  _is.ColumnValue<String, String> acceptedCategoriesJson(String value) =>
      _is.ColumnValue(
        table.acceptedCategoriesJson,
        value,
      );

  _is.ColumnValue<double, double> dailyCapacityKg(double value) =>
      _is.ColumnValue(
        table.dailyCapacityKg,
        value,
      );

  _is.ColumnValue<double, double> currentLoadKg(double value) =>
      _is.ColumnValue(
        table.currentLoadKg,
        value,
      );

  _is.ColumnValue<bool, bool> isCertified(bool value) => _is.ColumnValue(
    table.isCertified,
    value,
  );

  _is.ColumnValue<String, String> certifications(String? value) =>
      _is.ColumnValue(
        table.certifications,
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

class FacilityTable extends _is.Table<int?> {
  FacilityTable({super.tableRelation}) : super(tableName: 'facilities') {
    updateTable = FacilityUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    facilityType = _is.ColumnString(
      'facilityType',
      this,
    );
    zone = _is.ColumnString(
      'zone',
      this,
    );
    address = _is.ColumnString(
      'address',
      this,
    );
    acceptedCategoriesJson = _is.ColumnString(
      'acceptedCategoriesJson',
      this,
    );
    dailyCapacityKg = _is.ColumnDouble(
      'dailyCapacityKg',
      this,
    );
    currentLoadKg = _is.ColumnDouble(
      'currentLoadKg',
      this,
      hasDefault: true,
    );
    isCertified = _is.ColumnBool(
      'isCertified',
      this,
      hasDefault: true,
    );
    certifications = _is.ColumnString(
      'certifications',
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

  late final FacilityUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnString name;

  late final _is.ColumnString facilityType;

  late final _is.ColumnString zone;

  late final _is.ColumnString address;

  late final _is.ColumnString acceptedCategoriesJson;

  late final _is.ColumnDouble dailyCapacityKg;

  late final _is.ColumnDouble currentLoadKg;

  late final _is.ColumnBool isCertified;

  late final _is.ColumnString certifications;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    name,
    facilityType,
    zone,
    address,
    acceptedCategoriesJson,
    dailyCapacityKg,
    currentLoadKg,
    isCertified,
    certifications,
    status,
    createdAt,
    updatedAt,
  ];
}

class FacilityInclude extends _is.IncludeObject {
  FacilityInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Facility.t;
}

class FacilityIncludeList extends _is.IncludeList {
  FacilityIncludeList._({
    _is.WhereExpressionBuilder<FacilityTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Facility.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Facility.t;
}

class FacilityRepository {
  const FacilityRepository._();

  /// Returns a list of [Facility]s matching the given query parameters.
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
  Future<List<Facility>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FacilityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FacilityTable>? orderBy,
    _is.OrderByListBuilder<FacilityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Facility>(
      where: where?.call(Facility.t),
      orderBy: orderBy?.call(Facility.t),
      orderByList: orderByList?.call(Facility.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Facility]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Facility.t`.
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
  _ida.Stream<List<Facility>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FacilityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FacilityTable>? orderBy,
    _is.OrderByListBuilder<FacilityTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Facility>(
      where: where?.call(Facility.t),
      orderBy: orderBy?.call(Facility.t),
      orderByList: orderByList?.call(Facility.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Facility] matching the given query parameters.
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
  Future<Facility?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FacilityTable>? where,
    int? offset,
    _is.OrderByBuilder<FacilityTable>? orderBy,
    _is.OrderByListBuilder<FacilityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Facility>(
      where: where?.call(Facility.t),
      orderBy: orderBy?.call(Facility.t),
      orderByList: orderByList?.call(Facility.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Facility] by its [id] or null if no such row exists.
  Future<Facility?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Facility>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Facility]s in the list and returns the inserted rows.
  ///
  /// The returned [Facility]s will have their `id` fields set.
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
  Future<List<Facility>> insert(
    _is.DatabaseSession session,
    List<Facility> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Facility>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Facility] and returns the inserted row.
  ///
  /// The returned [Facility] will have its `id` field set.
  Future<Facility> insertRow(
    _is.DatabaseSession session,
    Facility row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Facility>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Facility]s in the list and returns the resulting rows.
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
  /// The returned [Facility]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Facility>> upsert(
    _is.DatabaseSession session,
    List<Facility> rows, {
    required _is.ColumnSelections<FacilityTable> conflictColumns,
    _is.ColumnSelections<FacilityTable>? updateColumns,
    _is.WhereExpressionBuilder<FacilityTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Facility>(
      rows,
      conflictColumns: conflictColumns(Facility.t),
      updateColumns: updateColumns?.call(Facility.t),
      updateWhere: updateWhere?.call(Facility.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Facility] and returns the resulting row.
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
  /// The returned [Facility] will have its `id` field set.
  Future<Facility?> upsertRow(
    _is.DatabaseSession session,
    Facility row, {
    required _is.ColumnSelections<FacilityTable> conflictColumns,
    _is.ColumnSelections<FacilityTable>? updateColumns,
    _is.WhereExpressionBuilder<FacilityTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Facility>(
      row,
      conflictColumns: conflictColumns(Facility.t),
      updateColumns: updateColumns?.call(Facility.t),
      updateWhere: updateWhere?.call(Facility.t),
      transaction: transaction,
    );
  }

  /// Updates all [Facility]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Facility>> update(
    _is.DatabaseSession session,
    List<Facility> rows, {
    _is.ColumnSelections<FacilityTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Facility>(
      rows,
      columns: columns?.call(Facility.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Facility]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Facility> updateRow(
    _is.DatabaseSession session,
    Facility row, {
    _is.ColumnSelections<FacilityTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Facility>(
      row,
      columns: columns?.call(Facility.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Facility] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Facility?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FacilityUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Facility>(
      id,
      columnValues: columnValues(Facility.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Facility]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Facility>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FacilityUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<FacilityTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FacilityTable>? orderBy,
    _is.OrderByListBuilder<FacilityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Facility>(
      columnValues: columnValues(Facility.t.updateTable),
      where: where(Facility.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Facility.t),
      orderByList: orderByList?.call(Facility.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Facility]s in the list and returns the deleted rows.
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
  Future<List<Facility>> delete(
    _is.DatabaseSession session,
    List<Facility> rows, {
    _is.OrderByBuilder<FacilityTable>? orderBy,
    _is.OrderByListBuilder<FacilityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Facility>(
      rows,
      orderBy: orderBy?.call(Facility.t),
      orderByList: orderByList?.call(Facility.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Facility].
  Future<Facility> deleteRow(
    _is.DatabaseSession session,
    Facility row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Facility>(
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
  Future<List<Facility>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FacilityTable> where,
    _is.OrderByBuilder<FacilityTable>? orderBy,
    _is.OrderByListBuilder<FacilityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Facility>(
      where: where(Facility.t),
      orderBy: orderBy?.call(Facility.t),
      orderByList: orderByList?.call(Facility.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FacilityTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Facility>(
      where: where?.call(Facility.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Facility] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FacilityTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Facility>(
      where: where(Facility.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
