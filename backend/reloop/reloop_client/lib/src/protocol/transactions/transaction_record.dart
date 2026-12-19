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

/// Financial transaction ledger record tying orders, buyers, and sellers.
abstract class TransactionRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TransactionRecord._({
    this.id,
    required this.transactionCode,
    this.orderId,
    this.collectionRequestId,
    required this.buyerId,
    required this.sellerId,
    this.materialId,
    required this.amount,
    String? currency,
    double? platformFee,
    String? status,
    double? co2SavedKg,
    required this.createdAt,
    required this.updatedAt,
  }) : currency = currency ?? 'INR',
       platformFee = platformFee ?? 0.0,
       status = status ?? 'initiated',
       co2SavedKg = co2SavedKg ?? 0.0;

  factory TransactionRecord({
    int? id,
    required String transactionCode,
    int? orderId,
    int? collectionRequestId,
    required int buyerId,
    required int sellerId,
    int? materialId,
    required double amount,
    String? currency,
    double? platformFee,
    String? status,
    double? co2SavedKg,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TransactionRecordImpl;

  factory TransactionRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return TransactionRecord(
      id: jsonSerialization['id'] as int?,
      transactionCode: jsonSerialization['transactionCode'] as String,
      orderId: jsonSerialization['orderId'] as int?,
      collectionRequestId: jsonSerialization['collectionRequestId'] as int?,
      buyerId: jsonSerialization['buyerId'] as int,
      sellerId: jsonSerialization['sellerId'] as int,
      materialId: jsonSerialization['materialId'] as int?,
      amount: (jsonSerialization['amount'] as num).toDouble(),
      currency: jsonSerialization['currency'] as String?,
      platformFee: (jsonSerialization['platformFee'] as num?)?.toDouble(),
      status: jsonSerialization['status'] as String?,
      co2SavedKg: (jsonSerialization['co2SavedKg'] as num?)?.toDouble(),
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

  String transactionCode;

  int? orderId;

  int? collectionRequestId;

  int buyerId;

  int sellerId;

  int? materialId;

  double amount;

  String currency;

  double platformFee;

  String status;

  double co2SavedKg;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [TransactionRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TransactionRecord copyWith({
    int? id,
    String? transactionCode,
    int? orderId,
    int? collectionRequestId,
    int? buyerId,
    int? sellerId,
    int? materialId,
    double? amount,
    String? currency,
    double? platformFee,
    String? status,
    double? co2SavedKg,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TransactionRecord',
      if (id != null) 'id': id,
      'transactionCode': transactionCode,
      if (orderId != null) 'orderId': orderId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      if (materialId != null) 'materialId': materialId,
      'amount': amount,
      'currency': currency,
      'platformFee': platformFee,
      'status': status,
      'co2SavedKg': co2SavedKg,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TransactionRecord',
      if (id != null) 'id': id,
      'transactionCode': transactionCode,
      if (orderId != null) 'orderId': orderId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      if (materialId != null) 'materialId': materialId,
      'amount': amount,
      'currency': currency,
      'platformFee': platformFee,
      'status': status,
      'co2SavedKg': co2SavedKg,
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

class _TransactionRecordImpl extends TransactionRecord {
  _TransactionRecordImpl({
    int? id,
    required String transactionCode,
    int? orderId,
    int? collectionRequestId,
    required int buyerId,
    required int sellerId,
    int? materialId,
    required double amount,
    String? currency,
    double? platformFee,
    String? status,
    double? co2SavedKg,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         transactionCode: transactionCode,
         orderId: orderId,
         collectionRequestId: collectionRequestId,
         buyerId: buyerId,
         sellerId: sellerId,
         materialId: materialId,
         amount: amount,
         currency: currency,
         platformFee: platformFee,
         status: status,
         co2SavedKg: co2SavedKg,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [TransactionRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TransactionRecord copyWith({
    Object? id = _Undefined,
    String? transactionCode,
    Object? orderId = _Undefined,
    Object? collectionRequestId = _Undefined,
    int? buyerId,
    int? sellerId,
    Object? materialId = _Undefined,
    double? amount,
    String? currency,
    double? platformFee,
    String? status,
    double? co2SavedKg,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TransactionRecord(
      id: id is int? ? id : this.id,
      transactionCode: transactionCode ?? this.transactionCode,
      orderId: orderId is int? ? orderId : this.orderId,
      collectionRequestId: collectionRequestId is int?
          ? collectionRequestId
          : this.collectionRequestId,
      buyerId: buyerId ?? this.buyerId,
      sellerId: sellerId ?? this.sellerId,
      materialId: materialId is int? ? materialId : this.materialId,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      platformFee: platformFee ?? this.platformFee,
      status: status ?? this.status,
      co2SavedKg: co2SavedKg ?? this.co2SavedKg,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
