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

/// Weighbridge or optical quantity verification record.
abstract class QuantityVerification
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  QuantityVerification._({
    this.id,
    required this.collectionRecordId,
    required this.verifiedByUserId,
    required this.claimedWeightKg,
    required this.verifiedWeightKg,
    required this.discrepancyKg,
    this.moisturePercent,
    this.purityPercent,
    String? method,
    String? status,
    this.notes,
    required this.verifiedAt,
  }) : method = method ?? 'digital_scale',
       status = status ?? 'verified';

  factory QuantityVerification({
    int? id,
    required int collectionRecordId,
    required int verifiedByUserId,
    required double claimedWeightKg,
    required double verifiedWeightKg,
    required double discrepancyKg,
    double? moisturePercent,
    double? purityPercent,
    String? method,
    String? status,
    String? notes,
    required DateTime verifiedAt,
  }) = _QuantityVerificationImpl;

  factory QuantityVerification.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return QuantityVerification(
      id: jsonSerialization['id'] as int?,
      collectionRecordId: jsonSerialization['collectionRecordId'] as int,
      verifiedByUserId: jsonSerialization['verifiedByUserId'] as int,
      claimedWeightKg: (jsonSerialization['claimedWeightKg'] as num).toDouble(),
      verifiedWeightKg: (jsonSerialization['verifiedWeightKg'] as num)
          .toDouble(),
      discrepancyKg: (jsonSerialization['discrepancyKg'] as num).toDouble(),
      moisturePercent: (jsonSerialization['moisturePercent'] as num?)
          ?.toDouble(),
      purityPercent: (jsonSerialization['purityPercent'] as num?)?.toDouble(),
      method: jsonSerialization['method'] as String?,
      status: jsonSerialization['status'] as String?,
      notes: jsonSerialization['notes'] as String?,
      verifiedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['verifiedAt'],
      ),
    );
  }

  static final t = QuantityVerificationTable();

  static const db = QuantityVerificationRepository._();

  @override
  int? id;

  int collectionRecordId;

  int verifiedByUserId;

  double claimedWeightKg;

  double verifiedWeightKg;

  double discrepancyKg;

  double? moisturePercent;

  double? purityPercent;

  String method;

  String status;

  String? notes;

  DateTime verifiedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [QuantityVerification]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuantityVerification copyWith({
    int? id,
    int? collectionRecordId,
    int? verifiedByUserId,
    double? claimedWeightKg,
    double? verifiedWeightKg,
    double? discrepancyKg,
    double? moisturePercent,
    double? purityPercent,
    String? method,
    String? status,
    String? notes,
    DateTime? verifiedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuantityVerification',
      if (id != null) 'id': id,
      'collectionRecordId': collectionRecordId,
      'verifiedByUserId': verifiedByUserId,
      'claimedWeightKg': claimedWeightKg,
      'verifiedWeightKg': verifiedWeightKg,
      'discrepancyKg': discrepancyKg,
      if (moisturePercent != null) 'moisturePercent': moisturePercent,
      if (purityPercent != null) 'purityPercent': purityPercent,
      'method': method,
      'status': status,
      if (notes != null) 'notes': notes,
      'verifiedAt': verifiedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuantityVerification',
      if (id != null) 'id': id,
      'collectionRecordId': collectionRecordId,
      'verifiedByUserId': verifiedByUserId,
      'claimedWeightKg': claimedWeightKg,
      'verifiedWeightKg': verifiedWeightKg,
      'discrepancyKg': discrepancyKg,
      if (moisturePercent != null) 'moisturePercent': moisturePercent,
      if (purityPercent != null) 'purityPercent': purityPercent,
      'method': method,
      'status': status,
      if (notes != null) 'notes': notes,
      'verifiedAt': verifiedAt.toJson(),
    };
  }

  static QuantityVerificationInclude include() {
    return QuantityVerificationInclude._();
  }

  static QuantityVerificationIncludeList includeList({
    _is.WhereExpressionBuilder<QuantityVerificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuantityVerificationTable>? orderBy,
    _is.OrderByListBuilder<QuantityVerificationTable>? orderByList,
    QuantityVerificationInclude? include,
  }) {
    return QuantityVerificationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuantityVerification.t),
      orderByList: orderByList?.call(QuantityVerification.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuantityVerificationImpl extends QuantityVerification {
  _QuantityVerificationImpl({
    int? id,
    required int collectionRecordId,
    required int verifiedByUserId,
    required double claimedWeightKg,
    required double verifiedWeightKg,
    required double discrepancyKg,
    double? moisturePercent,
    double? purityPercent,
    String? method,
    String? status,
    String? notes,
    required DateTime verifiedAt,
  }) : super._(
         id: id,
         collectionRecordId: collectionRecordId,
         verifiedByUserId: verifiedByUserId,
         claimedWeightKg: claimedWeightKg,
         verifiedWeightKg: verifiedWeightKg,
         discrepancyKg: discrepancyKg,
         moisturePercent: moisturePercent,
         purityPercent: purityPercent,
         method: method,
         status: status,
         notes: notes,
         verifiedAt: verifiedAt,
       );

  /// Returns a shallow copy of this [QuantityVerification]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuantityVerification copyWith({
    Object? id = _Undefined,
    int? collectionRecordId,
    int? verifiedByUserId,
    double? claimedWeightKg,
    double? verifiedWeightKg,
    double? discrepancyKg,
    Object? moisturePercent = _Undefined,
    Object? purityPercent = _Undefined,
    String? method,
    String? status,
    Object? notes = _Undefined,
    DateTime? verifiedAt,
  }) {
    return QuantityVerification(
      id: id is int? ? id : this.id,
      collectionRecordId: collectionRecordId ?? this.collectionRecordId,
      verifiedByUserId: verifiedByUserId ?? this.verifiedByUserId,
      claimedWeightKg: claimedWeightKg ?? this.claimedWeightKg,
      verifiedWeightKg: verifiedWeightKg ?? this.verifiedWeightKg,
      discrepancyKg: discrepancyKg ?? this.discrepancyKg,
      moisturePercent: moisturePercent is double?
          ? moisturePercent
          : this.moisturePercent,
      purityPercent: purityPercent is double?
          ? purityPercent
          : this.purityPercent,
      method: method ?? this.method,
      status: status ?? this.status,
      notes: notes is String? ? notes : this.notes,
      verifiedAt: verifiedAt ?? this.verifiedAt,
    );
  }
}

