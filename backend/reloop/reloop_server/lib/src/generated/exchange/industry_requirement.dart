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

/// Feedstock or surplus requirement posted by an industrial organization.
abstract class IndustryRequirement
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  IndustryRequirement._({
    this.id,
    required this.industryId,
    required this.organizationUserId,
    required this.categoryId,
    required this.title,
    required this.specification,
    required this.quantityKg,
    required this.maxPricePerKg,
    String? frequency,
    required this.location,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : frequency = frequency ?? 'one_time',
       status = status ?? 'open';

  factory IndustryRequirement({
    int? id,
    required int industryId,
    required int organizationUserId,
    required int categoryId,
    required String title,
    required String specification,
    required double quantityKg,
    required double maxPricePerKg,
    String? frequency,
    required String location,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _IndustryRequirementImpl;

  factory IndustryRequirement.fromJson(Map<String, dynamic> jsonSerialization) {
    return IndustryRequirement(
      id: jsonSerialization['id'] as int?,
      industryId: jsonSerialization['industryId'] as int,
      organizationUserId: jsonSerialization['organizationUserId'] as int,
      categoryId: jsonSerialization['categoryId'] as int,
      title: jsonSerialization['title'] as String,
      specification: jsonSerialization['specification'] as String,
      quantityKg: (jsonSerialization['quantityKg'] as num).toDouble(),
      maxPricePerKg: (jsonSerialization['maxPricePerKg'] as num).toDouble(),
      frequency: jsonSerialization['frequency'] as String?,
      location: jsonSerialization['location'] as String,
      status: jsonSerialization['status'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = IndustryRequirementTable();

  static const db = IndustryRequirementRepository._();

  @override
  int? id;

  int industryId;

  int organizationUserId;

  int categoryId;

  String title;

  String specification;

  double quantityKg;

  double maxPricePerKg;

  String frequency;

  String location;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [IndustryRequirement]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  IndustryRequirement copyWith({
    int? id,
    int? industryId,
    int? organizationUserId,
    int? categoryId,
    String? title,
    String? specification,
    double? quantityKg,
    double? maxPricePerKg,
    String? frequency,
    String? location,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IndustryRequirement',
      if (id != null) 'id': id,
      'industryId': industryId,
      'organizationUserId': organizationUserId,
      'categoryId': categoryId,
      'title': title,
      'specification': specification,
      'quantityKg': quantityKg,
      'maxPricePerKg': maxPricePerKg,
      'frequency': frequency,
      'location': location,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IndustryRequirement',
      if (id != null) 'id': id,
      'industryId': industryId,
      'organizationUserId': organizationUserId,
      'categoryId': categoryId,
      'title': title,
      'specification': specification,
      'quantityKg': quantityKg,
      'maxPricePerKg': maxPricePerKg,
      'frequency': frequency,
      'location': location,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static IndustryRequirementInclude include() {
    return IndustryRequirementInclude._();
  }

  static IndustryRequirementIncludeList includeList({
    _is.WhereExpressionBuilder<IndustryRequirementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IndustryRequirementTable>? orderBy,
    _is.OrderByListBuilder<IndustryRequirementTable>? orderByList,
    IndustryRequirementInclude? include,
  }) {
    return IndustryRequirementIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(IndustryRequirement.t),
      orderByList: orderByList?.call(IndustryRequirement.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IndustryRequirementImpl extends IndustryRequirement {
  _IndustryRequirementImpl({
    int? id,
    required int industryId,
    required int organizationUserId,
    required int categoryId,
    required String title,
    required String specification,
    required double quantityKg,
    required double maxPricePerKg,
    String? frequency,
    required String location,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         industryId: industryId,
         organizationUserId: organizationUserId,
         categoryId: categoryId,
         title: title,
         specification: specification,
         quantityKg: quantityKg,
         maxPricePerKg: maxPricePerKg,
         frequency: frequency,
         location: location,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [IndustryRequirement]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  IndustryRequirement copyWith({
    Object? id = _Undefined,
    int? industryId,
    int? organizationUserId,
    int? categoryId,
    String? title,
    String? specification,
    double? quantityKg,
    double? maxPricePerKg,
    String? frequency,
    String? location,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return IndustryRequirement(
      id: id is int? ? id : this.id,
      industryId: industryId ?? this.industryId,
      organizationUserId: organizationUserId ?? this.organizationUserId,
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      specification: specification ?? this.specification,
      quantityKg: quantityKg ?? this.quantityKg,
      maxPricePerKg: maxPricePerKg ?? this.maxPricePerKg,
      frequency: frequency ?? this.frequency,
      location: location ?? this.location,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class IndustryRequirementUpdateTable
    extends _is.UpdateTable<IndustryRequirementTable> {
  IndustryRequirementUpdateTable(super.table);

  _is.ColumnValue<int, int> industryId(int value) => _is.ColumnValue(
    table.industryId,
    value,
  );

  _is.ColumnValue<int, int> organizationUserId(int value) => _is.ColumnValue(
    table.organizationUserId,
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

  _is.ColumnValue<String, String> specification(String value) =>
      _is.ColumnValue(
        table.specification,
        value,
      );

  _is.ColumnValue<double, double> quantityKg(double value) => _is.ColumnValue(
    table.quantityKg,
    value,
  );

  _is.ColumnValue<double, double> maxPricePerKg(double value) =>
      _is.ColumnValue(
        table.maxPricePerKg,
        value,
      );

  _is.ColumnValue<String, String> frequency(String value) => _is.ColumnValue(
    table.frequency,
    value,
  );

  _is.ColumnValue<String, String> location(String value) => _is.ColumnValue(
    table.location,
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

class IndustryRequirementTable extends _is.Table<int?> {
  IndustryRequirementTable({super.tableRelation})
    : super(tableName: 'industry_requirements') {
    updateTable = IndustryRequirementUpdateTable(this);
    industryId = _is.ColumnInt(
      'industryId',
      this,
    );
    organizationUserId = _is.ColumnInt(
      'organizationUserId',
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
    specification = _is.ColumnString(
      'specification',
      this,
    );
    quantityKg = _is.ColumnDouble(
      'quantityKg',
      this,
    );
    maxPricePerKg = _is.ColumnDouble(
      'maxPricePerKg',
      this,
    );
    frequency = _is.ColumnString(
      'frequency',
      this,
      hasDefault: true,
    );
    location = _is.ColumnString(
      'location',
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

  late final IndustryRequirementUpdateTable updateTable;

  late final _is.ColumnInt industryId;

  late final _is.ColumnInt organizationUserId;

  late final _is.ColumnInt categoryId;

  late final _is.ColumnString title;

  late final _is.ColumnString specification;

  late final _is.ColumnDouble quantityKg;

  late final _is.ColumnDouble maxPricePerKg;

  late final _is.ColumnString frequency;

  late final _is.ColumnString location;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    industryId,
    organizationUserId,
    categoryId,
    title,
    specification,
    quantityKg,
    maxPricePerKg,
    frequency,
    location,
    status,
    createdAt,
    updatedAt,
  ];
}

class IndustryRequirementInclude extends _is.IncludeObject {
  IndustryRequirementInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => IndustryRequirement.t;
}

class IndustryRequirementIncludeList extends _is.IncludeList {
  IndustryRequirementIncludeList._({
    _is.WhereExpressionBuilder<IndustryRequirementTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(IndustryRequirement.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => IndustryRequirement.t;
}

class IndustryRequirementRepository {
  const IndustryRequirementRepository._();

  /// Returns a list of [IndustryRequirement]s matching the given query parameters.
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
  Future<List<IndustryRequirement>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IndustryRequirementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IndustryRequirementTable>? orderBy,
    _is.OrderByListBuilder<IndustryRequirementTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<IndustryRequirement>(
      where: where?.call(IndustryRequirement.t),
      orderBy: orderBy?.call(IndustryRequirement.t),
      orderByList: orderByList?.call(IndustryRequirement.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [IndustryRequirement]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `IndustryRequirement.t`.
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
  _ida.Stream<List<IndustryRequirement>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IndustryRequirementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IndustryRequirementTable>? orderBy,
    _is.OrderByListBuilder<IndustryRequirementTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<IndustryRequirement>(
      where: where?.call(IndustryRequirement.t),
      orderBy: orderBy?.call(IndustryRequirement.t),
      orderByList: orderByList?.call(IndustryRequirement.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [IndustryRequirement] matching the given query parameters.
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
  Future<IndustryRequirement?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IndustryRequirementTable>? where,
    int? offset,
    _is.OrderByBuilder<IndustryRequirementTable>? orderBy,
    _is.OrderByListBuilder<IndustryRequirementTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<IndustryRequirement>(
      where: where?.call(IndustryRequirement.t),
      orderBy: orderBy?.call(IndustryRequirement.t),
      orderByList: orderByList?.call(IndustryRequirement.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [IndustryRequirement] by its [id] or null if no such row exists.
  Future<IndustryRequirement?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<IndustryRequirement>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [IndustryRequirement]s in the list and returns the inserted rows.
  ///
  /// The returned [IndustryRequirement]s will have their `id` fields set.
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
  Future<List<IndustryRequirement>> insert(
    _is.DatabaseSession session,
    List<IndustryRequirement> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<IndustryRequirement>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [IndustryRequirement] and returns the inserted row.
  ///
  /// The returned [IndustryRequirement] will have its `id` field set.
  Future<IndustryRequirement> insertRow(
    _is.DatabaseSession session,
    IndustryRequirement row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<IndustryRequirement>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [IndustryRequirement]s in the list and returns the resulting rows.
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
  /// The returned [IndustryRequirement]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IndustryRequirement>> upsert(
    _is.DatabaseSession session,
    List<IndustryRequirement> rows, {
    required _is.ColumnSelections<IndustryRequirementTable> conflictColumns,
    _is.ColumnSelections<IndustryRequirementTable>? updateColumns,
    _is.WhereExpressionBuilder<IndustryRequirementTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<IndustryRequirement>(
      rows,
      conflictColumns: conflictColumns(IndustryRequirement.t),
      updateColumns: updateColumns?.call(IndustryRequirement.t),
      updateWhere: updateWhere?.call(IndustryRequirement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [IndustryRequirement] and returns the resulting row.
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
  /// The returned [IndustryRequirement] will have its `id` field set.
  Future<IndustryRequirement?> upsertRow(
    _is.DatabaseSession session,
    IndustryRequirement row, {
    required _is.ColumnSelections<IndustryRequirementTable> conflictColumns,
    _is.ColumnSelections<IndustryRequirementTable>? updateColumns,
    _is.WhereExpressionBuilder<IndustryRequirementTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<IndustryRequirement>(
      row,
      conflictColumns: conflictColumns(IndustryRequirement.t),
      updateColumns: updateColumns?.call(IndustryRequirement.t),
      updateWhere: updateWhere?.call(IndustryRequirement.t),
      transaction: transaction,
    );
  }

  /// Updates all [IndustryRequirement]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IndustryRequirement>> update(
    _is.DatabaseSession session,
    List<IndustryRequirement> rows, {
    _is.ColumnSelections<IndustryRequirementTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<IndustryRequirement>(
      rows,
      columns: columns?.call(IndustryRequirement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [IndustryRequirement]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<IndustryRequirement> updateRow(
    _is.DatabaseSession session,
    IndustryRequirement row, {
    _is.ColumnSelections<IndustryRequirementTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<IndustryRequirement>(
      row,
      columns: columns?.call(IndustryRequirement.t),
      transaction: transaction,
    );
  }

  /// Updates a single [IndustryRequirement] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<IndustryRequirement?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<IndustryRequirementUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<IndustryRequirement>(
      id,
      columnValues: columnValues(IndustryRequirement.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [IndustryRequirement]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IndustryRequirement>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<IndustryRequirementUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<IndustryRequirementTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IndustryRequirementTable>? orderBy,
    _is.OrderByListBuilder<IndustryRequirementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<IndustryRequirement>(
      columnValues: columnValues(IndustryRequirement.t.updateTable),
      where: where(IndustryRequirement.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(IndustryRequirement.t),
      orderByList: orderByList?.call(IndustryRequirement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [IndustryRequirement]s in the list and returns the deleted rows.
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
  Future<List<IndustryRequirement>> delete(
    _is.DatabaseSession session,
    List<IndustryRequirement> rows, {
    _is.OrderByBuilder<IndustryRequirementTable>? orderBy,
    _is.OrderByListBuilder<IndustryRequirementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<IndustryRequirement>(
      rows,
      orderBy: orderBy?.call(IndustryRequirement.t),
      orderByList: orderByList?.call(IndustryRequirement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [IndustryRequirement].
  Future<IndustryRequirement> deleteRow(
    _is.DatabaseSession session,
    IndustryRequirement row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<IndustryRequirement>(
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
  Future<List<IndustryRequirement>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IndustryRequirementTable> where,
    _is.OrderByBuilder<IndustryRequirementTable>? orderBy,
    _is.OrderByListBuilder<IndustryRequirementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<IndustryRequirement>(
      where: where(IndustryRequirement.t),
      orderBy: orderBy?.call(IndustryRequirement.t),
      orderByList: orderByList?.call(IndustryRequirement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IndustryRequirementTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<IndustryRequirement>(
      where: where?.call(IndustryRequirement.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [IndustryRequirement] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IndustryRequirementTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<IndustryRequirement>(
      where: where(IndustryRequirement.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
