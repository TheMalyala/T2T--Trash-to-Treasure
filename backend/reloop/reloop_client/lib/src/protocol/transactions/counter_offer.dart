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

/// Counter-offer negotiated on top of an existing offer.
abstract class CounterOffer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CounterOffer._({
    this.id,
    required this.offerId,
    required this.senderId,
    required this.proposedPricePerKg,
    required this.proposedQuantityKg,
    this.message,
    String? status,
    required this.createdAt,
  }) : status = status ?? 'pending';

  factory CounterOffer({
    int? id,
    required int offerId,
    required int senderId,
    required double proposedPricePerKg,
    required double proposedQuantityKg,
    String? message,
    String? status,
    required DateTime createdAt,
  }) = _CounterOfferImpl;

  factory CounterOffer.fromJson(Map<String, dynamic> jsonSerialization) {
    return CounterOffer(
      id: jsonSerialization['id'] as int?,
      offerId: jsonSerialization['offerId'] as int,
      senderId: jsonSerialization['senderId'] as int,
      proposedPricePerKg: (jsonSerialization['proposedPricePerKg'] as num)
          .toDouble(),
      proposedQuantityKg: (jsonSerialization['proposedQuantityKg'] as num)
          .toDouble(),
      message: jsonSerialization['message'] as String?,
      status: jsonSerialization['status'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int offerId;

  int senderId;

  double proposedPricePerKg;

  double proposedQuantityKg;

  String? message;

  String status;

  DateTime createdAt;

  /// Returns a shallow copy of this [CounterOffer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CounterOffer copyWith({
    int? id,
    int? offerId,
    int? senderId,
    double? proposedPricePerKg,
    double? proposedQuantityKg,
    String? message,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CounterOffer',
      if (id != null) 'id': id,
      'offerId': offerId,
      'senderId': senderId,
      'proposedPricePerKg': proposedPricePerKg,
      'proposedQuantityKg': proposedQuantityKg,
      if (message != null) 'message': message,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CounterOffer',
      if (id != null) 'id': id,
      'offerId': offerId,
      'senderId': senderId,
      'proposedPricePerKg': proposedPricePerKg,
      'proposedQuantityKg': proposedQuantityKg,
      if (message != null) 'message': message,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CounterOfferImpl extends CounterOffer {
  _CounterOfferImpl({
    int? id,
    required int offerId,
    required int senderId,
    required double proposedPricePerKg,
    required double proposedQuantityKg,
    String? message,
    String? status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         offerId: offerId,
         senderId: senderId,
         proposedPricePerKg: proposedPricePerKg,
         proposedQuantityKg: proposedQuantityKg,
         message: message,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CounterOffer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CounterOffer copyWith({
    Object? id = _Undefined,
    int? offerId,
    int? senderId,
    double? proposedPricePerKg,
    double? proposedQuantityKg,
    Object? message = _Undefined,
    String? status,
    DateTime? createdAt,
  }) {
    return CounterOffer(
      id: id is int? ? id : this.id,
      offerId: offerId ?? this.offerId,
      senderId: senderId ?? this.senderId,
      proposedPricePerKg: proposedPricePerKg ?? this.proposedPricePerKg,
      proposedQuantityKg: proposedQuantityKg ?? this.proposedQuantityKg,
      message: message is String? ? message : this.message,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
