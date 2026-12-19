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

/// Core platform user account (separate from SQL reserved keyword `user`).
abstract class AppUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppUser._({
    this.id,
    required this.email,
    required this.passwordHash,
    required this.passwordSalt,
    required this.fullName,
    this.phone,
    required this.primaryRole,
    String? status,
    bool? isVerified,
    this.authUserId,
    this.lastLoginAt,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? 'active',
       isVerified = isVerified ?? false;

  factory AppUser({
    int? id,
    required String email,
    required String passwordHash,
    required String passwordSalt,
    required String fullName,
    String? phone,
    required String primaryRole,
    String? status,
    bool? isVerified,
    String? authUserId,
    DateTime? lastLoginAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AppUserImpl;

  factory AppUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppUser(
      id: jsonSerialization['id'] as int?,
      email: jsonSerialization['email'] as String,
      passwordHash: jsonSerialization['passwordHash'] as String,
      passwordSalt: jsonSerialization['passwordSalt'] as String,
      fullName: jsonSerialization['fullName'] as String,
      phone: jsonSerialization['phone'] as String?,
      primaryRole: jsonSerialization['primaryRole'] as String,
      status: jsonSerialization['status'] as String?,
      isVerified: jsonSerialization['isVerified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isVerified']),
      authUserId: jsonSerialization['authUserId'] as String?,
      lastLoginAt: jsonSerialization['lastLoginAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastLoginAt'],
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

  String email;

  String passwordHash;

  String passwordSalt;

  String fullName;

  String? phone;

  String primaryRole;

  String status;

  bool isVerified;

  String? authUserId;

  DateTime? lastLoginAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppUser copyWith({
    int? id,
    String? email,
    String? passwordHash,
    String? passwordSalt,
    String? fullName,
    String? phone,
    String? primaryRole,
    String? status,
    bool? isVerified,
    String? authUserId,
    DateTime? lastLoginAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppUser',
      if (id != null) 'id': id,
      'email': email,
      'passwordHash': passwordHash,
      'passwordSalt': passwordSalt,
      'fullName': fullName,
      if (phone != null) 'phone': phone,
      'primaryRole': primaryRole,
      'status': status,
      'isVerified': isVerified,
      if (authUserId != null) 'authUserId': authUserId,
      if (lastLoginAt != null) 'lastLoginAt': lastLoginAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppUser',
      if (id != null) 'id': id,
      'email': email,
      'passwordHash': passwordHash,
      'passwordSalt': passwordSalt,
      'fullName': fullName,
      if (phone != null) 'phone': phone,
      'primaryRole': primaryRole,
      'status': status,
      'isVerified': isVerified,
      if (authUserId != null) 'authUserId': authUserId,
      if (lastLoginAt != null) 'lastLoginAt': lastLoginAt?.toJson(),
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

class _AppUserImpl extends AppUser {
  _AppUserImpl({
    int? id,
    required String email,
    required String passwordHash,
    required String passwordSalt,
    required String fullName,
    String? phone,
    required String primaryRole,
    String? status,
    bool? isVerified,
    String? authUserId,
    DateTime? lastLoginAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         email: email,
         passwordHash: passwordHash,
         passwordSalt: passwordSalt,
         fullName: fullName,
         phone: phone,
         primaryRole: primaryRole,
         status: status,
         isVerified: isVerified,
         authUserId: authUserId,
         lastLoginAt: lastLoginAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppUser copyWith({
    Object? id = _Undefined,
    String? email,
    String? passwordHash,
    String? passwordSalt,
    String? fullName,
    Object? phone = _Undefined,
    String? primaryRole,
    String? status,
    bool? isVerified,
    Object? authUserId = _Undefined,
    DateTime? lastLoginAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AppUser(
      id: id is int? ? id : this.id,
      email: email ?? this.email,
      passwordHash: passwordHash ?? this.passwordHash,
      passwordSalt: passwordSalt ?? this.passwordSalt,
      fullName: fullName ?? this.fullName,
      phone: phone is String? ? phone : this.phone,
      primaryRole: primaryRole ?? this.primaryRole,
      status: status ?? this.status,
      isVerified: isVerified ?? this.isVerified,
      authUserId: authUserId is String? ? authUserId : this.authUserId,
      lastLoginAt: lastLoginAt is _isc.UndefinedSentinel
          ? this.lastLoginAt
          : lastLoginAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
