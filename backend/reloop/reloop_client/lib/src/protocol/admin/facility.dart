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

/// Verified recycling, sorting, or micro-hub facility managed by admins.
abstract class Facility
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Facility._({
    this.id,
    required this.code,
    required this.name,
    required this.facilityType,
    required this.zone,
    required this.address,
    required this.acceptedCategoriesJson,
    required this.dailyCapacityKg,
    double? currentLoadKg,
    bool? isCertified,
    this.certifications,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : currentLoadKg = currentLoadKg ?? 0.0,
       isCertified = isCertified ?? true,
       status = status ?? 'active';

  factory Facility({
    int? id,
    required String code,
    required String name,
    required String facilityType,
    required String zone,
    required String address,
    required String acceptedCategoriesJson,
    required double dailyCapacityKg,
    double? currentLoadKg,
    bool? isCertified,
    String? certifications,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _FacilityImpl;

  factory Facility.fromJson(Map<String, dynamic> jsonSerialization) {
    return Facility(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      facilityType: jsonSerialization['facilityType'] as String,
      zone: jsonSerialization['zone'] as String,
      address: jsonSerialization['address'] as String,
      acceptedCategoriesJson:
          jsonSerialization['acceptedCategoriesJson'] as String,
      dailyCapacityKg: (jsonSerialization['dailyCapacityKg'] as num).toDouble(),
      currentLoadKg: (jsonSerialization['currentLoadKg'] as num?)?.toDouble(),
      isCertified: jsonSerialization['isCertified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isCertified']),
      certifications: jsonSerialization['certifications'] as String?,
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

  String code;

  String name;

  String facilityType;

  String zone;

  String address;

  String acceptedCategoriesJson;

  double dailyCapacityKg;

  double currentLoadKg;

  bool isCertified;

  String? certifications;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Facility]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Facility copyWith({
    int? id,
    String? code,
    String? name,
    String? facilityType,
    String? zone,
    String? address,
    String? acceptedCategoriesJson,
    double? dailyCapacityKg,
    double? currentLoadKg,
    bool? isCertified,
    String? certifications,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Facility',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'facilityType': facilityType,
      'zone': zone,
      'address': address,
      'acceptedCategoriesJson': acceptedCategoriesJson,
      'dailyCapacityKg': dailyCapacityKg,
      'currentLoadKg': currentLoadKg,
      'isCertified': isCertified,
      if (certifications != null) 'certifications': certifications,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Facility',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'facilityType': facilityType,
      'zone': zone,
      'address': address,
      'acceptedCategoriesJson': acceptedCategoriesJson,
      'dailyCapacityKg': dailyCapacityKg,
      'currentLoadKg': currentLoadKg,
      'isCertified': isCertified,
      if (certifications != null) 'certifications': certifications,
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

class _FacilityImpl extends Facility {
  _FacilityImpl({
    int? id,
    required String code,
    required String name,
    required String facilityType,
    required String zone,
    required String address,
    required String acceptedCategoriesJson,
    required double dailyCapacityKg,
    double? currentLoadKg,
    bool? isCertified,
    String? certifications,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         code: code,
         name: name,
         facilityType: facilityType,
         zone: zone,
         address: address,
         acceptedCategoriesJson: acceptedCategoriesJson,
         dailyCapacityKg: dailyCapacityKg,
         currentLoadKg: currentLoadKg,
         isCertified: isCertified,
         certifications: certifications,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Facility]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Facility copyWith({
    Object? id = _Undefined,
    String? code,
    String? name,
    String? facilityType,
    String? zone,
    String? address,
    String? acceptedCategoriesJson,
    double? dailyCapacityKg,
    double? currentLoadKg,
    bool? isCertified,
    Object? certifications = _Undefined,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Facility(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      facilityType: facilityType ?? this.facilityType,
      zone: zone ?? this.zone,
      address: address ?? this.address,
      acceptedCategoriesJson:
          acceptedCategoriesJson ?? this.acceptedCategoriesJson,
      dailyCapacityKg: dailyCapacityKg ?? this.dailyCapacityKg,
      currentLoadKg: currentLoadKg ?? this.currentLoadKg,
      isCertified: isCertified ?? this.isCertified,
      certifications: certifications is String?
          ? certifications
          : this.certifications,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
