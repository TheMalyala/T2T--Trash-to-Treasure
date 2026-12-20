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

abstract class Incident
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Incident._({
    this.id,
    required this.code,
    required this.cell,
    required this.area,
    required this.category,
    required this.state,
    required this.route,
    required this.evidence,
    required this.opened,
    required this.updated,
    required this.revision,
  });

  factory Incident({
    int? id,
    required String code,
    required String cell,
    required String area,
    required String category,
    required String state,
    required String route,
    required String evidence,
    required DateTime opened,
    required DateTime updated,
    required int revision,
  }) = _IncidentImpl;

  factory Incident.fromJson(Map<String, dynamic> jsonSerialization) {
    return Incident(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      cell: jsonSerialization['cell'] as String,
      area: jsonSerialization['area'] as String,
      category: jsonSerialization['category'] as String,
      state: jsonSerialization['state'] as String,
      route: jsonSerialization['route'] as String,
      evidence: jsonSerialization['evidence'] as String,
      opened: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['opened']),
      updated: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updated'],
      ),
      revision: jsonSerialization['revision'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  String cell;

  String area;

  String category;

  String state;

  String route;

  String evidence;

  DateTime opened;

  DateTime updated;

  int revision;

  /// Returns a shallow copy of this [Incident]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Incident copyWith({
    int? id,
    String? code,
    String? cell,
    String? area,
    String? category,
    String? state,
    String? route,
    String? evidence,
    DateTime? opened,
    DateTime? updated,
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Incident',
      if (id != null) 'id': id,
      'code': code,
      'cell': cell,
      'area': area,
      'category': category,
      'state': state,
      'route': route,
      'evidence': evidence,
      'opened': opened.toJson(),
      'updated': updated.toJson(),
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Incident',
      if (id != null) 'id': id,
      'code': code,
      'cell': cell,
      'area': area,
      'category': category,
      'state': state,
      'route': route,
      'evidence': evidence,
      'opened': opened.toJson(),
      'updated': updated.toJson(),
      'revision': revision,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IncidentImpl extends Incident {
  _IncidentImpl({
    int? id,
    required String code,
    required String cell,
    required String area,
    required String category,
    required String state,
    required String route,
    required String evidence,
    required DateTime opened,
    required DateTime updated,
    required int revision,
  }) : super._(
         id: id,
         code: code,
         cell: cell,
         area: area,
         category: category,
         state: state,
         route: route,
         evidence: evidence,
         opened: opened,
         updated: updated,
         revision: revision,
       );

  /// Returns a shallow copy of this [Incident]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Incident copyWith({
    Object? id = _Undefined,
    String? code,
    String? cell,
    String? area,
    String? category,
    String? state,
    String? route,
    String? evidence,
    DateTime? opened,
    DateTime? updated,
    int? revision,
  }) {
    return Incident(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      cell: cell ?? this.cell,
      area: area ?? this.area,
      category: category ?? this.category,
      state: state ?? this.state,
      route: route ?? this.route,
      evidence: evidence ?? this.evidence,
      opened: opened ?? this.opened,
      updated: updated ?? this.updated,
      revision: revision ?? this.revision,
    );
  }
}
