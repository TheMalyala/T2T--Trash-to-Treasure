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

/// Consumer or recycler posted material procurement requirement.
abstract class MaterialRequirement
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MaterialRequirement._({
    this.id,
    required this.requesterId,
    required this.categoryId,
    required this.title,
    required this.description,
    required this.requiredQuantityKg,
    double? fulfilledQuantityKg,
    required this.maxPricePerKg,
    String? preferredGrade,
    required this.deliveryLocation,
    this.neededBy,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : fulfilledQuantityKg = fulfilledQuantityKg ?? 0.0,
       preferredGrade = preferredGrade ?? 'Sorted',
       status = status ?? 'open';

  factory MaterialRequirement({
    int? id,
    required int requesterId,
    required int categoryId,
    required String title,
    required String description,
    required double requiredQuantityKg,
    double? fulfilledQuantityKg,
    required double maxPricePerKg,
    String? preferredGrade,
    required String deliveryLocation,
    DateTime? neededBy,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _MaterialRequirementImpl;

  factory MaterialRequirement.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialRequirement(
      id: jsonSerialization['id'] as int?,
      requesterId: jsonSerialization['requesterId'] as int,
      categoryId: jsonSerialization['categoryId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      requiredQuantityKg: (jsonSerialization['requiredQuantityKg'] as num)
          .toDouble(),
      fulfilledQuantityKg: (jsonSerialization['fulfilledQuantityKg'] as num?)
          ?.toDouble(),
      maxPricePerKg: (jsonSerialization['maxPricePerKg'] as num).toDouble(),
      preferredGrade: jsonSerialization['preferredGrade'] as String?,
      deliveryLocation: jsonSerialization['deliveryLocation'] as String,
      neededBy: jsonSerialization['neededBy'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['neededBy']),
      status: jsonSerialization['status'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = MaterialRequirementTable();

  static const db = MaterialRequirementRepository._();

  @override
  int? id;

  int requesterId;

  int categoryId;

  String title;

  String description;

  double requiredQuantityKg;

  double fulfilledQuantityKg;

  double maxPricePerKg;

  String preferredGrade;

  String deliveryLocation;

  DateTime? neededBy;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MaterialRequirement]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MaterialRequirement copyWith({
    int? id,
    int? requesterId,
    int? categoryId,
    String? title,
    String? description,
    double? requiredQuantityKg,
    double? fulfilledQuantityKg,
    double? maxPricePerKg,
    String? preferredGrade,
    String? deliveryLocation,
    DateTime? neededBy = const _is.$UndefinedDateTime(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialRequirement',
      if (id != null) 'id': id,
      'requesterId': requesterId,
      'categoryId': categoryId,
      'title': title,
      'description': description,
      'requiredQuantityKg': requiredQuantityKg,
      'fulfilledQuantityKg': fulfilledQuantityKg,
      'maxPricePerKg': maxPricePerKg,
      'preferredGrade': preferredGrade,
      'deliveryLocation': deliveryLocation,
      if (neededBy != null) 'neededBy': neededBy?.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialRequirement',
      if (id != null) 'id': id,
      'requesterId': requesterId,
      'categoryId': categoryId,
      'title': title,
      'description': description,
      'requiredQuantityKg': requiredQuantityKg,
      'fulfilledQuantityKg': fulfilledQuantityKg,
      'maxPricePerKg': maxPricePerKg,
      'preferredGrade': preferredGrade,
      'deliveryLocation': deliveryLocation,
      if (neededBy != null) 'neededBy': neededBy?.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static MaterialRequirementInclude include() {
    return MaterialRequirementInclude._();
  }

  static MaterialRequirementIncludeList includeList({
    _is.WhereExpressionBuilder<MaterialRequirementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialRequirementTable>? orderBy,
    _is.OrderByListBuilder<MaterialRequirementTable>? orderByList,
    MaterialRequirementInclude? include,
  }) {
    return MaterialRequirementIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialRequirement.t),
      orderByList: orderByList?.call(MaterialRequirement.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialRequirementImpl extends MaterialRequirement {
  _MaterialRequirementImpl({
    int? id,
    required int requesterId,
    required int categoryId,
    required String title,
    required String description,
    required double requiredQuantityKg,
    double? fulfilledQuantityKg,
    required double maxPricePerKg,
    String? preferredGrade,
    required String deliveryLocation,
    DateTime? neededBy,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         requesterId: requesterId,
         categoryId: categoryId,
         title: title,
         description: description,
         requiredQuantityKg: requiredQuantityKg,
         fulfilledQuantityKg: fulfilledQuantityKg,
         maxPricePerKg: maxPricePerKg,
         preferredGrade: preferredGrade,
         deliveryLocation: deliveryLocation,
         neededBy: neededBy,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [MaterialRequirement]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MaterialRequirement copyWith({
    Object? id = _Undefined,
    int? requesterId,
    int? categoryId,
    String? title,
    String? description,
    double? requiredQuantityKg,
    double? fulfilledQuantityKg,
    double? maxPricePerKg,
    String? preferredGrade,
    String? deliveryLocation,
    DateTime? neededBy = const _is.$UndefinedDateTime(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MaterialRequirement(
      id: id is int? ? id : this.id,
      requesterId: requesterId ?? this.requesterId,
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      description: description ?? this.description,
      requiredQuantityKg: requiredQuantityKg ?? this.requiredQuantityKg,
      fulfilledQuantityKg: fulfilledQuantityKg ?? this.fulfilledQuantityKg,
      maxPricePerKg: maxPricePerKg ?? this.maxPricePerKg,
      preferredGrade: preferredGrade ?? this.preferredGrade,
      deliveryLocation: deliveryLocation ?? this.deliveryLocation,
      neededBy: neededBy is _is.UndefinedSentinel ? this.neededBy : neededBy,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class MaterialRequirementUpdateTable
    extends _is.UpdateTable<MaterialRequirementTable> {
  MaterialRequirementUpdateTable(super.table);

  _is.ColumnValue<int, int> requesterId(int value) => _is.ColumnValue(
    table.requesterId,
    value,
  );

  _is.ColumnValue<int, int> categoryId(int value) => _is.ColumnValue(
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

  _is.ColumnValue<double, double> requiredQuantityKg(double value) =>
      _is.ColumnValue(
        table.requiredQuantityKg,
        value,
      );

  _is.ColumnValue<double, double> fulfilledQuantityKg(double value) =>
      _is.ColumnValue(
        table.fulfilledQuantityKg,
        value,
      );

  _is.ColumnValue<double, double> maxPricePerKg(double value) =>
      _is.ColumnValue(
        table.maxPricePerKg,
        value,
      );

  _is.ColumnValue<String, String> preferredGrade(String value) =>
      _is.ColumnValue(
        table.preferredGrade,
        value,
      );

  _is.ColumnValue<String, String> deliveryLocation(String value) =>
      _is.ColumnValue(
        table.deliveryLocation,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> neededBy(DateTime? value) =>
      _is.ColumnValue(
        table.neededBy,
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

class MaterialRequirementTable extends _is.Table<int?> {
  MaterialRequirementTable({super.tableRelation})
    : super(tableName: 'material_requirements') {
    updateTable = MaterialRequirementUpdateTable(this);
    requesterId = _is.ColumnInt(
      'requesterId',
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
    requiredQuantityKg = _is.ColumnDouble(
      'requiredQuantityKg',
      this,
    );
    fulfilledQuantityKg = _is.ColumnDouble(
      'fulfilledQuantityKg',
      this,
      hasDefault: true,
    );
    maxPricePerKg = _is.ColumnDouble(
      'maxPricePerKg',
      this,
    );
    preferredGrade = _is.ColumnString(
      'preferredGrade',
      this,
      hasDefault: true,
    );
    deliveryLocation = _is.ColumnString(
      'deliveryLocation',
      this,
    );
    neededBy = _is.ColumnDateTime(
      'neededBy',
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

  late final MaterialRequirementUpdateTable updateTable;

  late final _is.ColumnInt requesterId;

  late final _is.ColumnInt categoryId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnDouble requiredQuantityKg;

  late final _is.ColumnDouble fulfilledQuantityKg;

  late final _is.ColumnDouble maxPricePerKg;

  late final _is.ColumnString preferredGrade;

  late final _is.ColumnString deliveryLocation;

  late final _is.ColumnDateTime neededBy;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    requesterId,
    categoryId,
    title,
    description,
    requiredQuantityKg,
    fulfilledQuantityKg,
    maxPricePerKg,
    preferredGrade,
    deliveryLocation,
    neededBy,
    status,
    createdAt,
    updatedAt,
  ];
}

class MaterialRequirementInclude extends _is.IncludeObject {
  MaterialRequirementInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MaterialRequirement.t;
}

class MaterialRequirementIncludeList extends _is.IncludeList {
  MaterialRequirementIncludeList._({
    _is.WhereExpressionBuilder<MaterialRequirementTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MaterialRequirement.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MaterialRequirement.t;
}

class MaterialRequirementRepository {
  const MaterialRequirementRepository._();

  /// Returns a list of [MaterialRequirement]s matching the given query parameters.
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
  Future<List<MaterialRequirement>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialRequirementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialRequirementTable>? orderBy,
    _is.OrderByListBuilder<MaterialRequirementTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MaterialRequirement>(
      where: where?.call(MaterialRequirement.t),
      orderBy: orderBy?.call(MaterialRequirement.t),
      orderByList: orderByList?.call(MaterialRequirement.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MaterialRequirement]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MaterialRequirement.t`.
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
  _ida.Stream<List<MaterialRequirement>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialRequirementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialRequirementTable>? orderBy,
    _is.OrderByListBuilder<MaterialRequirementTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MaterialRequirement>(
      where: where?.call(MaterialRequirement.t),
      orderBy: orderBy?.call(MaterialRequirement.t),
      orderByList: orderByList?.call(MaterialRequirement.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MaterialRequirement] matching the given query parameters.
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
  Future<MaterialRequirement?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialRequirementTable>? where,
    int? offset,
    _is.OrderByBuilder<MaterialRequirementTable>? orderBy,
    _is.OrderByListBuilder<MaterialRequirementTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MaterialRequirement>(
      where: where?.call(MaterialRequirement.t),
      orderBy: orderBy?.call(MaterialRequirement.t),
      orderByList: orderByList?.call(MaterialRequirement.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MaterialRequirement] by its [id] or null if no such row exists.
  Future<MaterialRequirement?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MaterialRequirement>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MaterialRequirement]s in the list and returns the inserted rows.
  ///
  /// The returned [MaterialRequirement]s will have their `id` fields set.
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
  Future<List<MaterialRequirement>> insert(
    _is.DatabaseSession session,
    List<MaterialRequirement> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MaterialRequirement>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MaterialRequirement] and returns the inserted row.
  ///
  /// The returned [MaterialRequirement] will have its `id` field set.
  Future<MaterialRequirement> insertRow(
    _is.DatabaseSession session,
    MaterialRequirement row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MaterialRequirement>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MaterialRequirement]s in the list and returns the resulting rows.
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
  /// The returned [MaterialRequirement]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialRequirement>> upsert(
    _is.DatabaseSession session,
    List<MaterialRequirement> rows, {
    required _is.ColumnSelections<MaterialRequirementTable> conflictColumns,
    _is.ColumnSelections<MaterialRequirementTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialRequirementTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MaterialRequirement>(
      rows,
      conflictColumns: conflictColumns(MaterialRequirement.t),
      updateColumns: updateColumns?.call(MaterialRequirement.t),
      updateWhere: updateWhere?.call(MaterialRequirement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MaterialRequirement] and returns the resulting row.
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
  /// The returned [MaterialRequirement] will have its `id` field set.
  Future<MaterialRequirement?> upsertRow(
    _is.DatabaseSession session,
    MaterialRequirement row, {
    required _is.ColumnSelections<MaterialRequirementTable> conflictColumns,
    _is.ColumnSelections<MaterialRequirementTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialRequirementTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MaterialRequirement>(
      row,
      conflictColumns: conflictColumns(MaterialRequirement.t),
      updateColumns: updateColumns?.call(MaterialRequirement.t),
      updateWhere: updateWhere?.call(MaterialRequirement.t),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialRequirement]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialRequirement>> update(
    _is.DatabaseSession session,
    List<MaterialRequirement> rows, {
    _is.ColumnSelections<MaterialRequirementTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MaterialRequirement>(
      rows,
      columns: columns?.call(MaterialRequirement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MaterialRequirement]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MaterialRequirement> updateRow(
    _is.DatabaseSession session,
    MaterialRequirement row, {
    _is.ColumnSelections<MaterialRequirementTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MaterialRequirement>(
      row,
      columns: columns?.call(MaterialRequirement.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MaterialRequirement] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MaterialRequirement?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MaterialRequirementUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MaterialRequirement>(
      id,
      columnValues: columnValues(MaterialRequirement.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialRequirement]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialRequirement>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MaterialRequirementUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<MaterialRequirementTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialRequirementTable>? orderBy,
    _is.OrderByListBuilder<MaterialRequirementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MaterialRequirement>(
      columnValues: columnValues(MaterialRequirement.t.updateTable),
      where: where(MaterialRequirement.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialRequirement.t),
      orderByList: orderByList?.call(MaterialRequirement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MaterialRequirement]s in the list and returns the deleted rows.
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
  Future<List<MaterialRequirement>> delete(
    _is.DatabaseSession session,
    List<MaterialRequirement> rows, {
    _is.OrderByBuilder<MaterialRequirementTable>? orderBy,
    _is.OrderByListBuilder<MaterialRequirementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MaterialRequirement>(
      rows,
      orderBy: orderBy?.call(MaterialRequirement.t),
      orderByList: orderByList?.call(MaterialRequirement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MaterialRequirement].
  Future<MaterialRequirement> deleteRow(
    _is.DatabaseSession session,
    MaterialRequirement row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MaterialRequirement>(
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
  Future<List<MaterialRequirement>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialRequirementTable> where,
    _is.OrderByBuilder<MaterialRequirementTable>? orderBy,
    _is.OrderByListBuilder<MaterialRequirementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MaterialRequirement>(
      where: where(MaterialRequirement.t),
      orderBy: orderBy?.call(MaterialRequirement.t),
      orderByList: orderByList?.call(MaterialRequirement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialRequirementTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MaterialRequirement>(
      where: where?.call(MaterialRequirement.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MaterialRequirement] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialRequirementTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MaterialRequirement>(
      where: where(MaterialRequirement.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
