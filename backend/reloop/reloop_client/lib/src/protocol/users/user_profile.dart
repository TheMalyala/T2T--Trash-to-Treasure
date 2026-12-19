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

/// Extended profile metadata for a user.
abstract class UserProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserProfile._({
    this.id,
    required this.userId,
    this.avatarUrl,
    this.bio,
    this.address,
    this.city,
    this.zone,
    this.latitude,
    this.longitude,
    this.vehicleType,
    this.acceptedMaterialsJson,
    double? ratingAvg,
    int? completedPickups,
    int? etaMinutes,
    String? preferredLanguage,
    required this.createdAt,
    required this.updatedAt,
  }) : ratingAvg = ratingAvg ?? 5.0,
       completedPickups = completedPickups ?? 0,
       etaMinutes = etaMinutes ?? 20,
       preferredLanguage = preferredLanguage ?? 'en';

  factory UserProfile({
    int? id,
    required int userId,
    String? avatarUrl,
    String? bio,
    String? address,
    String? city,
    String? zone,
    double? latitude,
    double? longitude,
    String? vehicleType,
    String? acceptedMaterialsJson,
    double? ratingAvg,
    int? completedPickups,
    int? etaMinutes,
    String? preferredLanguage,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _UserProfileImpl;

  factory UserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfile(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      bio: jsonSerialization['bio'] as String?,
      address: jsonSerialization['address'] as String?,
      city: jsonSerialization['city'] as String?,
      zone: jsonSerialization['zone'] as String?,
      latitude: (jsonSerialization['latitude'] as num?)?.toDouble(),
      longitude: (jsonSerialization['longitude'] as num?)?.toDouble(),
      vehicleType: jsonSerialization['vehicleType'] as String?,
      acceptedMaterialsJson:
          jsonSerialization['acceptedMaterialsJson'] as String?,
      ratingAvg: (jsonSerialization['ratingAvg'] as num?)?.toDouble(),
      completedPickups: jsonSerialization['completedPickups'] as int?,
      etaMinutes: jsonSerialization['etaMinutes'] as int?,
      preferredLanguage: jsonSerialization['preferredLanguage'] as String?,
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

  String? avatarUrl;

  String? bio;

  String? address;

  String? city;

  String? zone;

  double? latitude;

  double? longitude;

  String? vehicleType;

  String? acceptedMaterialsJson;

  double ratingAvg;

  int completedPickups;

  int etaMinutes;

  String preferredLanguage;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserProfile copyWith({
    int? id,
    int? userId,
    String? avatarUrl,
    String? bio,
    String? address,
    String? city,
    String? zone,
    double? latitude,
    double? longitude,
    String? vehicleType,
    String? acceptedMaterialsJson,
    double? ratingAvg,
    int? completedPickups,
    int? etaMinutes,
    String? preferredLanguage,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'userId': userId,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      if (bio != null) 'bio': bio,
      if (address != null) 'address': address,
      if (city != null) 'city': city,
      if (zone != null) 'zone': zone,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (vehicleType != null) 'vehicleType': vehicleType,
      if (acceptedMaterialsJson != null)
        'acceptedMaterialsJson': acceptedMaterialsJson,
      'ratingAvg': ratingAvg,
      'completedPickups': completedPickups,
      'etaMinutes': etaMinutes,
      'preferredLanguage': preferredLanguage,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'userId': userId,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      if (bio != null) 'bio': bio,
      if (address != null) 'address': address,
      if (city != null) 'city': city,
      if (zone != null) 'zone': zone,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (vehicleType != null) 'vehicleType': vehicleType,
      if (acceptedMaterialsJson != null)
        'acceptedMaterialsJson': acceptedMaterialsJson,
      'ratingAvg': ratingAvg,
      'completedPickups': completedPickups,
      'etaMinutes': etaMinutes,
      'preferredLanguage': preferredLanguage,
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

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    int? id,
    required int userId,
    String? avatarUrl,
    String? bio,
    String? address,
    String? city,
    String? zone,
    double? latitude,
    double? longitude,
    String? vehicleType,
    String? acceptedMaterialsJson,
    double? ratingAvg,
    int? completedPickups,
    int? etaMinutes,
    String? preferredLanguage,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         avatarUrl: avatarUrl,
         bio: bio,
         address: address,
         city: city,
         zone: zone,
         latitude: latitude,
         longitude: longitude,
         vehicleType: vehicleType,
         acceptedMaterialsJson: acceptedMaterialsJson,
         ratingAvg: ratingAvg,
         completedPickups: completedPickups,
         etaMinutes: etaMinutes,
         preferredLanguage: preferredLanguage,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserProfile copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? avatarUrl = _Undefined,
    Object? bio = _Undefined,
    Object? address = _Undefined,
    Object? city = _Undefined,
    Object? zone = _Undefined,
    Object? latitude = _Undefined,
    Object? longitude = _Undefined,
    Object? vehicleType = _Undefined,
    Object? acceptedMaterialsJson = _Undefined,
    double? ratingAvg,
    int? completedPickups,
    int? etaMinutes,
    String? preferredLanguage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      avatarUrl: avatarUrl is String? ? avatarUrl : this.avatarUrl,
      bio: bio is String? ? bio : this.bio,
      address: address is String? ? address : this.address,
      city: city is String? ? city : this.city,
      zone: zone is String? ? zone : this.zone,
      latitude: latitude is double? ? latitude : this.latitude,
      longitude: longitude is double? ? longitude : this.longitude,
      vehicleType: vehicleType is String? ? vehicleType : this.vehicleType,
      acceptedMaterialsJson: acceptedMaterialsJson is String?
          ? acceptedMaterialsJson
          : this.acceptedMaterialsJson,
      ratingAvg: ratingAvg ?? this.ratingAvg,
      completedPickups: completedPickups ?? this.completedPickups,
      etaMinutes: etaMinutes ?? this.etaMinutes,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
