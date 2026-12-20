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

abstract class Allocation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Allocation._({
    this.id,
    required this.plan,
    required this.lot,
    required this.grams,
    required this.state,
    required this.revision,
  });

  factory Allocation({
    int? id,
    required String plan,
    required String lot,
    required int grams,
    required String state,
    required int revision,
  }) = _AllocationImpl;

  factory Allocation.fromJson(Map<String, dynamic> jsonSerialization) {
    return Allocation(
      id: jsonSerialization['id'] as int?,
      plan: jsonSerialization['plan'] as String,
      lot: jsonSerialization['lot'] as String,
      grams: jsonSerialization['grams'] as int,
      state: jsonSerialization['state'] as String,
      revision: jsonSerialization['revision'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String plan;

  String lot;

  int grams;

  String state;

  int revision;

  /// Returns a shallow copy of this [Allocation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Allocation copyWith({
    int? id,
    String? plan,
    String? lot,
    int? grams,
    String? state,
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Allocation',
      if (id != null) 'id': id,
      'plan': plan,
      'lot': lot,
      'grams': grams,
      'state': state,
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Allocation',
      if (id != null) 'id': id,
      'plan': plan,
      'lot': lot,
      'grams': grams,
      'state': state,
      'revision': revision,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AllocationImpl extends Allocation {
  _AllocationImpl({
    int? id,
    required String plan,
    required String lot,
    required int grams,
    required String state,
    required int revision,
  }) : super._(
         id: id,
         plan: plan,
         lot: lot,
         grams: grams,
         state: state,
         revision: revision,
       );

  /// Returns a shallow copy of this [Allocation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Allocation copyWith({
    Object? id = _Undefined,
    String? plan,
    String? lot,
    int? grams,
    String? state,
    int? revision,
  }) {
    return Allocation(
      id: id is int? ? id : this.id,
      plan: plan ?? this.plan,
      lot: lot ?? this.lot,
      grams: grams ?? this.grams,
      state: state ?? this.state,
      revision: revision ?? this.revision,
    );
  }
}
