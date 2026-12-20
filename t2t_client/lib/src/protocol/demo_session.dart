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

abstract class DemoSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DemoSession._({
    this.id,
    required this.tokenDigest,
    required this.memberId,
    required this.expiresAt,
    int? revision,
  }) : revision = revision ?? 1;

  factory DemoSession({
    int? id,
    required String tokenDigest,
    required int memberId,
    required DateTime expiresAt,
    int? revision,
  }) = _DemoSessionImpl;

  factory DemoSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return DemoSession(
      id: jsonSerialization['id'] as int?,
      tokenDigest: jsonSerialization['tokenDigest'] as String,
      memberId: jsonSerialization['memberId'] as int,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      revision: jsonSerialization['revision'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String tokenDigest;

  int memberId;

  DateTime expiresAt;

  int revision;

  /// Returns a shallow copy of this [DemoSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DemoSession copyWith({
    int? id,
    String? tokenDigest,
    int? memberId,
    DateTime? expiresAt,
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DemoSession',
      if (id != null) 'id': id,
      'tokenDigest': tokenDigest,
      'memberId': memberId,
      'expiresAt': expiresAt.toJson(),
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DemoSession',
      if (id != null) 'id': id,
      'tokenDigest': tokenDigest,
      'memberId': memberId,
      'expiresAt': expiresAt.toJson(),
      'revision': revision,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DemoSessionImpl extends DemoSession {
  _DemoSessionImpl({
    int? id,
    required String tokenDigest,
    required int memberId,
    required DateTime expiresAt,
    int? revision,
  }) : super._(
         id: id,
         tokenDigest: tokenDigest,
         memberId: memberId,
         expiresAt: expiresAt,
         revision: revision,
       );

  /// Returns a shallow copy of this [DemoSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DemoSession copyWith({
    Object? id = _Undefined,
    String? tokenDigest,
    int? memberId,
    DateTime? expiresAt,
    int? revision,
  }) {
    return DemoSession(
      id: id is int? ? id : this.id,
      tokenDigest: tokenDigest ?? this.tokenDigest,
      memberId: memberId ?? this.memberId,
      expiresAt: expiresAt ?? this.expiresAt,
      revision: revision ?? this.revision,
    );
  }
}
