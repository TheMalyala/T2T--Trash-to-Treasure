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

/// Live aerial network map node persisted in PostgreSQL.
abstract class NetworkNode
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NetworkNode._({
    this.id,
    required this.nodeKey,
    required this.role,
    required this.name,
    required this.zone,
    required this.coordX,
    required this.coordY,
    required this.accent,
    required this.materialsJson,
    required this.summary,
    required this.capacityLabel,
    required this.status,
    required this.detailsJson,
    required this.icon,
    bool? isPrimary,
    required this.updatedAt,
  }) : isPrimary = isPrimary ?? false;

  factory NetworkNode({
    int? id,
    required String nodeKey,
    required String role,
    required String name,
    required String zone,
    required double coordX,
    required double coordY,
    required String accent,
    required String materialsJson,
    required String summary,
    required String capacityLabel,
    required String status,
    required String detailsJson,
    required String icon,
    bool? isPrimary,
    required DateTime updatedAt,
  }) = _NetworkNodeImpl;

  factory NetworkNode.fromJson(Map<String, dynamic> jsonSerialization) {
    return NetworkNode(
      id: jsonSerialization['id'] as int?,
      nodeKey: jsonSerialization['nodeKey'] as String,
      role: jsonSerialization['role'] as String,
      name: jsonSerialization['name'] as String,
      zone: jsonSerialization['zone'] as String,
      coordX: (jsonSerialization['coordX'] as num).toDouble(),
      coordY: (jsonSerialization['coordY'] as num).toDouble(),
      accent: jsonSerialization['accent'] as String,
      materialsJson: jsonSerialization['materialsJson'] as String,
      summary: jsonSerialization['summary'] as String,
      capacityLabel: jsonSerialization['capacityLabel'] as String,
      status: jsonSerialization['status'] as String,
      detailsJson: jsonSerialization['detailsJson'] as String,
      icon: jsonSerialization['icon'] as String,
      isPrimary: jsonSerialization['isPrimary'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPrimary']),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String nodeKey;

  String role;

  String name;

  String zone;

  double coordX;

  double coordY;

  String accent;

  String materialsJson;

  String summary;

  String capacityLabel;

  String status;

  String detailsJson;

  String icon;

  bool isPrimary;

  DateTime updatedAt;

  /// Returns a shallow copy of this [NetworkNode]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NetworkNode copyWith({
    int? id,
    String? nodeKey,
    String? role,
    String? name,
    String? zone,
    double? coordX,
    double? coordY,
    String? accent,
    String? materialsJson,
    String? summary,
    String? capacityLabel,
    String? status,
    String? detailsJson,
    String? icon,
    bool? isPrimary,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NetworkNode',
      if (id != null) 'id': id,
      'nodeKey': nodeKey,
      'role': role,
      'name': name,
      'zone': zone,
      'coordX': coordX,
      'coordY': coordY,
      'accent': accent,
      'materialsJson': materialsJson,
      'summary': summary,
      'capacityLabel': capacityLabel,
      'status': status,
      'detailsJson': detailsJson,
      'icon': icon,
      'isPrimary': isPrimary,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NetworkNode',
      if (id != null) 'id': id,
      'nodeKey': nodeKey,
      'role': role,
      'name': name,
      'zone': zone,
      'coordX': coordX,
      'coordY': coordY,
      'accent': accent,
      'materialsJson': materialsJson,
      'summary': summary,
      'capacityLabel': capacityLabel,
      'status': status,
      'detailsJson': detailsJson,
      'icon': icon,
      'isPrimary': isPrimary,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NetworkNodeImpl extends NetworkNode {
  _NetworkNodeImpl({
    int? id,
    required String nodeKey,
    required String role,
    required String name,
    required String zone,
    required double coordX,
    required double coordY,
    required String accent,
    required String materialsJson,
    required String summary,
    required String capacityLabel,
    required String status,
    required String detailsJson,
    required String icon,
    bool? isPrimary,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         nodeKey: nodeKey,
         role: role,
         name: name,
         zone: zone,
         coordX: coordX,
         coordY: coordY,
         accent: accent,
         materialsJson: materialsJson,
         summary: summary,
         capacityLabel: capacityLabel,
         status: status,
         detailsJson: detailsJson,
         icon: icon,
         isPrimary: isPrimary,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [NetworkNode]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NetworkNode copyWith({
    Object? id = _Undefined,
    String? nodeKey,
    String? role,
    String? name,
    String? zone,
    double? coordX,
    double? coordY,
    String? accent,
    String? materialsJson,
    String? summary,
    String? capacityLabel,
    String? status,
    String? detailsJson,
    String? icon,
    bool? isPrimary,
    DateTime? updatedAt,
  }) {
    return NetworkNode(
      id: id is int? ? id : this.id,
      nodeKey: nodeKey ?? this.nodeKey,
      role: role ?? this.role,
      name: name ?? this.name,
      zone: zone ?? this.zone,
      coordX: coordX ?? this.coordX,
      coordY: coordY ?? this.coordY,
      accent: accent ?? this.accent,
      materialsJson: materialsJson ?? this.materialsJson,
      summary: summary ?? this.summary,
      capacityLabel: capacityLabel ?? this.capacityLabel,
      status: status ?? this.status,
      detailsJson: detailsJson ?? this.detailsJson,
      icon: icon ?? this.icon,
      isPrimary: isPrimary ?? this.isPrimary,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
