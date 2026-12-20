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

abstract class Listing
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Listing._({
    this.id,
    required this.code,
    required this.owner,
    required this.direction,
    required this.form,
    required this.grams,
    int? held,
    int? committed,
    required this.grade,
    required this.area,
    required this.state,
    required this.reason,
    required this.policy,
    required this.validUntil,
    required this.revision,
  }) : held = held ?? 0,
       committed = committed ?? 0;

  factory Listing({
    int? id,
    required String code,
    required String owner,
    required String direction,
    required String form,
    required int grams,
    int? held,
    int? committed,
    required String grade,
    required String area,
    required String state,
    required String reason,
    required String policy,
    required DateTime validUntil,
    required int revision,
  }) = _ListingImpl;

  factory Listing.fromJson(Map<String, dynamic> jsonSerialization) {
    return Listing(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      owner: jsonSerialization['owner'] as String,
      direction: jsonSerialization['direction'] as String,
      form: jsonSerialization['form'] as String,
      grams: jsonSerialization['grams'] as int,
      held: jsonSerialization['held'] as int?,
      committed: jsonSerialization['committed'] as int?,
      grade: jsonSerialization['grade'] as String,
      area: jsonSerialization['area'] as String,
      state: jsonSerialization['state'] as String,
      reason: jsonSerialization['reason'] as String,
      policy: jsonSerialization['policy'] as String,
      validUntil: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['validUntil'],
      ),
      revision: jsonSerialization['revision'] as int,
    );
  }

  static final t = ListingTable();

  static const db = ListingRepository._();

  @override
  int? id;

  String code;

  String owner;

  String direction;

  String form;

  int grams;

  int held;

  int committed;

  String grade;

  String area;

  String state;

  String reason;

  String policy;

  DateTime validUntil;

  int revision;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Listing]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Listing copyWith({
    int? id,
    String? code,
    String? owner,
    String? direction,
    String? form,
    int? grams,
    int? held,
    int? committed,
    String? grade,
    String? area,
    String? state,
    String? reason,
    String? policy,
    DateTime? validUntil,
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Listing',
      if (id != null) 'id': id,
      'code': code,
      'owner': owner,
      'direction': direction,
      'form': form,
      'grams': grams,
      'held': held,
      'committed': committed,
      'grade': grade,
      'area': area,
      'state': state,
      'reason': reason,
      'policy': policy,
      'validUntil': validUntil.toJson(),
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Listing',
      if (id != null) 'id': id,
      'code': code,
      'owner': owner,
      'direction': direction,
      'form': form,
      'grams': grams,
      'held': held,
      'committed': committed,
      'grade': grade,
      'area': area,
      'state': state,
      'reason': reason,
      'policy': policy,
      'validUntil': validUntil.toJson(),
      'revision': revision,
    };
  }

  static ListingInclude include() {
    return ListingInclude._();
  }

  static ListingIncludeList includeList({
    _is.WhereExpressionBuilder<ListingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ListingTable>? orderBy,
    _is.OrderByListBuilder<ListingTable>? orderByList,
    ListingInclude? include,
  }) {
    return ListingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Listing.t),
      orderByList: orderByList?.call(Listing.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ListingImpl extends Listing {
  _ListingImpl({
    int? id,
    required String code,
    required String owner,
    required String direction,
    required String form,
    required int grams,
    int? held,
    int? committed,
    required String grade,
    required String area,
    required String state,
    required String reason,
    required String policy,
    required DateTime validUntil,
    required int revision,
  }) : super._(
         id: id,
         code: code,
         owner: owner,
         direction: direction,
         form: form,
         grams: grams,
         held: held,
         committed: committed,
         grade: grade,
         area: area,
         state: state,
         reason: reason,
         policy: policy,
         validUntil: validUntil,
         revision: revision,
       );

  /// Returns a shallow copy of this [Listing]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Listing copyWith({
    Object? id = _Undefined,
    String? code,
    String? owner,
    String? direction,
    String? form,
    int? grams,
    int? held,
    int? committed,
    String? grade,
    String? area,
    String? state,
    String? reason,
    String? policy,
    DateTime? validUntil,
    int? revision,
  }) {
    return Listing(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      owner: owner ?? this.owner,
      direction: direction ?? this.direction,
      form: form ?? this.form,
      grams: grams ?? this.grams,
      held: held ?? this.held,
      committed: committed ?? this.committed,
      grade: grade ?? this.grade,
      area: area ?? this.area,
      state: state ?? this.state,
      reason: reason ?? this.reason,
      policy: policy ?? this.policy,
      validUntil: validUntil ?? this.validUntil,
      revision: revision ?? this.revision,
    );
  }
}

