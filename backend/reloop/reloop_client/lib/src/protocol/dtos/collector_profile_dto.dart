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

/// Collector directory entry matching the Scrap Collection view.
abstract class CollectorProfileDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CollectorProfileDto._({
    required this.id,
    required this.numericId,
    required this.name,
    required this.zone,
    required this.vehicle,
    required this.rating,
    required this.completedPickups,
    required this.etaMin,
    required this.accepts,
    required this.verified,
  });

  factory CollectorProfileDto({
    required String id,
    required int numericId,
    required String name,
    required String zone,
    required String vehicle,
    required double rating,
    required int completedPickups,
    required int etaMin,
    required List<String> accepts,
    required bool verified,
  }) = _CollectorProfileDtoImpl;

  factory CollectorProfileDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return CollectorProfileDto(
      id: jsonSerialization['id'] as String,
      numericId: jsonSerialization['numericId'] as int,
      name: jsonSerialization['name'] as String,
      zone: jsonSerialization['zone'] as String,
      vehicle: jsonSerialization['vehicle'] as String,
      rating: (jsonSerialization['rating'] as num).toDouble(),
      completedPickups: jsonSerialization['completedPickups'] as int,
      etaMin: jsonSerialization['etaMin'] as int,
      accepts: _iik7zb9q.Protocol().deserialize<List<String>>(
        jsonSerialization['accepts'],
      ),
      verified: _isc.BoolJsonExtension.fromJson(jsonSerialization['verified']),
    );
  }

  String id;

  int numericId;

  String name;

  String zone;

  String vehicle;

  double rating;

  int completedPickups;

  int etaMin;

  List<String> accepts;

  bool verified;

  /// Returns a shallow copy of this [CollectorProfileDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CollectorProfileDto copyWith({
    String? id,
    int? numericId,
    String? name,
    String? zone,
    String? vehicle,
    double? rating,
    int? completedPickups,
    int? etaMin,
    List<String>? accepts,
    bool? verified,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CollectorProfileDto',
      'id': id,
      'numericId': numericId,
      'name': name,
      'zone': zone,
      'vehicle': vehicle,
      'rating': rating,
      'completedPickups': completedPickups,
      'etaMin': etaMin,
      'accepts': accepts.toJson(),
      'verified': verified,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CollectorProfileDto',
      'id': id,
      'numericId': numericId,
      'name': name,
      'zone': zone,
      'vehicle': vehicle,
      'rating': rating,
      'completedPickups': completedPickups,
      'etaMin': etaMin,
      'accepts': accepts.toJson(),
      'verified': verified,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CollectorProfileDtoImpl extends CollectorProfileDto {
  _CollectorProfileDtoImpl({
    required String id,
    required int numericId,
    required String name,
    required String zone,
    required String vehicle,
    required double rating,
    required int completedPickups,
    required int etaMin,
    required List<String> accepts,
    required bool verified,
  }) : super._(
         id: id,
         numericId: numericId,
         name: name,
         zone: zone,
         vehicle: vehicle,
         rating: rating,
         completedPickups: completedPickups,
         etaMin: etaMin,
         accepts: accepts,
         verified: verified,
       );

  /// Returns a shallow copy of this [CollectorProfileDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CollectorProfileDto copyWith({
    String? id,
    int? numericId,
    String? name,
    String? zone,
    String? vehicle,
    double? rating,
    int? completedPickups,
    int? etaMin,
    List<String>? accepts,
    bool? verified,
  }) {
    return CollectorProfileDto(
      id: id ?? this.id,
      numericId: numericId ?? this.numericId,
      name: name ?? this.name,
      zone: zone ?? this.zone,
      vehicle: vehicle ?? this.vehicle,
      rating: rating ?? this.rating,
      completedPickups: completedPickups ?? this.completedPickups,
      etaMin: etaMin ?? this.etaMin,
      accepts: accepts ?? this.accepts.map((e0) => e0).toList(),
      verified: verified ?? this.verified,
    );
  }
}
