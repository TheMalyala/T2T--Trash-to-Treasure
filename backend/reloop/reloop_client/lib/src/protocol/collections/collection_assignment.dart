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

/// Assignment of a collection request to a verified collector.
abstract class CollectionAssignment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CollectionAssignment._({
    this.id,
    required this.collectionRequestId,
    required this.collectorId,
    String? status,
    this.rejectionReason,
    this.acceptedAt,
    this.rejectedAt,
    int? estimatedArrivalMinutes,
    required this.assignedAt,
    required this.updatedAt,
  }) : status = status ?? 'assigned',
       estimatedArrivalMinutes = estimatedArrivalMinutes ?? 20;

  factory CollectionAssignment({
    int? id,
    required int collectionRequestId,
    required int collectorId,
    String? status,
    String? rejectionReason,
    DateTime? acceptedAt,
    DateTime? rejectedAt,
    int? estimatedArrivalMinutes,
    required DateTime assignedAt,
    required DateTime updatedAt,
  }) = _CollectionAssignmentImpl;

  factory CollectionAssignment.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CollectionAssignment(
      id: jsonSerialization['id'] as int?,
      collectionRequestId: jsonSerialization['collectionRequestId'] as int,
      collectorId: jsonSerialization['collectorId'] as int,
      status: jsonSerialization['status'] as String?,
      rejectionReason: jsonSerialization['rejectionReason'] as String?,
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['acceptedAt'],
            ),
      rejectedAt: jsonSerialization['rejectedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['rejectedAt'],
            ),
      estimatedArrivalMinutes:
          jsonSerialization['estimatedArrivalMinutes'] as int?,
      assignedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['assignedAt'],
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

  int collectionRequestId;

  int collectorId;

  String status;

  String? rejectionReason;

  DateTime? acceptedAt;

  DateTime? rejectedAt;

  int estimatedArrivalMinutes;

  DateTime assignedAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [CollectionAssignment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CollectionAssignment copyWith({
    int? id,
    int? collectionRequestId,
    int? collectorId,
    String? status,
    String? rejectionReason,
    DateTime? acceptedAt = const _isc.$UndefinedDateTime(),
    DateTime? rejectedAt = const _isc.$UndefinedDateTime(),
    int? estimatedArrivalMinutes,
    DateTime? assignedAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CollectionAssignment',
      if (id != null) 'id': id,
      'collectionRequestId': collectionRequestId,
      'collectorId': collectorId,
      'status': status,
      if (rejectionReason != null) 'rejectionReason': rejectionReason,
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (rejectedAt != null) 'rejectedAt': rejectedAt?.toJson(),
      'estimatedArrivalMinutes': estimatedArrivalMinutes,
      'assignedAt': assignedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CollectionAssignment',
      if (id != null) 'id': id,
      'collectionRequestId': collectionRequestId,
      'collectorId': collectorId,
      'status': status,
      if (rejectionReason != null) 'rejectionReason': rejectionReason,
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (rejectedAt != null) 'rejectedAt': rejectedAt?.toJson(),
      'estimatedArrivalMinutes': estimatedArrivalMinutes,
      'assignedAt': assignedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CollectionAssignmentImpl extends CollectionAssignment {
  _CollectionAssignmentImpl({
    int? id,
    required int collectionRequestId,
    required int collectorId,
    String? status,
    String? rejectionReason,
    DateTime? acceptedAt,
    DateTime? rejectedAt,
    int? estimatedArrivalMinutes,
    required DateTime assignedAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         collectionRequestId: collectionRequestId,
         collectorId: collectorId,
         status: status,
         rejectionReason: rejectionReason,
         acceptedAt: acceptedAt,
         rejectedAt: rejectedAt,
         estimatedArrivalMinutes: estimatedArrivalMinutes,
         assignedAt: assignedAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CollectionAssignment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CollectionAssignment copyWith({
    Object? id = _Undefined,
    int? collectionRequestId,
    int? collectorId,
    String? status,
    Object? rejectionReason = _Undefined,
    DateTime? acceptedAt = const _isc.$UndefinedDateTime(),
    DateTime? rejectedAt = const _isc.$UndefinedDateTime(),
    int? estimatedArrivalMinutes,
    DateTime? assignedAt,
    DateTime? updatedAt,
  }) {
    return CollectionAssignment(
      id: id is int? ? id : this.id,
      collectionRequestId: collectionRequestId ?? this.collectionRequestId,
      collectorId: collectorId ?? this.collectorId,
      status: status ?? this.status,
      rejectionReason: rejectionReason is String?
          ? rejectionReason
          : this.rejectionReason,
      acceptedAt: acceptedAt is _isc.UndefinedSentinel
          ? this.acceptedAt
          : acceptedAt,
      rejectedAt: rejectedAt is _isc.UndefinedSentinel
          ? this.rejectedAt
          : rejectedAt,
      estimatedArrivalMinutes:
          estimatedArrivalMinutes ?? this.estimatedArrivalMinutes,
      assignedAt: assignedAt ?? this.assignedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
