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

/// Actual pickup/delivery execution log supporting partial collections.
abstract class CollectionRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CollectionRecord._({
    this.id,
    required this.collectionRequestId,
    this.assignmentId,
    required this.collectorId,
    this.batchId,
    required this.collectedWeightKg,
    bool? isPartial,
    this.pickupConfirmedAt,
    this.deliveryConfirmedAt,
    double? payoutAmount,
    this.destinationFacilityId,
    this.notes,
    required this.createdAt,
  }) : isPartial = isPartial ?? false,
       payoutAmount = payoutAmount ?? 0.0;

  factory CollectionRecord({
    int? id,
    required int collectionRequestId,
    int? assignmentId,
    required int collectorId,
    int? batchId,
    required double collectedWeightKg,
    bool? isPartial,
    DateTime? pickupConfirmedAt,
    DateTime? deliveryConfirmedAt,
    double? payoutAmount,
    int? destinationFacilityId,
    String? notes,
    required DateTime createdAt,
  }) = _CollectionRecordImpl;

  factory CollectionRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return CollectionRecord(
      id: jsonSerialization['id'] as int?,
      collectionRequestId: jsonSerialization['collectionRequestId'] as int,
      assignmentId: jsonSerialization['assignmentId'] as int?,
      collectorId: jsonSerialization['collectorId'] as int,
      batchId: jsonSerialization['batchId'] as int?,
      collectedWeightKg: (jsonSerialization['collectedWeightKg'] as num)
          .toDouble(),
      isPartial: jsonSerialization['isPartial'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPartial']),
      pickupConfirmedAt: jsonSerialization['pickupConfirmedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['pickupConfirmedAt'],
            ),
      deliveryConfirmedAt: jsonSerialization['deliveryConfirmedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['deliveryConfirmedAt'],
            ),
      payoutAmount: (jsonSerialization['payoutAmount'] as num?)?.toDouble(),
      destinationFacilityId: jsonSerialization['destinationFacilityId'] as int?,
      notes: jsonSerialization['notes'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int collectionRequestId;

  int? assignmentId;

  int collectorId;

  int? batchId;

  double collectedWeightKg;

  bool isPartial;

  DateTime? pickupConfirmedAt;

  DateTime? deliveryConfirmedAt;

  double payoutAmount;

  int? destinationFacilityId;

  String? notes;

  DateTime createdAt;

  /// Returns a shallow copy of this [CollectionRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CollectionRecord copyWith({
    int? id,
    int? collectionRequestId,
    int? assignmentId,
    int? collectorId,
    int? batchId,
    double? collectedWeightKg,
    bool? isPartial,
    DateTime? pickupConfirmedAt = const _isc.$UndefinedDateTime(),
    DateTime? deliveryConfirmedAt = const _isc.$UndefinedDateTime(),
    double? payoutAmount,
    int? destinationFacilityId,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CollectionRecord',
      if (id != null) 'id': id,
      'collectionRequestId': collectionRequestId,
      if (assignmentId != null) 'assignmentId': assignmentId,
      'collectorId': collectorId,
      if (batchId != null) 'batchId': batchId,
      'collectedWeightKg': collectedWeightKg,
      'isPartial': isPartial,
      if (pickupConfirmedAt != null)
        'pickupConfirmedAt': pickupConfirmedAt?.toJson(),
      if (deliveryConfirmedAt != null)
        'deliveryConfirmedAt': deliveryConfirmedAt?.toJson(),
      'payoutAmount': payoutAmount,
      if (destinationFacilityId != null)
        'destinationFacilityId': destinationFacilityId,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CollectionRecord',
      if (id != null) 'id': id,
      'collectionRequestId': collectionRequestId,
      if (assignmentId != null) 'assignmentId': assignmentId,
      'collectorId': collectorId,
      if (batchId != null) 'batchId': batchId,
      'collectedWeightKg': collectedWeightKg,
      'isPartial': isPartial,
      if (pickupConfirmedAt != null)
        'pickupConfirmedAt': pickupConfirmedAt?.toJson(),
      if (deliveryConfirmedAt != null)
        'deliveryConfirmedAt': deliveryConfirmedAt?.toJson(),
      'payoutAmount': payoutAmount,
      if (destinationFacilityId != null)
        'destinationFacilityId': destinationFacilityId,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CollectionRecordImpl extends CollectionRecord {
  _CollectionRecordImpl({
    int? id,
    required int collectionRequestId,
    int? assignmentId,
    required int collectorId,
    int? batchId,
    required double collectedWeightKg,
    bool? isPartial,
    DateTime? pickupConfirmedAt,
    DateTime? deliveryConfirmedAt,
    double? payoutAmount,
    int? destinationFacilityId,
    String? notes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         collectionRequestId: collectionRequestId,
         assignmentId: assignmentId,
         collectorId: collectorId,
         batchId: batchId,
         collectedWeightKg: collectedWeightKg,
         isPartial: isPartial,
         pickupConfirmedAt: pickupConfirmedAt,
         deliveryConfirmedAt: deliveryConfirmedAt,
         payoutAmount: payoutAmount,
         destinationFacilityId: destinationFacilityId,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CollectionRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CollectionRecord copyWith({
    Object? id = _Undefined,
    int? collectionRequestId,
    Object? assignmentId = _Undefined,
    int? collectorId,
    Object? batchId = _Undefined,
    double? collectedWeightKg,
    bool? isPartial,
    DateTime? pickupConfirmedAt = const _isc.$UndefinedDateTime(),
    DateTime? deliveryConfirmedAt = const _isc.$UndefinedDateTime(),
    double? payoutAmount,
    Object? destinationFacilityId = _Undefined,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return CollectionRecord(
      id: id is int? ? id : this.id,
      collectionRequestId: collectionRequestId ?? this.collectionRequestId,
      assignmentId: assignmentId is int? ? assignmentId : this.assignmentId,
      collectorId: collectorId ?? this.collectorId,
      batchId: batchId is int? ? batchId : this.batchId,
      collectedWeightKg: collectedWeightKg ?? this.collectedWeightKg,
      isPartial: isPartial ?? this.isPartial,
      pickupConfirmedAt: pickupConfirmedAt is _isc.UndefinedSentinel
          ? this.pickupConfirmedAt
          : pickupConfirmedAt,
      deliveryConfirmedAt: deliveryConfirmedAt is _isc.UndefinedSentinel
          ? this.deliveryConfirmedAt
          : deliveryConfirmedAt,
      payoutAmount: payoutAmount ?? this.payoutAmount,
      destinationFacilityId: destinationFacilityId is int?
          ? destinationFacilityId
          : this.destinationFacilityId,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
