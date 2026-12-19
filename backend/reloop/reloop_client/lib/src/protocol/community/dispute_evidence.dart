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

/// Uploaded evidence attached to a dispute case.
abstract class DisputeEvidence
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DisputeEvidence._({
    this.id,
    required this.disputeId,
    required this.submittedByUserId,
    required this.evidenceType,
    required this.evidenceUrl,
    this.description,
    required this.createdAt,
  });

  factory DisputeEvidence({
    int? id,
    required int disputeId,
    required int submittedByUserId,
    required String evidenceType,
    required String evidenceUrl,
    String? description,
    required DateTime createdAt,
  }) = _DisputeEvidenceImpl;

  factory DisputeEvidence.fromJson(Map<String, dynamic> jsonSerialization) {
    return DisputeEvidence(
      id: jsonSerialization['id'] as int?,
      disputeId: jsonSerialization['disputeId'] as int,
      submittedByUserId: jsonSerialization['submittedByUserId'] as int,
      evidenceType: jsonSerialization['evidenceType'] as String,
      evidenceUrl: jsonSerialization['evidenceUrl'] as String,
      description: jsonSerialization['description'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int disputeId;

  int submittedByUserId;

  String evidenceType;

  String evidenceUrl;

  String? description;

  DateTime createdAt;

  /// Returns a shallow copy of this [DisputeEvidence]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DisputeEvidence copyWith({
    int? id,
    int? disputeId,
    int? submittedByUserId,
    String? evidenceType,
    String? evidenceUrl,
    String? description,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DisputeEvidence',
      if (id != null) 'id': id,
      'disputeId': disputeId,
      'submittedByUserId': submittedByUserId,
      'evidenceType': evidenceType,
      'evidenceUrl': evidenceUrl,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DisputeEvidence',
      if (id != null) 'id': id,
      'disputeId': disputeId,
      'submittedByUserId': submittedByUserId,
      'evidenceType': evidenceType,
      'evidenceUrl': evidenceUrl,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DisputeEvidenceImpl extends DisputeEvidence {
  _DisputeEvidenceImpl({
    int? id,
    required int disputeId,
    required int submittedByUserId,
    required String evidenceType,
    required String evidenceUrl,
    String? description,
    required DateTime createdAt,
  }) : super._(
         id: id,
         disputeId: disputeId,
         submittedByUserId: submittedByUserId,
         evidenceType: evidenceType,
         evidenceUrl: evidenceUrl,
         description: description,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DisputeEvidence]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DisputeEvidence copyWith({
    Object? id = _Undefined,
    int? disputeId,
    int? submittedByUserId,
    String? evidenceType,
    String? evidenceUrl,
    Object? description = _Undefined,
    DateTime? createdAt,
  }) {
    return DisputeEvidence(
      id: id is int? ? id : this.id,
      disputeId: disputeId ?? this.disputeId,
      submittedByUserId: submittedByUserId ?? this.submittedByUserId,
      evidenceType: evidenceType ?? this.evidenceType,
      evidenceUrl: evidenceUrl ?? this.evidenceUrl,
      description: description is String? ? description : this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
