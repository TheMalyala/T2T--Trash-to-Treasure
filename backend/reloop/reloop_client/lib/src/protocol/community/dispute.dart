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

/// Dispute raised on a transaction or collection request.
abstract class Dispute
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Dispute._({
    this.id,
    required this.disputeCode,
    required this.raisedByUserId,
    this.againstUserId,
    this.transactionId,
    this.collectionRequestId,
    required this.reason,
    required this.description,
    String? status,
    this.resolutionNotes,
    this.resolvedByUserId,
    this.resolvedAt,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? 'open';

  factory Dispute({
    int? id,
    required String disputeCode,
    required int raisedByUserId,
    int? againstUserId,
    int? transactionId,
    int? collectionRequestId,
    required String reason,
    required String description,
    String? status,
    String? resolutionNotes,
    int? resolvedByUserId,
    DateTime? resolvedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _DisputeImpl;

  factory Dispute.fromJson(Map<String, dynamic> jsonSerialization) {
    return Dispute(
      id: jsonSerialization['id'] as int?,
      disputeCode: jsonSerialization['disputeCode'] as String,
      raisedByUserId: jsonSerialization['raisedByUserId'] as int,
      againstUserId: jsonSerialization['againstUserId'] as int?,
      transactionId: jsonSerialization['transactionId'] as int?,
      collectionRequestId: jsonSerialization['collectionRequestId'] as int?,
      reason: jsonSerialization['reason'] as String,
      description: jsonSerialization['description'] as String,
      status: jsonSerialization['status'] as String?,
      resolutionNotes: jsonSerialization['resolutionNotes'] as String?,
      resolvedByUserId: jsonSerialization['resolvedByUserId'] as int?,
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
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

  String disputeCode;

  int raisedByUserId;

  int? againstUserId;

  int? transactionId;

  int? collectionRequestId;

  String reason;

  String description;

  String status;

  String? resolutionNotes;

  int? resolvedByUserId;

  DateTime? resolvedAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Dispute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Dispute copyWith({
    int? id,
    String? disputeCode,
    int? raisedByUserId,
    int? againstUserId,
    int? transactionId,
    int? collectionRequestId,
    String? reason,
    String? description,
    String? status,
    String? resolutionNotes,
    int? resolvedByUserId,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Dispute',
      if (id != null) 'id': id,
      'disputeCode': disputeCode,
      'raisedByUserId': raisedByUserId,
      if (againstUserId != null) 'againstUserId': againstUserId,
      if (transactionId != null) 'transactionId': transactionId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'reason': reason,
      'description': description,
      'status': status,
      if (resolutionNotes != null) 'resolutionNotes': resolutionNotes,
      if (resolvedByUserId != null) 'resolvedByUserId': resolvedByUserId,
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Dispute',
      if (id != null) 'id': id,
      'disputeCode': disputeCode,
      'raisedByUserId': raisedByUserId,
      if (againstUserId != null) 'againstUserId': againstUserId,
      if (transactionId != null) 'transactionId': transactionId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'reason': reason,
      'description': description,
      'status': status,
      if (resolutionNotes != null) 'resolutionNotes': resolutionNotes,
      if (resolvedByUserId != null) 'resolvedByUserId': resolvedByUserId,
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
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

class _DisputeImpl extends Dispute {
  _DisputeImpl({
    int? id,
    required String disputeCode,
    required int raisedByUserId,
    int? againstUserId,
    int? transactionId,
    int? collectionRequestId,
    required String reason,
    required String description,
    String? status,
    String? resolutionNotes,
    int? resolvedByUserId,
    DateTime? resolvedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         disputeCode: disputeCode,
         raisedByUserId: raisedByUserId,
         againstUserId: againstUserId,
         transactionId: transactionId,
         collectionRequestId: collectionRequestId,
         reason: reason,
         description: description,
         status: status,
         resolutionNotes: resolutionNotes,
         resolvedByUserId: resolvedByUserId,
         resolvedAt: resolvedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Dispute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Dispute copyWith({
    Object? id = _Undefined,
    String? disputeCode,
    int? raisedByUserId,
    Object? againstUserId = _Undefined,
    Object? transactionId = _Undefined,
    Object? collectionRequestId = _Undefined,
    String? reason,
    String? description,
    String? status,
    Object? resolutionNotes = _Undefined,
    Object? resolvedByUserId = _Undefined,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Dispute(
      id: id is int? ? id : this.id,
      disputeCode: disputeCode ?? this.disputeCode,
      raisedByUserId: raisedByUserId ?? this.raisedByUserId,
      againstUserId: againstUserId is int? ? againstUserId : this.againstUserId,
      transactionId: transactionId is int? ? transactionId : this.transactionId,
      collectionRequestId: collectionRequestId is int?
          ? collectionRequestId
          : this.collectionRequestId,
      reason: reason ?? this.reason,
      description: description ?? this.description,
      status: status ?? this.status,
      resolutionNotes: resolutionNotes is String?
          ? resolutionNotes
          : this.resolutionNotes,
      resolvedByUserId: resolvedByUserId is int?
          ? resolvedByUserId
          : this.resolvedByUserId,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
