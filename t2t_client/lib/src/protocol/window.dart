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

abstract class BidWindow
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BidWindow._({
    this.id,
    required this.code,
    required this.owner,
    required this.demand,
    required this.reserve,
    required this.minimum,
    required this.grade,
    required this.opens,
    required this.closes,
    required this.revision,
  });

  factory BidWindow({
    int? id,
    required String code,
    required String owner,
    required String demand,
    required int reserve,
    required int minimum,
    required String grade,
    required DateTime opens,
    required DateTime closes,
    required int revision,
  }) = _BidWindowImpl;

  factory BidWindow.fromJson(Map<String, dynamic> jsonSerialization) {
    return BidWindow(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      owner: jsonSerialization['owner'] as String,
      demand: jsonSerialization['demand'] as String,
      reserve: jsonSerialization['reserve'] as int,
      minimum: jsonSerialization['minimum'] as int,
      grade: jsonSerialization['grade'] as String,
      opens: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['opens']),
      closes: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['closes']),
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

  int reserve;

  int minimum;

  String grade;

  DateTime opens;

  DateTime closes;

  int revision;

  /// Returns a shallow copy of this [BidWindow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BidWindow copyWith({
    int? id,
    String? code,
    String? owner,
    String? demand,
    int? reserve,
    int? minimum,
    String? grade,
    DateTime? opens,
    DateTime? closes,
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BidWindow',
      if (id != null) 'id': id,
      'code': code,
      'owner': owner,
      'demand': demand,
      'reserve': reserve,
      'minimum': minimum,
      'grade': grade,
      'opens': opens.toJson(),
      'closes': closes.toJson(),
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BidWindow',
      if (id != null) 'id': id,
      'code': code,
      'owner': owner,
      'demand': demand,
      'reserve': reserve,
      'minimum': minimum,
      'grade': grade,
      'opens': opens.toJson(),
      'closes': closes.toJson(),
      'revision': revision,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BidWindowImpl extends BidWindow {
  _BidWindowImpl({
    int? id,
    required String code,
    required String owner,
    required String demand,
    required int reserve,
    required int minimum,
    required String grade,
    required DateTime opens,
    required DateTime closes,
    required int revision,
  }) : super._(
         id: id,
         code: code,
         owner: owner,
         demand: demand,
         reserve: reserve,
         minimum: minimum,
         grade: grade,
         opens: opens,
         closes: closes,
         revision: revision,
       );

  /// Returns a shallow copy of this [BidWindow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BidWindow copyWith({
    Object? id = _Undefined,
    String? code,
    String? owner,
    String? demand,
    int? reserve,
    int? minimum,
    String? grade,
    DateTime? opens,
    DateTime? closes,
    int? revision,
  }) {
    return BidWindow(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      owner: owner ?? this.owner,
      demand: demand ?? this.demand,
      reserve: reserve ?? this.reserve,
      minimum: minimum ?? this.minimum,
      grade: grade ?? this.grade,
      opens: opens ?? this.opens,
      closes: closes ?? this.closes,
      revision: revision ?? this.revision,
    );
  }
}
