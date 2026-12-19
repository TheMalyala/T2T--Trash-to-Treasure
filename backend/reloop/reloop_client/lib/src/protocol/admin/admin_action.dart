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

/// Audit trail of administrative moderation, verification, and governance actions.
abstract class AdminAction
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AdminAction._({
    this.id,
    required this.adminUserId,
    required this.actionType,
    required this.targetEntity,
    required this.targetId,
    this.reason,
    this.metadataJson,
    required this.createdAt,
  });

  factory AdminAction({
    int? id,
    required int adminUserId,
    required String actionType,
    required String targetEntity,
    required int targetId,
    String? reason,
    String? metadataJson,
    required DateTime createdAt,
  }) = _AdminActionImpl;

  factory AdminAction.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminAction(
      id: jsonSerialization['id'] as int?,
      adminUserId: jsonSerialization['adminUserId'] as int,
      actionType: jsonSerialization['actionType'] as String,
      targetEntity: jsonSerialization['targetEntity'] as String,
      targetId: jsonSerialization['targetId'] as int,
      reason: jsonSerialization['reason'] as String?,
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

  int adminUserId;

  String actionType;

  String targetEntity;

  int targetId;

  String? reason;

  String? metadataJson;

  DateTime createdAt;

  /// Returns a shallow copy of this [AdminAction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AdminAction copyWith({
    int? id,
    int? adminUserId,
    String? actionType,
    String? targetEntity,
    int? targetId,
    String? reason,
    String? metadataJson,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminAction',
      if (id != null) 'id': id,
      'adminUserId': adminUserId,
      'actionType': actionType,
      'targetEntity': targetEntity,
      'targetId': targetId,
      if (reason != null) 'reason': reason,
      if (metadataJson != null) 'metadataJson': metadataJson,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminAction',
      if (id != null) 'id': id,
      'adminUserId': adminUserId,
      'actionType': actionType,
      'targetEntity': targetEntity,
      'targetId': targetId,
      if (reason != null) 'reason': reason,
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

class _AdminActionImpl extends AdminAction {
  _AdminActionImpl({
    int? id,
    required int adminUserId,
    required String actionType,
    required String targetEntity,
    required int targetId,
    String? reason,
    String? metadataJson,
    required DateTime createdAt,
  }) : super._(
         id: id,
         adminUserId: adminUserId,
         actionType: actionType,
         targetEntity: targetEntity,
         targetId: targetId,
         reason: reason,
         metadataJson: metadataJson,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AdminAction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AdminAction copyWith({
    Object? id = _Undefined,
    int? adminUserId,
    String? actionType,
    String? targetEntity,
    int? targetId,
    Object? reason = _Undefined,
    Object? metadataJson = _Undefined,
    DateTime? createdAt,
  }) {
    return AdminAction(
      id: id is int? ? id : this.id,
      adminUserId: adminUserId ?? this.adminUserId,
      actionType: actionType ?? this.actionType,
      targetEntity: targetEntity ?? this.targetEntity,
      targetId: targetId ?? this.targetId,
      reason: reason is String? ? reason : this.reason,
      metadataJson: metadataJson is String? ? metadataJson : this.metadataJson,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
