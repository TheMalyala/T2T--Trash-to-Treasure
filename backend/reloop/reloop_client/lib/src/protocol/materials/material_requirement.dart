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

/// Consumer or recycler posted material procurement requirement.
abstract class MaterialRequirement
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MaterialRequirement._({
    this.id,
    required this.requesterId,
    required this.categoryId,
    required this.title,
    required this.description,
    required this.requiredQuantityKg,
    double? fulfilledQuantityKg,
    required this.maxPricePerKg,
    String? preferredGrade,
    required this.deliveryLocation,
    this.neededBy,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : fulfilledQuantityKg = fulfilledQuantityKg ?? 0.0,
       preferredGrade = preferredGrade ?? 'Sorted',
       status = status ?? 'open';

  factory MaterialRequirement({
    int? id,
    required int requesterId,
    required int categoryId,
    required String title,
    required String description,
    required double requiredQuantityKg,
    double? fulfilledQuantityKg,
    required double maxPricePerKg,
    String? preferredGrade,
    required String deliveryLocation,
    DateTime? neededBy,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _MaterialRequirementImpl;

  factory MaterialRequirement.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialRequirement(
      id: jsonSerialization['id'] as int?,
      requesterId: jsonSerialization['requesterId'] as int,
      categoryId: jsonSerialization['categoryId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      requiredQuantityKg: (jsonSerialization['requiredQuantityKg'] as num)
          .toDouble(),
      fulfilledQuantityKg: (jsonSerialization['fulfilledQuantityKg'] as num?)
          ?.toDouble(),
      maxPricePerKg: (jsonSerialization['maxPricePerKg'] as num).toDouble(),
      preferredGrade: jsonSerialization['preferredGrade'] as String?,
      deliveryLocation: jsonSerialization['deliveryLocation'] as String,
      neededBy: jsonSerialization['neededBy'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['neededBy']),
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

  int requesterId;

  int categoryId;

  String title;

  String description;

  double requiredQuantityKg;

  double fulfilledQuantityKg;

  double maxPricePerKg;

  String preferredGrade;

  String deliveryLocation;

  DateTime? neededBy;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [MaterialRequirement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MaterialRequirement copyWith({
    int? id,
    int? requesterId,
    int? categoryId,
    String? title,
    String? description,
    double? requiredQuantityKg,
    double? fulfilledQuantityKg,
    double? maxPricePerKg,
    String? preferredGrade,
    String? deliveryLocation,
    DateTime? neededBy = const _isc.$UndefinedDateTime(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialRequirement',
      if (id != null) 'id': id,
      'requesterId': requesterId,
      'categoryId': categoryId,
      'title': title,
      'description': description,
      'requiredQuantityKg': requiredQuantityKg,
      'fulfilledQuantityKg': fulfilledQuantityKg,
      'maxPricePerKg': maxPricePerKg,
      'preferredGrade': preferredGrade,
      'deliveryLocation': deliveryLocation,
      if (neededBy != null) 'neededBy': neededBy?.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialRequirement',
      if (id != null) 'id': id,
      'requesterId': requesterId,
      'categoryId': categoryId,
      'title': title,
      'description': description,
      'requiredQuantityKg': requiredQuantityKg,
      'fulfilledQuantityKg': fulfilledQuantityKg,
      'maxPricePerKg': maxPricePerKg,
      'preferredGrade': preferredGrade,
      'deliveryLocation': deliveryLocation,
      if (neededBy != null) 'neededBy': neededBy?.toJson(),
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

class _MaterialRequirementImpl extends MaterialRequirement {
  _MaterialRequirementImpl({
    int? id,
    required int requesterId,
    required int categoryId,
    required String title,
    required String description,
    required double requiredQuantityKg,
    double? fulfilledQuantityKg,
    required double maxPricePerKg,
    String? preferredGrade,
    required String deliveryLocation,
    DateTime? neededBy,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         requesterId: requesterId,
         categoryId: categoryId,
         title: title,
         description: description,
         requiredQuantityKg: requiredQuantityKg,
         fulfilledQuantityKg: fulfilledQuantityKg,
         maxPricePerKg: maxPricePerKg,
         preferredGrade: preferredGrade,
         deliveryLocation: deliveryLocation,
         neededBy: neededBy,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [MaterialRequirement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MaterialRequirement copyWith({
    Object? id = _Undefined,
    int? requesterId,
    int? categoryId,
    String? title,
    String? description,
    double? requiredQuantityKg,
    double? fulfilledQuantityKg,
    double? maxPricePerKg,
    String? preferredGrade,
    String? deliveryLocation,
    DateTime? neededBy = const _isc.$UndefinedDateTime(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MaterialRequirement(
      id: id is int? ? id : this.id,
      requesterId: requesterId ?? this.requesterId,
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      description: description ?? this.description,
      requiredQuantityKg: requiredQuantityKg ?? this.requiredQuantityKg,
      fulfilledQuantityKg: fulfilledQuantityKg ?? this.fulfilledQuantityKg,
      maxPricePerKg: maxPricePerKg ?? this.maxPricePerKg,
      preferredGrade: preferredGrade ?? this.preferredGrade,
      deliveryLocation: deliveryLocation ?? this.deliveryLocation,
      neededBy: neededBy is _isc.UndefinedSentinel ? this.neededBy : neededBy,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
