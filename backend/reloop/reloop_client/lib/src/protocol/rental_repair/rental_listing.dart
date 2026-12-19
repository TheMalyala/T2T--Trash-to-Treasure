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

/// Reusable tool, packaging, pallet, or equipment listing available for rent.
abstract class RentalListing
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RentalListing._({
    this.id,
    required this.ownerId,
    this.categoryId,
    required this.title,
    required this.description,
    required this.assetType,
    required this.dailyRate,
    double? depositAmount,
    int? availableUnits,
    required this.location,
    String? condition,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : depositAmount = depositAmount ?? 0.0,
       availableUnits = availableUnits ?? 1,
       condition = condition ?? 'good',
       status = status ?? 'available';

  factory RentalListing({
    int? id,
    required int ownerId,
    int? categoryId,
    required String title,
    required String description,
    required String assetType,
    required double dailyRate,
    double? depositAmount,
    int? availableUnits,
    required String location,
    String? condition,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _RentalListingImpl;

  factory RentalListing.fromJson(Map<String, dynamic> jsonSerialization) {
    return RentalListing(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as int,
      categoryId: jsonSerialization['categoryId'] as int?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      assetType: jsonSerialization['assetType'] as String,
      dailyRate: (jsonSerialization['dailyRate'] as num).toDouble(),
      depositAmount: (jsonSerialization['depositAmount'] as num?)?.toDouble(),
      availableUnits: jsonSerialization['availableUnits'] as int?,
      location: jsonSerialization['location'] as String,
      condition: jsonSerialization['condition'] as String?,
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

  int ownerId;

  int? categoryId;

  String title;

  String description;

  String assetType;

  double dailyRate;

  double depositAmount;

  int availableUnits;

  String location;

  String condition;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [RentalListing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RentalListing copyWith({
    int? id,
    int? ownerId,
    int? categoryId,
    String? title,
    String? description,
    String? assetType,
    double? dailyRate,
    double? depositAmount,
    int? availableUnits,
    String? location,
    String? condition,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RentalListing',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      if (categoryId != null) 'categoryId': categoryId,
      'title': title,
      'description': description,
      'assetType': assetType,
      'dailyRate': dailyRate,
      'depositAmount': depositAmount,
      'availableUnits': availableUnits,
      'location': location,
      'condition': condition,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RentalListing',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      if (categoryId != null) 'categoryId': categoryId,
      'title': title,
      'description': description,
      'assetType': assetType,
      'dailyRate': dailyRate,
      'depositAmount': depositAmount,
      'availableUnits': availableUnits,
      'location': location,
      'condition': condition,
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

class _RentalListingImpl extends RentalListing {
  _RentalListingImpl({
    int? id,
    required int ownerId,
    int? categoryId,
    required String title,
    required String description,
    required String assetType,
    required double dailyRate,
    double? depositAmount,
    int? availableUnits,
    required String location,
    String? condition,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         categoryId: categoryId,
         title: title,
         description: description,
         assetType: assetType,
         dailyRate: dailyRate,
         depositAmount: depositAmount,
         availableUnits: availableUnits,
         location: location,
         condition: condition,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RentalListing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RentalListing copyWith({
    Object? id = _Undefined,
    int? ownerId,
    Object? categoryId = _Undefined,
    String? title,
    String? description,
    String? assetType,
    double? dailyRate,
    double? depositAmount,
    int? availableUnits,
    String? location,
    String? condition,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RentalListing(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      categoryId: categoryId is int? ? categoryId : this.categoryId,
      title: title ?? this.title,
      description: description ?? this.description,
      assetType: assetType ?? this.assetType,
      dailyRate: dailyRate ?? this.dailyRate,
      depositAmount: depositAmount ?? this.depositAmount,
      availableUnits: availableUnits ?? this.availableUnits,
      location: location ?? this.location,
      condition: condition ?? this.condition,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
