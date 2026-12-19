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

/// KYC / EPR compliance verification document submitted by a user or business.
abstract class VerificationDocument
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VerificationDocument._({
    this.id,
    required this.userId,
    this.businessProfileId,
    required this.documentType,
    required this.documentUrl,
    this.documentNumber,
    String? status,
    this.reviewNotes,
    this.reviewedByUserId,
    this.reviewedAt,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? 'pending';

  factory VerificationDocument({
    int? id,
    required int userId,
    int? businessProfileId,
    required String documentType,
    required String documentUrl,
    String? documentNumber,
    String? status,
    String? reviewNotes,
    int? reviewedByUserId,
    DateTime? reviewedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _VerificationDocumentImpl;

  factory VerificationDocument.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return VerificationDocument(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      businessProfileId: jsonSerialization['businessProfileId'] as int?,
      documentType: jsonSerialization['documentType'] as String,
      documentUrl: jsonSerialization['documentUrl'] as String,
      documentNumber: jsonSerialization['documentNumber'] as String?,
      status: jsonSerialization['status'] as String?,
      reviewNotes: jsonSerialization['reviewNotes'] as String?,
      reviewedByUserId: jsonSerialization['reviewedByUserId'] as int?,
      reviewedAt: jsonSerialization['reviewedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['reviewedAt'],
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

  int userId;

  int? businessProfileId;

  String documentType;

  String documentUrl;

  String? documentNumber;

  String status;

  String? reviewNotes;

  int? reviewedByUserId;

  DateTime? reviewedAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [VerificationDocument]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VerificationDocument copyWith({
    int? id,
    int? userId,
    int? businessProfileId,
    String? documentType,
    String? documentUrl,
    String? documentNumber,
    String? status,
    String? reviewNotes,
    int? reviewedByUserId,
    DateTime? reviewedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VerificationDocument',
      if (id != null) 'id': id,
      'userId': userId,
      if (businessProfileId != null) 'businessProfileId': businessProfileId,
      'documentType': documentType,
      'documentUrl': documentUrl,
      if (documentNumber != null) 'documentNumber': documentNumber,
      'status': status,
      if (reviewNotes != null) 'reviewNotes': reviewNotes,
      if (reviewedByUserId != null) 'reviewedByUserId': reviewedByUserId,
      if (reviewedAt != null) 'reviewedAt': reviewedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VerificationDocument',
      if (id != null) 'id': id,
      'userId': userId,
      if (businessProfileId != null) 'businessProfileId': businessProfileId,
      'documentType': documentType,
      'documentUrl': documentUrl,
      if (documentNumber != null) 'documentNumber': documentNumber,
      'status': status,
      if (reviewNotes != null) 'reviewNotes': reviewNotes,
      if (reviewedByUserId != null) 'reviewedByUserId': reviewedByUserId,
      if (reviewedAt != null) 'reviewedAt': reviewedAt?.toJson(),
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

class _VerificationDocumentImpl extends VerificationDocument {
  _VerificationDocumentImpl({
    int? id,
    required int userId,
    int? businessProfileId,
    required String documentType,
    required String documentUrl,
    String? documentNumber,
    String? status,
    String? reviewNotes,
    int? reviewedByUserId,
    DateTime? reviewedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         businessProfileId: businessProfileId,
         documentType: documentType,
         documentUrl: documentUrl,
         documentNumber: documentNumber,
         status: status,
         reviewNotes: reviewNotes,
         reviewedByUserId: reviewedByUserId,
         reviewedAt: reviewedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [VerificationDocument]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VerificationDocument copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? businessProfileId = _Undefined,
    String? documentType,
    String? documentUrl,
    Object? documentNumber = _Undefined,
    String? status,
    Object? reviewNotes = _Undefined,
    Object? reviewedByUserId = _Undefined,
    DateTime? reviewedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return VerificationDocument(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      businessProfileId: businessProfileId is int?
          ? businessProfileId
          : this.businessProfileId,
      documentType: documentType ?? this.documentType,
      documentUrl: documentUrl ?? this.documentUrl,
      documentNumber: documentNumber is String?
          ? documentNumber
          : this.documentNumber,
      status: status ?? this.status,
      reviewNotes: reviewNotes is String? ? reviewNotes : this.reviewNotes,
      reviewedByUserId: reviewedByUserId is int?
          ? reviewedByUserId
          : this.reviewedByUserId,
      reviewedAt: reviewedAt is _isc.UndefinedSentinel
          ? this.reviewedAt
          : reviewedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
