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
import 'package:reloop_client/src/protocol/protocol.dart' as _iik7zb9q;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Pickup request summary view matching the frontend Scrap Collection screen.
abstract class PickupSummaryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PickupSummaryDto._({
    required this.id,
    required this.numericId,
    required this.trackingId,
    required this.address,
    required this.materials,
    required this.estimatedKg,
    required this.actualCollectedKg,
    required this.estimatedPayout,
    required this.slot,
    required this.status,
    required this.statusStep,
    required this.collectorName,
    required this.createdAt,
    required this.createdAtIso,
  });

  factory PickupSummaryDto({
    required String id,
    required int numericId,
    required String trackingId,
    required String address,
    required List<String> materials,
    required double estimatedKg,
    required double actualCollectedKg,
    required double estimatedPayout,
    required String slot,
    required String status,
    required int statusStep,
    required String collectorName,
    required String createdAt,
    required DateTime createdAtIso,
  }) = _PickupSummaryDtoImpl;

  factory PickupSummaryDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return PickupSummaryDto(
      id: jsonSerialization['id'] as String,
      numericId: jsonSerialization['numericId'] as int,
      trackingId: jsonSerialization['trackingId'] as String,
      address: jsonSerialization['address'] as String,
      materials: _iik7zb9q.Protocol().deserialize<List<String>>(
        jsonSerialization['materials'],
      ),
      estimatedKg: (jsonSerialization['estimatedKg'] as num).toDouble(),
      actualCollectedKg: (jsonSerialization['actualCollectedKg'] as num)
          .toDouble(),
      estimatedPayout: (jsonSerialization['estimatedPayout'] as num).toDouble(),
      slot: jsonSerialization['slot'] as String,
      status: jsonSerialization['status'] as String,
      statusStep: jsonSerialization['statusStep'] as int,
      collectorName: jsonSerialization['collectorName'] as String,
      createdAt: jsonSerialization['createdAt'] as String,
      createdAtIso: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAtIso'],
      ),
    );
  }

  String id;

  int numericId;

  String trackingId;

  String address;

  List<String> materials;

  double estimatedKg;

  double actualCollectedKg;

  double estimatedPayout;

  String slot;

  String status;

  int statusStep;

  String collectorName;

  String createdAt;

  DateTime createdAtIso;

  /// Returns a shallow copy of this [PickupSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PickupSummaryDto copyWith({
    String? id,
    int? numericId,
    String? trackingId,
    String? address,
    List<String>? materials,
    double? estimatedKg,
    double? actualCollectedKg,
    double? estimatedPayout,
    String? slot,
    String? status,
    int? statusStep,
    String? collectorName,
    String? createdAt,
    DateTime? createdAtIso,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PickupSummaryDto',
      'id': id,
      'numericId': numericId,
      'trackingId': trackingId,
      'address': address,
      'materials': materials.toJson(),
      'estimatedKg': estimatedKg,
      'actualCollectedKg': actualCollectedKg,
      'estimatedPayout': estimatedPayout,
      'slot': slot,
      'status': status,
      'statusStep': statusStep,
      'collectorName': collectorName,
      'createdAt': createdAt,
      'createdAtIso': createdAtIso.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PickupSummaryDto',
      'id': id,
      'numericId': numericId,
      'trackingId': trackingId,
      'address': address,
      'materials': materials.toJson(),
      'estimatedKg': estimatedKg,
      'actualCollectedKg': actualCollectedKg,
      'estimatedPayout': estimatedPayout,
      'slot': slot,
      'status': status,
      'statusStep': statusStep,
      'collectorName': collectorName,
      'createdAt': createdAt,
      'createdAtIso': createdAtIso.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PickupSummaryDtoImpl extends PickupSummaryDto {
  _PickupSummaryDtoImpl({
    required String id,
    required int numericId,
    required String trackingId,
    required String address,
    required List<String> materials,
    required double estimatedKg,
    required double actualCollectedKg,
    required double estimatedPayout,
    required String slot,
    required String status,
    required int statusStep,
    required String collectorName,
    required String createdAt,
    required DateTime createdAtIso,
  }) : super._(
         id: id,
         numericId: numericId,
         trackingId: trackingId,
         address: address,
         materials: materials,
         estimatedKg: estimatedKg,
         actualCollectedKg: actualCollectedKg,
         estimatedPayout: estimatedPayout,
         slot: slot,
         status: status,
         statusStep: statusStep,
         collectorName: collectorName,
         createdAt: createdAt,
         createdAtIso: createdAtIso,
       );

  /// Returns a shallow copy of this [PickupSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PickupSummaryDto copyWith({
    String? id,
    int? numericId,
    String? trackingId,
    String? address,
    List<String>? materials,
    double? estimatedKg,
    double? actualCollectedKg,
    double? estimatedPayout,
    String? slot,
    String? status,
    int? statusStep,
    String? collectorName,
    String? createdAt,
    DateTime? createdAtIso,
  }) {
    return PickupSummaryDto(
      id: id ?? this.id,
      numericId: numericId ?? this.numericId,
      trackingId: trackingId ?? this.trackingId,
      address: address ?? this.address,
      materials: materials ?? this.materials.map((e0) => e0).toList(),
      estimatedKg: estimatedKg ?? this.estimatedKg,
      actualCollectedKg: actualCollectedKg ?? this.actualCollectedKg,
      estimatedPayout: estimatedPayout ?? this.estimatedPayout,
      slot: slot ?? this.slot,
      status: status ?? this.status,
      statusStep: statusStep ?? this.statusStep,
      collectorName: collectorName ?? this.collectorName,
      createdAt: createdAt ?? this.createdAt,
      createdAtIso: createdAtIso ?? this.createdAtIso,
    );
  }
}
