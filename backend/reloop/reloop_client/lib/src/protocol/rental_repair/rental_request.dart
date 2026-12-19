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

/// Rental booking request tracking checkout and return status.
abstract class RentalRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RentalRequest._({
    this.id,
    required this.rentalListingId,
    required this.renterId,
    int? unitsRequested,
    required this.startDate,
    required this.endDate,
    required this.totalFee,
    double? depositAmount,
    this.returnCondition,
    this.returnedAt,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : unitsRequested = unitsRequested ?? 1,
       depositAmount = depositAmount ?? 0.0,
       status = status ?? 'requested';

  factory RentalRequest({
    int? id,
    required int rentalListingId,
    required int renterId,
    int? unitsRequested,
    required DateTime startDate,
    required DateTime endDate,
    required double totalFee,
    double? depositAmount,
    String? returnCondition,
    DateTime? returnedAt,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _RentalRequestImpl;

  factory RentalRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RentalRequest(
      id: jsonSerialization['id'] as int?,
      rentalListingId: jsonSerialization['rentalListingId'] as int,
      renterId: jsonSerialization['renterId'] as int,
      unitsRequested: jsonSerialization['unitsRequested'] as int?,
      startDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startDate'],
      ),
      endDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['endDate'],
      ),
      totalFee: (jsonSerialization['totalFee'] as num).toDouble(),
      depositAmount: (jsonSerialization['depositAmount'] as num?)?.toDouble(),
      returnCondition: jsonSerialization['returnCondition'] as String?,
      returnedAt: jsonSerialization['returnedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['returnedAt'],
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

  int rentalListingId;

  int renterId;

  int unitsRequested;

  DateTime startDate;

  DateTime endDate;

  double totalFee;

  double depositAmount;

  String? returnCondition;

  DateTime? returnedAt;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [RentalRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RentalRequest copyWith({
    int? id,
    int? rentalListingId,
    int? renterId,
    int? unitsRequested,
    DateTime? startDate,
    DateTime? endDate,
    double? totalFee,
    double? depositAmount,
    String? returnCondition,
    DateTime? returnedAt = const _isc.$UndefinedDateTime(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RentalRequest',
      if (id != null) 'id': id,
      'rentalListingId': rentalListingId,
      'renterId': renterId,
      'unitsRequested': unitsRequested,
      'startDate': startDate.toJson(),
      'endDate': endDate.toJson(),
      'totalFee': totalFee,
      'depositAmount': depositAmount,
      if (returnCondition != null) 'returnCondition': returnCondition,
      if (returnedAt != null) 'returnedAt': returnedAt?.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RentalRequest',
      if (id != null) 'id': id,
      'rentalListingId': rentalListingId,
      'renterId': renterId,
      'unitsRequested': unitsRequested,
      'startDate': startDate.toJson(),
      'endDate': endDate.toJson(),
      'totalFee': totalFee,
      'depositAmount': depositAmount,
      if (returnCondition != null) 'returnCondition': returnCondition,
      if (returnedAt != null) 'returnedAt': returnedAt?.toJson(),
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

class _RentalRequestImpl extends RentalRequest {
  _RentalRequestImpl({
    int? id,
    required int rentalListingId,
    required int renterId,
    int? unitsRequested,
    required DateTime startDate,
    required DateTime endDate,
    required double totalFee,
    double? depositAmount,
    String? returnCondition,
    DateTime? returnedAt,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         rentalListingId: rentalListingId,
         renterId: renterId,
         unitsRequested: unitsRequested,
         startDate: startDate,
         endDate: endDate,
         totalFee: totalFee,
         depositAmount: depositAmount,
         returnCondition: returnCondition,
         returnedAt: returnedAt,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RentalRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RentalRequest copyWith({
    Object? id = _Undefined,
    int? rentalListingId,
    int? renterId,
    int? unitsRequested,
    DateTime? startDate,
    DateTime? endDate,
    double? totalFee,
    double? depositAmount,
    Object? returnCondition = _Undefined,
    DateTime? returnedAt = const _isc.$UndefinedDateTime(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RentalRequest(
      id: id is int? ? id : this.id,
      rentalListingId: rentalListingId ?? this.rentalListingId,
      renterId: renterId ?? this.renterId,
      unitsRequested: unitsRequested ?? this.unitsRequested,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      totalFee: totalFee ?? this.totalFee,
      depositAmount: depositAmount ?? this.depositAmount,
      returnCondition: returnCondition is String?
          ? returnCondition
          : this.returnCondition,
      returnedAt: returnedAt is _isc.UndefinedSentinel
          ? this.returnedAt
          : returnedAt,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
