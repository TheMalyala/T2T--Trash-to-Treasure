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

/// Verified business or industrial organization profile.
abstract class BusinessProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BusinessProfile._({
    this.id,
    required this.userId,
    required this.businessName,
    required this.businessType,
    this.registrationNumber,
    this.gstOrTaxId,
    this.eprLicenseNumber,
    required this.address,
    this.zone,
    double? capacityKgPerDay,
    String? verificationStatus,
    this.verifiedAt,
    required this.createdAt,
    required this.updatedAt,
  }) : capacityKgPerDay = capacityKgPerDay ?? 0.0,
       verificationStatus = verificationStatus ?? 'pending';

  factory BusinessProfile({
    int? id,
    required int userId,
    required String businessName,
    required String businessType,
    String? registrationNumber,
    String? gstOrTaxId,
    String? eprLicenseNumber,
    required String address,
    String? zone,
    double? capacityKgPerDay,
    String? verificationStatus,
    DateTime? verifiedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _BusinessProfileImpl;

  factory BusinessProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return BusinessProfile(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      businessName: jsonSerialization['businessName'] as String,
      businessType: jsonSerialization['businessType'] as String,
      registrationNumber: jsonSerialization['registrationNumber'] as String?,
      gstOrTaxId: jsonSerialization['gstOrTaxId'] as String?,
      eprLicenseNumber: jsonSerialization['eprLicenseNumber'] as String?,
      address: jsonSerialization['address'] as String,
      zone: jsonSerialization['zone'] as String?,
      capacityKgPerDay: (jsonSerialization['capacityKgPerDay'] as num?)
          ?.toDouble(),
      verificationStatus: jsonSerialization['verificationStatus'] as String?,
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['verifiedAt'],
            ),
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

  int userId;

  String businessName;

  String businessType;

  String? registrationNumber;

  String? gstOrTaxId;

  String? eprLicenseNumber;

  String address;

  String? zone;

  double capacityKgPerDay;

  String verificationStatus;

  DateTime? verifiedAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [BusinessProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BusinessProfile copyWith({
    int? id,
    int? userId,
    String? businessName,
    String? businessType,
    String? registrationNumber,
    String? gstOrTaxId,
    String? eprLicenseNumber,
    String? address,
    String? zone,
    double? capacityKgPerDay,
    String? verificationStatus,
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BusinessProfile',
      if (id != null) 'id': id,
      'userId': userId,
      'businessName': businessName,
      'businessType': businessType,
      if (registrationNumber != null) 'registrationNumber': registrationNumber,
      if (gstOrTaxId != null) 'gstOrTaxId': gstOrTaxId,
      if (eprLicenseNumber != null) 'eprLicenseNumber': eprLicenseNumber,
      'address': address,
      if (zone != null) 'zone': zone,
      'capacityKgPerDay': capacityKgPerDay,
      'verificationStatus': verificationStatus,
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BusinessProfile',
      if (id != null) 'id': id,
      'userId': userId,
      'businessName': businessName,
      'businessType': businessType,
      if (registrationNumber != null) 'registrationNumber': registrationNumber,
      if (gstOrTaxId != null) 'gstOrTaxId': gstOrTaxId,
      if (eprLicenseNumber != null) 'eprLicenseNumber': eprLicenseNumber,
      'address': address,
      if (zone != null) 'zone': zone,
      'capacityKgPerDay': capacityKgPerDay,
      'verificationStatus': verificationStatus,
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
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

class _BusinessProfileImpl extends BusinessProfile {
  _BusinessProfileImpl({
    int? id,
    required int userId,
    required String businessName,
    required String businessType,
    String? registrationNumber,
    String? gstOrTaxId,
    String? eprLicenseNumber,
    required String address,
    String? zone,
    double? capacityKgPerDay,
    String? verificationStatus,
    DateTime? verifiedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         businessName: businessName,
         businessType: businessType,
         registrationNumber: registrationNumber,
         gstOrTaxId: gstOrTaxId,
         eprLicenseNumber: eprLicenseNumber,
         address: address,
         zone: zone,
         capacityKgPerDay: capacityKgPerDay,
         verificationStatus: verificationStatus,
         verifiedAt: verifiedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [BusinessProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BusinessProfile copyWith({
    Object? id = _Undefined,
    int? userId,
    String? businessName,
    String? businessType,
    Object? registrationNumber = _Undefined,
    Object? gstOrTaxId = _Undefined,
    Object? eprLicenseNumber = _Undefined,
    String? address,
    Object? zone = _Undefined,
    double? capacityKgPerDay,
    String? verificationStatus,
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BusinessProfile(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      businessName: businessName ?? this.businessName,
      businessType: businessType ?? this.businessType,
      registrationNumber: registrationNumber is String?
          ? registrationNumber
          : this.registrationNumber,
      gstOrTaxId: gstOrTaxId is String? ? gstOrTaxId : this.gstOrTaxId,
      eprLicenseNumber: eprLicenseNumber is String?
          ? eprLicenseNumber
          : this.eprLicenseNumber,
      address: address ?? this.address,
      zone: zone is String? ? zone : this.zone,
      capacityKgPerDay: capacityKgPerDay ?? this.capacityKgPerDay,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      verifiedAt: verifiedAt is _isc.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
