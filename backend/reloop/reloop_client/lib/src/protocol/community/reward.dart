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

/// User reward points wallet account.
abstract class Reward
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Reward._({
    this.id,
    required this.userId,
    int? pointsBalance,
    int? lifetimeEarned,
    int? lifetimeRedeemed,
    String? tier,
    required this.updatedAt,
  }) : pointsBalance = pointsBalance ?? 0,
       lifetimeEarned = lifetimeEarned ?? 0,
       lifetimeRedeemed = lifetimeRedeemed ?? 0,
       tier = tier ?? 'Seed';

  factory Reward({
    int? id,
    required int userId,
    int? pointsBalance,
    int? lifetimeEarned,
    int? lifetimeRedeemed,
    String? tier,
    required DateTime updatedAt,
  }) = _RewardImpl;

  factory Reward.fromJson(Map<String, dynamic> jsonSerialization) {
    return Reward(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      pointsBalance: jsonSerialization['pointsBalance'] as int?,
      lifetimeEarned: jsonSerialization['lifetimeEarned'] as int?,
      lifetimeRedeemed: jsonSerialization['lifetimeRedeemed'] as int?,
      tier: jsonSerialization['tier'] as String?,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  int pointsBalance;

  int lifetimeEarned;

  int lifetimeRedeemed;

  String tier;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Reward]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Reward copyWith({
    int? id,
    int? userId,
    int? pointsBalance,
    int? lifetimeEarned,
    int? lifetimeRedeemed,
    String? tier,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Reward',
      if (id != null) 'id': id,
      'userId': userId,
      'pointsBalance': pointsBalance,
      'lifetimeEarned': lifetimeEarned,
      'lifetimeRedeemed': lifetimeRedeemed,
      'tier': tier,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Reward',
      if (id != null) 'id': id,
      'userId': userId,
      'pointsBalance': pointsBalance,
      'lifetimeEarned': lifetimeEarned,
      'lifetimeRedeemed': lifetimeRedeemed,
      'tier': tier,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RewardImpl extends Reward {
  _RewardImpl({
    int? id,
    required int userId,
    int? pointsBalance,
    int? lifetimeEarned,
    int? lifetimeRedeemed,
    String? tier,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         pointsBalance: pointsBalance,
         lifetimeEarned: lifetimeEarned,
         lifetimeRedeemed: lifetimeRedeemed,
         tier: tier,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Reward]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Reward copyWith({
    Object? id = _Undefined,
    int? userId,
    int? pointsBalance,
    int? lifetimeEarned,
    int? lifetimeRedeemed,
    String? tier,
    DateTime? updatedAt,
  }) {
    return Reward(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      pointsBalance: pointsBalance ?? this.pointsBalance,
      lifetimeEarned: lifetimeEarned ?? this.lifetimeEarned,
      lifetimeRedeemed: lifetimeRedeemed ?? this.lifetimeRedeemed,
      tier: tier ?? this.tier,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
