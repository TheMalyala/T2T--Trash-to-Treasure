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

/// Unique QR-based batch tracking identity for chain-of-custody verification.
abstract class QRTracking
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QRTracking._({
    this.id,
    required this.trackingId,
    required this.qrPayload,
    this.batchId,
    this.materialId,
    this.collectionRequestId,
    required this.currentOwnerId,
    required this.materialSlug,
    required this.weightKg,
    required this.origin,
    required this.collectorName,
    required this.destination,
    int? currentStep,
    double? co2SavedKg,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : currentStep = currentStep ?? 0,
       co2SavedKg = co2SavedKg ?? 0.0,
       status = status ?? 'active';

  factory QRTracking({
    int? id,
    required String trackingId,
    required String qrPayload,
    int? batchId,
    int? materialId,
    int? collectionRequestId,
    required int currentOwnerId,
    required String materialSlug,
    required double weightKg,
    required String origin,
    required String collectorName,
    required String destination,
    int? currentStep,
    double? co2SavedKg,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _QRTrackingImpl;

  factory QRTracking.fromJson(Map<String, dynamic> jsonSerialization) {
    return QRTracking(
      id: jsonSerialization['id'] as int?,
      trackingId: jsonSerialization['trackingId'] as String,
      qrPayload: jsonSerialization['qrPayload'] as String,
      batchId: jsonSerialization['batchId'] as int?,
      materialId: jsonSerialization['materialId'] as int?,
      collectionRequestId: jsonSerialization['collectionRequestId'] as int?,
      currentOwnerId: jsonSerialization['currentOwnerId'] as int,
      materialSlug: jsonSerialization['materialSlug'] as String,
      weightKg: (jsonSerialization['weightKg'] as num).toDouble(),
      origin: jsonSerialization['origin'] as String,
      collectorName: jsonSerialization['collectorName'] as String,
      destination: jsonSerialization['destination'] as String,
      currentStep: jsonSerialization['currentStep'] as int?,
      co2SavedKg: (jsonSerialization['co2SavedKg'] as num?)?.toDouble(),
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

  String trackingId;

  String qrPayload;

  int? batchId;

  int? materialId;

  int? collectionRequestId;

  int currentOwnerId;

  String materialSlug;

  double weightKg;

  String origin;

  String collectorName;

  String destination;

  int currentStep;

  double co2SavedKg;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [QRTracking]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QRTracking copyWith({
    int? id,
    String? trackingId,
    String? qrPayload,
    int? batchId,
    int? materialId,
    int? collectionRequestId,
    int? currentOwnerId,
    String? materialSlug,
    double? weightKg,
    String? origin,
    String? collectorName,
    String? destination,
    int? currentStep,
    double? co2SavedKg,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QRTracking',
      if (id != null) 'id': id,
      'trackingId': trackingId,
      'qrPayload': qrPayload,
      if (batchId != null) 'batchId': batchId,
      if (materialId != null) 'materialId': materialId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'currentOwnerId': currentOwnerId,
      'materialSlug': materialSlug,
      'weightKg': weightKg,
      'origin': origin,
      'collectorName': collectorName,
      'destination': destination,
      'currentStep': currentStep,
      'co2SavedKg': co2SavedKg,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QRTracking',
      if (id != null) 'id': id,
      'trackingId': trackingId,
      'qrPayload': qrPayload,
      if (batchId != null) 'batchId': batchId,
      if (materialId != null) 'materialId': materialId,
      if (collectionRequestId != null)
        'collectionRequestId': collectionRequestId,
      'currentOwnerId': currentOwnerId,
      'materialSlug': materialSlug,
      'weightKg': weightKg,
      'origin': origin,
      'collectorName': collectorName,
      'destination': destination,
      'currentStep': currentStep,
      'co2SavedKg': co2SavedKg,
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

class _QRTrackingImpl extends QRTracking {
  _QRTrackingImpl({
    int? id,
    required String trackingId,
    required String qrPayload,
    int? batchId,
    int? materialId,
    int? collectionRequestId,
    required int currentOwnerId,
    required String materialSlug,
    required double weightKg,
    required String origin,
    required String collectorName,
    required String destination,
    int? currentStep,
    double? co2SavedKg,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         trackingId: trackingId,
         qrPayload: qrPayload,
         batchId: batchId,
         materialId: materialId,
         collectionRequestId: collectionRequestId,
         currentOwnerId: currentOwnerId,
         materialSlug: materialSlug,
         weightKg: weightKg,
         origin: origin,
         collectorName: collectorName,
         destination: destination,
         currentStep: currentStep,
         co2SavedKg: co2SavedKg,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QRTracking]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QRTracking copyWith({
    Object? id = _Undefined,
    String? trackingId,
    String? qrPayload,
    Object? batchId = _Undefined,
    Object? materialId = _Undefined,
    Object? collectionRequestId = _Undefined,
    int? currentOwnerId,
    String? materialSlug,
    double? weightKg,
    String? origin,
    String? collectorName,
    String? destination,
    int? currentStep,
    double? co2SavedKg,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QRTracking(
      id: id is int? ? id : this.id,
      trackingId: trackingId ?? this.trackingId,
      qrPayload: qrPayload ?? this.qrPayload,
      batchId: batchId is int? ? batchId : this.batchId,
      materialId: materialId is int? ? materialId : this.materialId,
      collectionRequestId: collectionRequestId is int?
          ? collectionRequestId
          : this.collectionRequestId,
      currentOwnerId: currentOwnerId ?? this.currentOwnerId,
      materialSlug: materialSlug ?? this.materialSlug,
      weightKg: weightKg ?? this.weightKg,
      origin: origin ?? this.origin,
      collectorName: collectorName ?? this.collectorName,
      destination: destination ?? this.destination,
      currentStep: currentStep ?? this.currentStep,
      co2SavedKg: co2SavedKg ?? this.co2SavedKg,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