class QuantityVerificationUpdateTable
    extends _is.UpdateTable<QuantityVerificationTable> {
  QuantityVerificationUpdateTable(super.table);

  _is.ColumnValue<int, int> collectionRecordId(int value) => _is.ColumnValue(
    table.collectionRecordId,
    value,
  );

  _is.ColumnValue<int, int> verifiedByUserId(int value) => _is.ColumnValue(
    table.verifiedByUserId,
    value,
  );

  _is.ColumnValue<double, double> claimedWeightKg(double value) =>
      _is.ColumnValue(
        table.claimedWeightKg,
        value,
      );

  _is.ColumnValue<double, double> verifiedWeightKg(double value) =>
      _is.ColumnValue(
        table.verifiedWeightKg,
        value,
      );

  _is.ColumnValue<double, double> discrepancyKg(double value) =>
      _is.ColumnValue(
        table.discrepancyKg,
        value,
      );

  _is.ColumnValue<double, double> moisturePercent(double? value) =>
      _is.ColumnValue(
        table.moisturePercent,
        value,
      );

  _is.ColumnValue<double, double> purityPercent(double? value) =>
      _is.ColumnValue(
        table.purityPercent,
        value,
      );

  _is.ColumnValue<String, String> method(String value) => _is.ColumnValue(
    table.method,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> verifiedAt(DateTime value) =>
      _is.ColumnValue(
        table.verifiedAt,
        value,
      );
}

class QuantityVerificationTable extends _is.Table<int?> {
  QuantityVerificationTable({super.tableRelation})
    : super(tableName: 'quantity_verifications') {
    updateTable = QuantityVerificationUpdateTable(this);
    collectionRecordId = _is.ColumnInt(
      'collectionRecordId',
      this,
    );
    verifiedByUserId = _is.ColumnInt(
      'verifiedByUserId',
      this,
    );
    claimedWeightKg = _is.ColumnDouble(
      'claimedWeightKg',
      this,
    );
    verifiedWeightKg = _is.ColumnDouble(
      'verifiedWeightKg',
      this,
    );
    discrepancyKg = _is.ColumnDouble(
      'discrepancyKg',
      this,
    );
    moisturePercent = _is.ColumnDouble(
      'moisturePercent',
      this,
    );
    purityPercent = _is.ColumnDouble(
      'purityPercent',
      this,
    );
    method = _is.ColumnString(
      'method',
      this,
      hasDefault: true,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    verifiedAt = _is.ColumnDateTime(
      'verifiedAt',
      this,
    );
  }

  late final QuantityVerificationUpdateTable updateTable;

  late final _is.ColumnInt collectionRecordId;

  late final _is.ColumnInt verifiedByUserId;

  late final _is.ColumnDouble claimedWeightKg;

  late final _is.ColumnDouble verifiedWeightKg;

  late final _is.ColumnDouble discrepancyKg;

  late final _is.ColumnDouble moisturePercent;

  late final _is.ColumnDouble purityPercent;

  late final _is.ColumnString method;

  late final _is.ColumnString status;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime verifiedAt;

  @override
  List<_is.Column> get columns => [
    id,
    collectionRecordId,
    verifiedByUserId,
    claimedWeightKg,
    verifiedWeightKg,
    discrepancyKg,
    moisturePercent,
    purityPercent,
    method,
    status,
    notes,
    verifiedAt,
  ];
}

class QuantityVerificationInclude extends _is.IncludeObject {
  QuantityVerificationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => QuantityVerification.t;
}

class QuantityVerificationIncludeList extends _is.IncludeList {
  QuantityVerificationIncludeList._({
    _is.WhereExpressionBuilder<QuantityVerificationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuantityVerification.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => QuantityVerification.t;
}

class QuantityVerificationRepository {
  const QuantityVerificationRepository._();

  /// Returns a list of [QuantityVerification]s matching the given query parameters.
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
  Future<List<QuantityVerification>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuantityVerificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuantityVerificationTable>? orderBy,
    _is.OrderByListBuilder<QuantityVerificationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuantityVerification>(
      where: where?.call(QuantityVerification.t),
      orderBy: orderBy?.call(QuantityVerification.t),
      orderByList: orderByList?.call(QuantityVerification.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [QuantityVerification]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `QuantityVerification.t`.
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
  _ida.Stream<List<QuantityVerification>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuantityVerificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuantityVerificationTable>? orderBy,
    _is.OrderByListBuilder<QuantityVerificationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<QuantityVerification>(
      where: where?.call(QuantityVerification.t),
      orderBy: orderBy?.call(QuantityVerification.t),
      orderByList: orderByList?.call(QuantityVerification.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [QuantityVerification] matching the given query parameters.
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
  Future<QuantityVerification?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuantityVerificationTable>? where,
    int? offset,
    _is.OrderByBuilder<QuantityVerificationTable>? orderBy,
    _is.OrderByListBuilder<QuantityVerificationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuantityVerification>(
      where: where?.call(QuantityVerification.t),
      orderBy: orderBy?.call(QuantityVerification.t),
      orderByList: orderByList?.call(QuantityVerification.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuantityVerification] by its [id] or null if no such row exists.
  Future<QuantityVerification?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuantityVerification>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuantityVerification]s in the list and returns the inserted rows.
  ///
  /// The returned [QuantityVerification]s will have their `id` fields set.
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
  Future<List<QuantityVerification>> insert(
    _is.DatabaseSession session,
    List<QuantityVerification> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuantityVerification>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuantityVerification] and returns the inserted row.
  ///
  /// The returned [QuantityVerification] will have its `id` field set.
  Future<QuantityVerification> insertRow(
    _is.DatabaseSession session,
    QuantityVerification row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuantityVerification>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuantityVerification]s in the list and returns the resulting rows.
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
  /// The returned [QuantityVerification]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuantityVerification>> upsert(
    _is.DatabaseSession session,
    List<QuantityVerification> rows, {
    required _is.ColumnSelections<QuantityVerificationTable> conflictColumns,
    _is.ColumnSelections<QuantityVerificationTable>? updateColumns,
    _is.WhereExpressionBuilder<QuantityVerificationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuantityVerification>(
      rows,
      conflictColumns: conflictColumns(QuantityVerification.t),
      updateColumns: updateColumns?.call(QuantityVerification.t),
      updateWhere: updateWhere?.call(QuantityVerification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuantityVerification] and returns the resulting row.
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
  /// The returned [QuantityVerification] will have its `id` field set.
  Future<QuantityVerification?> upsertRow(
    _is.DatabaseSession session,
    QuantityVerification row, {
    required _is.ColumnSelections<QuantityVerificationTable> conflictColumns,
    _is.ColumnSelections<QuantityVerificationTable>? updateColumns,
    _is.WhereExpressionBuilder<QuantityVerificationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuantityVerification>(
      row,
      conflictColumns: conflictColumns(QuantityVerification.t),
      updateColumns: updateColumns?.call(QuantityVerification.t),
      updateWhere: updateWhere?.call(QuantityVerification.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuantityVerification]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuantityVerification>> update(
    _is.DatabaseSession session,
    List<QuantityVerification> rows, {
    _is.ColumnSelections<QuantityVerificationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuantityVerification>(
      rows,
      columns: columns?.call(QuantityVerification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuantityVerification]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuantityVerification> updateRow(
    _is.DatabaseSession session,
    QuantityVerification row, {
    _is.ColumnSelections<QuantityVerificationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuantityVerification>(
      row,
      columns: columns?.call(QuantityVerification.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuantityVerification] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuantityVerification?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<QuantityVerificationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuantityVerification>(
      id,
      columnValues: columnValues(QuantityVerification.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuantityVerification]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuantityVerification>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuantityVerificationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<QuantityVerificationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuantityVerificationTable>? orderBy,
    _is.OrderByListBuilder<QuantityVerificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuantityVerification>(
      columnValues: columnValues(QuantityVerification.t.updateTable),
      where: where(QuantityVerification.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuantityVerification.t),
      orderByList: orderByList?.call(QuantityVerification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuantityVerification]s in the list and returns the deleted rows.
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
  Future<List<QuantityVerification>> delete(
    _is.DatabaseSession session,
    List<QuantityVerification> rows, {
    _is.OrderByBuilder<QuantityVerificationTable>? orderBy,
    _is.OrderByListBuilder<QuantityVerificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuantityVerification>(
      rows,
      orderBy: orderBy?.call(QuantityVerification.t),
      orderByList: orderByList?.call(QuantityVerification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuantityVerification].
  Future<QuantityVerification> deleteRow(
    _is.DatabaseSession session,
    QuantityVerification row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuantityVerification>(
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
  Future<List<QuantityVerification>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuantityVerificationTable> where,
    _is.OrderByBuilder<QuantityVerificationTable>? orderBy,
    _is.OrderByListBuilder<QuantityVerificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuantityVerification>(
      where: where(QuantityVerification.t),
      orderBy: orderBy?.call(QuantityVerification.t),
      orderByList: orderByList?.call(QuantityVerification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuantityVerificationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuantityVerification>(
      where: where?.call(QuantityVerification.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuantityVerification] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuantityVerificationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuantityVerification>(
      where: where(QuantityVerification.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
