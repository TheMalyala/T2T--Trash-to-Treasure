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

/// Live aerial network corridor route persisted in PostgreSQL.
abstract class NetworkRoute
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NetworkRoute._({
    this.id,
    required this.routeKey,
    required this.fromNodeKey,
    required this.toNodeKey,
    required this.materialSlug,
    required this.pathSvg,
    this.trailPathSvg,
    required this.volumeKg,
    required this.eta,
    required this.co2SavedKg,
    bool? isPrimary,
    this.waypointsJson,
    required this.updatedAt,
  }) : isPrimary = isPrimary ?? false;

  factory NetworkRoute({
    int? id,
    required String routeKey,
    required String fromNodeKey,
    required String toNodeKey,
    required String materialSlug,
    required String pathSvg,
    String? trailPathSvg,
    required double volumeKg,
    required String eta,
    required double co2SavedKg,
    bool? isPrimary,
    String? waypointsJson,
    required DateTime updatedAt,
  }) = _NetworkRouteImpl;

  factory NetworkRoute.fromJson(Map<String, dynamic> jsonSerialization) {
    return NetworkRoute(
      id: jsonSerialization['id'] as int?,
      routeKey: jsonSerialization['routeKey'] as String,
      fromNodeKey: jsonSerialization['fromNodeKey'] as String,
      toNodeKey: jsonSerialization['toNodeKey'] as String,
      materialSlug: jsonSerialization['materialSlug'] as String,
      pathSvg: jsonSerialization['pathSvg'] as String,
      trailPathSvg: jsonSerialization['trailPathSvg'] as String?,
      volumeKg: (jsonSerialization['volumeKg'] as num).toDouble(),
      eta: jsonSerialization['eta'] as String,
      co2SavedKg: (jsonSerialization['co2SavedKg'] as num).toDouble(),
      isPrimary: jsonSerialization['isPrimary'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPrimary']),
      waypointsJson: jsonSerialization['waypointsJson'] as String?,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String routeKey;

  String fromNodeKey;

  String toNodeKey;

  String materialSlug;

  String pathSvg;

  String? trailPathSvg;

  double volumeKg;

  String eta;

  double co2SavedKg;

  bool isPrimary;

  String? waypointsJson;

  DateTime updatedAt;

  /// Returns a shallow copy of this [NetworkRoute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NetworkRoute copyWith({
    int? id,
    String? routeKey,
    String? fromNodeKey,
    String? toNodeKey,
    String? materialSlug,
    String? pathSvg,
    String? trailPathSvg,
    double? volumeKg,
    String? eta,
    double? co2SavedKg,
    bool? isPrimary,
    String? waypointsJson,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NetworkRoute',
      if (id != null) 'id': id,
      'routeKey': routeKey,
      'fromNodeKey': fromNodeKey,
      'toNodeKey': toNodeKey,
      'materialSlug': materialSlug,
      'pathSvg': pathSvg,
      if (trailPathSvg != null) 'trailPathSvg': trailPathSvg,
      'volumeKg': volumeKg,
      'eta': eta,
      'co2SavedKg': co2SavedKg,
      'isPrimary': isPrimary,
      if (waypointsJson != null) 'waypointsJson': waypointsJson,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NetworkRoute',
      if (id != null) 'id': id,
      'routeKey': routeKey,
      'fromNodeKey': fromNodeKey,
      'toNodeKey': toNodeKey,
      'materialSlug': materialSlug,
      'pathSvg': pathSvg,
      if (trailPathSvg != null) 'trailPathSvg': trailPathSvg,
      'volumeKg': volumeKg,
      'eta': eta,
      'co2SavedKg': co2SavedKg,
      'isPrimary': isPrimary,
      if (waypointsJson != null) 'waypointsJson': waypointsJson,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NetworkRouteImpl extends NetworkRoute {
  _NetworkRouteImpl({
    int? id,
    required String routeKey,
    required String fromNodeKey,
    required String toNodeKey,
    required String materialSlug,
    required String pathSvg,
    String? trailPathSvg,
    required double volumeKg,
    required String eta,
    required double co2SavedKg,
    bool? isPrimary,
    String? waypointsJson,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         routeKey: routeKey,
         fromNodeKey: fromNodeKey,
         toNodeKey: toNodeKey,
         materialSlug: materialSlug,
         pathSvg: pathSvg,
         trailPathSvg: trailPathSvg,
         volumeKg: volumeKg,
         eta: eta,
         co2SavedKg: co2SavedKg,
         isPrimary: isPrimary,
         waypointsJson: waypointsJson,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [NetworkRoute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NetworkRoute copyWith({
    Object? id = _Undefined,
    String? routeKey,
    String? fromNodeKey,
    String? toNodeKey,
    String? materialSlug,
    String? pathSvg,
    Object? trailPathSvg = _Undefined,
    double? volumeKg,
    String? eta,
    double? co2SavedKg,
    bool? isPrimary,
    Object? waypointsJson = _Undefined,
    DateTime? updatedAt,
  }) {
    return NetworkRoute(
      id: id is int? ? id : this.id,
      routeKey: routeKey ?? this.routeKey,
      fromNodeKey: fromNodeKey ?? this.fromNodeKey,
      toNodeKey: toNodeKey ?? this.toNodeKey,
      materialSlug: materialSlug ?? this.materialSlug,
      pathSvg: pathSvg ?? this.pathSvg,
      trailPathSvg: trailPathSvg is String? ? trailPathSvg : this.trailPathSvg,
      volumeKg: volumeKg ?? this.volumeKg,
      eta: eta ?? this.eta,
      co2SavedKg: co2SavedKg ?? this.co2SavedKg,
      isPrimary: isPrimary ?? this.isPrimary,
      waypointsJson: waypointsJson is String?
          ? waypointsJson
          : this.waypointsJson,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
