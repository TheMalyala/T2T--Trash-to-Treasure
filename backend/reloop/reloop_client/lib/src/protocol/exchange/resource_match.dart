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

/// Automated or AI-assisted match between a surplus material and an industry requirement.
abstract class ResourceMatch
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ResourceMatch._({
    this.id,
    required this.materialId,
    this.industryRequirementId,
    this.materialRequirementId,
    required this.matchScore,
    required this.rationale,
    double? estimatedSavingsAmount,
    double? estimatedCo2SavedKg,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : estimatedSavingsAmount = estimatedSavingsAmount ?? 0.0,
       estimatedCo2SavedKg = estimatedCo2SavedKg ?? 0.0,
       status = status ?? 'suggested';

  factory ResourceMatch({
    int? id,
    required int materialId,
    int? industryRequirementId,
    int? materialRequirementId,
    required double matchScore,
    required String rationale,
    double? estimatedSavingsAmount,
    double? estimatedCo2SavedKg,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ResourceMatchImpl;

  factory ResourceMatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResourceMatch(
      id: jsonSerialization['id'] as int?,
      materialId: jsonSerialization['materialId'] as int,
      industryRequirementId: jsonSerialization['industryRequirementId'] as int?,
      materialRequirementId: jsonSerialization['materialRequirementId'] as int?,
      matchScore: (jsonSerialization['matchScore'] as num).toDouble(),
      rationale: jsonSerialization['rationale'] as String,
      estimatedSavingsAmount:
          (jsonSerialization['estimatedSavingsAmount'] as num?)?.toDouble(),
      estimatedCo2SavedKg: (jsonSerialization['estimatedCo2SavedKg'] as num?)
          ?.toDouble(),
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

  int materialId;

  int? industryRequirementId;

  int? materialRequirementId;

  double matchScore;

  String rationale;

  double estimatedSavingsAmount;

  double estimatedCo2SavedKg;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ResourceMatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ResourceMatch copyWith({
    int? id,
    int? materialId,
    int? industryRequirementId,
    int? materialRequirementId,
    double? matchScore,
    String? rationale,
    double? estimatedSavingsAmount,
    double? estimatedCo2SavedKg,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResourceMatch',
      if (id != null) 'id': id,
      'materialId': materialId,
      if (industryRequirementId != null)
        'industryRequirementId': industryRequirementId,
      if (materialRequirementId != null)
        'materialRequirementId': materialRequirementId,
      'matchScore': matchScore,
      'rationale': rationale,
      'estimatedSavingsAmount': estimatedSavingsAmount,
      'estimatedCo2SavedKg': estimatedCo2SavedKg,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ResourceMatch',
      if (id != null) 'id': id,
      'materialId': materialId,
      if (industryRequirementId != null)
        'industryRequirementId': industryRequirementId,
      if (materialRequirementId != null)
        'materialRequirementId': materialRequirementId,
      'matchScore': matchScore,
      'rationale': rationale,
      'estimatedSavingsAmount': estimatedSavingsAmount,
      'estimatedCo2SavedKg': estimatedCo2SavedKg,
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

class _ResourceMatchImpl extends ResourceMatch {
  _ResourceMatchImpl({
    int? id,
    required int materialId,
    int? industryRequirementId,
    int? materialRequirementId,
    required double matchScore,
    required String rationale,
    double? estimatedSavingsAmount,
    double? estimatedCo2SavedKg,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         materialId: materialId,
         industryRequirementId: industryRequirementId,
         materialRequirementId: materialRequirementId,
         matchScore: matchScore,
         rationale: rationale,
         estimatedSavingsAmount: estimatedSavingsAmount,
         estimatedCo2SavedKg: estimatedCo2SavedKg,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ResourceMatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ResourceMatch copyWith({
    Object? id = _Undefined,
    int? materialId,
    Object? industryRequirementId = _Undefined,
    Object? materialRequirementId = _Undefined,
    double? matchScore,
    String? rationale,
    double? estimatedSavingsAmount,
    double? estimatedCo2SavedKg,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ResourceMatch(
      id: id is int? ? id : this.id,
      materialId: materialId ?? this.materialId,
      industryRequirementId: industryRequirementId is int?
          ? industryRequirementId
          : this.industryRequirementId,
      materialRequirementId: materialRequirementId is int?
          ? materialRequirementId
          : this.materialRequirementId,
      matchScore: matchScore ?? this.matchScore,
      rationale: rationale ?? this.rationale,
      estimatedSavingsAmount:
          estimatedSavingsAmount ?? this.estimatedSavingsAmount,
      estimatedCo2SavedKg: estimatedCo2SavedKg ?? this.estimatedCo2SavedKg,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
