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
import '../dtos/user_public_dto.dart' as _i6m4ozib;

/// Authentication result containing signed access token and safe user info.
abstract class AuthResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuthResponse._({
    required this.token,
    required this.user,
    required this.expiresAt,
  });

  factory AuthResponse({
    required String token,
    required _i6m4ozib.UserPublicDto user,
    required DateTime expiresAt,
  }) = _AuthResponseImpl;

  factory AuthResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuthResponse(
      token: jsonSerialization['token'] as String,
      user: _iik7zb9q.Protocol().deserialize<_i6m4ozib.UserPublicDto>(
        jsonSerialization['user'],
      ),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  String token;

  _i6m4ozib.UserPublicDto user;

  DateTime expiresAt;

  /// Returns a shallow copy of this [AuthResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuthResponse copyWith({
    String? token,
    _i6m4ozib.UserPublicDto? user,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuthResponse',
      'token': token,
      'user': user.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuthResponse',
      'token': token,
      'user': user.toJsonForProtocol(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AuthResponseImpl extends AuthResponse {
  _AuthResponseImpl({
    required String token,
    required _i6m4ozib.UserPublicDto user,
    required DateTime expiresAt,
  }) : super._(
         token: token,
         user: user,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [AuthResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuthResponse copyWith({
    String? token,
    _i6m4ozib.UserPublicDto? user,
    DateTime? expiresAt,
  }) {
    return AuthResponse(
      token: token ?? this.token,
      user: user ?? this.user.copyWith(),
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
