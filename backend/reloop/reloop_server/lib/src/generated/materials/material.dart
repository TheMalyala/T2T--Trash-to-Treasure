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

/// Marketplace material listing (sell supply or buy demand).
abstract class Material
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Material._({
    this.id,
    this.externalKey,
    required this.ownerId,
    required this.categoryId,
    required this.title,
    required this.description,
    String? listingType,
    required this.sellerName,
    String? sellerRole,
    required this.location,
    this.zone,
    required this.quantityKg,
    required this.availableQuantityKg,
    required this.pricePerKg,
    String? grade,
    bool? isVerified,
    bool? isIndustrialSurplus,
    double? co2OffsetKg,
    String? status,
    this.moderationNotes,
    required this.createdAt,
    required this.updatedAt,
  }) : listingType = listingType ?? 'sell',
       sellerRole = sellerRole ?? 'Producer',
       grade = grade ?? 'Sorted',
       isVerified = isVerified ?? true,
       isIndustrialSurplus = isIndustrialSurplus ?? false,
       co2OffsetKg = co2OffsetKg ?? 0.0,
       status = status ?? 'active';

  factory Material({
    int? id,
    String? externalKey,
    required int ownerId,
    required int categoryId,
    required String title,
    required String description,
    String? listingType,
    required String sellerName,
    String? sellerRole,
    required String location,
    String? zone,
    required double quantityKg,
    required double availableQuantityKg,
    required double pricePerKg,
    String? grade,
    bool? isVerified,
    bool? isIndustrialSurplus,
    double? co2OffsetKg,
    String? status,
    String? moderationNotes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _MaterialImpl;

  factory Material.fromJson(Map<String, dynamic> jsonSerialization) {
    return Material(
      id: jsonSerialization['id'] as int?,
      externalKey: jsonSerialization['externalKey'] as String?,
      ownerId: jsonSerialization['ownerId'] as int,
      categoryId: jsonSerialization['categoryId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      listingType: jsonSerialization['listingType'] as String?,
      sellerName: jsonSerialization['sellerName'] as String,
      sellerRole: jsonSerialization['sellerRole'] as String?,
      location: jsonSerialization['location'] as String,
      zone: jsonSerialization['zone'] as String?,
      quantityKg: (jsonSerialization['quantityKg'] as num).toDouble(),
      availableQuantityKg: (jsonSerialization['availableQuantityKg'] as num)
          .toDouble(),
      pricePerKg: (jsonSerialization['pricePerKg'] as num).toDouble(),
      grade: jsonSerialization['grade'] as String?,
      isVerified: jsonSerialization['isVerified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isVerified']),
      isIndustrialSurplus: jsonSerialization['isIndustrialSurplus'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isIndustrialSurplus'],
            ),
      co2OffsetKg: (jsonSerialization['co2OffsetKg'] as num?)?.toDouble(),
      status: jsonSerialization['status'] as String?,
      moderationNotes: jsonSerialization['moderationNotes'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = MaterialTable();

  static const db = MaterialRepository._();

  @override
  int? id;

  String? externalKey;

  int ownerId;

  int categoryId;

  String title;

  String description;

  String listingType;

  String sellerName;

  String sellerRole;

  String location;

  String? zone;

  double quantityKg;

  double availableQuantityKg;

  double pricePerKg;

  String grade;

  bool isVerified;

  bool isIndustrialSurplus;

  double co2OffsetKg;

  String status;

  String? moderationNotes;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Material]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Material copyWith({
    int? id,
    String? externalKey,
    int? ownerId,
    int? categoryId,
    String? title,
    String? description,
    String? listingType,
    String? sellerName,
    String? sellerRole,
    String? location,
    String? zone,
    double? quantityKg,
    double? availableQuantityKg,
    double? pricePerKg,
    String? grade,
    bool? isVerified,
    bool? isIndustrialSurplus,
    double? co2OffsetKg,
    String? status,
    String? moderationNotes,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Material',
      if (id != null) 'id': id,
      if (externalKey != null) 'externalKey': externalKey,
      'ownerId': ownerId,
      'categoryId': categoryId,
      'title': title,
      'description': description,
      'listingType': listingType,
      'sellerName': sellerName,
      'sellerRole': sellerRole,
      'location': location,
      if (zone != null) 'zone': zone,
      'quantityKg': quantityKg,
      'availableQuantityKg': availableQuantityKg,
      'pricePerKg': pricePerKg,
      'grade': grade,
      'isVerified': isVerified,
      'isIndustrialSurplus': isIndustrialSurplus,
      'co2OffsetKg': co2OffsetKg,
      'status': status,
      if (moderationNotes != null) 'moderationNotes': moderationNotes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Material',
      if (id != null) 'id': id,
      if (externalKey != null) 'externalKey': externalKey,
      'ownerId': ownerId,
      'categoryId': categoryId,
      'title': title,
      'description': description,
      'listingType': listingType,
      'sellerName': sellerName,
      'sellerRole': sellerRole,
      'location': location,
      if (zone != null) 'zone': zone,
      'quantityKg': quantityKg,
      'availableQuantityKg': availableQuantityKg,
      'pricePerKg': pricePerKg,
      'grade': grade,
      'isVerified': isVerified,
      'isIndustrialSurplus': isIndustrialSurplus,
      'co2OffsetKg': co2OffsetKg,
      'status': status,
      if (moderationNotes != null) 'moderationNotes': moderationNotes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static MaterialInclude include() {
    return MaterialInclude._();
  }

  static MaterialIncludeList includeList({
    _is.WhereExpressionBuilder<MaterialTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialTable>? orderBy,
    _is.OrderByListBuilder<MaterialTable>? orderByList,
    MaterialInclude? include,
  }) {
    return MaterialIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Material.t),
      orderByList: orderByList?.call(Material.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialImpl extends Material {
  _MaterialImpl({
    int? id,
    String? externalKey,
    required int ownerId,
    required int categoryId,
    required String title,
    required String description,
    String? listingType,
    required String sellerName,
    String? sellerRole,
    required String location,
    String? zone,
    required double quantityKg,
    required double availableQuantityKg,
    required double pricePerKg,
    String? grade,
    bool? isVerified,
    bool? isIndustrialSurplus,
    double? co2OffsetKg,
    String? status,
    String? moderationNotes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         externalKey: externalKey,
         ownerId: ownerId,
         categoryId: categoryId,
         title: title,
         description: description,
         listingType: listingType,
         sellerName: sellerName,
         sellerRole: sellerRole,
         location: location,
         zone: zone,
         quantityKg: quantityKg,
         availableQuantityKg: availableQuantityKg,
         pricePerKg: pricePerKg,
         grade: grade,
         isVerified: isVerified,
         isIndustrialSurplus: isIndustrialSurplus,
         co2OffsetKg: co2OffsetKg,
         status: status,
         moderationNotes: moderationNotes,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Material]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Material copyWith({
    Object? id = _Undefined,
    Object? externalKey = _Undefined,
    int? ownerId,
    int? categoryId,
    String? title,
    String? description,
    String? listingType,
    String? sellerName,
    String? sellerRole,
    String? location,
    Object? zone = _Undefined,
    double? quantityKg,
    double? availableQuantityKg,
    double? pricePerKg,
    String? grade,
    bool? isVerified,
    bool? isIndustrialSurplus,
    double? co2OffsetKg,
    String? status,
    Object? moderationNotes = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Material(
      id: id is int? ? id : this.id,
      externalKey: externalKey is String? ? externalKey : this.externalKey,
      ownerId: ownerId ?? this.ownerId,
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      description: description ?? this.description,
      listingType: listingType ?? this.listingType,
      sellerName: sellerName ?? this.sellerName,
      sellerRole: sellerRole ?? this.sellerRole,
      location: location ?? this.location,
      zone: zone is String? ? zone : this.zone,
      quantityKg: quantityKg ?? this.quantityKg,
      availableQuantityKg: availableQuantityKg ?? this.availableQuantityKg,
      pricePerKg: pricePerKg ?? this.pricePerKg,
      grade: grade ?? this.grade,
      isVerified: isVerified ?? this.isVerified,
      isIndustrialSurplus: isIndustrialSurplus ?? this.isIndustrialSurplus,
      co2OffsetKg: co2OffsetKg ?? this.co2OffsetKg,
      status: status ?? this.status,
      moderationNotes: moderationNotes is String?
          ? moderationNotes
          : this.moderationNotes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class MaterialUpdateTable extends _is.UpdateTable<MaterialTable> {
  MaterialUpdateTable(super.table);

  _is.ColumnValue<String, String> externalKey(String? value) => _is.ColumnValue(
    table.externalKey,
    value,
  );

  _is.ColumnValue<int, int> ownerId(int value) => _is.ColumnValue(
    table.ownerId,
    value,
  );

  _is.ColumnValue<int, int> categoryId(int value) => _is.ColumnValue(
    table.categoryId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> listingType(String value) => _is.ColumnValue(
    table.listingType,
    value,
  );

  _is.ColumnValue<String, String> sellerName(String value) => _is.ColumnValue(
    table.sellerName,
    value,
  );

  _is.ColumnValue<String, String> sellerRole(String value) => _is.ColumnValue(
    table.sellerRole,
    value,
  );

  _is.ColumnValue<String, String> location(String value) => _is.ColumnValue(
    table.location,
    value,
  );

  _is.ColumnValue<String, String> zone(String? value) => _is.ColumnValue(
    table.zone,
    value,
  );

  _is.ColumnValue<double, double> quantityKg(double value) => _is.ColumnValue(
    table.quantityKg,
    value,
  );

  _is.ColumnValue<double, double> availableQuantityKg(double value) =>
      _is.ColumnValue(
        table.availableQuantityKg,
        value,
      );

  _is.ColumnValue<double, double> pricePerKg(double value) => _is.ColumnValue(
    table.pricePerKg,
    value,
  );

  _is.ColumnValue<String, String> grade(String value) => _is.ColumnValue(
    table.grade,
    value,
  );

  _is.ColumnValue<bool, bool> isVerified(bool value) => _is.ColumnValue(
    table.isVerified,
    value,
  );

  _is.ColumnValue<bool, bool> isIndustrialSurplus(bool value) =>
      _is.ColumnValue(
        table.isIndustrialSurplus,
        value,
      );

  _is.ColumnValue<double, double> co2OffsetKg(double value) => _is.ColumnValue(
    table.co2OffsetKg,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> moderationNotes(String? value) =>
      _is.ColumnValue(
        table.moderationNotes,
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

class MaterialTable extends _is.Table<int?> {
  MaterialTable({super.tableRelation}) : super(tableName: 'materials') {
    updateTable = MaterialUpdateTable(this);
    externalKey = _is.ColumnString(
      'externalKey',
      this,
    );
    ownerId = _is.ColumnInt(
      'ownerId',
      this,
    );
    categoryId = _is.ColumnInt(
      'categoryId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    listingType = _is.ColumnString(
      'listingType',
      this,
      hasDefault: true,
    );
    sellerName = _is.ColumnString(
      'sellerName',
      this,
    );
    sellerRole = _is.ColumnString(
      'sellerRole',
      this,
      hasDefault: true,
    );
    location = _is.ColumnString(
      'location',
      this,
    );
    zone = _is.ColumnString(
      'zone',
      this,
    );
    quantityKg = _is.ColumnDouble(
      'quantityKg',
      this,
    );
    availableQuantityKg = _is.ColumnDouble(
      'availableQuantityKg',
      this,
    );
    pricePerKg = _is.ColumnDouble(
      'pricePerKg',
      this,
    );
    grade = _is.ColumnString(
      'grade',
      this,
      hasDefault: true,
    );
    isVerified = _is.ColumnBool(
      'isVerified',
      this,
      hasDefault: true,
    );
    isIndustrialSurplus = _is.ColumnBool(
      'isIndustrialSurplus',
      this,
      hasDefault: true,
    );
    co2OffsetKg = _is.ColumnDouble(
      'co2OffsetKg',
      this,
      hasDefault: true,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    moderationNotes = _is.ColumnString(
      'moderationNotes',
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

  late final MaterialUpdateTable updateTable;

  late final _is.ColumnString externalKey;

  late final _is.ColumnInt ownerId;

  late final _is.ColumnInt categoryId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString listingType;

  late final _is.ColumnString sellerName;

  late final _is.ColumnString sellerRole;

  late final _is.ColumnString location;

  late final _is.ColumnString zone;

  late final _is.ColumnDouble quantityKg;

  late final _is.ColumnDouble availableQuantityKg;

  late final _is.ColumnDouble pricePerKg;

  late final _is.ColumnString grade;

  late final _is.ColumnBool isVerified;

  late final _is.ColumnBool isIndustrialSurplus;

  late final _is.ColumnDouble co2OffsetKg;

  late final _is.ColumnString status;

  late final _is.ColumnString moderationNotes;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    externalKey,
    ownerId,
    categoryId,
    title,
    description,
    listingType,
    sellerName,
    sellerRole,
    location,
    zone,
    quantityKg,
    availableQuantityKg,
    pricePerKg,
    grade,
    isVerified,
    isIndustrialSurplus,
    co2OffsetKg,
    status,
    moderationNotes,
    createdAt,
    updatedAt,
  ];
}

class MaterialInclude extends _is.IncludeObject {
  MaterialInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Material.t;
}

class MaterialIncludeList extends _is.IncludeList {
  MaterialIncludeList._({
    _is.WhereExpressionBuilder<MaterialTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Material.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Material.t;
}

class MaterialRepository {
  const MaterialRepository._();

  /// Returns a list of [Material]s matching the given query parameters.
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
  Future<List<Material>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialTable>? orderBy,
    _is.OrderByListBuilder<MaterialTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Material>(
      where: where?.call(Material.t),
      orderBy: orderBy?.call(Material.t),
      orderByList: orderByList?.call(Material.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Material]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Material.t`.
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
  _ida.Stream<List<Material>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialTable>? orderBy,
    _is.OrderByListBuilder<MaterialTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Material>(
      where: where?.call(Material.t),
      orderBy: orderBy?.call(Material.t),
      orderByList: orderByList?.call(Material.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Material] matching the given query parameters.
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
  Future<Material?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialTable>? where,
    int? offset,
    _is.OrderByBuilder<MaterialTable>? orderBy,
    _is.OrderByListBuilder<MaterialTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Material>(
      where: where?.call(Material.t),
      orderBy: orderBy?.call(Material.t),
      orderByList: orderByList?.call(Material.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Material] by its [id] or null if no such row exists.
  Future<Material?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Material>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Material]s in the list and returns the inserted rows.
  ///
  /// The returned [Material]s will have their `id` fields set.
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
  Future<List<Material>> insert(
    _is.DatabaseSession session,
    List<Material> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Material>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Material] and returns the inserted row.
  ///
  /// The returned [Material] will have its `id` field set.
  Future<Material> insertRow(
    _is.DatabaseSession session,
    Material row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Material>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Material]s in the list and returns the resulting rows.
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
  /// The returned [Material]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Material>> upsert(
    _is.DatabaseSession session,
    List<Material> rows, {
    required _is.ColumnSelections<MaterialTable> conflictColumns,
    _is.ColumnSelections<MaterialTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Material>(
      rows,
      conflictColumns: conflictColumns(Material.t),
      updateColumns: updateColumns?.call(Material.t),
      updateWhere: updateWhere?.call(Material.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Material] and returns the resulting row.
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
  /// The returned [Material] will have its `id` field set.
  Future<Material?> upsertRow(
    _is.DatabaseSession session,
    Material row, {
    required _is.ColumnSelections<MaterialTable> conflictColumns,
    _is.ColumnSelections<MaterialTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Material>(
      row,
      conflictColumns: conflictColumns(Material.t),
      updateColumns: updateColumns?.call(Material.t),
      updateWhere: updateWhere?.call(Material.t),
      transaction: transaction,
    );
  }

  /// Updates all [Material]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Material>> update(
    _is.DatabaseSession session,
    List<Material> rows, {
    _is.ColumnSelections<MaterialTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Material>(
      rows,
      columns: columns?.call(Material.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Material]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Material> updateRow(
    _is.DatabaseSession session,
    Material row, {
    _is.ColumnSelections<MaterialTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Material>(
      row,
      columns: columns?.call(Material.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Material] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Material?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MaterialUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Material>(
      id,
      columnValues: columnValues(Material.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Material]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Material>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MaterialUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MaterialTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialTable>? orderBy,
    _is.OrderByListBuilder<MaterialTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Material>(
      columnValues: columnValues(Material.t.updateTable),
      where: where(Material.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Material.t),
      orderByList: orderByList?.call(Material.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Material]s in the list and returns the deleted rows.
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
  Future<List<Material>> delete(
    _is.DatabaseSession session,
    List<Material> rows, {
    _is.OrderByBuilder<MaterialTable>? orderBy,
    _is.OrderByListBuilder<MaterialTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Material>(
      rows,
      orderBy: orderBy?.call(Material.t),
      orderByList: orderByList?.call(Material.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Material].
  Future<Material> deleteRow(
    _is.DatabaseSession session,
    Material row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Material>(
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
  Future<List<Material>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialTable> where,
    _is.OrderByBuilder<MaterialTable>? orderBy,
    _is.OrderByListBuilder<MaterialTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Material>(
      where: where(Material.t),
      orderBy: orderBy?.call(Material.t),
      orderByList: orderByList?.call(Material.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Material>(
      where: where?.call(Material.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Material] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Material>(
      where: where(Material.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
