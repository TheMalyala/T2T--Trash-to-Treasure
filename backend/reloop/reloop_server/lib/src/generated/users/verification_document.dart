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

/// KYC / EPR compliance verification document submitted by a user or business.
abstract class VerificationDocument
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  VerificationDocument._({
    this.id,
    required this.userId,
    this.businessProfileId,
    required this.documentType,
    required this.documentUrl,
    this.documentNumber,
    String? status,
    this.reviewNotes,
    this.reviewedByUserId,
    this.reviewedAt,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? 'pending';

  factory VerificationDocument({
    int? id,
    required int userId,
    int? businessProfileId,
    required String documentType,
    required String documentUrl,
    String? documentNumber,
    String? status,
    String? reviewNotes,
    int? reviewedByUserId,
    DateTime? reviewedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _VerificationDocumentImpl;

  factory VerificationDocument.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return VerificationDocument(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      businessProfileId: jsonSerialization['businessProfileId'] as int?,
      documentType: jsonSerialization['documentType'] as String,
      documentUrl: jsonSerialization['documentUrl'] as String,
      documentNumber: jsonSerialization['documentNumber'] as String?,
      status: jsonSerialization['status'] as String?,
      reviewNotes: jsonSerialization['reviewNotes'] as String?,
      reviewedByUserId: jsonSerialization['reviewedByUserId'] as int?,
      reviewedAt: jsonSerialization['reviewedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['reviewedAt']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = VerificationDocumentTable();

  static const db = VerificationDocumentRepository._();

  @override
  int? id;

  int userId;

  int? businessProfileId;

  String documentType;

  String documentUrl;

  String? documentNumber;

  String status;

  String? reviewNotes;

  int? reviewedByUserId;

  DateTime? reviewedAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [VerificationDocument]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  VerificationDocument copyWith({
    int? id,
    int? userId,
    int? businessProfileId,
    String? documentType,
    String? documentUrl,
    String? documentNumber,
    String? status,
    String? reviewNotes,
    int? reviewedByUserId,
    DateTime? reviewedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VerificationDocument',
      if (id != null) 'id': id,
      'userId': userId,
      if (businessProfileId != null) 'businessProfileId': businessProfileId,
      'documentType': documentType,
      'documentUrl': documentUrl,
      if (documentNumber != null) 'documentNumber': documentNumber,
      'status': status,
      if (reviewNotes != null) 'reviewNotes': reviewNotes,
      if (reviewedByUserId != null) 'reviewedByUserId': reviewedByUserId,
      if (reviewedAt != null) 'reviewedAt': reviewedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VerificationDocument',
      if (id != null) 'id': id,
      'userId': userId,
      if (businessProfileId != null) 'businessProfileId': businessProfileId,
      'documentType': documentType,
      'documentUrl': documentUrl,
      if (documentNumber != null) 'documentNumber': documentNumber,
      'status': status,
      if (reviewNotes != null) 'reviewNotes': reviewNotes,
      if (reviewedByUserId != null) 'reviewedByUserId': reviewedByUserId,
      if (reviewedAt != null) 'reviewedAt': reviewedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static VerificationDocumentInclude include() {
    return VerificationDocumentInclude._();
  }

  static VerificationDocumentIncludeList includeList({
    _is.WhereExpressionBuilder<VerificationDocumentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VerificationDocumentTable>? orderBy,
    _is.OrderByListBuilder<VerificationDocumentTable>? orderByList,
    VerificationDocumentInclude? include,
  }) {
    return VerificationDocumentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VerificationDocument.t),
      orderByList: orderByList?.call(VerificationDocument.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VerificationDocumentImpl extends VerificationDocument {
  _VerificationDocumentImpl({
    int? id,
    required int userId,
    int? businessProfileId,
    required String documentType,
    required String documentUrl,
    String? documentNumber,
    String? status,
    String? reviewNotes,
    int? reviewedByUserId,
    DateTime? reviewedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         businessProfileId: businessProfileId,
         documentType: documentType,
         documentUrl: documentUrl,
         documentNumber: documentNumber,
         status: status,
         reviewNotes: reviewNotes,
         reviewedByUserId: reviewedByUserId,
         reviewedAt: reviewedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [VerificationDocument]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  VerificationDocument copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? businessProfileId = _Undefined,
    String? documentType,
    String? documentUrl,
    Object? documentNumber = _Undefined,
    String? status,
    Object? reviewNotes = _Undefined,
    Object? reviewedByUserId = _Undefined,
    DateTime? reviewedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return VerificationDocument(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      businessProfileId: businessProfileId is int?
          ? businessProfileId
          : this.businessProfileId,
      documentType: documentType ?? this.documentType,
      documentUrl: documentUrl ?? this.documentUrl,
      documentNumber: documentNumber is String?
          ? documentNumber
          : this.documentNumber,
      status: status ?? this.status,
      reviewNotes: reviewNotes is String? ? reviewNotes : this.reviewNotes,
      reviewedByUserId: reviewedByUserId is int?
          ? reviewedByUserId
          : this.reviewedByUserId,
      reviewedAt: reviewedAt is _is.UndefinedSentinel
          ? this.reviewedAt
          : reviewedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class VerificationDocumentUpdateTable
    extends _is.UpdateTable<VerificationDocumentTable> {
  VerificationDocumentUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> businessProfileId(int? value) => _is.ColumnValue(
    table.businessProfileId,
    value,
  );

  _is.ColumnValue<String, String> documentType(String value) => _is.ColumnValue(
    table.documentType,
    value,
  );

  _is.ColumnValue<String, String> documentUrl(String value) => _is.ColumnValue(
    table.documentUrl,
    value,
  );

  _is.ColumnValue<String, String> documentNumber(String? value) =>
      _is.ColumnValue(
        table.documentNumber,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> reviewNotes(String? value) => _is.ColumnValue(
    table.reviewNotes,
    value,
  );

  _is.ColumnValue<int, int> reviewedByUserId(int? value) => _is.ColumnValue(
    table.reviewedByUserId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> reviewedAt(DateTime? value) =>
      _is.ColumnValue(
        table.reviewedAt,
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

class VerificationDocumentTable extends _is.Table<int?> {
  VerificationDocumentTable({super.tableRelation})
    : super(tableName: 'verification_documents') {
    updateTable = VerificationDocumentUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    businessProfileId = _is.ColumnInt(
      'businessProfileId',
      this,
    );
    documentType = _is.ColumnString(
      'documentType',
      this,
    );
    documentUrl = _is.ColumnString(
      'documentUrl',
      this,
    );
    documentNumber = _is.ColumnString(
      'documentNumber',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    reviewNotes = _is.ColumnString(
      'reviewNotes',
      this,
    );
    reviewedByUserId = _is.ColumnInt(
      'reviewedByUserId',
      this,
    );
    reviewedAt = _is.ColumnDateTime(
      'reviewedAt',
      this,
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

  late final VerificationDocumentUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnInt businessProfileId;

  late final _is.ColumnString documentType;

  late final _is.ColumnString documentUrl;

  late final _is.ColumnString documentNumber;

  late final _is.ColumnString status;

  late final _is.ColumnString reviewNotes;

  late final _is.ColumnInt reviewedByUserId;

  late final _is.ColumnDateTime reviewedAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    businessProfileId,
    documentType,
    documentUrl,
    documentNumber,
    status,
    reviewNotes,
    reviewedByUserId,
    reviewedAt,
    createdAt,
    updatedAt,
  ];
}

class VerificationDocumentInclude extends _is.IncludeObject {
  VerificationDocumentInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => VerificationDocument.t;
}

class VerificationDocumentIncludeList extends _is.IncludeList {
  VerificationDocumentIncludeList._({
    _is.WhereExpressionBuilder<VerificationDocumentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(VerificationDocument.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => VerificationDocument.t;
}

class VerificationDocumentRepository {
  const VerificationDocumentRepository._();

  /// Returns a list of [VerificationDocument]s matching the given query parameters.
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
  Future<List<VerificationDocument>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VerificationDocumentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VerificationDocumentTable>? orderBy,
    _is.OrderByListBuilder<VerificationDocumentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<VerificationDocument>(
      where: where?.call(VerificationDocument.t),
      orderBy: orderBy?.call(VerificationDocument.t),
      orderByList: orderByList?.call(VerificationDocument.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [VerificationDocument]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `VerificationDocument.t`.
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
  _ida.Stream<List<VerificationDocument>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VerificationDocumentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VerificationDocumentTable>? orderBy,
    _is.OrderByListBuilder<VerificationDocumentTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<VerificationDocument>(
      where: where?.call(VerificationDocument.t),
      orderBy: orderBy?.call(VerificationDocument.t),
      orderByList: orderByList?.call(VerificationDocument.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [VerificationDocument] matching the given query parameters.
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
  Future<VerificationDocument?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VerificationDocumentTable>? where,
    int? offset,
    _is.OrderByBuilder<VerificationDocumentTable>? orderBy,
    _is.OrderByListBuilder<VerificationDocumentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<VerificationDocument>(
      where: where?.call(VerificationDocument.t),
      orderBy: orderBy?.call(VerificationDocument.t),
      orderByList: orderByList?.call(VerificationDocument.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [VerificationDocument] by its [id] or null if no such row exists.
  Future<VerificationDocument?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<VerificationDocument>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [VerificationDocument]s in the list and returns the inserted rows.
  ///
  /// The returned [VerificationDocument]s will have their `id` fields set.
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
  Future<List<VerificationDocument>> insert(
    _is.DatabaseSession session,
    List<VerificationDocument> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<VerificationDocument>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [VerificationDocument] and returns the inserted row.
  ///
  /// The returned [VerificationDocument] will have its `id` field set.
  Future<VerificationDocument> insertRow(
    _is.DatabaseSession session,
    VerificationDocument row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<VerificationDocument>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [VerificationDocument]s in the list and returns the resulting rows.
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
  /// The returned [VerificationDocument]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VerificationDocument>> upsert(
    _is.DatabaseSession session,
    List<VerificationDocument> rows, {
    required _is.ColumnSelections<VerificationDocumentTable> conflictColumns,
    _is.ColumnSelections<VerificationDocumentTable>? updateColumns,
    _is.WhereExpressionBuilder<VerificationDocumentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<VerificationDocument>(
      rows,
      conflictColumns: conflictColumns(VerificationDocument.t),
      updateColumns: updateColumns?.call(VerificationDocument.t),
      updateWhere: updateWhere?.call(VerificationDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [VerificationDocument] and returns the resulting row.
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
  /// The returned [VerificationDocument] will have its `id` field set.
  Future<VerificationDocument?> upsertRow(
    _is.DatabaseSession session,
    VerificationDocument row, {
    required _is.ColumnSelections<VerificationDocumentTable> conflictColumns,
    _is.ColumnSelections<VerificationDocumentTable>? updateColumns,
    _is.WhereExpressionBuilder<VerificationDocumentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<VerificationDocument>(
      row,
      conflictColumns: conflictColumns(VerificationDocument.t),
      updateColumns: updateColumns?.call(VerificationDocument.t),
      updateWhere: updateWhere?.call(VerificationDocument.t),
      transaction: transaction,
    );
  }

  /// Updates all [VerificationDocument]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VerificationDocument>> update(
    _is.DatabaseSession session,
    List<VerificationDocument> rows, {
    _is.ColumnSelections<VerificationDocumentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<VerificationDocument>(
      rows,
      columns: columns?.call(VerificationDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [VerificationDocument]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<VerificationDocument> updateRow(
    _is.DatabaseSession session,
    VerificationDocument row, {
    _is.ColumnSelections<VerificationDocumentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<VerificationDocument>(
      row,
      columns: columns?.call(VerificationDocument.t),
      transaction: transaction,
    );
  }

  /// Updates a single [VerificationDocument] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<VerificationDocument?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<VerificationDocumentUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<VerificationDocument>(
      id,
      columnValues: columnValues(VerificationDocument.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [VerificationDocument]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VerificationDocument>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<VerificationDocumentUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<VerificationDocumentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VerificationDocumentTable>? orderBy,
    _is.OrderByListBuilder<VerificationDocumentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<VerificationDocument>(
      columnValues: columnValues(VerificationDocument.t.updateTable),
      where: where(VerificationDocument.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VerificationDocument.t),
      orderByList: orderByList?.call(VerificationDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [VerificationDocument]s in the list and returns the deleted rows.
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
  Future<List<VerificationDocument>> delete(
    _is.DatabaseSession session,
    List<VerificationDocument> rows, {
    _is.OrderByBuilder<VerificationDocumentTable>? orderBy,
    _is.OrderByListBuilder<VerificationDocumentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<VerificationDocument>(
      rows,
      orderBy: orderBy?.call(VerificationDocument.t),
      orderByList: orderByList?.call(VerificationDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [VerificationDocument].
  Future<VerificationDocument> deleteRow(
    _is.DatabaseSession session,
    VerificationDocument row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<VerificationDocument>(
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
  Future<List<VerificationDocument>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VerificationDocumentTable> where,
    _is.OrderByBuilder<VerificationDocumentTable>? orderBy,
    _is.OrderByListBuilder<VerificationDocumentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<VerificationDocument>(
      where: where(VerificationDocument.t),
      orderBy: orderBy?.call(VerificationDocument.t),
      orderByList: orderByList?.call(VerificationDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VerificationDocumentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<VerificationDocument>(
      where: where?.call(VerificationDocument.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [VerificationDocument] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VerificationDocumentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<VerificationDocument>(
      where: where(VerificationDocument.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
