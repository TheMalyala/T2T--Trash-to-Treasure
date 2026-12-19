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

/// Single checkpoint in a QR batch traceability chain.
abstract class TraceCheckpointDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TraceCheckpointDto._({
    required this.step,
    required this.title,
    required this.location,
    required this.timestamp,
    required this.note,
    required this.done,
  });

  factory TraceCheckpointDto({
    required int step,
    required String title,
    required String location,
    required String timestamp,
    required String note,
    required bool done,
  }) = _TraceCheckpointDtoImpl;

  factory TraceCheckpointDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return TraceCheckpointDto(
      step: jsonSerialization['step'] as int,
      title: jsonSerialization['title'] as String,
      location: jsonSerialization['location'] as String,
      timestamp: jsonSerialization['timestamp'] as String,
      note: jsonSerialization['note'] as String,
      done: _isc.BoolJsonExtension.fromJson(jsonSerialization['done']),
    );
  }

  int step;

  String title;

  String location;

  String timestamp;

  String note;

  bool done;

  /// Returns a shallow copy of this [TraceCheckpointDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TraceCheckpointDto copyWith({
    int? step,
    String? title,
    String? location,
    String? timestamp,
    String? note,
    bool? done,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TraceCheckpointDto',
      'step': step,
      'title': title,
      'location': location,
      'timestamp': timestamp,
      'note': note,
      'done': done,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TraceCheckpointDto',
      'step': step,
      'title': title,
      'location': location,
      'timestamp': timestamp,
      'note': note,
      'done': done,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TraceCheckpointDtoImpl extends TraceCheckpointDto {
  _TraceCheckpointDtoImpl({
    required int step,
    required String title,
    required String location,
    required String timestamp,
    required String note,
    required bool done,
  }) : super._(
         step: step,
         title: title,
         location: location,
         timestamp: timestamp,
         note: note,
         done: done,
       );

  /// Returns a shallow copy of this [TraceCheckpointDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TraceCheckpointDto copyWith({
    int? step,
    String? title,
    String? location,
    String? timestamp,
    String? note,
    bool? done,
  }) {
    return TraceCheckpointDto(
      step: step ?? this.step,
      title: title ?? this.title,
      location: location ?? this.location,
      timestamp: timestamp ?? this.timestamp,
      note: note ?? this.note,
      done: done ?? this.done,
    );
  }
}
