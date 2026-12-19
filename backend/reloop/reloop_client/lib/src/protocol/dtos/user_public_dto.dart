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
import 'package:reloop_client/src/protocol/protocol.dart' as _iik7zb9q;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Public safe user representation (never exposes passwordHash or passwordSalt).
abstract class UserPublicDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserPublicDto._({
    required this.id,
    required this.email,
    required this.fullName,
    this.phone,
    required this.primaryRole,
    required this.roles,
    required this.status,
    required this.isVerified,
    required this.createdAt,
  });

  factory UserPublicDto({
    required int id,
    required String email,
    required String fullName,
    String? phone,
    required String primaryRole,
    required List<String> roles,
    required String status,
    required bool isVerified,
    required DateTime createdAt,
  }) = _UserPublicDtoImpl;

  factory UserPublicDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserPublicDto(
      id: jsonSerialization['id'] as int,
      email: jsonSerialization['email'] as String,
      fullName: jsonSerialization['fullName'] as String,
      phone: jsonSerialization['phone'] as String?,
      primaryRole: jsonSerialization['primaryRole'] as String,
      roles: _iik7zb9q.Protocol().deserialize<List<String>>(
        jsonSerialization['roles'],
      ),
      status: jsonSerialization['status'] as String,
      isVerified: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isVerified'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int id;

  String email;

  String fullName;

  String? phone;

  String primaryRole;

  List<String> roles;

  String status;

  bool isVerified;

  DateTime createdAt;

  /// Returns a shallow copy of this [UserPublicDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserPublicDto copyWith({
    int? id,
    String? email,
    String? fullName,
    String? phone,
    String? primaryRole,
    List<String>? roles,
    String? status,
    bool? isVerified,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserPublicDto',
      'id': id,
      'email': email,
      'fullName': fullName,
      if (phone != null) 'phone': phone,
      'primaryRole': primaryRole,
      'roles': roles.toJson(),
      'status': status,
      'isVerified': isVerified,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserPublicDto',
      'id': id,
      'email': email,
      'fullName': fullName,
      if (phone != null) 'phone': phone,
      'primaryRole': primaryRole,
      'roles': roles.toJson(),
      'status': status,
      'isVerified': isVerified,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserPublicDtoImpl extends UserPublicDto {
  _UserPublicDtoImpl({
    required int id,
    required String email,
    required String fullName,
    String? phone,
    required String primaryRole,
    required List<String> roles,
    required String status,
    required bool isVerified,
    required DateTime createdAt,
  }) : super._(
         id: id,
         email: email,
         fullName: fullName,
         phone: phone,
         primaryRole: primaryRole,
         roles: roles,
         status: status,
         isVerified: isVerified,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [UserPublicDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserPublicDto copyWith({
    int? id,
    String? email,
    String? fullName,
    Object? phone = _Undefined,
    String? primaryRole,
    List<String>? roles,
    String? status,
    bool? isVerified,
    DateTime? createdAt,
  }) {
    return UserPublicDto(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phone: phone is String? ? phone : this.phone,
      primaryRole: primaryRole ?? this.primaryRole,
      roles: roles ?? this.roles.map((e0) => e0).toList(),
      status: status ?? this.status,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
