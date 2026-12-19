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

/// Payment settlement record associated with a transaction.
abstract class PaymentRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PaymentRecord._({
    this.id,
    required this.transactionId,
    required this.payerId,
    required this.payeeId,
    required this.amount,
    String? method,
    required this.referenceNumber,
    String? status,
    this.paidAt,
    required this.createdAt,
  }) : method = method ?? 'upi',
       status = status ?? 'pending';

  factory PaymentRecord({
    int? id,
    required int transactionId,
    required int payerId,
    required int payeeId,
    required double amount,
    String? method,
    required String referenceNumber,
    String? status,
    DateTime? paidAt,
    required DateTime createdAt,
  }) = _PaymentRecordImpl;

  factory PaymentRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return PaymentRecord(
      id: jsonSerialization['id'] as int?,
      transactionId: jsonSerialization['transactionId'] as int,
      payerId: jsonSerialization['payerId'] as int,
      payeeId: jsonSerialization['payeeId'] as int,
      amount: (jsonSerialization['amount'] as num).toDouble(),
      method: jsonSerialization['method'] as String?,
      referenceNumber: jsonSerialization['referenceNumber'] as String,
      status: jsonSerialization['status'] as String?,
      paidAt: jsonSerialization['paidAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['paidAt']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int transactionId;

  int payerId;

  int payeeId;

  double amount;

  String method;

  String referenceNumber;

  String status;

  DateTime? paidAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [PaymentRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PaymentRecord copyWith({
    int? id,
    int? transactionId,
    int? payerId,
    int? payeeId,
    double? amount,
    String? method,
    String? referenceNumber,
    String? status,
    DateTime? paidAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PaymentRecord',
      if (id != null) 'id': id,
      'transactionId': transactionId,
      'payerId': payerId,
      'payeeId': payeeId,
      'amount': amount,
      'method': method,
      'referenceNumber': referenceNumber,
      'status': status,
      if (paidAt != null) 'paidAt': paidAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PaymentRecord',
      if (id != null) 'id': id,
      'transactionId': transactionId,
      'payerId': payerId,
      'payeeId': payeeId,
      'amount': amount,
      'method': method,
      'referenceNumber': referenceNumber,
      'status': status,
      if (paidAt != null) 'paidAt': paidAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PaymentRecordImpl extends PaymentRecord {
  _PaymentRecordImpl({
    int? id,
    required int transactionId,
    required int payerId,
    required int payeeId,
    required double amount,
    String? method,
    required String referenceNumber,
    String? status,
    DateTime? paidAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         transactionId: transactionId,
         payerId: payerId,
         payeeId: payeeId,
         amount: amount,
         method: method,
         referenceNumber: referenceNumber,
         status: status,
         paidAt: paidAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PaymentRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PaymentRecord copyWith({
    Object? id = _Undefined,
    int? transactionId,
    int? payerId,
    int? payeeId,
    double? amount,
    String? method,
    String? referenceNumber,
    String? status,
    DateTime? paidAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return PaymentRecord(
      id: id is int? ? id : this.id,
      transactionId: transactionId ?? this.transactionId,
      payerId: payerId ?? this.payerId,
      payeeId: payeeId ?? this.payeeId,
      amount: amount ?? this.amount,
      method: method ?? this.method,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      status: status ?? this.status,
      paidAt: paidAt is _isc.UndefinedSentinel ? this.paidAt : paidAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
