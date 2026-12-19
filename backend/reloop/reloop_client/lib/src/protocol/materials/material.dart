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

/// Marketplace material listing (sell supply or buy demand).
abstract class Material
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isVerified']),
      isIndustrialSurplus: jsonSerialization['isIndustrialSurplus'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isIndustrialSurplus'],
            ),
      co2OffsetKg: (jsonSerialization['co2OffsetKg'] as num?)?.toDouble(),
      status: jsonSerialization['status'] as String?,
      moderationNotes: jsonSerialization['moderationNotes'] as String?,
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

  /// Returns a shallow copy of this [Material]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
