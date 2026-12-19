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

/// Customer repair job request linked to a repair service provider.
abstract class RepairRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RepairRequest._({
    this.id,
    required this.repairServiceId,
    required this.customerId,
    required this.itemDescription,
    required this.issueDetails,
    this.estimatedCost,
    this.finalCost,
    this.scheduledDate,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? 'pending';

  factory RepairRequest({
    int? id,
    required int repairServiceId,
    required int customerId,
    required String itemDescription,
    required String issueDetails,
    double? estimatedCost,
    double? finalCost,
    DateTime? scheduledDate,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _RepairRequestImpl;

  factory RepairRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RepairRequest(
      id: jsonSerialization['id'] as int?,
      repairServiceId: jsonSerialization['repairServiceId'] as int,
      customerId: jsonSerialization['customerId'] as int,
      itemDescription: jsonSerialization['itemDescription'] as String,
      issueDetails: jsonSerialization['issueDetails'] as String,
      estimatedCost: (jsonSerialization['estimatedCost'] as num?)?.toDouble(),
      finalCost: (jsonSerialization['finalCost'] as num?)?.toDouble(),
      scheduledDate: jsonSerialization['scheduledDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['scheduledDate'],
            ),
      status: jsonSerialization['status'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int repairServiceId;

  int customerId;

  String itemDescription;

  String issueDetails;

  double? estimatedCost;

  double? finalCost;

  DateTime? scheduledDate;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [RepairRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RepairRequest copyWith({
    int? id,
    int? repairServiceId,
    int? customerId,
    String? itemDescription,
    String? issueDetails,
    double? estimatedCost,
    double? finalCost,
    DateTime? scheduledDate = const _isc.$UndefinedDateTime(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RepairRequest',
      if (id != null) 'id': id,
      'repairServiceId': repairServiceId,
      'customerId': customerId,
      'itemDescription': itemDescription,
      'issueDetails': issueDetails,
      if (estimatedCost != null) 'estimatedCost': estimatedCost,
      if (finalCost != null) 'finalCost': finalCost,
      if (scheduledDate != null) 'scheduledDate': scheduledDate?.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RepairRequest',
      if (id != null) 'id': id,
      'repairServiceId': repairServiceId,
      'customerId': customerId,
      'itemDescription': itemDescription,
      'issueDetails': issueDetails,
      if (estimatedCost != null) 'estimatedCost': estimatedCost,
      if (finalCost != null) 'finalCost': finalCost,
      if (scheduledDate != null) 'scheduledDate': scheduledDate?.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RepairRequestImpl extends RepairRequest {
  _RepairRequestImpl({
    int? id,
    required int repairServiceId,
    required int customerId,
    required String itemDescription,
    required String issueDetails,
    double? estimatedCost,
    double? finalCost,
    DateTime? scheduledDate,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         repairServiceId: repairServiceId,
         customerId: customerId,
         itemDescription: itemDescription,
         issueDetails: issueDetails,
         estimatedCost: estimatedCost,
         finalCost: finalCost,
         scheduledDate: scheduledDate,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RepairRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RepairRequest copyWith({
    Object? id = _Undefined,
    int? repairServiceId,
    int? customerId,
    String? itemDescription,
    String? issueDetails,
    Object? estimatedCost = _Undefined,
    Object? finalCost = _Undefined,
    DateTime? scheduledDate = const _isc.$UndefinedDateTime(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RepairRequest(
      id: id is int? ? id : this.id,
      repairServiceId: repairServiceId ?? this.repairServiceId,
      customerId: customerId ?? this.customerId,
      itemDescription: itemDescription ?? this.itemDescription,
      issueDetails: issueDetails ?? this.issueDetails,
      estimatedCost: estimatedCost is double?
          ? estimatedCost
          : this.estimatedCost,
      finalCost: finalCost is double? ? finalCost : this.finalCost,
      scheduledDate: scheduledDate is _isc.UndefinedSentinel
          ? this.scheduledDate
          : scheduledDate,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
