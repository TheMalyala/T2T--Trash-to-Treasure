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

/// Cooperative material pooling group combining smaller lots into bulk industrial volume.
abstract class MaterialPooling
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MaterialPooling._({
    this.id,
    required this.poolCode,
    required this.categoryId,
    required this.creatorUserId,
    required this.title,
    required this.targetWeightKg,
    double? currentWeightKg,
    int? participantCount,
    String? memberUserIdsJson,
    required this.offeredPricePerKg,
    required this.collectionZone,
    this.deadline,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : currentWeightKg = currentWeightKg ?? 0.0,
       participantCount = participantCount ?? 1,
       memberUserIdsJson = memberUserIdsJson ?? '[]',
       status = status ?? 'open';

  factory MaterialPooling({
    int? id,
    required String poolCode,
    required int categoryId,
    required int creatorUserId,
    required String title,
    required double targetWeightKg,
    double? currentWeightKg,
    int? participantCount,
    String? memberUserIdsJson,
    required double offeredPricePerKg,
    required String collectionZone,
    DateTime? deadline,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _MaterialPoolingImpl;

  factory MaterialPooling.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialPooling(
      id: jsonSerialization['id'] as int?,
      poolCode: jsonSerialization['poolCode'] as String,
      categoryId: jsonSerialization['categoryId'] as int,
      creatorUserId: jsonSerialization['creatorUserId'] as int,
      title: jsonSerialization['title'] as String,
      targetWeightKg: (jsonSerialization['targetWeightKg'] as num).toDouble(),
      currentWeightKg: (jsonSerialization['currentWeightKg'] as num?)
          ?.toDouble(),
      participantCount: jsonSerialization['participantCount'] as int?,
      memberUserIdsJson: jsonSerialization['memberUserIdsJson'] as String?,
      offeredPricePerKg: (jsonSerialization['offeredPricePerKg'] as num)
          .toDouble(),
      collectionZone: jsonSerialization['collectionZone'] as String,
      deadline: jsonSerialization['deadline'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['deadline']),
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

  String poolCode;

  int categoryId;

  int creatorUserId;

  String title;

  double targetWeightKg;

  double currentWeightKg;

  int participantCount;

  String memberUserIdsJson;

  double offeredPricePerKg;

  String collectionZone;

  DateTime? deadline;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [MaterialPooling]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MaterialPooling copyWith({
    int? id,
    String? poolCode,
    int? categoryId,
    int? creatorUserId,
    String? title,
    double? targetWeightKg,
    double? currentWeightKg,
    int? participantCount,
    String? memberUserIdsJson,
    double? offeredPricePerKg,
    String? collectionZone,
    DateTime? deadline = const _isc.$UndefinedDateTime(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialPooling',
      if (id != null) 'id': id,
      'poolCode': poolCode,
      'categoryId': categoryId,
      'creatorUserId': creatorUserId,
      'title': title,
      'targetWeightKg': targetWeightKg,
      'currentWeightKg': currentWeightKg,
      'participantCount': participantCount,
      'memberUserIdsJson': memberUserIdsJson,
      'offeredPricePerKg': offeredPricePerKg,
      'collectionZone': collectionZone,
      if (deadline != null) 'deadline': deadline?.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialPooling',
      if (id != null) 'id': id,
      'poolCode': poolCode,
      'categoryId': categoryId,
      'creatorUserId': creatorUserId,
      'title': title,
      'targetWeightKg': targetWeightKg,
      'currentWeightKg': currentWeightKg,
      'participantCount': participantCount,
      'memberUserIdsJson': memberUserIdsJson,
      'offeredPricePerKg': offeredPricePerKg,
      'collectionZone': collectionZone,
      if (deadline != null) 'deadline': deadline?.toJson(),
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

class _MaterialPoolingImpl extends MaterialPooling {
  _MaterialPoolingImpl({
    int? id,
    required String poolCode,
    required int categoryId,
    required int creatorUserId,
    required String title,
    required double targetWeightKg,
    double? currentWeightKg,
    int? participantCount,
    String? memberUserIdsJson,
    required double offeredPricePerKg,
    required String collectionZone,
    DateTime? deadline,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         poolCode: poolCode,
         categoryId: categoryId,
         creatorUserId: creatorUserId,
         title: title,
         targetWeightKg: targetWeightKg,
         currentWeightKg: currentWeightKg,
         participantCount: participantCount,
         memberUserIdsJson: memberUserIdsJson,
         offeredPricePerKg: offeredPricePerKg,
         collectionZone: collectionZone,
         deadline: deadline,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [MaterialPooling]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MaterialPooling copyWith({
    Object? id = _Undefined,
    String? poolCode,
    int? categoryId,
    int? creatorUserId,
    String? title,
    double? targetWeightKg,
    double? currentWeightKg,
    int? participantCount,
    String? memberUserIdsJson,
    double? offeredPricePerKg,
    String? collectionZone,
    DateTime? deadline = const _isc.$UndefinedDateTime(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MaterialPooling(
      id: id is int? ? id : this.id,
      poolCode: poolCode ?? this.poolCode,
      categoryId: categoryId ?? this.categoryId,
      creatorUserId: creatorUserId ?? this.creatorUserId,
      title: title ?? this.title,
      targetWeightKg: targetWeightKg ?? this.targetWeightKg,
      currentWeightKg: currentWeightKg ?? this.currentWeightKg,
      participantCount: participantCount ?? this.participantCount,
      memberUserIdsJson: memberUserIdsJson ?? this.memberUserIdsJson,
      offeredPricePerKg: offeredPricePerKg ?? this.offeredPricePerKg,
      collectionZone: collectionZone ?? this.collectionZone,
      deadline: deadline is _isc.UndefinedSentinel ? this.deadline : deadline,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