class ListingUpdateTable extends _is.UpdateTable<ListingTable> {
  ListingUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) =>
      _is.ColumnValue(table.code, value);

  _is.ColumnValue<String, String> owner(String value) =>
      _is.ColumnValue(table.owner, value);

  _is.ColumnValue<String, String> direction(String value) =>
      _is.ColumnValue(table.direction, value);

  _is.ColumnValue<String, String> form(String value) =>
      _is.ColumnValue(table.form, value);

  _is.ColumnValue<int, int> grams(int value) =>
      _is.ColumnValue(table.grams, value);

  _is.ColumnValue<int, int> held(int value) =>
      _is.ColumnValue(table.held, value);

  _is.ColumnValue<int, int> committed(int value) =>
      _is.ColumnValue(table.committed, value);

  _is.ColumnValue<String, String> grade(String value) =>
      _is.ColumnValue(table.grade, value);

  _is.ColumnValue<String, String> area(String value) =>
      _is.ColumnValue(table.area, value);

  _is.ColumnValue<String, String> state(String value) =>
      _is.ColumnValue(table.state, value);

  _is.ColumnValue<String, String> reason(String value) =>
      _is.ColumnValue(table.reason, value);

  _is.ColumnValue<String, String> policy(String value) =>
      _is.ColumnValue(table.policy, value);

  _is.ColumnValue<DateTime, DateTime> validUntil(DateTime value) =>
      _is.ColumnValue(table.validUntil, value);

  _is.ColumnValue<int, int> revision(int value) =>
      _is.ColumnValue(table.revision, value);
}

class ListingTable extends _is.Table<int?> {
  ListingTable({super.tableRelation}) : super(tableName: 't2t_listing') {
    updateTable = ListingUpdateTable(this);
    code = _is.ColumnString('code', this);
    owner = _is.ColumnString('owner', this);
    direction = _is.ColumnString('direction', this);
    form = _is.ColumnString('form', this);
    grams = _is.ColumnInt('grams', this);
    held = _is.ColumnInt('held', this, hasDefault: true);
    committed = _is.ColumnInt('committed', this, hasDefault: true);
    grade = _is.ColumnString('grade', this);
    area = _is.ColumnString('area', this);
    state = _is.ColumnString('state', this);
    reason = _is.ColumnString('reason', this);
    policy = _is.ColumnString('policy', this);
    validUntil = _is.ColumnDateTime('validUntil', this);
    revision = _is.ColumnInt('revision', this);
  }

  late final ListingUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnString owner;

  late final _is.ColumnString direction;

  late final _is.ColumnString form;

  late final _is.ColumnInt grams;

  late final _is.ColumnInt held;

  late final _is.ColumnInt committed;

  late final _is.ColumnString grade;

  late final _is.ColumnString area;

  late final _is.ColumnString state;

  late final _is.ColumnString reason;

  late final _is.ColumnString policy;

  late final _is.ColumnDateTime validUntil;

  late final _is.ColumnInt revision;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    owner,
    direction,
    form,
    grams,
    held,
    committed,
    grade,
    area,
    state,
    reason,
    policy,
    validUntil,
    revision,
  ];
}

class ListingInclude extends _is.IncludeObject {
  ListingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Listing.t;
}

