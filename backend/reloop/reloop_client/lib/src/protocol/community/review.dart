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

/// Written community review linked to a rating or counterparty.
abstract class Review
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Review._({
    this.id,
    required this.authorId,
    required this.targetUserId,
    this.ratingId,
    required this.comment,
    this.tagsJson,
    bool? isVisible,
    required this.createdAt,
  }) : isVisible = isVisible ?? true;

  factory Review({
    int? id,
    required int authorId,
    required int targetUserId,
    int? ratingId,
    required String comment,
    String? tagsJson,
    bool? isVisible,
    required DateTime createdAt,
  }) = _ReviewImpl;

  factory Review.fromJson(Map<String, dynamic> jsonSerialization) {
    return Review(
      id: jsonSerialization['id'] as int?,
      authorId: jsonSerialization['authorId'] as int,
      targetUserId: jsonSerialization['targetUserId'] as int,
      ratingId: jsonSerialization['ratingId'] as int?,
      comment: jsonSerialization['comment'] as String,
      tagsJson: jsonSerialization['tagsJson'] as String?,
      isVisible: jsonSerialization['isVisible'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isVisible']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int authorId;

  int targetUserId;

  int? ratingId;

  String comment;

  String? tagsJson;

  bool isVisible;

  DateTime createdAt;

  /// Returns a shallow copy of this [Review]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Review copyWith({
    int? id,
    int? authorId,
    int? targetUserId,
    int? ratingId,
    String? comment,
    String? tagsJson,
    bool? isVisible,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Review',
      if (id != null) 'id': id,
      'authorId': authorId,
      'targetUserId': targetUserId,
      if (ratingId != null) 'ratingId': ratingId,
      'comment': comment,
      if (tagsJson != null) 'tagsJson': tagsJson,
      'isVisible': isVisible,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Review',
      if (id != null) 'id': id,
      'authorId': authorId,
      'targetUserId': targetUserId,
      if (ratingId != null) 'ratingId': ratingId,
      'comment': comment,
      if (tagsJson != null) 'tagsJson': tagsJson,
      'isVisible': isVisible,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReviewImpl extends Review {
  _ReviewImpl({
    int? id,
    required int authorId,
    required int targetUserId,
    int? ratingId,
    required String comment,
    String? tagsJson,
    bool? isVisible,
    required DateTime createdAt,
  }) : super._(
         id: id,
         authorId: authorId,
         targetUserId: targetUserId,
         ratingId: ratingId,
         comment: comment,
         tagsJson: tagsJson,
         isVisible: isVisible,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Review]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Review copyWith({
    Object? id = _Undefined,
    int? authorId,
    int? targetUserId,
    Object? ratingId = _Undefined,
    String? comment,
    Object? tagsJson = _Undefined,
    bool? isVisible,
    DateTime? createdAt,
  }) {
    return Review(
      id: id is int? ? id : this.id,
      authorId: authorId ?? this.authorId,
      targetUserId: targetUserId ?? this.targetUserId,
      ratingId: ratingId is int? ? ratingId : this.ratingId,
      comment: comment ?? this.comment,
      tagsJson: tagsJson is String? ? tagsJson : this.tagsJson,
      isVisible: isVisible ?? this.isVisible,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
