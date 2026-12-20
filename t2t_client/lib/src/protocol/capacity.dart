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

abstract class Capacity
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Capacity._({
    this.id,
    required this.route,
    required this.available,
    required this.revision,
  });

  factory Capacity({
    int? id,
    required String route,
    required int available,
    required int revision,
  }) = _CapacityImpl;

  factory Capacity.fromJson(Map<String, dynamic> jsonSerialization) {
    return Capacity(
      id: jsonSerialization['id'] as int?,
      route: jsonSerialization['route'] as String,
      available: jsonSerialization['available'] as int,
      revision: jsonSerialization['revision'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String route;

  int available;

  int revision;

  /// Returns a shallow copy of this [Capacity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Capacity copyWith({int? id, String? route, int? available, int? revision});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Capacity',
      if (id != null) 'id': id,
      'route': route,
      'available': available,
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Capacity',
      if (id != null) 'id': id,
      'route': route,
      'available': available,
      'revision': revision,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CapacityImpl extends Capacity {
  _CapacityImpl({
    int? id,
    required String route,
    required int available,
    required int revision,
  }) : super._(id: id, route: route, available: available, revision: revision);

  /// Returns a shallow copy of this [Capacity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Capacity copyWith({
    Object? id = _Undefined,
    String? route,
    int? available,
    int? revision,
  }) {
    return Capacity(
      id: id is int? ? id : this.id,
      route: route ?? this.route,
      available: available ?? this.available,
      revision: revision ?? this.revision,
    );
  }
}
