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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Physical lot or batch of material tracked through its lifecycle.
abstract class MaterialBatch
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MaterialBatch._({
    this.id,
    required this.batchCode,
    this.materialId,
    required this.categoryId,
    required this.ownerId,
    this.parentBatchId,
    required this.weightKg,
    required this.remainingWeightKg,
    String? grade,
    double? purityPercent,
    this.moisturePercent,
    required this.originLocation,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : grade = grade ?? 'Sorted',
       purityPercent = purityPercent ?? 95.0,
       status = status ?? 'active';

  factory MaterialBatch({
    int? id,
    required String batchCode,
    int? materialId,
    required int categoryId,
    required int ownerId,
    int? parentBatchId,
    required double weightKg,
    required double remainingWeightKg,
    String? grade,
    double? purityPercent,
    double? moisturePercent,
    required String originLocation,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _MaterialBatchImpl;

  factory MaterialBatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialBatch(
      id: jsonSerialization['id'] as int?,
      batchCode: jsonSerialization['batchCode'] as String,
      materialId: jsonSerialization['materialId'] as int?,
      categoryId: jsonSerialization['categoryId'] as int,
      ownerId: jsonSerialization['ownerId'] as int,
      parentBatchId: jsonSerialization['parentBatchId'] as int?,
      weightKg: (jsonSerialization['weightKg'] as num).toDouble(),
      remainingWeightKg: (jsonSerialization['remainingWeightKg'] as num)
          .toDouble(),
      grade: jsonSerialization['grade'] as String?,
      purityPercent: (jsonSerialization['purityPercent'] as num?)?.toDouble(),
      moisturePercent: (jsonSerialization['moisturePercent'] as num?)
          ?.toDouble(),
      originLocation: jsonSerialization['originLocation'] as String,
      status: jsonSerialization['status'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String batchCode;

  int? materialId;

  int categoryId;

  int ownerId;

  int? parentBatchId;

  double weightKg;

  double remainingWeightKg;

  String grade;

  double purityPercent;

  double? moisturePercent;

  String originLocation;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [MaterialBatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MaterialBatch copyWith({
    int? id,
    String? batchCode,
    int? materialId,
    int? categoryId,
    int? ownerId,
    int? parentBatchId,
    double? weightKg,
    double? remainingWeightKg,
    String? grade,
    double? purityPercent,
    double? moisturePercent,
    String? originLocation,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialBatch',
      if (id != null) 'id': id,
      'batchCode': batchCode,
      if (materialId != null) 'materialId': materialId,
      'categoryId': categoryId,
      'ownerId': ownerId,
      if (parentBatchId != null) 'parentBatchId': parentBatchId,
      'weightKg': weightKg,
      'remainingWeightKg': remainingWeightKg,
      'grade': grade,
      'purityPercent': purityPercent,
      if (moisturePercent != null) 'moisturePercent': moisturePercent,
      'originLocation': originLocation,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialBatch',
      if (id != null) 'id': id,
      'batchCode': batchCode,
      if (materialId != null) 'materialId': materialId,
      'categoryId': categoryId,
      'ownerId': ownerId,
      if (parentBatchId != null) 'parentBatchId': parentBatchId,
      'weightKg': weightKg,
      'remainingWeightKg': remainingWeightKg,
      'grade': grade,
      'purityPercent': purityPercent,
      if (moisturePercent != null) 'moisturePercent': moisturePercent,
      'originLocation': originLocation,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialBatchImpl extends MaterialBatch {
  _MaterialBatchImpl({
    int? id,
    required String batchCode,
    int? materialId,
    required int categoryId,
    required int ownerId,
    int? parentBatchId,
    required double weightKg,
    required double remainingWeightKg,
    String? grade,
    double? purityPercent,
    double? moisturePercent,
    required String originLocation,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         batchCode: batchCode,
         materialId: materialId,
         categoryId: categoryId,
         ownerId: ownerId,
         parentBatchId: parentBatchId,
         weightKg: weightKg,
         remainingWeightKg: remainingWeightKg,
         grade: grade,
         purityPercent: purityPercent,
         moisturePercent: moisturePercent,
         originLocation: originLocation,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [MaterialBatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MaterialBatch copyWith({
    Object? id = _Undefined,
    String? batchCode,
    Object? materialId = _Undefined,
    int? categoryId,
    int? ownerId,
    Object? parentBatchId = _Undefined,
    double? weightKg,
    double? remainingWeightKg,
    String? grade,
    double? purityPercent,
    Object? moisturePercent = _Undefined,
    String? originLocation,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MaterialBatch(
      id: id is int? ? id : this.id,
      batchCode: batchCode ?? this.batchCode,
      materialId: materialId is int? ? materialId : this.materialId,
      categoryId: categoryId ?? this.categoryId,
      ownerId: ownerId ?? this.ownerId,
      parentBatchId: parentBatchId is int? ? parentBatchId : this.parentBatchId,
      weightKg: weightKg ?? this.weightKg,
      remainingWeightKg: remainingWeightKg ?? this.remainingWeightKg,
      grade: grade ?? this.grade,
      purityPercent: purityPercent ?? this.purityPercent,
      moisturePercent: moisturePercent is double?
          ? moisturePercent
          : this.moisturePercent,
      originLocation: originLocation ?? this.originLocation,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
