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

/// Offer placed by a consumer or buyer against a material listing.
abstract class Offer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Offer._({
    this.id,
    required this.materialId,
    required this.buyerId,
    required this.sellerId,
    required this.quantityKg,
    required this.offeredPricePerKg,
    required this.totalAmount,
    this.message,
    String? status,
    this.expiresAt,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? 'pending';

  factory Offer({
    int? id,
    required int materialId,
    required int buyerId,
    required int sellerId,
    required double quantityKg,
    required double offeredPricePerKg,
    required double totalAmount,
    String? message,
    String? status,
    DateTime? expiresAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _OfferImpl;

  factory Offer.fromJson(Map<String, dynamic> jsonSerialization) {
    return Offer(
      id: jsonSerialization['id'] as int?,
      materialId: jsonSerialization['materialId'] as int,
      buyerId: jsonSerialization['buyerId'] as int,
      sellerId: jsonSerialization['sellerId'] as int,
      quantityKg: (jsonSerialization['quantityKg'] as num).toDouble(),
      offeredPricePerKg: (jsonSerialization['offeredPricePerKg'] as num)
          .toDouble(),
      totalAmount: (jsonSerialization['totalAmount'] as num).toDouble(),
      message: jsonSerialization['message'] as String?,
      status: jsonSerialization['status'] as String?,
      expiresAt: jsonSerialization['expiresAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['expiresAt']),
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

  int buyerId;

  int sellerId;

  double quantityKg;

  double offeredPricePerKg;

  double totalAmount;

  String? message;

  String status;

  DateTime? expiresAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Offer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Offer copyWith({
    int? id,
    int? materialId,
    int? buyerId,
    int? sellerId,
    double? quantityKg,
    double? offeredPricePerKg,
    double? totalAmount,
    String? message,
    String? status,
    DateTime? expiresAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Offer',
      if (id != null) 'id': id,
      'materialId': materialId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      'quantityKg': quantityKg,
      'offeredPricePerKg': offeredPricePerKg,
      'totalAmount': totalAmount,
      if (message != null) 'message': message,
      'status': status,
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Offer',
      if (id != null) 'id': id,
      'materialId': materialId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      'quantityKg': quantityKg,
      'offeredPricePerKg': offeredPricePerKg,
      'totalAmount': totalAmount,
      if (message != null) 'message': message,
      'status': status,
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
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

class _OfferImpl extends Offer {
  _OfferImpl({
    int? id,
    required int materialId,
    required int buyerId,
    required int sellerId,
    required double quantityKg,
    required double offeredPricePerKg,
    required double totalAmount,
    String? message,
    String? status,
    DateTime? expiresAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         materialId: materialId,
         buyerId: buyerId,
         sellerId: sellerId,
         quantityKg: quantityKg,
         offeredPricePerKg: offeredPricePerKg,
         totalAmount: totalAmount,
         message: message,
         status: status,
         expiresAt: expiresAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Offer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Offer copyWith({
    Object? id = _Undefined,
    int? materialId,
    int? buyerId,
    int? sellerId,
    double? quantityKg,
    double? offeredPricePerKg,
    double? totalAmount,
    Object? message = _Undefined,
    String? status,
    DateTime? expiresAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Offer(
      id: id is int? ? id : this.id,
      materialId: materialId ?? this.materialId,
      buyerId: buyerId ?? this.buyerId,
      sellerId: sellerId ?? this.sellerId,
      quantityKg: quantityKg ?? this.quantityKg,
      offeredPricePerKg: offeredPricePerKg ?? this.offeredPricePerKg,
      totalAmount: totalAmount ?? this.totalAmount,
      message: message is String? ? message : this.message,
      status: status ?? this.status,
      expiresAt: expiresAt is _isc.UndefinedSentinel
          ? this.expiresAt
          : expiresAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
