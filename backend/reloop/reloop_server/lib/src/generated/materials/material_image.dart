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

/// Uploaded or linked image associated with a material listing.
abstract class MaterialImage
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MaterialImage._({
    this.id,
    required this.materialId,
    required this.imageUrl,
    this.storagePath,
    this.caption,
    bool? isPrimary,
    int? sortOrder,
    required this.createdAt,
  }) : isPrimary = isPrimary ?? false,
       sortOrder = sortOrder ?? 0;

  factory MaterialImage({
    int? id,
    required int materialId,
    required String imageUrl,
    String? storagePath,
    String? caption,
    bool? isPrimary,
    int? sortOrder,
    required DateTime createdAt,
  }) = _MaterialImageImpl;

  factory MaterialImage.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialImage(
      id: jsonSerialization['id'] as int?,
      materialId: jsonSerialization['materialId'] as int,
      imageUrl: jsonSerialization['imageUrl'] as String,
      storagePath: jsonSerialization['storagePath'] as String?,
      caption: jsonSerialization['caption'] as String?,
      isPrimary: jsonSerialization['isPrimary'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPrimary']),
      sortOrder: jsonSerialization['sortOrder'] as int?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = MaterialImageTable();

  static const db = MaterialImageRepository._();

  @override
  int? id;

  int materialId;

  String imageUrl;

  String? storagePath;

  String? caption;

  bool isPrimary;

  int sortOrder;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MaterialImage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MaterialImage copyWith({
    int? id,
    int? materialId,
    String? imageUrl,
    String? storagePath,
    String? caption,
    bool? isPrimary,
    int? sortOrder,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialImage',
      if (id != null) 'id': id,
      'materialId': materialId,
      'imageUrl': imageUrl,
      if (storagePath != null) 'storagePath': storagePath,
      if (caption != null) 'caption': caption,
      'isPrimary': isPrimary,
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialImage',
      if (id != null) 'id': id,
      'materialId': materialId,
      'imageUrl': imageUrl,
      if (storagePath != null) 'storagePath': storagePath,
      if (caption != null) 'caption': caption,
      'isPrimary': isPrimary,
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
    };
  }

  static MaterialImageInclude include() {
    return MaterialImageInclude._();
  }

  static MaterialImageIncludeList includeList({
    _is.WhereExpressionBuilder<MaterialImageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialImageTable>? orderBy,
    _is.OrderByListBuilder<MaterialImageTable>? orderByList,
    MaterialImageInclude? include,
  }) {
    return MaterialImageIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialImage.t),
      orderByList: orderByList?.call(MaterialImage.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialImageImpl extends MaterialImage {
  _MaterialImageImpl({
    int? id,
    required int materialId,
    required String imageUrl,
    String? storagePath,
    String? caption,
    bool? isPrimary,
    int? sortOrder,
    required DateTime createdAt,
  }) : super._(
         id: id,
         materialId: materialId,
         imageUrl: imageUrl,
         storagePath: storagePath,
         caption: caption,
         isPrimary: isPrimary,
         sortOrder: sortOrder,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [MaterialImage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MaterialImage copyWith({
    Object? id = _Undefined,
    int? materialId,
    String? imageUrl,
    Object? storagePath = _Undefined,
    Object? caption = _Undefined,
    bool? isPrimary,
    int? sortOrder,
    DateTime? createdAt,
  }) {
    return MaterialImage(
      id: id is int? ? id : this.id,
      materialId: materialId ?? this.materialId,
      imageUrl: imageUrl ?? this.imageUrl,
      storagePath: storagePath is String? ? storagePath : this.storagePath,
      caption: caption is String? ? caption : this.caption,
      isPrimary: isPrimary ?? this.isPrimary,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class MaterialImageUpdateTable extends _is.UpdateTable<MaterialImageTable> {
  MaterialImageUpdateTable(super.table);

  _is.ColumnValue<int, int> materialId(int value) => _is.ColumnValue(
    table.materialId,
    value,
  );

  _is.ColumnValue<String, String> imageUrl(String value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<String, String> storagePath(String? value) => _is.ColumnValue(
    table.storagePath,
    value,
  );

  _is.ColumnValue<String, String> caption(String? value) => _is.ColumnValue(
    table.caption,
    value,
  );

  _is.ColumnValue<bool, bool> isPrimary(bool value) => _is.ColumnValue(
    table.isPrimary,
    value,
  );

  _is.ColumnValue<int, int> sortOrder(int value) => _is.ColumnValue(
    table.sortOrder,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class MaterialImageTable extends _is.Table<int?> {
  MaterialImageTable({super.tableRelation})
    : super(tableName: 'material_images') {
    updateTable = MaterialImageUpdateTable(this);
    materialId = _is.ColumnInt(
      'materialId',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    storagePath = _is.ColumnString(
      'storagePath',
      this,
    );
    caption = _is.ColumnString(
      'caption',
      this,
    );
    isPrimary = _is.ColumnBool(
      'isPrimary',
      this,
      hasDefault: true,
    );
    sortOrder = _is.ColumnInt(
      'sortOrder',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final MaterialImageUpdateTable updateTable;

  late final _is.ColumnInt materialId;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnString storagePath;

  late final _is.ColumnString caption;

  late final _is.ColumnBool isPrimary;

  late final _is.ColumnInt sortOrder;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    materialId,
    imageUrl,
    storagePath,
    caption,
    isPrimary,
    sortOrder,
    createdAt,
  ];
}

class MaterialImageInclude extends _is.IncludeObject {
  MaterialImageInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MaterialImage.t;
}

class MaterialImageIncludeList extends _is.IncludeList {
  MaterialImageIncludeList._({
    _is.WhereExpressionBuilder<MaterialImageTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MaterialImage.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MaterialImage.t;
}

class MaterialImageRepository {
  const MaterialImageRepository._();

  /// Returns a list of [MaterialImage]s matching the given query parameters.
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
  Future<List<MaterialImage>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialImageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialImageTable>? orderBy,
    _is.OrderByListBuilder<MaterialImageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MaterialImage>(
      where: where?.call(MaterialImage.t),
      orderBy: orderBy?.call(MaterialImage.t),
      orderByList: orderByList?.call(MaterialImage.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MaterialImage]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MaterialImage.t`.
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
  _ida.Stream<List<MaterialImage>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialImageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialImageTable>? orderBy,
    _is.OrderByListBuilder<MaterialImageTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MaterialImage>(
      where: where?.call(MaterialImage.t),
      orderBy: orderBy?.call(MaterialImage.t),
      orderByList: orderByList?.call(MaterialImage.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MaterialImage] matching the given query parameters.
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
  Future<MaterialImage?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialImageTable>? where,
    int? offset,
    _is.OrderByBuilder<MaterialImageTable>? orderBy,
    _is.OrderByListBuilder<MaterialImageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MaterialImage>(
      where: where?.call(MaterialImage.t),
      orderBy: orderBy?.call(MaterialImage.t),
      orderByList: orderByList?.call(MaterialImage.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MaterialImage] by its [id] or null if no such row exists.
  Future<MaterialImage?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MaterialImage>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MaterialImage]s in the list and returns the inserted rows.
  ///
  /// The returned [MaterialImage]s will have their `id` fields set.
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
  Future<List<MaterialImage>> insert(
    _is.DatabaseSession session,
    List<MaterialImage> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MaterialImage>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MaterialImage] and returns the inserted row.
  ///
  /// The returned [MaterialImage] will have its `id` field set.
  Future<MaterialImage> insertRow(
    _is.DatabaseSession session,
    MaterialImage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MaterialImage>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MaterialImage]s in the list and returns the resulting rows.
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
  /// The returned [MaterialImage]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialImage>> upsert(
    _is.DatabaseSession session,
    List<MaterialImage> rows, {
    required _is.ColumnSelections<MaterialImageTable> conflictColumns,
    _is.ColumnSelections<MaterialImageTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialImageTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MaterialImage>(
      rows,
      conflictColumns: conflictColumns(MaterialImage.t),
      updateColumns: updateColumns?.call(MaterialImage.t),
      updateWhere: updateWhere?.call(MaterialImage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MaterialImage] and returns the resulting row.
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
  /// The returned [MaterialImage] will have its `id` field set.
  Future<MaterialImage?> upsertRow(
    _is.DatabaseSession session,
    MaterialImage row, {
    required _is.ColumnSelections<MaterialImageTable> conflictColumns,
    _is.ColumnSelections<MaterialImageTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialImageTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MaterialImage>(
      row,
      conflictColumns: conflictColumns(MaterialImage.t),
      updateColumns: updateColumns?.call(MaterialImage.t),
      updateWhere: updateWhere?.call(MaterialImage.t),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialImage]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialImage>> update(
    _is.DatabaseSession session,
    List<MaterialImage> rows, {
    _is.ColumnSelections<MaterialImageTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MaterialImage>(
      rows,
      columns: columns?.call(MaterialImage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MaterialImage]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MaterialImage> updateRow(
    _is.DatabaseSession session,
    MaterialImage row, {
    _is.ColumnSelections<MaterialImageTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MaterialImage>(
      row,
      columns: columns?.call(MaterialImage.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MaterialImage] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MaterialImage?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MaterialImageUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MaterialImage>(
      id,
      columnValues: columnValues(MaterialImage.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialImage]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialImage>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MaterialImageUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MaterialImageTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialImageTable>? orderBy,
    _is.OrderByListBuilder<MaterialImageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MaterialImage>(
      columnValues: columnValues(MaterialImage.t.updateTable),
      where: where(MaterialImage.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialImage.t),
      orderByList: orderByList?.call(MaterialImage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MaterialImage]s in the list and returns the deleted rows.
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
  Future<List<MaterialImage>> delete(
    _is.DatabaseSession session,
    List<MaterialImage> rows, {
    _is.OrderByBuilder<MaterialImageTable>? orderBy,
    _is.OrderByListBuilder<MaterialImageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MaterialImage>(
      rows,
      orderBy: orderBy?.call(MaterialImage.t),
      orderByList: orderByList?.call(MaterialImage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MaterialImage].
  Future<MaterialImage> deleteRow(
    _is.DatabaseSession session,
    MaterialImage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MaterialImage>(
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
  Future<List<MaterialImage>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialImageTable> where,
    _is.OrderByBuilder<MaterialImageTable>? orderBy,
    _is.OrderByListBuilder<MaterialImageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MaterialImage>(
      where: where(MaterialImage.t),
      orderBy: orderBy?.call(MaterialImage.t),
      orderByList: orderByList?.call(MaterialImage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialImageTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MaterialImage>(
      where: where?.call(MaterialImage.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MaterialImage] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialImageTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MaterialImage>(
      where: where(MaterialImage.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
