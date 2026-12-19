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

/// Reusable tool, packaging, pallet, or equipment listing available for rent.
abstract class RentalListing
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RentalListing._({
    this.id,
    required this.ownerId,
    this.categoryId,
    required this.title,
    required this.description,
    required this.assetType,
    required this.dailyRate,
    double? depositAmount,
    int? availableUnits,
    required this.location,
    String? condition,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : depositAmount = depositAmount ?? 0.0,
       availableUnits = availableUnits ?? 1,
       condition = condition ?? 'good',
       status = status ?? 'available';

  factory RentalListing({
    int? id,
    required int ownerId,
    int? categoryId,
    required String title,
    required String description,
    required String assetType,
    required double dailyRate,
    double? depositAmount,
    int? availableUnits,
    required String location,
    String? condition,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _RentalListingImpl;

  factory RentalListing.fromJson(Map<String, dynamic> jsonSerialization) {
    return RentalListing(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as int,
      categoryId: jsonSerialization['categoryId'] as int?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      assetType: jsonSerialization['assetType'] as String,
      dailyRate: (jsonSerialization['dailyRate'] as num).toDouble(),
      depositAmount: (jsonSerialization['depositAmount'] as num?)?.toDouble(),
      availableUnits: jsonSerialization['availableUnits'] as int?,
      location: jsonSerialization['location'] as String,
      condition: jsonSerialization['condition'] as String?,
      status: jsonSerialization['status'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = RentalListingTable();

  static const db = RentalListingRepository._();

  @override
  int? id;

  int ownerId;

  int? categoryId;

  String title;

  String description;

  String assetType;

  double dailyRate;

  double depositAmount;

  int availableUnits;

  String location;

  String condition;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RentalListing]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RentalListing copyWith({
    int? id,
    int? ownerId,
    int? categoryId,
    String? title,
    String? description,
    String? assetType,
    double? dailyRate,
    double? depositAmount,
    int? availableUnits,
    String? location,
    String? condition,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RentalListing',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      if (categoryId != null) 'categoryId': categoryId,
      'title': title,
      'description': description,
      'assetType': assetType,
      'dailyRate': dailyRate,
      'depositAmount': depositAmount,
      'availableUnits': availableUnits,
      'location': location,
      'condition': condition,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RentalListing',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      if (categoryId != null) 'categoryId': categoryId,
      'title': title,
      'description': description,
      'assetType': assetType,
      'dailyRate': dailyRate,
      'depositAmount': depositAmount,
      'availableUnits': availableUnits,
      'location': location,
      'condition': condition,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RentalListingInclude include() {
    return RentalListingInclude._();
  }

  static RentalListingIncludeList includeList({
    _is.WhereExpressionBuilder<RentalListingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RentalListingTable>? orderBy,
    _is.OrderByListBuilder<RentalListingTable>? orderByList,
    RentalListingInclude? include,
  }) {
    return RentalListingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RentalListing.t),
      orderByList: orderByList?.call(RentalListing.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RentalListingImpl extends RentalListing {
  _RentalListingImpl({
    int? id,
    required int ownerId,
    int? categoryId,
    required String title,
    required String description,
    required String assetType,
    required double dailyRate,
    double? depositAmount,
    int? availableUnits,
    required String location,
    String? condition,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         categoryId: categoryId,
         title: title,
         description: description,
         assetType: assetType,
         dailyRate: dailyRate,
         depositAmount: depositAmount,
         availableUnits: availableUnits,
         location: location,
         condition: condition,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RentalListing]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RentalListing copyWith({
    Object? id = _Undefined,
    int? ownerId,
    Object? categoryId = _Undefined,
    String? title,
    String? description,
    String? assetType,
    double? dailyRate,
    double? depositAmount,
    int? availableUnits,
    String? location,
    String? condition,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RentalListing(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      categoryId: categoryId is int? ? categoryId : this.categoryId,
      title: title ?? this.title,
      description: description ?? this.description,
      assetType: assetType ?? this.assetType,
      dailyRate: dailyRate ?? this.dailyRate,
      depositAmount: depositAmount ?? this.depositAmount,
      availableUnits: availableUnits ?? this.availableUnits,
      location: location ?? this.location,
      condition: condition ?? this.condition,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RentalListingUpdateTable extends _is.UpdateTable<RentalListingTable> {
  RentalListingUpdateTable(super.table);

  _is.ColumnValue<int, int> ownerId(int value) => _is.ColumnValue(
    table.ownerId,
    value,
  );

  _is.ColumnValue<int, int> categoryId(int? value) => _is.ColumnValue(
    table.categoryId,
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

  _is.ColumnValue<String, String> assetType(String value) => _is.ColumnValue(
    table.assetType,
    value,
  );

  _is.ColumnValue<double, double> dailyRate(double value) => _is.ColumnValue(
    table.dailyRate,
    value,
  );

  _is.ColumnValue<double, double> depositAmount(double value) =>
      _is.ColumnValue(
        table.depositAmount,
        value,
      );

  _is.ColumnValue<int, int> availableUnits(int value) => _is.ColumnValue(
    table.availableUnits,
    value,
  );

  _is.ColumnValue<String, String> location(String value) => _is.ColumnValue(
    table.location,
    value,
  );

  _is.ColumnValue<String, String> condition(String value) => _is.ColumnValue(
    table.condition,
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

class RentalListingTable extends _is.Table<int?> {
  RentalListingTable({super.tableRelation})
    : super(tableName: 'rental_listings') {
    updateTable = RentalListingUpdateTable(this);
    ownerId = _is.ColumnInt(
      'ownerId',
      this,
    );
    categoryId = _is.ColumnInt(
      'categoryId',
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
    assetType = _is.ColumnString(
      'assetType',
      this,
    );
    dailyRate = _is.ColumnDouble(
      'dailyRate',
      this,
    );
    depositAmount = _is.ColumnDouble(
      'depositAmount',
      this,
      hasDefault: true,
    );
    availableUnits = _is.ColumnInt(
      'availableUnits',
      this,
      hasDefault: true,
    );
    location = _is.ColumnString(
      'location',
      this,
    );
    condition = _is.ColumnString(
      'condition',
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

  late final RentalListingUpdateTable updateTable;

  late final _is.ColumnInt ownerId;

  late final _is.ColumnInt categoryId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString assetType;

  late final _is.ColumnDouble dailyRate;

  late final _is.ColumnDouble depositAmount;

  late final _is.ColumnInt availableUnits;

  late final _is.ColumnString location;

  late final _is.ColumnString condition;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    ownerId,
    categoryId,
    title,
    description,
    assetType,
    dailyRate,
    depositAmount,
    availableUnits,
    location,
    condition,
    status,
    createdAt,
    updatedAt,
  ];
}

class RentalListingInclude extends _is.IncludeObject {
  RentalListingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RentalListing.t;
}

class RentalListingIncludeList extends _is.IncludeList {
  RentalListingIncludeList._({
    _is.WhereExpressionBuilder<RentalListingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RentalListing.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RentalListing.t;
}

class RentalListingRepository {
  const RentalListingRepository._();

  /// Returns a list of [RentalListing]s matching the given query parameters.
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
  Future<List<RentalListing>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RentalListingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RentalListingTable>? orderBy,
    _is.OrderByListBuilder<RentalListingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RentalListing>(
      where: where?.call(RentalListing.t),
      orderBy: orderBy?.call(RentalListing.t),
      orderByList: orderByList?.call(RentalListing.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RentalListing]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RentalListing.t`.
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
  _ida.Stream<List<RentalListing>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RentalListingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RentalListingTable>? orderBy,
    _is.OrderByListBuilder<RentalListingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RentalListing>(
      where: where?.call(RentalListing.t),
      orderBy: orderBy?.call(RentalListing.t),
      orderByList: orderByList?.call(RentalListing.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RentalListing] matching the given query parameters.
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
  Future<RentalListing?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RentalListingTable>? where,
    int? offset,
    _is.OrderByBuilder<RentalListingTable>? orderBy,
    _is.OrderByListBuilder<RentalListingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RentalListing>(
      where: where?.call(RentalListing.t),
      orderBy: orderBy?.call(RentalListing.t),
      orderByList: orderByList?.call(RentalListing.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RentalListing] by its [id] or null if no such row exists.
  Future<RentalListing?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RentalListing>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RentalListing]s in the list and returns the inserted rows.
  ///
  /// The returned [RentalListing]s will have their `id` fields set.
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
  Future<List<RentalListing>> insert(
    _is.DatabaseSession session,
    List<RentalListing> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RentalListing>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RentalListing] and returns the inserted row.
  ///
  /// The returned [RentalListing] will have its `id` field set.
  Future<RentalListing> insertRow(
    _is.DatabaseSession session,
    RentalListing row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RentalListing>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RentalListing]s in the list and returns the resulting rows.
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
  /// The returned [RentalListing]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RentalListing>> upsert(
    _is.DatabaseSession session,
    List<RentalListing> rows, {
    required _is.ColumnSelections<RentalListingTable> conflictColumns,
    _is.ColumnSelections<RentalListingTable>? updateColumns,
    _is.WhereExpressionBuilder<RentalListingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RentalListing>(
      rows,
      conflictColumns: conflictColumns(RentalListing.t),
      updateColumns: updateColumns?.call(RentalListing.t),
      updateWhere: updateWhere?.call(RentalListing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RentalListing] and returns the resulting row.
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
  /// The returned [RentalListing] will have its `id` field set.
  Future<RentalListing?> upsertRow(
    _is.DatabaseSession session,
    RentalListing row, {
    required _is.ColumnSelections<RentalListingTable> conflictColumns,
    _is.ColumnSelections<RentalListingTable>? updateColumns,
    _is.WhereExpressionBuilder<RentalListingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RentalListing>(
      row,
      conflictColumns: conflictColumns(RentalListing.t),
      updateColumns: updateColumns?.call(RentalListing.t),
      updateWhere: updateWhere?.call(RentalListing.t),
      transaction: transaction,
    );
  }

  /// Updates all [RentalListing]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RentalListing>> update(
    _is.DatabaseSession session,
    List<RentalListing> rows, {
    _is.ColumnSelections<RentalListingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RentalListing>(
      rows,
      columns: columns?.call(RentalListing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RentalListing]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RentalListing> updateRow(
    _is.DatabaseSession session,
    RentalListing row, {
    _is.ColumnSelections<RentalListingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RentalListing>(
      row,
      columns: columns?.call(RentalListing.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RentalListing] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RentalListing?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RentalListingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RentalListing>(
      id,
      columnValues: columnValues(RentalListing.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RentalListing]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RentalListing>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RentalListingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RentalListingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RentalListingTable>? orderBy,
    _is.OrderByListBuilder<RentalListingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RentalListing>(
      columnValues: columnValues(RentalListing.t.updateTable),
      where: where(RentalListing.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RentalListing.t),
      orderByList: orderByList?.call(RentalListing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RentalListing]s in the list and returns the deleted rows.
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
  Future<List<RentalListing>> delete(
    _is.DatabaseSession session,
    List<RentalListing> rows, {
    _is.OrderByBuilder<RentalListingTable>? orderBy,
    _is.OrderByListBuilder<RentalListingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RentalListing>(
      rows,
      orderBy: orderBy?.call(RentalListing.t),
      orderByList: orderByList?.call(RentalListing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RentalListing].
  Future<RentalListing> deleteRow(
    _is.DatabaseSession session,
    RentalListing row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RentalListing>(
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
  Future<List<RentalListing>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RentalListingTable> where,
    _is.OrderByBuilder<RentalListingTable>? orderBy,
    _is.OrderByListBuilder<RentalListingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RentalListing>(
      where: where(RentalListing.t),
      orderBy: orderBy?.call(RentalListing.t),
      orderByList: orderByList?.call(RentalListing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RentalListingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RentalListing>(
      where: where?.call(RentalListing.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RentalListing] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RentalListingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RentalListing>(
      where: where(RentalListing.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
