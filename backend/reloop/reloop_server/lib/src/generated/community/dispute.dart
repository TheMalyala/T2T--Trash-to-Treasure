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

/// Dispute raised on a transaction or collection request.
abstract class Dispute
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Dispute._({
    this.id,
    required this.disputeCode,
    required this.raisedByUserId,
    this.againstUserId,
    this.transactionId,
    this.collectionRequestId,
    required this.reason,
    required this.description,
    String? status,
    this.resolutionNotes,
    this.resolvedByUserId,
    this.resolvedAt,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? 'open';

  factory Dispute({
    int? id,
    required String disputeCode,
    required int raisedByUserId,
    int? againstUserId,
    int? transactionId,
    int? collectionRequestId,
    required String reason,
    required String description,
    String? status,
    String? resolutionNotes,
    int? resolvedByUserId,
    DateTime? resolvedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _DisputeImpl;

  factory Dispute.fromJson(Map<String, dynamic> jsonSerialization) {
    return Dispute(
      id: jsonSerialization['id'] as int?,
      disputeCode: jsonSerialization['disputeCode'] as String,
      raisedByUserId: jsonSerialization['raisedByUserId'] as int,
      againstUserId: jsonSerialization['againstUserId'] as int?,
      transactionId: jsonSerialization['transactionId'] as int?,
      collectionRequestId: jsonSerialization['collectionRequestId'] as int?,
      reason: jsonSerialization['reason'] as String,
      description: jsonSerialization['description'] as String,
      status: jsonSerialization['status'] as String?,
      resolutionNotes: jsonSerialization['resolutionNotes'] as String?,
      resolvedByUserId: jsonSerialization['resolvedByUserId'] as int?,
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = DisputeTable();

  static const db = DisputeRepository._();

  @override
  int? id;

  String disputeCode;

  int raisedByUserId;

  int? againstUserId;

  int? transactionId;

  int? collectionRequestId;

  String reason;

  String description;

  String status;

  String? resolutionNotes;

  int? resolvedByUserId;

  DateTime? resolvedAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Dispute]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Dispute copyWith({
    int? id,
    String? disputeCode,
    int? raisedByUserId,
    int? againstUserId,
    int? transactionId,
    int? collectionRequestId,
    String? reason,
    String? description,
    String? status,
    String? resolutionNotes,
    int? resolvedByUserId,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Dispute',
      if (id != null) 'id': id,
      'disputeCode': disputeCode,
      'raisedByUserId': raisedByUserId,
      if (againstUserId != null) 'againstUserId': againstUserId,
      if (transactionId != null) 'transactionId': transactionId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'reason': reason,
      'description': description,
      'status': status,
      if (resolutionNotes != null) 'resolutionNotes': resolutionNotes,
      if (resolvedByUserId != null) 'resolvedByUserId': resolvedByUserId,
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Dispute',
      if (id != null) 'id': id,
      'disputeCode': disputeCode,
      'raisedByUserId': raisedByUserId,
      if (againstUserId != null) 'againstUserId': againstUserId,
      if (transactionId != null) 'transactionId': transactionId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'reason': reason,
      'description': description,
      'status': status,
      if (resolutionNotes != null) 'resolutionNotes': resolutionNotes,
      if (resolvedByUserId != null) 'resolvedByUserId': resolvedByUserId,
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static DisputeInclude include() {
    return DisputeInclude._();
  }

  static DisputeIncludeList includeList({
    _is.WhereExpressionBuilder<DisputeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DisputeTable>? orderBy,
    _is.OrderByListBuilder<DisputeTable>? orderByList,
    DisputeInclude? include,
  }) {
    return DisputeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Dispute.t),
      orderByList: orderByList?.call(Dispute.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DisputeImpl extends Dispute {
  _DisputeImpl({
    int? id,
    required String disputeCode,
    required int raisedByUserId,
    int? againstUserId,
    int? transactionId,
    int? collectionRequestId,
    required String reason,
    required String description,
    String? status,
    String? resolutionNotes,
    int? resolvedByUserId,
    DateTime? resolvedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         disputeCode: disputeCode,
         raisedByUserId: raisedByUserId,
         againstUserId: againstUserId,
         transactionId: transactionId,
         collectionRequestId: collectionRequestId,
         reason: reason,
         description: description,
         status: status,
         resolutionNotes: resolutionNotes,
         resolvedByUserId: resolvedByUserId,
         resolvedAt: resolvedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Dispute]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Dispute copyWith({
    Object? id = _Undefined,
    String? disputeCode,
    int? raisedByUserId,
    Object? againstUserId = _Undefined,
    Object? transactionId = _Undefined,
    Object? collectionRequestId = _Undefined,
    String? reason,
    String? description,
    String? status,
    Object? resolutionNotes = _Undefined,
    Object? resolvedByUserId = _Undefined,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Dispute(
      id: id is int? ? id : this.id,
      disputeCode: disputeCode ?? this.disputeCode,
      raisedByUserId: raisedByUserId ?? this.raisedByUserId,
      againstUserId: againstUserId is int? ? againstUserId : this.againstUserId,
      transactionId: transactionId is int? ? transactionId : this.transactionId,
      collectionRequestId: collectionRequestId is int?
          ? collectionRequestId
          : this.collectionRequestId,
      reason: reason ?? this.reason,
      description: description ?? this.description,
      status: status ?? this.status,
      resolutionNotes: resolutionNotes is String?
          ? resolutionNotes
          : this.resolutionNotes,
      resolvedByUserId: resolvedByUserId is int?
          ? resolvedByUserId
          : this.resolvedByUserId,
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class DisputeUpdateTable extends _is.UpdateTable<DisputeTable> {
  DisputeUpdateTable(super.table);

  _is.ColumnValue<String, String> disputeCode(String value) => _is.ColumnValue(
    table.disputeCode,
    value,
  );

  _is.ColumnValue<int, int> raisedByUserId(int value) => _is.ColumnValue(
    table.raisedByUserId,
    value,
  );

  _is.ColumnValue<int, int> againstUserId(int? value) => _is.ColumnValue(
    table.againstUserId,
    value,
  );

  _is.ColumnValue<int, int> transactionId(int? value) => _is.ColumnValue(
    table.transactionId,
    value,
  );

  _is.ColumnValue<int, int> collectionRequestId(int? value) => _is.ColumnValue(
    table.collectionRequestId,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> resolutionNotes(String? value) =>
      _is.ColumnValue(
        table.resolutionNotes,
        value,
      );

  _is.ColumnValue<int, int> resolvedByUserId(int? value) => _is.ColumnValue(
    table.resolvedByUserId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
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

class DisputeTable extends _is.Table<int?> {
  DisputeTable({super.tableRelation}) : super(tableName: 'disputes') {
    updateTable = DisputeUpdateTable(this);
    disputeCode = _is.ColumnString(
      'disputeCode',
      this,
    );
    raisedByUserId = _is.ColumnInt(
      'raisedByUserId',
      this,
    );
    againstUserId = _is.ColumnInt(
      'againstUserId',
      this,
    );
    transactionId = _is.ColumnInt(
      'transactionId',
      this,
    );
    collectionRequestId = _is.ColumnInt(
      'collectionRequestId',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    resolutionNotes = _is.ColumnString(
      'resolutionNotes',
      this,
    );
    resolvedByUserId = _is.ColumnInt(
      'resolvedByUserId',
      this,
    );
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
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

  late final DisputeUpdateTable updateTable;

  late final _is.ColumnString disputeCode;

  late final _is.ColumnInt raisedByUserId;

  late final _is.ColumnInt againstUserId;

  late final _is.ColumnInt transactionId;

  late final _is.ColumnInt collectionRequestId;

  late final _is.ColumnString reason;

  late final _is.ColumnString description;

  late final _is.ColumnString status;

  late final _is.ColumnString resolutionNotes;

  late final _is.ColumnInt resolvedByUserId;

  late final _is.ColumnDateTime resolvedAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    disputeCode,
    raisedByUserId,
    againstUserId,
    transactionId,
    collectionRequestId,
    reason,
    description,
    status,
    resolutionNotes,
    resolvedByUserId,
    resolvedAt,
    createdAt,
    updatedAt,
  ];
}

class DisputeInclude extends _is.IncludeObject {
  DisputeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Dispute.t;
}

class DisputeIncludeList extends _is.IncludeList {
  DisputeIncludeList._({
    _is.WhereExpressionBuilder<DisputeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Dispute.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Dispute.t;
}

class DisputeRepository {
  const DisputeRepository._();

  /// Returns a list of [Dispute]s matching the given query parameters.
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
  Future<List<Dispute>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DisputeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DisputeTable>? orderBy,
    _is.OrderByListBuilder<DisputeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Dispute>(
      where: where?.call(Dispute.t),
      orderBy: orderBy?.call(Dispute.t),
      orderByList: orderByList?.call(Dispute.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Dispute]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Dispute.t`.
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
  _ida.Stream<List<Dispute>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DisputeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DisputeTable>? orderBy,
    _is.OrderByListBuilder<DisputeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Dispute>(
      where: where?.call(Dispute.t),
      orderBy: orderBy?.call(Dispute.t),
      orderByList: orderByList?.call(Dispute.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Dispute] matching the given query parameters.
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
  Future<Dispute?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DisputeTable>? where,
    int? offset,
    _is.OrderByBuilder<DisputeTable>? orderBy,
    _is.OrderByListBuilder<DisputeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Dispute>(
      where: where?.call(Dispute.t),
      orderBy: orderBy?.call(Dispute.t),
      orderByList: orderByList?.call(Dispute.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Dispute] by its [id] or null if no such row exists.
  Future<Dispute?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Dispute>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Dispute]s in the list and returns the inserted rows.
  ///
  /// The returned [Dispute]s will have their `id` fields set.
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
  Future<List<Dispute>> insert(
    _is.DatabaseSession session,
    List<Dispute> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Dispute>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Dispute] and returns the inserted row.
  ///
  /// The returned [Dispute] will have its `id` field set.
  Future<Dispute> insertRow(
    _is.DatabaseSession session,
    Dispute row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Dispute>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Dispute]s in the list and returns the resulting rows.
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
  /// The returned [Dispute]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Dispute>> upsert(
    _is.DatabaseSession session,
    List<Dispute> rows, {
    required _is.ColumnSelections<DisputeTable> conflictColumns,
    _is.ColumnSelections<DisputeTable>? updateColumns,
    _is.WhereExpressionBuilder<DisputeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Dispute>(
      rows,
      conflictColumns: conflictColumns(Dispute.t),
      updateColumns: updateColumns?.call(Dispute.t),
      updateWhere: updateWhere?.call(Dispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Dispute] and returns the resulting row.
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
  /// The returned [Dispute] will have its `id` field set.
  Future<Dispute?> upsertRow(
    _is.DatabaseSession session,
    Dispute row, {
    required _is.ColumnSelections<DisputeTable> conflictColumns,
    _is.ColumnSelections<DisputeTable>? updateColumns,
    _is.WhereExpressionBuilder<DisputeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Dispute>(
      row,
      conflictColumns: conflictColumns(Dispute.t),
      updateColumns: updateColumns?.call(Dispute.t),
      updateWhere: updateWhere?.call(Dispute.t),
      transaction: transaction,
    );
  }

  /// Updates all [Dispute]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Dispute>> update(
    _is.DatabaseSession session,
    List<Dispute> rows, {
    _is.ColumnSelections<DisputeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Dispute>(
      rows,
      columns: columns?.call(Dispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Dispute]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Dispute> updateRow(
    _is.DatabaseSession session,
    Dispute row, {
    _is.ColumnSelections<DisputeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Dispute>(
      row,
      columns: columns?.call(Dispute.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Dispute] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Dispute?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DisputeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Dispute>(
      id,
      columnValues: columnValues(Dispute.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Dispute]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Dispute>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DisputeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DisputeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DisputeTable>? orderBy,
    _is.OrderByListBuilder<DisputeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Dispute>(
      columnValues: columnValues(Dispute.t.updateTable),
      where: where(Dispute.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Dispute.t),
      orderByList: orderByList?.call(Dispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Dispute]s in the list and returns the deleted rows.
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
  Future<List<Dispute>> delete(
    _is.DatabaseSession session,
    List<Dispute> rows, {
    _is.OrderByBuilder<DisputeTable>? orderBy,
    _is.OrderByListBuilder<DisputeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Dispute>(
      rows,
      orderBy: orderBy?.call(Dispute.t),
      orderByList: orderByList?.call(Dispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Dispute].
  Future<Dispute> deleteRow(
    _is.DatabaseSession session,
    Dispute row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Dispute>(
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
  Future<List<Dispute>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DisputeTable> where,
    _is.OrderByBuilder<DisputeTable>? orderBy,
    _is.OrderByListBuilder<DisputeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Dispute>(
      where: where(Dispute.t),
      orderBy: orderBy?.call(Dispute.t),
      orderByList: orderByList?.call(Dispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DisputeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Dispute>(
      where: where?.call(Dispute.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Dispute] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DisputeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Dispute>(
      where: where(Dispute.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
