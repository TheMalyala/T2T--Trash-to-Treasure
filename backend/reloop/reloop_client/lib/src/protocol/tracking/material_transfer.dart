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

/// Custody transfer event moving a tracked batch between parties.
abstract class MaterialTransfer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MaterialTransfer._({
    this.id,
    required this.qrTrackingId,
    required this.fromUserId,
    required this.toUserId,
    required this.quantityKg,
    required this.fromLocation,
    required this.toLocation,
    String? transferType,
    bool? verified,
    this.notes,
    required this.transferredAt,
  }) : transferType = transferType ?? 'pickup',
       verified = verified ?? true;

  factory MaterialTransfer({
    int? id,
    required int qrTrackingId,
    required int fromUserId,
    required int toUserId,
    required double quantityKg,
    required String fromLocation,
    required String toLocation,
    String? transferType,
    bool? verified,
    String? notes,
    required DateTime transferredAt,
  }) = _MaterialTransferImpl;

  factory MaterialTransfer.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialTransfer(
      id: jsonSerialization['id'] as int?,
      qrTrackingId: jsonSerialization['qrTrackingId'] as int,
      fromUserId: jsonSerialization['fromUserId'] as int,
      toUserId: jsonSerialization['toUserId'] as int,
      quantityKg: (jsonSerialization['quantityKg'] as num).toDouble(),
      fromLocation: jsonSerialization['fromLocation'] as String,
      toLocation: jsonSerialization['toLocation'] as String,
      transferType: jsonSerialization['transferType'] as String?,
      verified: jsonSerialization['verified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['verified']),
      notes: jsonSerialization['notes'] as String?,
      transferredAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['transferredAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int qrTrackingId;

  int fromUserId;

  int toUserId;

  double quantityKg;

  String fromLocation;

  String toLocation;

  String transferType;

  bool verified;

  String? notes;

  DateTime transferredAt;

  /// Returns a shallow copy of this [MaterialTransfer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MaterialTransfer copyWith({
    int? id,
    int? qrTrackingId,
    int? fromUserId,
    int? toUserId,
    double? quantityKg,
    String? fromLocation,
    String? toLocation,
    String? transferType,
    bool? verified,
    String? notes,
    DateTime? transferredAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialTransfer',
      if (id != null) 'id': id,
      'qrTrackingId': qrTrackingId,
      'fromUserId': fromUserId,
      'toUserId': toUserId,
      'quantityKg': quantityKg,
      'fromLocation': fromLocation,
      'toLocation': toLocation,
      'transferType': transferType,
      'verified': verified,
      if (notes != null) 'notes': notes,
      'transferredAt': transferredAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialTransfer',
      if (id != null) 'id': id,
      'qrTrackingId': qrTrackingId,
      'fromUserId': fromUserId,
      'toUserId': toUserId,
      'quantityKg': quantityKg,
      'fromLocation': fromLocation,
      'toLocation': toLocation,
      'transferType': transferType,
      'verified': verified,
      if (notes != null) 'notes': notes,
      'transferredAt': transferredAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialTransferImpl extends MaterialTransfer {
  _MaterialTransferImpl({
    int? id,
    required int qrTrackingId,
    required int fromUserId,
    required int toUserId,
    required double quantityKg,
    required String fromLocation,
    required String toLocation,
    String? transferType,
    bool? verified,
    String? notes,
    required DateTime transferredAt,
  }) : super._(
         id: id,
         qrTrackingId: qrTrackingId,
         fromUserId: fromUserId,
         toUserId: toUserId,
         quantityKg: quantityKg,
         fromLocation: fromLocation,
         toLocation: toLocation,
         transferType: transferType,
         verified: verified,
         notes: notes,
         transferredAt: transferredAt,
       );

  /// Returns a shallow copy of this [MaterialTransfer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MaterialTransfer copyWith({
    Object? id = _Undefined,
    int? qrTrackingId,
    int? fromUserId,
    int? toUserId,
    double? quantityKg,
    String? fromLocation,
    String? toLocation,
    String? transferType,
    bool? verified,
    Object? notes = _Undefined,
    DateTime? transferredAt,
  }) {
    return MaterialTransfer(
      id: id is int? ? id : this.id,
      qrTrackingId: qrTrackingId ?? this.qrTrackingId,
      fromUserId: fromUserId ?? this.fromUserId,
      toUserId: toUserId ?? this.toUserId,
      quantityKg: quantityKg ?? this.quantityKg,
      fromLocation: fromLocation ?? this.fromLocation,
      toLocation: toLocation ?? this.toLocation,
      transferType: transferType ?? this.transferType,
      verified: verified ?? this.verified,
      notes: notes is String? ? notes : this.notes,
      transferredAt: transferredAt ?? this.transferredAt,
    );
  }
}
