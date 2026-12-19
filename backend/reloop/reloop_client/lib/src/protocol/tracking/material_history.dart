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

/// Immutable audit trail of every event affecting a tracked material batch.
abstract class MaterialHistory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MaterialHistory._({
    this.id,
    required this.qrTrackingId,
    this.actorUserId,
    required this.eventType,
    required this.description,
    this.location,
    this.weightKg,
    this.metadataJson,
    required this.createdAt,
  });

  factory MaterialHistory({
    int? id,
    required int qrTrackingId,
    int? actorUserId,
    required String eventType,
    required String description,
    String? location,
    double? weightKg,
    String? metadataJson,
    required DateTime createdAt,
  }) = _MaterialHistoryImpl;

  factory MaterialHistory.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialHistory(
      id: jsonSerialization['id'] as int?,
      qrTrackingId: jsonSerialization['qrTrackingId'] as int,
      actorUserId: jsonSerialization['actorUserId'] as int?,
      eventType: jsonSerialization['eventType'] as String,
      description: jsonSerialization['description'] as String,
      location: jsonSerialization['location'] as String?,
      weightKg: (jsonSerialization['weightKg'] as num?)?.toDouble(),
      metadataJson: jsonSerialization['metadataJson'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int qrTrackingId;

  int? actorUserId;

  String eventType;

  String description;

  String? location;

  double? weightKg;

  String? metadataJson;

  DateTime createdAt;

  /// Returns a shallow copy of this [MaterialHistory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MaterialHistory copyWith({
    int? id,
    int? qrTrackingId,
    int? actorUserId,
    String? eventType,
    String? description,
    String? location,
    double? weightKg,
    String? metadataJson,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialHistory',
      if (id != null) 'id': id,
      'qrTrackingId': qrTrackingId,
      if (actorUserId != null) 'actorUserId': actorUserId,
      'eventType': eventType,
      'description': description,
      if (location != null) 'location': location,
      if (weightKg != null) 'weightKg': weightKg,
      if (metadataJson != null) 'metadataJson': metadataJson,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialHistory',
      if (id != null) 'id': id,
      'qrTrackingId': qrTrackingId,
      if (actorUserId != null) 'actorUserId': actorUserId,
      'eventType': eventType,
      'description': description,
      if (location != null) 'location': location,
      if (weightKg != null) 'weightKg': weightKg,
      if (metadataJson != null) 'metadataJson': metadataJson,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialHistoryImpl extends MaterialHistory {
  _MaterialHistoryImpl({
    int? id,
    required int qrTrackingId,
    int? actorUserId,
    required String eventType,
    required String description,
    String? location,
    double? weightKg,
    String? metadataJson,
    required DateTime createdAt,
  }) : super._(
         id: id,
         qrTrackingId: qrTrackingId,
         actorUserId: actorUserId,
         eventType: eventType,
         description: description,
         location: location,
         weightKg: weightKg,
         metadataJson: metadataJson,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [MaterialHistory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MaterialHistory copyWith({
    Object? id = _Undefined,
    int? qrTrackingId,
    Object? actorUserId = _Undefined,
    String? eventType,
    String? description,
    Object? location = _Undefined,
    Object? weightKg = _Undefined,
    Object? metadataJson = _Undefined,
    DateTime? createdAt,
  }) {
    return MaterialHistory(
      id: id is int? ? id : this.id,
      qrTrackingId: qrTrackingId ?? this.qrTrackingId,
      actorUserId: actorUserId is int? ? actorUserId : this.actorUserId,
      eventType: eventType ?? this.eventType,
      description: description ?? this.description,
      location: location is String? ? location : this.location,
      weightKg: weightKg is double? ? weightKg : this.weightKg,
      metadataJson: metadataJson is String? ? metadataJson : this.metadataJson,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
