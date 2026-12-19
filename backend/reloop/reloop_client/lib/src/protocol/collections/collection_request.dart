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

/// Doorstep or industrial scrap collection / pickup request.
abstract class CollectionRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CollectionRequest._({
    this.id,
    required this.trackingId,
    required this.requesterId,
    this.materialId,
    required this.address,
    this.zone,
    required this.materialsJson,
    required this.estimatedKg,
    double? actualCollectedKg,
    required this.estimatedPayout,
    required this.slot,
    String? status,
    int? statusStep,
    bool? isPartialAllowed,
    this.collectorName,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  }) : actualCollectedKg = actualCollectedKg ?? 0.0,
       status = status ?? 'pending',
       statusStep = statusStep ?? 0,
       isPartialAllowed = isPartialAllowed ?? true;

  factory CollectionRequest({
    int? id,
    required String trackingId,
    required int requesterId,
    int? materialId,
    required String address,
    String? zone,
    required String materialsJson,
    required double estimatedKg,
    double? actualCollectedKg,
    required double estimatedPayout,
    required String slot,
    String? status,
    int? statusStep,
    bool? isPartialAllowed,
    String? collectorName,
    String? notes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CollectionRequestImpl;

  factory CollectionRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return CollectionRequest(
      id: jsonSerialization['id'] as int?,
      trackingId: jsonSerialization['trackingId'] as String,
      requesterId: jsonSerialization['requesterId'] as int,
      materialId: jsonSerialization['materialId'] as int?,
      address: jsonSerialization['address'] as String,
      zone: jsonSerialization['zone'] as String?,
      materialsJson: jsonSerialization['materialsJson'] as String,
      estimatedKg: (jsonSerialization['estimatedKg'] as num).toDouble(),
      actualCollectedKg: (jsonSerialization['actualCollectedKg'] as num?)
          ?.toDouble(),
      estimatedPayout: (jsonSerialization['estimatedPayout'] as num).toDouble(),
      slot: jsonSerialization['slot'] as String,
      status: jsonSerialization['status'] as String?,
      statusStep: jsonSerialization['statusStep'] as int?,
      isPartialAllowed: jsonSerialization['isPartialAllowed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isPartialAllowed'],
            ),
      collectorName: jsonSerialization['collectorName'] as String?,
      notes: jsonSerialization['notes'] as String?,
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

  int requesterId;

  int? materialId;

  String address;

  String? zone;

  String materialsJson;

  double estimatedKg;

  double actualCollectedKg;

  double estimatedPayout;

  String slot;

  String status;

  int statusStep;

  bool isPartialAllowed;

  String? collectorName;

  String? notes;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [CollectionRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CollectionRequest copyWith({
    int? id,
    String? trackingId,
    int? requesterId,
    int? materialId,
    String? address,
    String? zone,
    String? materialsJson,
    double? estimatedKg,
    double? actualCollectedKg,
    double? estimatedPayout,
    String? slot,
    String? status,
    int? statusStep,
    bool? isPartialAllowed,
    String? collectorName,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CollectionRequest',
      if (id != null) 'id': id,
      'trackingId': trackingId,
      'requesterId': requesterId,
      if (materialId != null) 'materialId': materialId,
      'address': address,
      if (zone != null) 'zone': zone,
      'materialsJson': materialsJson,
      'estimatedKg': estimatedKg,
      'actualCollectedKg': actualCollectedKg,
      'estimatedPayout': estimatedPayout,
      'slot': slot,
      'status': status,
      'statusStep': statusStep,
      'isPartialAllowed': isPartialAllowed,
      if (collectorName != null) 'collectorName': collectorName,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CollectionRequest',
      if (id != null) 'id': id,
      'trackingId': trackingId,
      'requesterId': requesterId,
      if (materialId != null) 'materialId': materialId,
      'address': address,
      if (zone != null) 'zone': zone,
      'materialsJson': materialsJson,
      'estimatedKg': estimatedKg,
      'actualCollectedKg': actualCollectedKg,
      'estimatedPayout': estimatedPayout,
      'slot': slot,
      'status': status,
      'statusStep': statusStep,
      'isPartialAllowed': isPartialAllowed,
      if (collectorName != null) 'collectorName': collectorName,
      if (notes != null) 'notes': notes,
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

class _CollectionRequestImpl extends CollectionRequest {
  _CollectionRequestImpl({
    int? id,
    required String trackingId,
    required int requesterId,
    int? materialId,
    required String address,
    String? zone,
    required String materialsJson,
    required double estimatedKg,
    double? actualCollectedKg,
    required double estimatedPayout,
    required String slot,
    String? status,
    int? statusStep,
    bool? isPartialAllowed,
    String? collectorName,
    String? notes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         trackingId: trackingId,
         requesterId: requesterId,
         materialId: materialId,
         address: address,
         zone: zone,
         materialsJson: materialsJson,
         estimatedKg: estimatedKg,
         actualCollectedKg: actualCollectedKg,
         estimatedPayout: estimatedPayout,
         slot: slot,
         status: status,
         statusStep: statusStep,
         isPartialAllowed: isPartialAllowed,
         collectorName: collectorName,
         notes: notes,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CollectionRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CollectionRequest copyWith({
    Object? id = _Undefined,
    String? trackingId,
    int? requesterId,
    Object? materialId = _Undefined,
    String? address,
    Object? zone = _Undefined,
    String? materialsJson,
    double? estimatedKg,
    double? actualCollectedKg,
    double? estimatedPayout,
    String? slot,
    String? status,
    int? statusStep,
    bool? isPartialAllowed,
    Object? collectorName = _Undefined,
    Object? notes = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CollectionRequest(
      id: id is int? ? id : this.id,
      trackingId: trackingId ?? this.trackingId,
      requesterId: requesterId ?? this.requesterId,
      materialId: materialId is int? ? materialId : this.materialId,
      address: address ?? this.address,
      zone: zone is String? ? zone : this.zone,
      materialsJson: materialsJson ?? this.materialsJson,
      estimatedKg: estimatedKg ?? this.estimatedKg,
      actualCollectedKg: actualCollectedKg ?? this.actualCollectedKg,
      estimatedPayout: estimatedPayout ?? this.estimatedPayout,
      slot: slot ?? this.slot,
      status: status ?? this.status,
      statusStep: statusStep ?? this.statusStep,
      isPartialAllowed: isPartialAllowed ?? this.isPartialAllowed,
      collectorName: collectorName is String?
          ? collectorName
          : this.collectorName,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
