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
import '../dtos/trace_checkpoint_dto.dart' as _i9obip1n;

/// Complete traceability view for a tracked material batch.
abstract class TraceRecordDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TraceRecordDto._({
    required this.trackingId,
    required this.material,
    required this.weightKg,
    required this.origin,
    required this.collector,
    required this.destination,
    required this.currentStep,
    required this.co2SavedKg,
    required this.status,
    required this.qrPayload,
    required this.checkpoints,
  });

  factory TraceRecordDto({
    required String trackingId,
    required String material,
    required double weightKg,
    required String origin,
    required String collector,
    required String destination,
    required int currentStep,
    required double co2SavedKg,
    required String status,
    required String qrPayload,
    required List<_i9obip1n.TraceCheckpointDto> checkpoints,
  }) = _TraceRecordDtoImpl;

  factory TraceRecordDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return TraceRecordDto(
      trackingId: jsonSerialization['trackingId'] as String,
      material: jsonSerialization['material'] as String,
      weightKg: (jsonSerialization['weightKg'] as num).toDouble(),
      origin: jsonSerialization['origin'] as String,
      collector: jsonSerialization['collector'] as String,
      destination: jsonSerialization['destination'] as String,
      currentStep: jsonSerialization['currentStep'] as int,
      co2SavedKg: (jsonSerialization['co2SavedKg'] as num).toDouble(),
      status: jsonSerialization['status'] as String,
      qrPayload: jsonSerialization['qrPayload'] as String,
      checkpoints: _iik7zb9q.Protocol()
          .deserialize<List<_i9obip1n.TraceCheckpointDto>>(
            jsonSerialization['checkpoints'],
          ),
    );
  }

  String trackingId;

  String material;

  double weightKg;

  String origin;

  String collector;

  String destination;

  int currentStep;

  double co2SavedKg;

  String status;

  String qrPayload;

  List<_i9obip1n.TraceCheckpointDto> checkpoints;

  /// Returns a shallow copy of this [TraceRecordDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TraceRecordDto copyWith({
    String? trackingId,
    String? material,
    double? weightKg,
    String? origin,
    String? collector,
    String? destination,
    int? currentStep,
    double? co2SavedKg,
    String? status,
    String? qrPayload,
    List<_i9obip1n.TraceCheckpointDto>? checkpoints,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TraceRecordDto',
      'trackingId': trackingId,
      'material': material,
      'weightKg': weightKg,
      'origin': origin,
      'collector': collector,
      'destination': destination,
      'currentStep': currentStep,
      'co2SavedKg': co2SavedKg,
      'status': status,
      'qrPayload': qrPayload,
      'checkpoints': checkpoints.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TraceRecordDto',
      'trackingId': trackingId,
      'material': material,
      'weightKg': weightKg,
      'origin': origin,
      'collector': collector,
      'destination': destination,
      'currentStep': currentStep,
      'co2SavedKg': co2SavedKg,
      'status': status,
      'qrPayload': qrPayload,
      'checkpoints': checkpoints.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TraceRecordDtoImpl extends TraceRecordDto {
  _TraceRecordDtoImpl({
    required String trackingId,
    required String material,
    required double weightKg,
    required String origin,
    required String collector,
    required String destination,
    required int currentStep,
    required double co2SavedKg,
    required String status,
    required String qrPayload,
    required List<_i9obip1n.TraceCheckpointDto> checkpoints,
  }) : super._(
         trackingId: trackingId,
         material: material,
         weightKg: weightKg,
         origin: origin,
         collector: collector,
         destination: destination,
         currentStep: currentStep,
         co2SavedKg: co2SavedKg,
         status: status,
         qrPayload: qrPayload,
         checkpoints: checkpoints,
       );

  /// Returns a shallow copy of this [TraceRecordDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TraceRecordDto copyWith({
    String? trackingId,
    String? material,
    double? weightKg,
    String? origin,
    String? collector,
    String? destination,
    int? currentStep,
    double? co2SavedKg,
    String? status,
    String? qrPayload,
    List<_i9obip1n.TraceCheckpointDto>? checkpoints,
  }) {
    return TraceRecordDto(
      trackingId: trackingId ?? this.trackingId,
      material: material ?? this.material,
      weightKg: weightKg ?? this.weightKg,
      origin: origin ?? this.origin,
      collector: collector ?? this.collector,
      destination: destination ?? this.destination,
      currentStep: currentStep ?? this.currentStep,
      co2SavedKg: co2SavedKg ?? this.co2SavedKg,
      status: status ?? this.status,
      qrPayload: qrPayload ?? this.qrPayload,
      checkpoints:
          checkpoints ?? this.checkpoints.map((e0) => e0.copyWith()).toList(),
    );
  }
}
