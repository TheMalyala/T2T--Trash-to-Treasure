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

/// Immutable reward points ledger entry.
abstract class RewardTransaction
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RewardTransaction._({
    this.id,
    required this.rewardId,
    required this.userId,
    required this.pointsDelta,
    required this.reason,
    this.referenceType,
    this.referenceId,
    required this.createdAt,
  });

  factory RewardTransaction({
    int? id,
    required int rewardId,
    required int userId,
    required int pointsDelta,
    required String reason,
    String? referenceType,
    int? referenceId,
    required DateTime createdAt,
  }) = _RewardTransactionImpl;

  factory RewardTransaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return RewardTransaction(
      id: jsonSerialization['id'] as int?,
      rewardId: jsonSerialization['rewardId'] as int,
      userId: jsonSerialization['userId'] as int,
      pointsDelta: jsonSerialization['pointsDelta'] as int,
      reason: jsonSerialization['reason'] as String,
      referenceType: jsonSerialization['referenceType'] as String?,
      referenceId: jsonSerialization['referenceId'] as int?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int rewardId;

  int userId;

  int pointsDelta;

  String reason;

  String? referenceType;

  int? referenceId;

  DateTime createdAt;

  /// Returns a shallow copy of this [RewardTransaction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RewardTransaction copyWith({
    int? id,
    int? rewardId,
    int? userId,
    int? pointsDelta,
    String? reason,
    String? referenceType,
    int? referenceId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RewardTransaction',
      if (id != null) 'id': id,
      'rewardId': rewardId,
      'userId': userId,
      'pointsDelta': pointsDelta,
      'reason': reason,
      if (referenceType != null) 'referenceType': referenceType,
      if (referenceId != null) 'referenceId': referenceId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RewardTransaction',
      if (id != null) 'id': id,
      'rewardId': rewardId,
      'userId': userId,
      'pointsDelta': pointsDelta,
      'reason': reason,
      if (referenceType != null) 'referenceType': referenceType,
      if (referenceId != null) 'referenceId': referenceId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RewardTransactionImpl extends RewardTransaction {
  _RewardTransactionImpl({
    int? id,
    required int rewardId,
    required int userId,
    required int pointsDelta,
    required String reason,
    String? referenceType,
    int? referenceId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         rewardId: rewardId,
         userId: userId,
         pointsDelta: pointsDelta,
         reason: reason,
         referenceType: referenceType,
         referenceId: referenceId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RewardTransaction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RewardTransaction copyWith({
    Object? id = _Undefined,
    int? rewardId,
    int? userId,
    int? pointsDelta,
    String? reason,
    Object? referenceType = _Undefined,
    Object? referenceId = _Undefined,
    DateTime? createdAt,
  }) {
    return RewardTransaction(
      id: id is int? ? id : this.id,
      rewardId: rewardId ?? this.rewardId,
      userId: userId ?? this.userId,
      pointsDelta: pointsDelta ?? this.pointsDelta,
      reason: reason ?? this.reason,
      referenceType: referenceType is String?
          ? referenceType
          : this.referenceType,
      referenceId: referenceId is int? ? referenceId : this.referenceId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
