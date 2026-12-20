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

abstract class Plan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Plan._({
    this.id,
    required this.code,
    required this.owner,
    required this.demand,
    required this.terms,
    required this.state,
    required this.expires,
    required this.revision,
  });

  factory Plan({
    int? id,
    required String code,
    required String owner,
    required String demand,
    required String terms,
    required String state,
    required DateTime expires,
    required int revision,
  }) = _PlanImpl;

  factory Plan.fromJson(Map<String, dynamic> jsonSerialization) {
    return Plan(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      owner: jsonSerialization['owner'] as String,
      demand: jsonSerialization['demand'] as String,
      terms: jsonSerialization['terms'] as String,
      state: jsonSerialization['state'] as String,
      expires: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expires'],
      ),
      revision: jsonSerialization['revision'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  String owner;

  String demand;

  String terms;

  String state;

  DateTime expires;

  int revision;

  /// Returns a shallow copy of this [Plan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Plan copyWith({
    int? id,
    String? code,
    String? owner,
    String? demand,
    String? terms,
    String? state,
    DateTime? expires,
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Plan',
      if (id != null) 'id': id,
      'code': code,
      'owner': owner,
      'demand': demand,
      'terms': terms,
      'state': state,
      'expires': expires.toJson(),
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Plan',
      if (id != null) 'id': id,
      'code': code,
      'owner': owner,
      'demand': demand,
      'terms': terms,
      'state': state,
      'expires': expires.toJson(),
      'revision': revision,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlanImpl extends Plan {
  _PlanImpl({
    int? id,
    required String code,
    required String owner,
    required String demand,
    required String terms,
    required String state,
    required DateTime expires,
    required int revision,
  }) : super._(
         id: id,
         code: code,
         owner: owner,
         demand: demand,
         terms: terms,
         state: state,
         expires: expires,
         revision: revision,
       );

  /// Returns a shallow copy of this [Plan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Plan copyWith({
    Object? id = _Undefined,
    String? code,
    String? owner,
    String? demand,
    String? terms,
    String? state,
    DateTime? expires,
    int? revision,
  }) {
    return Plan(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      owner: owner ?? this.owner,
      demand: demand ?? this.demand,
      terms: terms ?? this.terms,
      state: state ?? this.state,
      expires: expires ?? this.expires,
      revision: revision ?? this.revision,
    );
  }
}
