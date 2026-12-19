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

/// Financial transaction ledger record tying orders, buyers, and sellers.
abstract class TransactionRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TransactionRecord._({
    this.id,
    required this.transactionCode,
    this.orderId,
    this.collectionRequestId,
    required this.buyerId,
    required this.sellerId,
    this.materialId,
    required this.amount,
    String? currency,
    double? platformFee,
    String? status,
    double? co2SavedKg,
    required this.createdAt,
    required this.updatedAt,
  }) : currency = currency ?? 'INR',
       platformFee = platformFee ?? 0.0,
       status = status ?? 'initiated',
       co2SavedKg = co2SavedKg ?? 0.0;

  factory TransactionRecord({
    int? id,
    required String transactionCode,
    int? orderId,
    int? collectionRequestId,
    required int buyerId,
    required int sellerId,
    int? materialId,
    required double amount,
    String? currency,
    double? platformFee,
    String? status,
    double? co2SavedKg,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TransactionRecordImpl;

  factory TransactionRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return TransactionRecord(
      id: jsonSerialization['id'] as int?,
      transactionCode: jsonSerialization['transactionCode'] as String,
      orderId: jsonSerialization['orderId'] as int?,
      collectionRequestId: jsonSerialization['collectionRequestId'] as int?,
      buyerId: jsonSerialization['buyerId'] as int,
      sellerId: jsonSerialization['sellerId'] as int,
      materialId: jsonSerialization['materialId'] as int?,
      amount: (jsonSerialization['amount'] as num).toDouble(),
      currency: jsonSerialization['currency'] as String?,
      platformFee: (jsonSerialization['platformFee'] as num?)?.toDouble(),
      status: jsonSerialization['status'] as String?,
      co2SavedKg: (jsonSerialization['co2SavedKg'] as num?)?.toDouble(),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = TransactionRecordTable();

  static const db = TransactionRecordRepository._();

  @override
  int? id;

  String transactionCode;

  int? orderId;

  int? collectionRequestId;

  int buyerId;

  int sellerId;

  int? materialId;

  double amount;

  String currency;

  double platformFee;

  String status;

  double co2SavedKg;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TransactionRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TransactionRecord copyWith({
    int? id,
    String? transactionCode,
    int? orderId,
    int? collectionRequestId,
    int? buyerId,
    int? sellerId,
    int? materialId,
    double? amount,
    String? currency,
    double? platformFee,
    String? status,
    double? co2SavedKg,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TransactionRecord',
      if (id != null) 'id': id,
      'transactionCode': transactionCode,
      if (orderId != null) 'orderId': orderId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      if (materialId != null) 'materialId': materialId,
      'amount': amount,
      'currency': currency,
      'platformFee': platformFee,
      'status': status,
      'co2SavedKg': co2SavedKg,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TransactionRecord',
      if (id != null) 'id': id,
      'transactionCode': transactionCode,
      if (orderId != null) 'orderId': orderId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      if (materialId != null) 'materialId': materialId,
      'amount': amount,
      'currency': currency,
      'platformFee': platformFee,
      'status': status,
      'co2SavedKg': co2SavedKg,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static TransactionRecordInclude include() {
    return TransactionRecordInclude._();
  }

  static TransactionRecordIncludeList includeList({
    _is.WhereExpressionBuilder<TransactionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TransactionRecordTable>? orderBy,
    _is.OrderByListBuilder<TransactionRecordTable>? orderByList,
    TransactionRecordInclude? include,
  }) {
    return TransactionRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TransactionRecord.t),
      orderByList: orderByList?.call(TransactionRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TransactionRecordImpl extends TransactionRecord {
  _TransactionRecordImpl({
    int? id,
    required String transactionCode,
    int? orderId,
    int? collectionRequestId,
    required int buyerId,
    required int sellerId,
    int? materialId,
    required double amount,
    String? currency,
    double? platformFee,
    String? status,
    double? co2SavedKg,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         transactionCode: transactionCode,
         orderId: orderId,
         collectionRequestId: collectionRequestId,
         buyerId: buyerId,
         sellerId: sellerId,
         materialId: materialId,
         amount: amount,
         currency: currency,
         platformFee: platformFee,
         status: status,
         co2SavedKg: co2SavedKg,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [TransactionRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TransactionRecord copyWith({
    Object? id = _Undefined,
    String? transactionCode,
    Object? orderId = _Undefined,
    Object? collectionRequestId = _Undefined,
    int? buyerId,
    int? sellerId,
    Object? materialId = _Undefined,
    double? amount,
    String? currency,
    double? platformFee,
    String? status,
    double? co2SavedKg,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TransactionRecord(
      id: id is int? ? id : this.id,
      transactionCode: transactionCode ?? this.transactionCode,
      orderId: orderId is int? ? orderId : this.orderId,
      collectionRequestId: collectionRequestId is int?
          ? collectionRequestId
          : this.collectionRequestId,
      buyerId: buyerId ?? this.buyerId,
      sellerId: sellerId ?? this.sellerId,
      materialId: materialId is int? ? materialId : this.materialId,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      platformFee: platformFee ?? this.platformFee,
      status: status ?? this.status,
      co2SavedKg: co2SavedKg ?? this.co2SavedKg,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class TransactionRecordUpdateTable
    extends _is.UpdateTable<TransactionRecordTable> {
  TransactionRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> transactionCode(String value) =>
      _is.ColumnValue(
        table.transactionCode,
        value,
      );

  _is.ColumnValue<int, int> orderId(int? value) => _is.ColumnValue(
    table.orderId,
    value,
  );

  _is.ColumnValue<int, int> collectionRequestId(int? value) => _is.ColumnValue(
    table.collectionRequestId,
    value,
  );

  _is.ColumnValue<int, int> buyerId(int value) => _is.ColumnValue(
    table.buyerId,
    value,
  );

  _is.ColumnValue<int, int> sellerId(int value) => _is.ColumnValue(
    table.sellerId,
    value,
  );

  _is.ColumnValue<int, int> materialId(int? value) => _is.ColumnValue(
    table.materialId,
    value,
  );

  _is.ColumnValue<double, double> amount(double value) => _is.ColumnValue(
    table.amount,
    value,
  );

  _is.ColumnValue<String, String> currency(String value) => _is.ColumnValue(
    table.currency,
    value,
  );

  _is.ColumnValue<double, double> platformFee(double value) => _is.ColumnValue(
    table.platformFee,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<double, double> co2SavedKg(double value) => _is.ColumnValue(
    table.co2SavedKg,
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

class TransactionRecordTable extends _is.Table<int?> {
  TransactionRecordTable({super.tableRelation})
    : super(tableName: 'transactions') {
    updateTable = TransactionRecordUpdateTable(this);
    transactionCode = _is.ColumnString(
      'transactionCode',
      this,
    );
    orderId = _is.ColumnInt(
      'orderId',
      this,
    );
    collectionRequestId = _is.ColumnInt(
      'collectionRequestId',
      this,
    );
    buyerId = _is.ColumnInt(
      'buyerId',
      this,
    );
    sellerId = _is.ColumnInt(
      'sellerId',
      this,
    );
    materialId = _is.ColumnInt(
      'materialId',
      this,
    );
    amount = _is.ColumnDouble(
      'amount',
      this,
    );
    currency = _is.ColumnString(
      'currency',
      this,
      hasDefault: true,
    );
    platformFee = _is.ColumnDouble(
      'platformFee',
      this,
      hasDefault: true,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    co2SavedKg = _is.ColumnDouble(
      'co2SavedKg',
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

  late final TransactionRecordUpdateTable updateTable;

  late final _is.ColumnString transactionCode;

  late final _is.ColumnInt orderId;

  late final _is.ColumnInt collectionRequestId;

  late final _is.ColumnInt buyerId;

  late final _is.ColumnInt sellerId;

  late final _is.ColumnInt materialId;

  late final _is.ColumnDouble amount;

  late final _is.ColumnString currency;

  late final _is.ColumnDouble platformFee;

  late final _is.ColumnString status;

  late final _is.ColumnDouble co2SavedKg;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    transactionCode,
    orderId,
    collectionRequestId,
    buyerId,
    sellerId,
    materialId,
    amount,
    currency,
    platformFee,
    status,
    co2SavedKg,
    createdAt,
    updatedAt,
  ];
}

class TransactionRecordInclude extends _is.IncludeObject {
  TransactionRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TransactionRecord.t;
}

class TransactionRecordIncludeList extends _is.IncludeList {
  TransactionRecordIncludeList._({
    _is.WhereExpressionBuilder<TransactionRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TransactionRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TransactionRecord.t;
}

class TransactionRecordRepository {
  const TransactionRecordRepository._();

  /// Returns a list of [TransactionRecord]s matching the given query parameters.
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
  Future<List<TransactionRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TransactionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TransactionRecordTable>? orderBy,
    _is.OrderByListBuilder<TransactionRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TransactionRecord>(
      where: where?.call(TransactionRecord.t),
      orderBy: orderBy?.call(TransactionRecord.t),
      orderByList: orderByList?.call(TransactionRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TransactionRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TransactionRecord.t`.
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
  _ida.Stream<List<TransactionRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TransactionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TransactionRecordTable>? orderBy,
    _is.OrderByListBuilder<TransactionRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TransactionRecord>(
      where: where?.call(TransactionRecord.t),
      orderBy: orderBy?.call(TransactionRecord.t),
      orderByList: orderByList?.call(TransactionRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TransactionRecord] matching the given query parameters.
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
  Future<TransactionRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TransactionRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<TransactionRecordTable>? orderBy,
    _is.OrderByListBuilder<TransactionRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TransactionRecord>(
      where: where?.call(TransactionRecord.t),
      orderBy: orderBy?.call(TransactionRecord.t),
      orderByList: orderByList?.call(TransactionRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TransactionRecord] by its [id] or null if no such row exists.
  Future<TransactionRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TransactionRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TransactionRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [TransactionRecord]s will have their `id` fields set.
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
  Future<List<TransactionRecord>> insert(
    _is.DatabaseSession session,
    List<TransactionRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TransactionRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TransactionRecord] and returns the inserted row.
  ///
  /// The returned [TransactionRecord] will have its `id` field set.
  Future<TransactionRecord> insertRow(
    _is.DatabaseSession session,
    TransactionRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TransactionRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TransactionRecord]s in the list and returns the resulting rows.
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
  /// The returned [TransactionRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TransactionRecord>> upsert(
    _is.DatabaseSession session,
    List<TransactionRecord> rows, {
    required _is.ColumnSelections<TransactionRecordTable> conflictColumns,
    _is.ColumnSelections<TransactionRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<TransactionRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TransactionRecord>(
      rows,
      conflictColumns: conflictColumns(TransactionRecord.t),
      updateColumns: updateColumns?.call(TransactionRecord.t),
      updateWhere: updateWhere?.call(TransactionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TransactionRecord] and returns the resulting row.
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
  /// The returned [TransactionRecord] will have its `id` field set.
  Future<TransactionRecord?> upsertRow(
    _is.DatabaseSession session,
    TransactionRecord row, {
    required _is.ColumnSelections<TransactionRecordTable> conflictColumns,
    _is.ColumnSelections<TransactionRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<TransactionRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TransactionRecord>(
      row,
      conflictColumns: conflictColumns(TransactionRecord.t),
      updateColumns: updateColumns?.call(TransactionRecord.t),
      updateWhere: updateWhere?.call(TransactionRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [TransactionRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TransactionRecord>> update(
    _is.DatabaseSession session,
    List<TransactionRecord> rows, {
    _is.ColumnSelections<TransactionRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TransactionRecord>(
      rows,
      columns: columns?.call(TransactionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TransactionRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TransactionRecord> updateRow(
    _is.DatabaseSession session,
    TransactionRecord row, {
    _is.ColumnSelections<TransactionRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TransactionRecord>(
      row,
      columns: columns?.call(TransactionRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TransactionRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TransactionRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TransactionRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TransactionRecord>(
      id,
      columnValues: columnValues(TransactionRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TransactionRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TransactionRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TransactionRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<TransactionRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TransactionRecordTable>? orderBy,
    _is.OrderByListBuilder<TransactionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TransactionRecord>(
      columnValues: columnValues(TransactionRecord.t.updateTable),
      where: where(TransactionRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TransactionRecord.t),
      orderByList: orderByList?.call(TransactionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TransactionRecord]s in the list and returns the deleted rows.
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
  Future<List<TransactionRecord>> delete(
    _is.DatabaseSession session,
    List<TransactionRecord> rows, {
    _is.OrderByBuilder<TransactionRecordTable>? orderBy,
    _is.OrderByListBuilder<TransactionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TransactionRecord>(
      rows,
      orderBy: orderBy?.call(TransactionRecord.t),
      orderByList: orderByList?.call(TransactionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TransactionRecord].
  Future<TransactionRecord> deleteRow(
    _is.DatabaseSession session,
    TransactionRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TransactionRecord>(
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
  Future<List<TransactionRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TransactionRecordTable> where,
    _is.OrderByBuilder<TransactionRecordTable>? orderBy,
    _is.OrderByListBuilder<TransactionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TransactionRecord>(
      where: where(TransactionRecord.t),
      orderBy: orderBy?.call(TransactionRecord.t),
      orderByList: orderByList?.call(TransactionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TransactionRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TransactionRecord>(
      where: where?.call(TransactionRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TransactionRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TransactionRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TransactionRecord>(
      where: where(TransactionRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
