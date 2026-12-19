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

/// In-app user notification record.
abstract class NotificationRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  NotificationRecord._({
    this.id,
    required this.userId,
    required this.title,
    required this.message,
    String? category,
    this.referenceType,
    this.referenceId,
    bool? isRead,
    required this.createdAt,
  }) : category = category ?? 'general',
       isRead = isRead ?? false;

  factory NotificationRecord({
    int? id,
    required int userId,
    required String title,
    required String message,
    String? category,
    String? referenceType,
    int? referenceId,
    bool? isRead,
    required DateTime createdAt,
  }) = _NotificationRecordImpl;

  factory NotificationRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return NotificationRecord(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      title: jsonSerialization['title'] as String,
      message: jsonSerialization['message'] as String,
      category: jsonSerialization['category'] as String?,
      referenceType: jsonSerialization['referenceType'] as String?,
      referenceId: jsonSerialization['referenceId'] as int?,
      isRead: jsonSerialization['isRead'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isRead']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = NotificationRecordTable();

  static const db = NotificationRecordRepository._();

  @override
  int? id;

  int userId;

  String title;

  String message;

  String category;

  String? referenceType;

  int? referenceId;

  bool isRead;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [NotificationRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NotificationRecord copyWith({
    int? id,
    int? userId,
    String? title,
    String? message,
    String? category,
    String? referenceType,
    int? referenceId,
    bool? isRead,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationRecord',
      if (id != null) 'id': id,
      'userId': userId,
      'title': title,
      'message': message,
      'category': category,
      if (referenceType != null) 'referenceType': referenceType,
      if (referenceId != null) 'referenceId': referenceId,
      'isRead': isRead,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationRecord',
      if (id != null) 'id': id,
      'userId': userId,
      'title': title,
      'message': message,
      'category': category,
      if (referenceType != null) 'referenceType': referenceType,
      if (referenceId != null) 'referenceId': referenceId,
      'isRead': isRead,
      'createdAt': createdAt.toJson(),
    };
  }

  static NotificationRecordInclude include() {
    return NotificationRecordInclude._();
  }

  static NotificationRecordIncludeList includeList({
    _is.WhereExpressionBuilder<NotificationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationRecordTable>? orderBy,
    _is.OrderByListBuilder<NotificationRecordTable>? orderByList,
    NotificationRecordInclude? include,
  }) {
    return NotificationRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NotificationRecord.t),
      orderByList: orderByList?.call(NotificationRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NotificationRecordImpl extends NotificationRecord {
  _NotificationRecordImpl({
    int? id,
    required int userId,
    required String title,
    required String message,
    String? category,
    String? referenceType,
    int? referenceId,
    bool? isRead,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         title: title,
         message: message,
         category: category,
         referenceType: referenceType,
         referenceId: referenceId,
         isRead: isRead,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [NotificationRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NotificationRecord copyWith({
    Object? id = _Undefined,
    int? userId,
    String? title,
    String? message,
    String? category,
    Object? referenceType = _Undefined,
    Object? referenceId = _Undefined,
    bool? isRead,
    DateTime? createdAt,
  }) {
    return NotificationRecord(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      message: message ?? this.message,
      category: category ?? this.category,
      referenceType: referenceType is String?
          ? referenceType
          : this.referenceType,
      referenceId: referenceId is int? ? referenceId : this.referenceId,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class NotificationRecordUpdateTable
    extends _is.UpdateTable<NotificationRecordTable> {
  NotificationRecordUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> message(String value) => _is.ColumnValue(
    table.message,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> referenceType(String? value) =>
      _is.ColumnValue(
        table.referenceType,
        value,
      );

  _is.ColumnValue<int, int> referenceId(int? value) => _is.ColumnValue(
    table.referenceId,
    value,
  );

  _is.ColumnValue<bool, bool> isRead(bool value) => _is.ColumnValue(
    table.isRead,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class NotificationRecordTable extends _is.Table<int?> {
  NotificationRecordTable({super.tableRelation})
    : super(tableName: 'notifications') {
    updateTable = NotificationRecordUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    message = _is.ColumnString(
      'message',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
      hasDefault: true,
    );
    referenceType = _is.ColumnString(
      'referenceType',
      this,
    );
    referenceId = _is.ColumnInt(
      'referenceId',
      this,
    );
    isRead = _is.ColumnBool(
      'isRead',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final NotificationRecordUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnString title;

  late final _is.ColumnString message;

  late final _is.ColumnString category;

  late final _is.ColumnString referenceType;

  late final _is.ColumnInt referenceId;

  late final _is.ColumnBool isRead;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    title,
    message,
    category,
    referenceType,
    referenceId,
    isRead,
    createdAt,
  ];
}

class NotificationRecordInclude extends _is.IncludeObject {
  NotificationRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => NotificationRecord.t;
}

class NotificationRecordIncludeList extends _is.IncludeList {
  NotificationRecordIncludeList._({
    _is.WhereExpressionBuilder<NotificationRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NotificationRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => NotificationRecord.t;
}

class NotificationRecordRepository {
  const NotificationRecordRepository._();

  /// Returns a list of [NotificationRecord]s matching the given query parameters.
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
  Future<List<NotificationRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationRecordTable>? orderBy,
    _is.OrderByListBuilder<NotificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<NotificationRecord>(
      where: where?.call(NotificationRecord.t),
      orderBy: orderBy?.call(NotificationRecord.t),
      orderByList: orderByList?.call(NotificationRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [NotificationRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `NotificationRecord.t`.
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
  _ida.Stream<List<NotificationRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationRecordTable>? orderBy,
    _is.OrderByListBuilder<NotificationRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<NotificationRecord>(
      where: where?.call(NotificationRecord.t),
      orderBy: orderBy?.call(NotificationRecord.t),
      orderByList: orderByList?.call(NotificationRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [NotificationRecord] matching the given query parameters.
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
  Future<NotificationRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<NotificationRecordTable>? orderBy,
    _is.OrderByListBuilder<NotificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<NotificationRecord>(
      where: where?.call(NotificationRecord.t),
      orderBy: orderBy?.call(NotificationRecord.t),
      orderByList: orderByList?.call(NotificationRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [NotificationRecord] by its [id] or null if no such row exists.
  Future<NotificationRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<NotificationRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [NotificationRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [NotificationRecord]s will have their `id` fields set.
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
  Future<List<NotificationRecord>> insert(
    _is.DatabaseSession session,
    List<NotificationRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<NotificationRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [NotificationRecord] and returns the inserted row.
  ///
  /// The returned [NotificationRecord] will have its `id` field set.
  Future<NotificationRecord> insertRow(
    _is.DatabaseSession session,
    NotificationRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<NotificationRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [NotificationRecord]s in the list and returns the resulting rows.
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
  /// The returned [NotificationRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationRecord>> upsert(
    _is.DatabaseSession session,
    List<NotificationRecord> rows, {
    required _is.ColumnSelections<NotificationRecordTable> conflictColumns,
    _is.ColumnSelections<NotificationRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<NotificationRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<NotificationRecord>(
      rows,
      conflictColumns: conflictColumns(NotificationRecord.t),
      updateColumns: updateColumns?.call(NotificationRecord.t),
      updateWhere: updateWhere?.call(NotificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [NotificationRecord] and returns the resulting row.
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
  /// The returned [NotificationRecord] will have its `id` field set.
  Future<NotificationRecord?> upsertRow(
    _is.DatabaseSession session,
    NotificationRecord row, {
    required _is.ColumnSelections<NotificationRecordTable> conflictColumns,
    _is.ColumnSelections<NotificationRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<NotificationRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<NotificationRecord>(
      row,
      conflictColumns: conflictColumns(NotificationRecord.t),
      updateColumns: updateColumns?.call(NotificationRecord.t),
      updateWhere: updateWhere?.call(NotificationRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [NotificationRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationRecord>> update(
    _is.DatabaseSession session,
    List<NotificationRecord> rows, {
    _is.ColumnSelections<NotificationRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<NotificationRecord>(
      rows,
      columns: columns?.call(NotificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [NotificationRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NotificationRecord> updateRow(
    _is.DatabaseSession session,
    NotificationRecord row, {
    _is.ColumnSelections<NotificationRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<NotificationRecord>(
      row,
      columns: columns?.call(NotificationRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NotificationRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NotificationRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NotificationRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<NotificationRecord>(
      id,
      columnValues: columnValues(NotificationRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NotificationRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NotificationRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<NotificationRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationRecordTable>? orderBy,
    _is.OrderByListBuilder<NotificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<NotificationRecord>(
      columnValues: columnValues(NotificationRecord.t.updateTable),
      where: where(NotificationRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NotificationRecord.t),
      orderByList: orderByList?.call(NotificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [NotificationRecord]s in the list and returns the deleted rows.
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
  Future<List<NotificationRecord>> delete(
    _is.DatabaseSession session,
    List<NotificationRecord> rows, {
    _is.OrderByBuilder<NotificationRecordTable>? orderBy,
    _is.OrderByListBuilder<NotificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<NotificationRecord>(
      rows,
      orderBy: orderBy?.call(NotificationRecord.t),
      orderByList: orderByList?.call(NotificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [NotificationRecord].
  Future<NotificationRecord> deleteRow(
    _is.DatabaseSession session,
    NotificationRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NotificationRecord>(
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
  Future<List<NotificationRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NotificationRecordTable> where,
    _is.OrderByBuilder<NotificationRecordTable>? orderBy,
    _is.OrderByListBuilder<NotificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<NotificationRecord>(
      where: where(NotificationRecord.t),
      orderBy: orderBy?.call(NotificationRecord.t),
      orderByList: orderByList?.call(NotificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<NotificationRecord>(
      where: where?.call(NotificationRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [NotificationRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NotificationRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<NotificationRecord>(
      where: where(NotificationRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
