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

/// Written community review linked to a rating or counterparty.
abstract class Review implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Review._({
    this.id,
    required this.authorId,
    required this.targetUserId,
    this.ratingId,
    required this.comment,
    this.tagsJson,
    bool? isVisible,
    required this.createdAt,
  }) : isVisible = isVisible ?? true;

  factory Review({
    int? id,
    required int authorId,
    required int targetUserId,
    int? ratingId,
    required String comment,
    String? tagsJson,
    bool? isVisible,
    required DateTime createdAt,
  }) = _ReviewImpl;

  factory Review.fromJson(Map<String, dynamic> jsonSerialization) {
    return Review(
      id: jsonSerialization['id'] as int?,
      authorId: jsonSerialization['authorId'] as int,
      targetUserId: jsonSerialization['targetUserId'] as int,
      ratingId: jsonSerialization['ratingId'] as int?,
      comment: jsonSerialization['comment'] as String,
      tagsJson: jsonSerialization['tagsJson'] as String?,
      isVisible: jsonSerialization['isVisible'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isVisible']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ReviewTable();

  static const db = ReviewRepository._();

  @override
  int? id;

  int authorId;

  int targetUserId;

  int? ratingId;

  String comment;

  String? tagsJson;

  bool isVisible;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Review]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Review copyWith({
    int? id,
    int? authorId,
    int? targetUserId,
    int? ratingId,
    String? comment,
    String? tagsJson,
    bool? isVisible,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Review',
      if (id != null) 'id': id,
      'authorId': authorId,
      'targetUserId': targetUserId,
      if (ratingId != null) 'ratingId': ratingId,
      'comment': comment,
      if (tagsJson != null) 'tagsJson': tagsJson,
      'isVisible': isVisible,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Review',
      if (id != null) 'id': id,
      'authorId': authorId,
      'targetUserId': targetUserId,
      if (ratingId != null) 'ratingId': ratingId,
      'comment': comment,
      if (tagsJson != null) 'tagsJson': tagsJson,
      'isVisible': isVisible,
      'createdAt': createdAt.toJson(),
    };
  }

  static ReviewInclude include() {
    return ReviewInclude._();
  }

  static ReviewIncludeList includeList({
    _is.WhereExpressionBuilder<ReviewTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReviewTable>? orderBy,
    _is.OrderByListBuilder<ReviewTable>? orderByList,
    ReviewInclude? include,
  }) {
    return ReviewIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Review.t),
      orderByList: orderByList?.call(Review.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReviewImpl extends Review {
  _ReviewImpl({
    int? id,
    required int authorId,
    required int targetUserId,
    int? ratingId,
    required String comment,
    String? tagsJson,
    bool? isVisible,
    required DateTime createdAt,
  }) : super._(
         id: id,
         authorId: authorId,
         targetUserId: targetUserId,
         ratingId: ratingId,
         comment: comment,
         tagsJson: tagsJson,
         isVisible: isVisible,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Review]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Review copyWith({
    Object? id = _Undefined,
    int? authorId,
    int? targetUserId,
    Object? ratingId = _Undefined,
    String? comment,
    Object? tagsJson = _Undefined,
    bool? isVisible,
    DateTime? createdAt,
  }) {
    return Review(
      id: id is int? ? id : this.id,
      authorId: authorId ?? this.authorId,
      targetUserId: targetUserId ?? this.targetUserId,
      ratingId: ratingId is int? ? ratingId : this.ratingId,
      comment: comment ?? this.comment,
      tagsJson: tagsJson is String? ? tagsJson : this.tagsJson,
      isVisible: isVisible ?? this.isVisible,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ReviewUpdateTable extends _is.UpdateTable<ReviewTable> {
  ReviewUpdateTable(super.table);

  _is.ColumnValue<int, int> authorId(int value) => _is.ColumnValue(
    table.authorId,
    value,
  );

  _is.ColumnValue<int, int> targetUserId(int value) => _is.ColumnValue(
    table.targetUserId,
    value,
  );

  _is.ColumnValue<int, int> ratingId(int? value) => _is.ColumnValue(
    table.ratingId,
    value,
  );

  _is.ColumnValue<String, String> comment(String value) => _is.ColumnValue(
    table.comment,
    value,
  );

  _is.ColumnValue<String, String> tagsJson(String? value) => _is.ColumnValue(
    table.tagsJson,
    value,
  );

  _is.ColumnValue<bool, bool> isVisible(bool value) => _is.ColumnValue(
    table.isVisible,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ReviewTable extends _is.Table<int?> {
  ReviewTable({super.tableRelation}) : super(tableName: 'reviews') {
    updateTable = ReviewUpdateTable(this);
    authorId = _is.ColumnInt(
      'authorId',
      this,
    );
    targetUserId = _is.ColumnInt(
      'targetUserId',
      this,
    );
    ratingId = _is.ColumnInt(
      'ratingId',
      this,
    );
    comment = _is.ColumnString(
      'comment',
      this,
    );
    tagsJson = _is.ColumnString(
      'tagsJson',
      this,
    );
    isVisible = _is.ColumnBool(
      'isVisible',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ReviewUpdateTable updateTable;

  late final _is.ColumnInt authorId;

  late final _is.ColumnInt targetUserId;

  late final _is.ColumnInt ratingId;

  late final _is.ColumnString comment;

  late final _is.ColumnString tagsJson;

  late final _is.ColumnBool isVisible;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    authorId,
    targetUserId,
    ratingId,
    comment,
    tagsJson,
    isVisible,
    createdAt,
  ];
}

class ReviewInclude extends _is.IncludeObject {
  ReviewInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Review.t;
}

class ReviewIncludeList extends _is.IncludeList {
  ReviewIncludeList._({
    _is.WhereExpressionBuilder<ReviewTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Review.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Review.t;
}

class ReviewRepository {
  const ReviewRepository._();

  /// Returns a list of [Review]s matching the given query parameters.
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
  Future<List<Review>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReviewTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReviewTable>? orderBy,
    _is.OrderByListBuilder<ReviewTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Review>(
      where: where?.call(Review.t),
      orderBy: orderBy?.call(Review.t),
      orderByList: orderByList?.call(Review.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Review]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Review.t`.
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
  _ida.Stream<List<Review>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReviewTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReviewTable>? orderBy,
    _is.OrderByListBuilder<ReviewTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Review>(
      where: where?.call(Review.t),
      orderBy: orderBy?.call(Review.t),
      orderByList: orderByList?.call(Review.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Review] matching the given query parameters.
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
  Future<Review?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReviewTable>? where,
    int? offset,
    _is.OrderByBuilder<ReviewTable>? orderBy,
    _is.OrderByListBuilder<ReviewTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Review>(
      where: where?.call(Review.t),
      orderBy: orderBy?.call(Review.t),
      orderByList: orderByList?.call(Review.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Review] by its [id] or null if no such row exists.
  Future<Review?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Review>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Review]s in the list and returns the inserted rows.
  ///
  /// The returned [Review]s will have their `id` fields set.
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
  Future<List<Review>> insert(
    _is.DatabaseSession session,
    List<Review> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Review>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Review] and returns the inserted row.
  ///
  /// The returned [Review] will have its `id` field set.
  Future<Review> insertRow(
    _is.DatabaseSession session,
    Review row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Review>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Review]s in the list and returns the resulting rows.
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
  /// The returned [Review]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Review>> upsert(
    _is.DatabaseSession session,
    List<Review> rows, {
    required _is.ColumnSelections<ReviewTable> conflictColumns,
    _is.ColumnSelections<ReviewTable>? updateColumns,
    _is.WhereExpressionBuilder<ReviewTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Review>(
      rows,
      conflictColumns: conflictColumns(Review.t),
      updateColumns: updateColumns?.call(Review.t),
      updateWhere: updateWhere?.call(Review.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Review] and returns the resulting row.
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
  /// The returned [Review] will have its `id` field set.
  Future<Review?> upsertRow(
    _is.DatabaseSession session,
    Review row, {
    required _is.ColumnSelections<ReviewTable> conflictColumns,
    _is.ColumnSelections<ReviewTable>? updateColumns,
    _is.WhereExpressionBuilder<ReviewTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Review>(
      row,
      conflictColumns: conflictColumns(Review.t),
      updateColumns: updateColumns?.call(Review.t),
      updateWhere: updateWhere?.call(Review.t),
      transaction: transaction,
    );
  }

  /// Updates all [Review]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Review>> update(
    _is.DatabaseSession session,
    List<Review> rows, {
    _is.ColumnSelections<ReviewTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Review>(
      rows,
      columns: columns?.call(Review.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Review]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Review> updateRow(
    _is.DatabaseSession session,
    Review row, {
    _is.ColumnSelections<ReviewTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Review>(
      row,
      columns: columns?.call(Review.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Review] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Review?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ReviewUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Review>(
      id,
      columnValues: columnValues(Review.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Review]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Review>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ReviewUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ReviewTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReviewTable>? orderBy,
    _is.OrderByListBuilder<ReviewTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Review>(
      columnValues: columnValues(Review.t.updateTable),
      where: where(Review.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Review.t),
      orderByList: orderByList?.call(Review.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Review]s in the list and returns the deleted rows.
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
  Future<List<Review>> delete(
    _is.DatabaseSession session,
    List<Review> rows, {
    _is.OrderByBuilder<ReviewTable>? orderBy,
    _is.OrderByListBuilder<ReviewTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Review>(
      rows,
      orderBy: orderBy?.call(Review.t),
      orderByList: orderByList?.call(Review.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Review].
  Future<Review> deleteRow(
    _is.DatabaseSession session,
    Review row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Review>(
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
  Future<List<Review>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReviewTable> where,
    _is.OrderByBuilder<ReviewTable>? orderBy,
    _is.OrderByListBuilder<ReviewTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Review>(
      where: where(Review.t),
      orderBy: orderBy?.call(Review.t),
      orderByList: orderByList?.call(Review.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReviewTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Review>(
      where: where?.call(Review.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Review] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReviewTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Review>(
      where: where(Review.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
