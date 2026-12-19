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

/// Confirmed purchase order generated from an accepted offer or direct deal.
abstract class OrderRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OrderRecord._({
    this.id,
    required this.orderCode,
    required this.materialId,
    this.offerId,
    required this.buyerId,
    required this.sellerId,
    required this.quantityKg,
    required this.unitPricePerKg,
    required this.totalAmount,
    this.deliveryAddress,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? 'confirmed';

  factory OrderRecord({
    int? id,
    required String orderCode,
    required int materialId,
    int? offerId,
    required int buyerId,
    required int sellerId,
    required double quantityKg,
    required double unitPricePerKg,
    required double totalAmount,
    String? deliveryAddress,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _OrderRecordImpl;

  factory OrderRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return OrderRecord(
      id: jsonSerialization['id'] as int?,
      orderCode: jsonSerialization['orderCode'] as String,
      materialId: jsonSerialization['materialId'] as int,
      offerId: jsonSerialization['offerId'] as int?,
      buyerId: jsonSerialization['buyerId'] as int,
      sellerId: jsonSerialization['sellerId'] as int,
      quantityKg: (jsonSerialization['quantityKg'] as num).toDouble(),
      unitPricePerKg: (jsonSerialization['unitPricePerKg'] as num).toDouble(),
      totalAmount: (jsonSerialization['totalAmount'] as num).toDouble(),
      deliveryAddress: jsonSerialization['deliveryAddress'] as String?,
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

  String orderCode;

  int materialId;

  int? offerId;

  int buyerId;

  int sellerId;

  double quantityKg;

  double unitPricePerKg;

  double totalAmount;

  String? deliveryAddress;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [OrderRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrderRecord copyWith({
    int? id,
    String? orderCode,
    int? materialId,
    int? offerId,
    int? buyerId,
    int? sellerId,
    double? quantityKg,
    double? unitPricePerKg,
    double? totalAmount,
    String? deliveryAddress,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrderRecord',
      if (id != null) 'id': id,
      'orderCode': orderCode,
      'materialId': materialId,
      if (offerId != null) 'offerId': offerId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      'quantityKg': quantityKg,
      'unitPricePerKg': unitPricePerKg,
      'totalAmount': totalAmount,
      if (deliveryAddress != null) 'deliveryAddress': deliveryAddress,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrderRecord',
      if (id != null) 'id': id,
      'orderCode': orderCode,
      'materialId': materialId,
      if (offerId != null) 'offerId': offerId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      'quantityKg': quantityKg,
      'unitPricePerKg': unitPricePerKg,
      'totalAmount': totalAmount,
      if (deliveryAddress != null) 'deliveryAddress': deliveryAddress,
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

class _OrderRecordImpl extends OrderRecord {
  _OrderRecordImpl({
    int? id,
    required String orderCode,
    required int materialId,
    int? offerId,
    required int buyerId,
    required int sellerId,
    required double quantityKg,
    required double unitPricePerKg,
    required double totalAmount,
    String? deliveryAddress,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         orderCode: orderCode,
         materialId: materialId,
         offerId: offerId,
         buyerId: buyerId,
         sellerId: sellerId,
         quantityKg: quantityKg,
         unitPricePerKg: unitPricePerKg,
         totalAmount: totalAmount,
         deliveryAddress: deliveryAddress,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [OrderRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OrderRecord copyWith({
    Object? id = _Undefined,
    String? orderCode,
    int? materialId,
    Object? offerId = _Undefined,
    int? buyerId,
    int? sellerId,
    double? quantityKg,
    double? unitPricePerKg,
    double? totalAmount,
    Object? deliveryAddress = _Undefined,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrderRecord(
      id: id is int? ? id : this.id,
      orderCode: orderCode ?? this.orderCode,
      materialId: materialId ?? this.materialId,
      offerId: offerId is int? ? offerId : this.offerId,
      buyerId: buyerId ?? this.buyerId,
      sellerId: sellerId ?? this.sellerId,
      quantityKg: quantityKg ?? this.quantityKg,
      unitPricePerKg: unitPricePerKg ?? this.unitPricePerKg,
      totalAmount: totalAmount ?? this.totalAmount,
      deliveryAddress: deliveryAddress is String?
          ? deliveryAddress
          : this.deliveryAddress,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
