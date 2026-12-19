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

/// Role assignment record supporting multi-role RBAC.
abstract class UserRoleAssignment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserRoleAssignment._({
    this.id,
    required this.userId,
    required this.role,
    this.assignedByUserId,
    bool? isActive,
    required this.createdAt,
  }) : isActive = isActive ?? true;

  factory UserRoleAssignment({
    int? id,
    required int userId,
    required String role,
    int? assignedByUserId,
    bool? isActive,
    required DateTime createdAt,
  }) = _UserRoleAssignmentImpl;

  factory UserRoleAssignment.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserRoleAssignment(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      role: jsonSerialization['role'] as String,
      assignedByUserId: jsonSerialization['assignedByUserId'] as int?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  String role;

  int? assignedByUserId;

  bool isActive;

  DateTime createdAt;

  /// Returns a shallow copy of this [UserRoleAssignment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserRoleAssignment copyWith({
    int? id,
    int? userId,
    String? role,
    int? assignedByUserId,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserRoleAssignment',
      if (id != null) 'id': id,
      'userId': userId,
      'role': role,
      if (assignedByUserId != null) 'assignedByUserId': assignedByUserId,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserRoleAssignment',
      if (id != null) 'id': id,
      'userId': userId,
      'role': role,
      if (assignedByUserId != null) 'assignedByUserId': assignedByUserId,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserRoleAssignmentImpl extends UserRoleAssignment {
  _UserRoleAssignmentImpl({
    int? id,
    required int userId,
    required String role,
    int? assignedByUserId,
    bool? isActive,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         role: role,
         assignedByUserId: assignedByUserId,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [UserRoleAssignment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserRoleAssignment copyWith({
    Object? id = _Undefined,
    int? userId,
    String? role,
    Object? assignedByUserId = _Undefined,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return UserRoleAssignment(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      assignedByUserId: assignedByUserId is int?
          ? assignedByUserId
          : this.assignedByUserId,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
