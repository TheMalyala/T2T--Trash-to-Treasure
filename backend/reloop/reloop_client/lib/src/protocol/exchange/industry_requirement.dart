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

/// Feedstock or surplus requirement posted by an industrial organization.
abstract class IndustryRequirement
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  IndustryRequirement._({
    this.id,
    required this.industryId,
    required this.organizationUserId,
    required this.categoryId,
    required this.title,
    required this.specification,
    required this.quantityKg,
    required this.maxPricePerKg,
    String? frequency,
    required this.location,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : frequency = frequency ?? 'one_time',
       status = status ?? 'open';

  factory IndustryRequirement({
    int? id,
    required int industryId,
    required int organizationUserId,
    required int categoryId,
    required String title,
    required String specification,
    required double quantityKg,
    required double maxPricePerKg,
    String? frequency,
    required String location,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _IndustryRequirementImpl;

  factory IndustryRequirement.fromJson(Map<String, dynamic> jsonSerialization) {
    return IndustryRequirement(
      id: jsonSerialization['id'] as int?,
      industryId: jsonSerialization['industryId'] as int,
      organizationUserId: jsonSerialization['organizationUserId'] as int,
      categoryId: jsonSerialization['categoryId'] as int,
      title: jsonSerialization['title'] as String,
      specification: jsonSerialization['specification'] as String,
      quantityKg: (jsonSerialization['quantityKg'] as num).toDouble(),
      maxPricePerKg: (jsonSerialization['maxPricePerKg'] as num).toDouble(),
      frequency: jsonSerialization['frequency'] as String?,
      location: jsonSerialization['location'] as String,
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

  int industryId;

  int organizationUserId;

  int categoryId;

  String title;

  String specification;

  double quantityKg;

  double maxPricePerKg;

  String frequency;

  String location;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [IndustryRequirement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IndustryRequirement copyWith({
    int? id,
    int? industryId,
    int? organizationUserId,
    int? categoryId,
    String? title,
    String? specification,
    double? quantityKg,
    double? maxPricePerKg,
    String? frequency,
    String? location,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IndustryRequirement',
      if (id != null) 'id': id,
      'industryId': industryId,
      'organizationUserId': organizationUserId,
      'categoryId': categoryId,
      'title': title,
      'specification': specification,
      'quantityKg': quantityKg,
      'maxPricePerKg': maxPricePerKg,
      'frequency': frequency,
      'location': location,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IndustryRequirement',
      if (id != null) 'id': id,
      'industryId': industryId,
      'organizationUserId': organizationUserId,
      'categoryId': categoryId,
      'title': title,
      'specification': specification,
      'quantityKg': quantityKg,
      'maxPricePerKg': maxPricePerKg,
      'frequency': frequency,
      'location': location,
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

class _IndustryRequirementImpl extends IndustryRequirement {
  _IndustryRequirementImpl({
    int? id,
    required int industryId,
    required int organizationUserId,
    required int categoryId,
    required String title,
    required String specification,
    required double quantityKg,
    required double maxPricePerKg,
    String? frequency,
    required String location,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         industryId: industryId,
         organizationUserId: organizationUserId,
         categoryId: categoryId,
         title: title,
         specification: specification,
         quantityKg: quantityKg,
         maxPricePerKg: maxPricePerKg,
         frequency: frequency,
         location: location,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [IndustryRequirement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IndustryRequirement copyWith({
    Object? id = _Undefined,
    int? industryId,
    int? organizationUserId,
    int? categoryId,
    String? title,
    String? specification,
    double? quantityKg,
    double? maxPricePerKg,
    String? frequency,
    String? location,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return IndustryRequirement(
      id: id is int? ? id : this.id,
      industryId: industryId ?? this.industryId,
      organizationUserId: organizationUserId ?? this.organizationUserId,
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      specification: specification ?? this.specification,
      quantityKg: quantityKg ?? this.quantityKg,
      maxPricePerKg: maxPricePerKg ?? this.maxPricePerKg,
      frequency: frequency ?? this.frequency,
      location: location ?? this.location,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
