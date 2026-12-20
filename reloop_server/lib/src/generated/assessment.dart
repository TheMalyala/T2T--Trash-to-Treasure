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

abstract class Assessment
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Assessment._({
    this.id,
    required this.lot,
    required this.supplier,
    required this.form,
    required this.spec,
    required this.revision,
    required this.declared,
    required this.assessed,
    this.receiver,
    required this.outcome,
    required this.rejected,
    required this.grams,
    required this.inspector,
    required this.procedure,
    required this.readings,
    required this.recorded,
  });

  factory Assessment({
    int? id,
    required String lot,
    required String supplier,
    required String form,
    required String spec,
    required int revision,
    required String declared,
    required String assessed,
    String? receiver,
    required String outcome,
    required int rejected,
    required int grams,
    required String inspector,
    required String procedure,
    required String readings,
    required DateTime recorded,
  }) = _AssessmentImpl;

  factory Assessment.fromJson(Map<String, dynamic> jsonSerialization) {
    return Assessment(
      id: jsonSerialization['id'] as int?,
      lot: jsonSerialization['lot'] as String,
      supplier: jsonSerialization['supplier'] as String,
      form: jsonSerialization['form'] as String,
      spec: jsonSerialization['spec'] as String,
      revision: jsonSerialization['revision'] as int,
      declared: jsonSerialization['declared'] as String,
      assessed: jsonSerialization['assessed'] as String,
      receiver: jsonSerialization['receiver'] as String?,
      outcome: jsonSerialization['outcome'] as String,
      rejected: jsonSerialization['rejected'] as int,
      grams: jsonSerialization['grams'] as int,
      inspector: jsonSerialization['inspector'] as String,
      procedure: jsonSerialization['procedure'] as String,
      readings: jsonSerialization['readings'] as String,
      recorded: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['recorded'],
      ),
    );
  }

  static final t = AssessmentTable();

  static const db = AssessmentRepository._();

  @override
  int? id;

  String lot;

  String supplier;

  String form;

  String spec;

  int revision;

  String declared;

  String assessed;

  String? receiver;

  String outcome;

  int rejected;

  int grams;

  String inspector;

  String procedure;

  String readings;

  DateTime recorded;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Assessment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Assessment copyWith({
    int? id,
    String? lot,
    String? supplier,
    String? form,
    String? spec,
    int? revision,
    String? declared,
    String? assessed,
    String? receiver,
    String? outcome,
    int? rejected,
    int? grams,
    String? inspector,
    String? procedure,
    String? readings,
    DateTime? recorded,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Assessment',
      if (id != null) 'id': id,
      'lot': lot,
      'supplier': supplier,
      'form': form,
      'spec': spec,
      'revision': revision,
      'declared': declared,
      'assessed': assessed,
      if (receiver != null) 'receiver': receiver,
      'outcome': outcome,
      'rejected': rejected,
      'grams': grams,
      'inspector': inspector,
      'procedure': procedure,
      'readings': readings,
      'recorded': recorded.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Assessment',
      if (id != null) 'id': id,
      'lot': lot,
      'supplier': supplier,
      'form': form,
      'spec': spec,
      'revision': revision,
      'declared': declared,
      'assessed': assessed,
      if (receiver != null) 'receiver': receiver,
      'outcome': outcome,
      'rejected': rejected,
      'grams': grams,
      'inspector': inspector,
      'procedure': procedure,
      'readings': readings,
      'recorded': recorded.toJson(),
    };
  }

  static AssessmentInclude include() {
    return AssessmentInclude._();
  }

  static AssessmentIncludeList includeList({
    _is.WhereExpressionBuilder<AssessmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentTable>? orderBy,
    _is.OrderByListBuilder<AssessmentTable>? orderByList,
    AssessmentInclude? include,
  }) {
    return AssessmentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Assessment.t),
      orderByList: orderByList?.call(Assessment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssessmentImpl extends Assessment {
  _AssessmentImpl({
    int? id,
    required String lot,
    required String supplier,
    required String form,
    required String spec,
    required int revision,
    required String declared,
    required String assessed,
    String? receiver,
    required String outcome,
    required int rejected,
    required int grams,
    required String inspector,
    required String procedure,
    required String readings,
    required DateTime recorded,
  }) : super._(
         id: id,
         lot: lot,
         supplier: supplier,
         form: form,
         spec: spec,
         revision: revision,
         declared: declared,
         assessed: assessed,
         receiver: receiver,
         outcome: outcome,
         rejected: rejected,
         grams: grams,
         inspector: inspector,
         procedure: procedure,
         readings: readings,
         recorded: recorded,
       );

  /// Returns a shallow copy of this [Assessment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Assessment copyWith({
    Object? id = _Undefined,
    String? lot,
    String? supplier,
    String? form,
    String? spec,
    int? revision,
    String? declared,
    String? assessed,
    Object? receiver = _Undefined,
    String? outcome,
    int? rejected,
    int? grams,
    String? inspector,
    String? procedure,
    String? readings,
    DateTime? recorded,
  }) {
    return Assessment(
      id: id is int? ? id : this.id,
      lot: lot ?? this.lot,
      supplier: supplier ?? this.supplier,
      form: form ?? this.form,
      spec: spec ?? this.spec,
      revision: revision ?? this.revision,
      declared: declared ?? this.declared,
      assessed: assessed ?? this.assessed,
      receiver: receiver is String? ? receiver : this.receiver,
      outcome: outcome ?? this.outcome,
      rejected: rejected ?? this.rejected,
      grams: grams ?? this.grams,
      inspector: inspector ?? this.inspector,
      procedure: procedure ?? this.procedure,
      readings: readings ?? this.readings,
      recorded: recorded ?? this.recorded,
    );
  }
}

