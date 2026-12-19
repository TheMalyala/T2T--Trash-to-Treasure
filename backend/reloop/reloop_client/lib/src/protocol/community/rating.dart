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

/// Numeric rating given after a transaction, collection, or service.
abstract class Rating
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Rating._({
    this.id,
    required this.raterId,
    required this.targetUserId,
    this.transactionId,
    this.collectionRequestId,
    required this.score,
    required this.createdAt,
  });

  factory Rating({
    int? id,
    required int raterId,
    required int targetUserId,
    int? transactionId,
    int? collectionRequestId,
    required int score,
    required DateTime createdAt,
  }) = _RatingImpl;

  factory Rating.fromJson(Map<String, dynamic> jsonSerialization) {
    return Rating(
      id: jsonSerialization['id'] as int?,
      raterId: jsonSerialization['raterId'] as int,
      targetUserId: jsonSerialization['targetUserId'] as int,
      transactionId: jsonSerialization['transactionId'] as int?,
      collectionRequestId: jsonSerialization['collectionRequestId'] as int?,
      score: jsonSerialization['score'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int raterId;

  int targetUserId;

  int? transactionId;

  int? collectionRequestId;

  int score;

  DateTime createdAt;

  /// Returns a shallow copy of this [Rating]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Rating copyWith({
    int? id,
    int? raterId,
    int? targetUserId,
    int? transactionId,
    int? collectionRequestId,
    int? score,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Rating',
      if (id != null) 'id': id,
      'raterId': raterId,
      'targetUserId': targetUserId,
      if (transactionId != null) 'transactionId': transactionId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'score': score,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Rating',
      if (id != null) 'id': id,
      'raterId': raterId,
      'targetUserId': targetUserId,
      if (transactionId != null) 'transactionId': transactionId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'score': score,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RatingImpl extends Rating {
  _RatingImpl({
    int? id,
    required int raterId,
    required int targetUserId,
    int? transactionId,
    int? collectionRequestId,
    required int score,
    required DateTime createdAt,
  }) : super._(
         id: id,
         raterId: raterId,
         targetUserId: targetUserId,
         transactionId: transactionId,
         collectionRequestId: collectionRequestId,
         score: score,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Rating]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Rating copyWith({
    Object? id = _Undefined,
    int? raterId,
    int? targetUserId,
    Object? transactionId = _Undefined,
    Object? collectionRequestId = _Undefined,
    int? score,
    DateTime? createdAt,
  }) {
    return Rating(
      id: id is int? ? id : this.id,
      raterId: raterId ?? this.raterId,
      targetUserId: targetUserId ?? this.targetUserId,
      transactionId: transactionId is int? ? transactionId : this.transactionId,
      collectionRequestId: collectionRequestId is int?
          ? collectionRequestId
          : this.collectionRequestId,
      score: score ?? this.score,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
