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

abstract class PilotArea
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PilotArea._({
    this.id,
    required this.label,
    required this.cell,
    required this.latitudeE6,
    required this.longitudeE6,
  });

  factory PilotArea({
    int? id,
    required String label,
    required String cell,
    required int latitudeE6,
    required int longitudeE6,
  }) = _PilotAreaImpl;

  factory PilotArea.fromJson(Map<String, dynamic> jsonSerialization) {
    return PilotArea(
      id: jsonSerialization['id'] as int?,
      label: jsonSerialization['label'] as String,
      cell: jsonSerialization['cell'] as String,
      latitudeE6: jsonSerialization['latitudeE6'] as int,
      longitudeE6: jsonSerialization['longitudeE6'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String label;

  String cell;

  int latitudeE6;

  int longitudeE6;

  /// Returns a shallow copy of this [PilotArea]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PilotArea copyWith({
    int? id,
    String? label,
    String? cell,
    int? latitudeE6,
    int? longitudeE6,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PilotArea',
      if (id != null) 'id': id,
      'label': label,
      'cell': cell,
      'latitudeE6': latitudeE6,
      'longitudeE6': longitudeE6,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PilotArea',
      if (id != null) 'id': id,
      'label': label,
      'cell': cell,
      'latitudeE6': latitudeE6,
      'longitudeE6': longitudeE6,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PilotAreaImpl extends PilotArea {
  _PilotAreaImpl({
    int? id,
    required String label,
    required String cell,
    required int latitudeE6,
    required int longitudeE6,
  }) : super._(
         id: id,
         label: label,
         cell: cell,
         latitudeE6: latitudeE6,
         longitudeE6: longitudeE6,
       );

  /// Returns a shallow copy of this [PilotArea]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PilotArea copyWith({
    Object? id = _Undefined,
    String? label,
    String? cell,
    int? latitudeE6,
    int? longitudeE6,
  }) {
    return PilotArea(
      id: id is int? ? id : this.id,
      label: label ?? this.label,
      cell: cell ?? this.cell,
      latitudeE6: latitudeE6 ?? this.latitudeE6,
      longitudeE6: longitudeE6 ?? this.longitudeE6,
    );
  }
}
