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

/// Weighbridge or optical quantity verification record.
abstract class QuantityVerification
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuantityVerification._({
    this.id,
    required this.collectionRecordId,
    required this.verifiedByUserId,
    required this.claimedWeightKg,
    required this.verifiedWeightKg,
    required this.discrepancyKg,
    this.moisturePercent,
    this.purityPercent,
    String? method,
    String? status,
    this.notes,
    required this.verifiedAt,
  }) : method = method ?? 'digital_scale',
       status = status ?? 'verified';

  factory QuantityVerification({
    int? id,
    required int collectionRecordId,
    required int verifiedByUserId,
    required double claimedWeightKg,
    required double verifiedWeightKg,
    required double discrepancyKg,
    double? moisturePercent,
    double? purityPercent,
    String? method,
    String? status,
    String? notes,
    required DateTime verifiedAt,
  }) = _QuantityVerificationImpl;

  factory QuantityVerification.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return QuantityVerification(
      id: jsonSerialization['id'] as int?,
      collectionRecordId: jsonSerialization['collectionRecordId'] as int,
      verifiedByUserId: jsonSerialization['verifiedByUserId'] as int,
      claimedWeightKg: (jsonSerialization['claimedWeightKg'] as num).toDouble(),
      verifiedWeightKg: (jsonSerialization['verifiedWeightKg'] as num)
          .toDouble(),
      discrepancyKg: (jsonSerialization['discrepancyKg'] as num).toDouble(),
      moisturePercent: (jsonSerialization['moisturePercent'] as num?)
          ?.toDouble(),
      purityPercent: (jsonSerialization['purityPercent'] as num?)?.toDouble(),
      method: jsonSerialization['method'] as String?,
      status: jsonSerialization['status'] as String?,
      notes: jsonSerialization['notes'] as String?,
      verifiedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['verifiedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int collectionRecordId;

  int verifiedByUserId;

  double claimedWeightKg;

  double verifiedWeightKg;

  double discrepancyKg;

  double? moisturePercent;

  double? purityPercent;

  String method;

  String status;

  String? notes;

  DateTime verifiedAt;

  /// Returns a shallow copy of this [QuantityVerification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuantityVerification copyWith({
    int? id,
    int? collectionRecordId,
    int? verifiedByUserId,
    double? claimedWeightKg,
    double? verifiedWeightKg,
    double? discrepancyKg,
    double? moisturePercent,
    double? purityPercent,
    String? method,
    String? status,
    String? notes,
    DateTime? verifiedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuantityVerification',
      if (id != null) 'id': id,
      'collectionRecordId': collectionRecordId,
      'verifiedByUserId': verifiedByUserId,
      'claimedWeightKg': claimedWeightKg,
      'verifiedWeightKg': verifiedWeightKg,
      'discrepancyKg': discrepancyKg,
      if (moisturePercent != null) 'moisturePercent': moisturePercent,
      if (purityPercent != null) 'purityPercent': purityPercent,
      'method': method,
      'status': status,
      if (notes != null) 'notes': notes,
      'verifiedAt': verifiedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuantityVerification',
      if (id != null) 'id': id,
      'collectionRecordId': collectionRecordId,
      'verifiedByUserId': verifiedByUserId,
      'claimedWeightKg': claimedWeightKg,
      'verifiedWeightKg': verifiedWeightKg,
      'discrepancyKg': discrepancyKg,
      if (moisturePercent != null) 'moisturePercent': moisturePercent,
      if (purityPercent != null) 'purityPercent': purityPercent,
      'method': method,
      'status': status,
      if (notes != null) 'notes': notes,
      'verifiedAt': verifiedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuantityVerificationImpl extends QuantityVerification {
  _QuantityVerificationImpl({
    int? id,
    required int collectionRecordId,
    required int verifiedByUserId,
    required double claimedWeightKg,
    required double verifiedWeightKg,
    required double discrepancyKg,
    double? moisturePercent,
    double? purityPercent,
    String? method,
    String? status,
    String? notes,
    required DateTime verifiedAt,
  }) : super._(
         id: id,
         collectionRecordId: collectionRecordId,
         verifiedByUserId: verifiedByUserId,
         claimedWeightKg: claimedWeightKg,
         verifiedWeightKg: verifiedWeightKg,
         discrepancyKg: discrepancyKg,
         moisturePercent: moisturePercent,
         purityPercent: purityPercent,
         method: method,
         status: status,
         notes: notes,
         verifiedAt: verifiedAt,
       );

  /// Returns a shallow copy of this [QuantityVerification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuantityVerification copyWith({
    Object? id = _Undefined,
    int? collectionRecordId,
    int? verifiedByUserId,
    double? claimedWeightKg,
    double? verifiedWeightKg,
    double? discrepancyKg,
    Object? moisturePercent = _Undefined,
    Object? purityPercent = _Undefined,
    String? method,
    String? status,
    Object? notes = _Undefined,
    DateTime? verifiedAt,
  }) {
    return QuantityVerification(
      id: id is int? ? id : this.id,
      collectionRecordId: collectionRecordId ?? this.collectionRecordId,
      verifiedByUserId: verifiedByUserId ?? this.verifiedByUserId,
      claimedWeightKg: claimedWeightKg ?? this.claimedWeightKg,
      verifiedWeightKg: verifiedWeightKg ?? this.verifiedWeightKg,
      discrepancyKg: discrepancyKg ?? this.discrepancyKg,
      moisturePercent: moisturePercent is double?
          ? moisturePercent
          : this.moisturePercent,
      purityPercent: purityPercent is double?
          ? purityPercent
          : this.purityPercent,
      method: method ?? this.method,
      status: status ?? this.status,
      notes: notes is String? ? notes : this.notes,
      verifiedAt: verifiedAt ?? this.verifiedAt,
    );
  }
}