class AssessmentUpdateTable extends _is.UpdateTable<AssessmentTable> {
  AssessmentUpdateTable(super.table);

  _is.ColumnValue<String, String> lot(String value) =>
      _is.ColumnValue(table.lot, value);

  _is.ColumnValue<String, String> supplier(String value) =>
      _is.ColumnValue(table.supplier, value);

  _is.ColumnValue<String, String> form(String value) =>
      _is.ColumnValue(table.form, value);

  _is.ColumnValue<String, String> spec(String value) =>
      _is.ColumnValue(table.spec, value);

  _is.ColumnValue<int, int> revision(int value) =>
      _is.ColumnValue(table.revision, value);

  _is.ColumnValue<String, String> declared(String value) =>
      _is.ColumnValue(table.declared, value);

  _is.ColumnValue<String, String> assessed(String value) =>
      _is.ColumnValue(table.assessed, value);

  _is.ColumnValue<String, String> receiver(String? value) =>
      _is.ColumnValue(table.receiver, value);

  _is.ColumnValue<String, String> outcome(String value) =>
      _is.ColumnValue(table.outcome, value);

  _is.ColumnValue<int, int> rejected(int value) =>
      _is.ColumnValue(table.rejected, value);

  _is.ColumnValue<int, int> grams(int value) =>
      _is.ColumnValue(table.grams, value);

  _is.ColumnValue<String, String> inspector(String value) =>
      _is.ColumnValue(table.inspector, value);

  _is.ColumnValue<String, String> procedure(String value) =>
      _is.ColumnValue(table.procedure, value);

  _is.ColumnValue<String, String> readings(String value) =>
      _is.ColumnValue(table.readings, value);

  _is.ColumnValue<DateTime, DateTime> recorded(DateTime value) =>
      _is.ColumnValue(table.recorded, value);
}

class AssessmentTable extends _is.Table<int?> {
  AssessmentTable({super.tableRelation})
    : super(tableName: 't2t_assessment') {
    updateTable = AssessmentUpdateTable(this);
    lot = _is.ColumnString('lot', this);
    supplier = _is.ColumnString('supplier', this);
    form = _is.ColumnString('form', this);
    spec = _is.ColumnString('spec', this);
    revision = _is.ColumnInt('revision', this);
    declared = _is.ColumnString('declared', this);
    assessed = _is.ColumnString('assessed', this);
    receiver = _is.ColumnString('receiver', this);
    outcome = _is.ColumnString('outcome', this);
    rejected = _is.ColumnInt('rejected', this);
    grams = _is.ColumnInt('grams', this);
    inspector = _is.ColumnString('inspector', this);
    procedure = _is.ColumnString('procedure', this);
    readings = _is.ColumnString('readings', this);
    recorded = _is.ColumnDateTime('recorded', this);
  }

  late final AssessmentUpdateTable updateTable;

  late final _is.ColumnString lot;

  late final _is.ColumnString supplier;

  late final _is.ColumnString form;

  late final _is.ColumnString spec;

  late final _is.ColumnInt revision;

  late final _is.ColumnString declared;

  late final _is.ColumnString assessed;

  late final _is.ColumnString receiver;

  late final _is.ColumnString outcome;

  late final _is.ColumnInt rejected;

  late final _is.ColumnInt grams;

  late final _is.ColumnString inspector;

  late final _is.ColumnString procedure;

  late final _is.ColumnString readings;

  late final _is.ColumnDateTime recorded;

  @override
  List<_is.Column> get columns => [
    id,
    lot,
    supplier,
    form,
    spec,
    revision,
    declared,
    assessed,
    receiver,
    outcome,
    rejected,
    grams,
    inspector,
    procedure,
    readings,
    recorded,
  ];
}

class AssessmentInclude extends _is.IncludeObject {
  AssessmentInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Assessment.t;
}

