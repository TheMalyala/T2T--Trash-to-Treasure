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

/// Circular economy material category catalog.
abstract class MaterialCategory
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MaterialCategory._({
    this.id,
    required this.slug,
    required this.label,
    required this.shortLabel,
    required this.colorHex,
    required this.avgRatePerKg,
    required this.co2Factor,
    bool? isRestricted,
    bool? requiresEprLicense,
    this.description,
    required this.createdAt,
  }) : isRestricted = isRestricted ?? false,
       requiresEprLicense = requiresEprLicense ?? false;

  factory MaterialCategory({
    int? id,
    required String slug,
    required String label,
    required String shortLabel,
    required String colorHex,
    required double avgRatePerKg,
    required double co2Factor,
    bool? isRestricted,
    bool? requiresEprLicense,
    String? description,
    required DateTime createdAt,
  }) = _MaterialCategoryImpl;

  factory MaterialCategory.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialCategory(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      label: jsonSerialization['label'] as String,
      shortLabel: jsonSerialization['shortLabel'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      avgRatePerKg: (jsonSerialization['avgRatePerKg'] as num).toDouble(),
      co2Factor: (jsonSerialization['co2Factor'] as num).toDouble(),
      isRestricted: jsonSerialization['isRestricted'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isRestricted']),
      requiresEprLicense: jsonSerialization['requiresEprLicense'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['requiresEprLicense'],
            ),
      description: jsonSerialization['description'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = MaterialCategoryTable();

  static const db = MaterialCategoryRepository._();

  @override
  int? id;

  String slug;

  String label;

  String shortLabel;

  String colorHex;

  double avgRatePerKg;

  double co2Factor;

  bool isRestricted;

  bool requiresEprLicense;

  String? description;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MaterialCategory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MaterialCategory copyWith({
    int? id,
    String? slug,
    String? label,
    String? shortLabel,
    String? colorHex,
    double? avgRatePerKg,
    double? co2Factor,
    bool? isRestricted,
    bool? requiresEprLicense,
    String? description,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialCategory',
      if (id != null) 'id': id,
      'slug': slug,
      'label': label,
      'shortLabel': shortLabel,
      'colorHex': colorHex,
      'avgRatePerKg': avgRatePerKg,
      'co2Factor': co2Factor,
      'isRestricted': isRestricted,
      'requiresEprLicense': requiresEprLicense,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialCategory',
      if (id != null) 'id': id,
      'slug': slug,
      'label': label,
      'shortLabel': shortLabel,
      'colorHex': colorHex,
      'avgRatePerKg': avgRatePerKg,
      'co2Factor': co2Factor,
      'isRestricted': isRestricted,
      'requiresEprLicense': requiresEprLicense,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  static MaterialCategoryInclude include() {
    return MaterialCategoryInclude._();
  }

  static MaterialCategoryIncludeList includeList({
    _is.WhereExpressionBuilder<MaterialCategoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialCategoryTable>? orderBy,
    _is.OrderByListBuilder<MaterialCategoryTable>? orderByList,
    MaterialCategoryInclude? include,
  }) {
    return MaterialCategoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialCategory.t),
      orderByList: orderByList?.call(MaterialCategory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialCategoryImpl extends MaterialCategory {
  _MaterialCategoryImpl({
    int? id,
    required String slug,
    required String label,
    required String shortLabel,
    required String colorHex,
    required double avgRatePerKg,
    required double co2Factor,
    bool? isRestricted,
    bool? requiresEprLicense,
    String? description,
    required DateTime createdAt,
  }) : super._(
         id: id,
         slug: slug,
         label: label,
         shortLabel: shortLabel,
         colorHex: colorHex,
         avgRatePerKg: avgRatePerKg,
         co2Factor: co2Factor,
         isRestricted: isRestricted,
         requiresEprLicense: requiresEprLicense,
         description: description,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [MaterialCategory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MaterialCategory copyWith({
    Object? id = _Undefined,
    String? slug,
    String? label,
    String? shortLabel,
    String? colorHex,
    double? avgRatePerKg,
    double? co2Factor,
    bool? isRestricted,
    bool? requiresEprLicense,
    Object? description = _Undefined,
    DateTime? createdAt,
  }) {
    return MaterialCategory(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      label: label ?? this.label,
      shortLabel: shortLabel ?? this.shortLabel,
      colorHex: colorHex ?? this.colorHex,
      avgRatePerKg: avgRatePerKg ?? this.avgRatePerKg,
      co2Factor: co2Factor ?? this.co2Factor,
      isRestricted: isRestricted ?? this.isRestricted,
      requiresEprLicense: requiresEprLicense ?? this.requiresEprLicense,
      description: description is String? ? description : this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class MaterialCategoryUpdateTable
    extends _is.UpdateTable<MaterialCategoryTable> {
  MaterialCategoryUpdateTable(super.table);

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
    value,
  );

  _is.ColumnValue<String, String> label(String value) => _is.ColumnValue(
    table.label,
    value,
  );

  _is.ColumnValue<String, String> shortLabel(String value) => _is.ColumnValue(
    table.shortLabel,
    value,
  );

  _is.ColumnValue<String, String> colorHex(String value) => _is.ColumnValue(
    table.colorHex,
    value,
  );

  _is.ColumnValue<double, double> avgRatePerKg(double value) => _is.ColumnValue(
    table.avgRatePerKg,
    value,
  );

  _is.ColumnValue<double, double> co2Factor(double value) => _is.ColumnValue(
    table.co2Factor,
    value,
  );

  _is.ColumnValue<bool, bool> isRestricted(bool value) => _is.ColumnValue(
    table.isRestricted,
    value,
  );

  _is.ColumnValue<bool, bool> requiresEprLicense(bool value) => _is.ColumnValue(
    table.requiresEprLicense,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class MaterialCategoryTable extends _is.Table<int?> {
  MaterialCategoryTable({super.tableRelation})
    : super(tableName: 'material_categories') {
    updateTable = MaterialCategoryUpdateTable(this);
    slug = _is.ColumnString(
      'slug',
      this,
    );
    label = _is.ColumnString(
      'label',
      this,
    );
    shortLabel = _is.ColumnString(
      'shortLabel',
      this,
    );
    colorHex = _is.ColumnString(
      'colorHex',
      this,
    );
    avgRatePerKg = _is.ColumnDouble(
      'avgRatePerKg',
      this,
    );
    co2Factor = _is.ColumnDouble(
      'co2Factor',
      this,
    );
    isRestricted = _is.ColumnBool(
      'isRestricted',
      this,
      hasDefault: true,
    );
    requiresEprLicense = _is.ColumnBool(
      'requiresEprLicense',
      this,
      hasDefault: true,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final MaterialCategoryUpdateTable updateTable;

  late final _is.ColumnString slug;

  late final _is.ColumnString label;

  late final _is.ColumnString shortLabel;

  late final _is.ColumnString colorHex;

  late final _is.ColumnDouble avgRatePerKg;

  late final _is.ColumnDouble co2Factor;

  late final _is.ColumnBool isRestricted;

  late final _is.ColumnBool requiresEprLicense;

  late final _is.ColumnString description;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    slug,
    label,
    shortLabel,
    colorHex,
    avgRatePerKg,
    co2Factor,
    isRestricted,
    requiresEprLicense,
    description,
    createdAt,
  ];
}

class MaterialCategoryInclude extends _is.IncludeObject {
  MaterialCategoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MaterialCategory.t;
}

class MaterialCategoryIncludeList extends _is.IncludeList {
  MaterialCategoryIncludeList._({
    _is.WhereExpressionBuilder<MaterialCategoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MaterialCategory.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MaterialCategory.t;
}

class MaterialCategoryRepository {
  const MaterialCategoryRepository._();

  /// Returns a list of [MaterialCategory]s matching the given query parameters.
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
  Future<List<MaterialCategory>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialCategoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialCategoryTable>? orderBy,
    _is.OrderByListBuilder<MaterialCategoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MaterialCategory>(
      where: where?.call(MaterialCategory.t),
      orderBy: orderBy?.call(MaterialCategory.t),
      orderByList: orderByList?.call(MaterialCategory.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MaterialCategory]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MaterialCategory.t`.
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
  _ida.Stream<List<MaterialCategory>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialCategoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialCategoryTable>? orderBy,
    _is.OrderByListBuilder<MaterialCategoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MaterialCategory>(
      where: where?.call(MaterialCategory.t),
      orderBy: orderBy?.call(MaterialCategory.t),
      orderByList: orderByList?.call(MaterialCategory.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MaterialCategory] matching the given query parameters.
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
  Future<MaterialCategory?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialCategoryTable>? where,
    int? offset,
    _is.OrderByBuilder<MaterialCategoryTable>? orderBy,
    _is.OrderByListBuilder<MaterialCategoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MaterialCategory>(
      where: where?.call(MaterialCategory.t),
      orderBy: orderBy?.call(MaterialCategory.t),
      orderByList: orderByList?.call(MaterialCategory.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MaterialCategory] by its [id] or null if no such row exists.
  Future<MaterialCategory?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MaterialCategory>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MaterialCategory]s in the list and returns the inserted rows.
  ///
  /// The returned [MaterialCategory]s will have their `id` fields set.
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
  Future<List<MaterialCategory>> insert(
    _is.DatabaseSession session,
    List<MaterialCategory> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MaterialCategory>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MaterialCategory] and returns the inserted row.
  ///
  /// The returned [MaterialCategory] will have its `id` field set.
  Future<MaterialCategory> insertRow(
    _is.DatabaseSession session,
    MaterialCategory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MaterialCategory>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MaterialCategory]s in the list and returns the resulting rows.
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
  /// The returned [MaterialCategory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialCategory>> upsert(
    _is.DatabaseSession session,
    List<MaterialCategory> rows, {
    required _is.ColumnSelections<MaterialCategoryTable> conflictColumns,
    _is.ColumnSelections<MaterialCategoryTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialCategoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MaterialCategory>(
      rows,
      conflictColumns: conflictColumns(MaterialCategory.t),
      updateColumns: updateColumns?.call(MaterialCategory.t),
      updateWhere: updateWhere?.call(MaterialCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MaterialCategory] and returns the resulting row.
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
  /// The returned [MaterialCategory] will have its `id` field set.
  Future<MaterialCategory?> upsertRow(
    _is.DatabaseSession session,
    MaterialCategory row, {
    required _is.ColumnSelections<MaterialCategoryTable> conflictColumns,
    _is.ColumnSelections<MaterialCategoryTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialCategoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MaterialCategory>(
      row,
      conflictColumns: conflictColumns(MaterialCategory.t),
      updateColumns: updateColumns?.call(MaterialCategory.t),
      updateWhere: updateWhere?.call(MaterialCategory.t),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialCategory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialCategory>> update(
    _is.DatabaseSession session,
    List<MaterialCategory> rows, {
    _is.ColumnSelections<MaterialCategoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MaterialCategory>(
      rows,
      columns: columns?.call(MaterialCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MaterialCategory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MaterialCategory> updateRow(
    _is.DatabaseSession session,
    MaterialCategory row, {
    _is.ColumnSelections<MaterialCategoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MaterialCategory>(
      row,
      columns: columns?.call(MaterialCategory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MaterialCategory] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MaterialCategory?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MaterialCategoryUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MaterialCategory>(
      id,
      columnValues: columnValues(MaterialCategory.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialCategory]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialCategory>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MaterialCategoryUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<MaterialCategoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialCategoryTable>? orderBy,
    _is.OrderByListBuilder<MaterialCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MaterialCategory>(
      columnValues: columnValues(MaterialCategory.t.updateTable),
      where: where(MaterialCategory.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialCategory.t),
      orderByList: orderByList?.call(MaterialCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MaterialCategory]s in the list and returns the deleted rows.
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
  Future<List<MaterialCategory>> delete(
    _is.DatabaseSession session,
    List<MaterialCategory> rows, {
    _is.OrderByBuilder<MaterialCategoryTable>? orderBy,
    _is.OrderByListBuilder<MaterialCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MaterialCategory>(
      rows,
      orderBy: orderBy?.call(MaterialCategory.t),
      orderByList: orderByList?.call(MaterialCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MaterialCategory].
  Future<MaterialCategory> deleteRow(
    _is.DatabaseSession session,
    MaterialCategory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MaterialCategory>(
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
  Future<List<MaterialCategory>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialCategoryTable> where,
    _is.OrderByBuilder<MaterialCategoryTable>? orderBy,
    _is.OrderByListBuilder<MaterialCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MaterialCategory>(
      where: where(MaterialCategory.t),
      orderBy: orderBy?.call(MaterialCategory.t),
      orderByList: orderByList?.call(MaterialCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialCategoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MaterialCategory>(
      where: where?.call(MaterialCategory.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MaterialCategory] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialCategoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MaterialCategory>(
      where: where(MaterialCategory.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
