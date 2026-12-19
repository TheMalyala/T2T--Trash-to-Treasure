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
import 'package:reloop_client/src/protocol/protocol.dart' as _iik7zb9q;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Enriched marketplace listing view matching the frontend schema.
abstract class MarketplaceListingDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MarketplaceListingDto._({
    required this.id,
    required this.numericId,
    required this.ownerId,
    required this.title,
    required this.material,
    required this.seller,
    required this.sellerRole,
    required this.location,
    required this.quantityKg,
    required this.availableQuantityKg,
    required this.pricePerKg,
    required this.grade,
    required this.verified,
    required this.postedAgo,
    required this.description,
    required this.type,
    required this.co2OffsetKg,
    required this.status,
    required this.isIndustrialSurplus,
    required this.imageUrls,
    required this.createdAt,
  });

  factory MarketplaceListingDto({
    required String id,
    required int numericId,
    required int ownerId,
    required String title,
    required String material,
    required String seller,
    required String sellerRole,
    required String location,
    required double quantityKg,
    required double availableQuantityKg,
    required double pricePerKg,
    required String grade,
    required bool verified,
    required String postedAgo,
    required String description,
    required String type,
    required double co2OffsetKg,
    required String status,
    required bool isIndustrialSurplus,
    required List<String> imageUrls,
    required DateTime createdAt,
  }) = _MarketplaceListingDtoImpl;

  factory MarketplaceListingDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return MarketplaceListingDto(
      id: jsonSerialization['id'] as String,
      numericId: jsonSerialization['numericId'] as int,
      ownerId: jsonSerialization['ownerId'] as int,
      title: jsonSerialization['title'] as String,
      material: jsonSerialization['material'] as String,
      seller: jsonSerialization['seller'] as String,
      sellerRole: jsonSerialization['sellerRole'] as String,
      location: jsonSerialization['location'] as String,
      quantityKg: (jsonSerialization['quantityKg'] as num).toDouble(),
      availableQuantityKg: (jsonSerialization['availableQuantityKg'] as num)
          .toDouble(),
      pricePerKg: (jsonSerialization['pricePerKg'] as num).toDouble(),
      grade: jsonSerialization['grade'] as String,
      verified: _isc.BoolJsonExtension.fromJson(jsonSerialization['verified']),
      postedAgo: jsonSerialization['postedAgo'] as String,
      description: jsonSerialization['description'] as String,
      type: jsonSerialization['type'] as String,
      co2OffsetKg: (jsonSerialization['co2OffsetKg'] as num).toDouble(),
      status: jsonSerialization['status'] as String,
      isIndustrialSurplus: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isIndustrialSurplus'],
      ),
      imageUrls: _iik7zb9q.Protocol().deserialize<List<String>>(
        jsonSerialization['imageUrls'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  String id;

  int numericId;

  int ownerId;

  String title;

  String material;

  String seller;

  String sellerRole;

  String location;

  double quantityKg;

  double availableQuantityKg;

  double pricePerKg;

  String grade;

  bool verified;

  String postedAgo;

  String description;

  String type;

  double co2OffsetKg;

  String status;

  bool isIndustrialSurplus;

  List<String> imageUrls;

  DateTime createdAt;

  /// Returns a shallow copy of this [MarketplaceListingDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MarketplaceListingDto copyWith({
    String? id,
    int? numericId,
    int? ownerId,
    String? title,
    String? material,
    String? seller,
    String? sellerRole,
    String? location,
    double? quantityKg,
    double? availableQuantityKg,
    double? pricePerKg,
    String? grade,
    bool? verified,
    String? postedAgo,
    String? description,
    String? type,
    double? co2OffsetKg,
    String? status,
    bool? isIndustrialSurplus,
    List<String>? imageUrls,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MarketplaceListingDto',
      'id': id,
      'numericId': numericId,
      'ownerId': ownerId,
      'title': title,
      'material': material,
      'seller': seller,
      'sellerRole': sellerRole,
      'location': location,
      'quantityKg': quantityKg,
      'availableQuantityKg': availableQuantityKg,
      'pricePerKg': pricePerKg,
      'grade': grade,
      'verified': verified,
      'postedAgo': postedAgo,
      'description': description,
      'type': type,
      'co2OffsetKg': co2OffsetKg,
      'status': status,
      'isIndustrialSurplus': isIndustrialSurplus,
      'imageUrls': imageUrls.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MarketplaceListingDto',
      'id': id,
      'numericId': numericId,
      'ownerId': ownerId,
      'title': title,
      'material': material,
      'seller': seller,
      'sellerRole': sellerRole,
      'location': location,
      'quantityKg': quantityKg,
      'availableQuantityKg': availableQuantityKg,
      'pricePerKg': pricePerKg,
      'grade': grade,
      'verified': verified,
      'postedAgo': postedAgo,
      'description': description,
      'type': type,
      'co2OffsetKg': co2OffsetKg,
      'status': status,
      'isIndustrialSurplus': isIndustrialSurplus,
      'imageUrls': imageUrls.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MarketplaceListingDtoImpl extends MarketplaceListingDto {
  _MarketplaceListingDtoImpl({
    required String id,
    required int numericId,
    required int ownerId,
    required String title,
    required String material,
    required String seller,
    required String sellerRole,
    required String location,
    required double quantityKg,
    required double availableQuantityKg,
    required double pricePerKg,
    required String grade,
    required bool verified,
    required String postedAgo,
    required String description,
    required String type,
    required double co2OffsetKg,
    required String status,
    required bool isIndustrialSurplus,
    required List<String> imageUrls,
    required DateTime createdAt,
  }) : super._(
         id: id,
         numericId: numericId,
         ownerId: ownerId,
         title: title,
         material: material,
         seller: seller,
         sellerRole: sellerRole,
         location: location,
         quantityKg: quantityKg,
         availableQuantityKg: availableQuantityKg,
         pricePerKg: pricePerKg,
         grade: grade,
         verified: verified,
         postedAgo: postedAgo,
         description: description,
         type: type,
         co2OffsetKg: co2OffsetKg,
         status: status,
         isIndustrialSurplus: isIndustrialSurplus,
         imageUrls: imageUrls,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [MarketplaceListingDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MarketplaceListingDto copyWith({
    String? id,
    int? numericId,
    int? ownerId,
    String? title,
    String? material,
    String? seller,
    String? sellerRole,
    String? location,
    double? quantityKg,
    double? availableQuantityKg,
    double? pricePerKg,
    String? grade,
    bool? verified,
    String? postedAgo,
    String? description,
    String? type,
    double? co2OffsetKg,
    String? status,
    bool? isIndustrialSurplus,
    List<String>? imageUrls,
    DateTime? createdAt,
  }) {
    return MarketplaceListingDto(
      id: id ?? this.id,
      numericId: numericId ?? this.numericId,
      ownerId: ownerId ?? this.ownerId,
      title: title ?? this.title,
      material: material ?? this.material,
      seller: seller ?? this.seller,
      sellerRole: sellerRole ?? this.sellerRole,
      location: location ?? this.location,
      quantityKg: quantityKg ?? this.quantityKg,
      availableQuantityKg: availableQuantityKg ?? this.availableQuantityKg,
      pricePerKg: pricePerKg ?? this.pricePerKg,
      grade: grade ?? this.grade,
      verified: verified ?? this.verified,
      postedAgo: postedAgo ?? this.postedAgo,
      description: description ?? this.description,
      type: type ?? this.type,
      co2OffsetKg: co2OffsetKg ?? this.co2OffsetKg,
      status: status ?? this.status,
      isIndustrialSurplus: isIndustrialSurplus ?? this.isIndustrialSurplus,
      imageUrls: imageUrls ?? this.imageUrls.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