class AssessmentIncludeList extends _is.IncludeList {
  AssessmentIncludeList._({
    _is.WhereExpressionBuilder<AssessmentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Assessment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Assessment.t;
}

class AssessmentRepository {
  const AssessmentRepository._();

  /// Returns a list of [Assessment]s matching the given query parameters.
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
  Future<List<Assessment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentTable>? orderBy,
    _is.OrderByListBuilder<AssessmentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Assessment>(
      where: where?.call(Assessment.t),
      orderBy: orderBy?.call(Assessment.t),
      orderByList: orderByList?.call(Assessment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Assessment]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Assessment.t`.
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
  _ida.Stream<List<Assessment>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentTable>? orderBy,
    _is.OrderByListBuilder<AssessmentTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Assessment>(
      where: where?.call(Assessment.t),
      orderBy: orderBy?.call(Assessment.t),
      orderByList: orderByList?.call(Assessment.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Assessment] matching the given query parameters.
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
  Future<Assessment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentTable>? where,
    int? offset,
    _is.OrderByBuilder<AssessmentTable>? orderBy,
    _is.OrderByListBuilder<AssessmentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Assessment>(
      where: where?.call(Assessment.t),
      orderBy: orderBy?.call(Assessment.t),
      orderByList: orderByList?.call(Assessment.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Assessment] by its [id] or null if no such row exists.
  Future<Assessment?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Assessment>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Assessment]s in the list and returns the inserted rows.
  ///
  /// The returned [Assessment]s will have their `id` fields set.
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
  Future<List<Assessment>> insert(
    _is.DatabaseSession session,
    List<Assessment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Assessment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Assessment] and returns the inserted row.
  ///
  /// The returned [Assessment] will have its `id` field set.
  Future<Assessment> insertRow(
    _is.DatabaseSession session,
    Assessment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Assessment>(row, transaction: transaction);
  }

  /// Upserts all [Assessment]s in the list and returns the resulting rows.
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
  /// The returned [Assessment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Assessment>> upsert(
    _is.DatabaseSession session,
    List<Assessment> rows, {
    required _is.ColumnSelections<AssessmentTable> conflictColumns,
    _is.ColumnSelections<AssessmentTable>? updateColumns,
    _is.WhereExpressionBuilder<AssessmentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Assessment>(
      rows,
      conflictColumns: conflictColumns(Assessment.t),
      updateColumns: updateColumns?.call(Assessment.t),
      updateWhere: updateWhere?.call(Assessment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Assessment] and returns the resulting row.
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
  /// The returned [Assessment] will have its `id` field set.
  Future<Assessment?> upsertRow(
    _is.DatabaseSession session,
    Assessment row, {
    required _is.ColumnSelections<AssessmentTable> conflictColumns,
    _is.ColumnSelections<AssessmentTable>? updateColumns,
    _is.WhereExpressionBuilder<AssessmentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Assessment>(
      row,
      conflictColumns: conflictColumns(Assessment.t),
      updateColumns: updateColumns?.call(Assessment.t),
      updateWhere: updateWhere?.call(Assessment.t),
      transaction: transaction,
    );
  }

  /// Updates all [Assessment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Assessment>> update(
    _is.DatabaseSession session,
    List<Assessment> rows, {
    _is.ColumnSelections<AssessmentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Assessment>(
      rows,
      columns: columns?.call(Assessment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Assessment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Assessment> updateRow(
    _is.DatabaseSession session,
    Assessment row, {
    _is.ColumnSelections<AssessmentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Assessment>(
      row,
      columns: columns?.call(Assessment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Assessment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Assessment?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AssessmentUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Assessment>(
      id,
      columnValues: columnValues(Assessment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Assessment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Assessment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AssessmentUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AssessmentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentTable>? orderBy,
    _is.OrderByListBuilder<AssessmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Assessment>(
      columnValues: columnValues(Assessment.t.updateTable),
      where: where(Assessment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Assessment.t),
      orderByList: orderByList?.call(Assessment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Assessment]s in the list and returns the deleted rows.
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
  Future<List<Assessment>> delete(
    _is.DatabaseSession session,
    List<Assessment> rows, {
    _is.OrderByBuilder<AssessmentTable>? orderBy,
    _is.OrderByListBuilder<AssessmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Assessment>(
      rows,
      orderBy: orderBy?.call(Assessment.t),
      orderByList: orderByList?.call(Assessment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Assessment].
  Future<Assessment> deleteRow(
    _is.DatabaseSession session,
    Assessment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Assessment>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Assessment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AssessmentTable> where,
    _is.OrderByBuilder<AssessmentTable>? orderBy,
    _is.OrderByListBuilder<AssessmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Assessment>(
      where: where(Assessment.t),
      orderBy: orderBy?.call(Assessment.t),
      orderByList: orderByList?.call(Assessment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Assessment>(
      where: where?.call(Assessment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Assessment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AssessmentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Assessment>(
      where: where(Assessment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
