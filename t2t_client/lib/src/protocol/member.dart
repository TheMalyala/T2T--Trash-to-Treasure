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

abstract class Member
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Member._({
    this.id,
    required this.person,
    required this.organisation,
    required this.role,
    int? revision,
  }) : revision = revision ?? 1;

  factory Member({
    int? id,
    required String person,
    required String organisation,
    required String role,
    int? revision,
  }) = _MemberImpl;

  factory Member.fromJson(Map<String, dynamic> jsonSerialization) {
    return Member(
      id: jsonSerialization['id'] as int?,
      person: jsonSerialization['person'] as String,
      organisation: jsonSerialization['organisation'] as String,
      role: jsonSerialization['role'] as String,
      revision: jsonSerialization['revision'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String person;

  String organisation;

  String role;

  int revision;

  /// Returns a shallow copy of this [Member]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Member copyWith({
    int? id,
    String? person,
    String? organisation,
    String? role,
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Member',
      if (id != null) 'id': id,
      'person': person,
      'organisation': organisation,
      'role': role,
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Member',
      if (id != null) 'id': id,
      'person': person,
      'organisation': organisation,
      'role': role,
      'revision': revision,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MemberImpl extends Member {
  _MemberImpl({
    int? id,
    required String person,
    required String organisation,
    required String role,
    int? revision,
  }) : super._(
         id: id,
         person: person,
         organisation: organisation,
         role: role,
         revision: revision,
       );

  /// Returns a shallow copy of this [Member]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Member copyWith({
    Object? id = _Undefined,
    String? person,
    String? organisation,
    String? role,
    int? revision,
  }) {
    return Member(
      id: id is int? ? id : this.id,
      person: person ?? this.person,
      organisation: organisation ?? this.organisation,
      role: role ?? this.role,
      revision: revision ?? this.revision,
    );
  }
}