class ListingIncludeList extends _is.IncludeList {
  ListingIncludeList._({
    _is.WhereExpressionBuilder<ListingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Listing.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Listing.t;
}

class ListingRepository {
  const ListingRepository._();

  /// Returns a list of [Listing]s matching the given query parameters.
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
  Future<List<Listing>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ListingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ListingTable>? orderBy,
    _is.OrderByListBuilder<ListingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Listing>(
      where: where?.call(Listing.t),
      orderBy: orderBy?.call(Listing.t),
      orderByList: orderByList?.call(Listing.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Listing]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Listing.t`.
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
  _ida.Stream<List<Listing>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ListingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ListingTable>? orderBy,
    _is.OrderByListBuilder<ListingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Listing>(
      where: where?.call(Listing.t),
      orderBy: orderBy?.call(Listing.t),
      orderByList: orderByList?.call(Listing.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Listing] matching the given query parameters.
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
  Future<Listing?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ListingTable>? where,
    int? offset,
    _is.OrderByBuilder<ListingTable>? orderBy,
    _is.OrderByListBuilder<ListingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Listing>(
      where: where?.call(Listing.t),
      orderBy: orderBy?.call(Listing.t),
      orderByList: orderByList?.call(Listing.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Listing] by its [id] or null if no such row exists.
  Future<Listing?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Listing>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Listing]s in the list and returns the inserted rows.
  ///
  /// The returned [Listing]s will have their `id` fields set.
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
  Future<List<Listing>> insert(
    _is.DatabaseSession session,
    List<Listing> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Listing>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Listing] and returns the inserted row.
  ///
  /// The returned [Listing] will have its `id` field set.
  Future<Listing> insertRow(
    _is.DatabaseSession session,
    Listing row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Listing>(row, transaction: transaction);
  }

  /// Upserts all [Listing]s in the list and returns the resulting rows.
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
  /// The returned [Listing]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Listing>> upsert(
    _is.DatabaseSession session,
    List<Listing> rows, {
    required _is.ColumnSelections<ListingTable> conflictColumns,
    _is.ColumnSelections<ListingTable>? updateColumns,
    _is.WhereExpressionBuilder<ListingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Listing>(
      rows,
      conflictColumns: conflictColumns(Listing.t),
      updateColumns: updateColumns?.call(Listing.t),
      updateWhere: updateWhere?.call(Listing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Listing] and returns the resulting row.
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
  /// The returned [Listing] will have its `id` field set.
  Future<Listing?> upsertRow(
    _is.DatabaseSession session,
    Listing row, {
    required _is.ColumnSelections<ListingTable> conflictColumns,
    _is.ColumnSelections<ListingTable>? updateColumns,
    _is.WhereExpressionBuilder<ListingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Listing>(
      row,
      conflictColumns: conflictColumns(Listing.t),
      updateColumns: updateColumns?.call(Listing.t),
      updateWhere: updateWhere?.call(Listing.t),
      transaction: transaction,
    );
  }

  /// Updates all [Listing]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Listing>> update(
    _is.DatabaseSession session,
    List<Listing> rows, {
    _is.ColumnSelections<ListingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Listing>(
      rows,
      columns: columns?.call(Listing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Listing]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Listing> updateRow(
    _is.DatabaseSession session,
    Listing row, {
    _is.ColumnSelections<ListingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Listing>(
      row,
      columns: columns?.call(Listing.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Listing] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Listing?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ListingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Listing>(
      id,
      columnValues: columnValues(Listing.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Listing]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Listing>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ListingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ListingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ListingTable>? orderBy,
    _is.OrderByListBuilder<ListingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Listing>(
      columnValues: columnValues(Listing.t.updateTable),
      where: where(Listing.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Listing.t),
      orderByList: orderByList?.call(Listing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Listing]s in the list and returns the deleted rows.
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
  Future<List<Listing>> delete(
    _is.DatabaseSession session,
    List<Listing> rows, {
    _is.OrderByBuilder<ListingTable>? orderBy,
    _is.OrderByListBuilder<ListingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Listing>(
      rows,
      orderBy: orderBy?.call(Listing.t),
      orderByList: orderByList?.call(Listing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Listing].
  Future<Listing> deleteRow(
    _is.DatabaseSession session,
    Listing row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Listing>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Listing>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ListingTable> where,
    _is.OrderByBuilder<ListingTable>? orderBy,
    _is.OrderByListBuilder<ListingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Listing>(
      where: where(Listing.t),
      orderBy: orderBy?.call(Listing.t),
      orderByList: orderByList?.call(Listing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ListingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Listing>(
      where: where?.call(Listing.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Listing] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ListingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Listing>(
      where: where(Listing.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
