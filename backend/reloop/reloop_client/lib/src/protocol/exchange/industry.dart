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

/// Industrial sector definition for cross-industry resource exchange.
abstract class Industry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Industry._({
    this.id,
    required this.code,
    required this.name,
    required this.description,
    required this.typicalOutputsJson,
    required this.typicalInputsJson,
    required this.createdAt,
  });

  factory Industry({
    int? id,
    required String code,
    required String name,
    required String description,
    required String typicalOutputsJson,
    required String typicalInputsJson,
    required DateTime createdAt,
  }) = _IndustryImpl;

  factory Industry.fromJson(Map<String, dynamic> jsonSerialization) {
    return Industry(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      typicalOutputsJson: jsonSerialization['typicalOutputsJson'] as String,
      typicalInputsJson: jsonSerialization['typicalInputsJson'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  String name;

  String description;

  String typicalOutputsJson;

  String typicalInputsJson;

  DateTime createdAt;

  /// Returns a shallow copy of this [Industry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Industry copyWith({
    int? id,
    String? code,
    String? name,
    String? description,
    String? typicalOutputsJson,
    String? typicalInputsJson,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Industry',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'description': description,
      'typicalOutputsJson': typicalOutputsJson,
      'typicalInputsJson': typicalInputsJson,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Industry',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'description': description,
      'typicalOutputsJson': typicalOutputsJson,
      'typicalInputsJson': typicalInputsJson,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IndustryImpl extends Industry {
  _IndustryImpl({
    int? id,
    required String code,
    required String name,
    required String description,
    required String typicalOutputsJson,
    required String typicalInputsJson,
    required DateTime createdAt,
  }) : super._(
         id: id,
         code: code,
         name: name,
         description: description,
         typicalOutputsJson: typicalOutputsJson,
         typicalInputsJson: typicalInputsJson,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Industry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Industry copyWith({
    Object? id = _Undefined,
    String? code,
    String? name,
    String? description,
    String? typicalOutputsJson,
    String? typicalInputsJson,
    DateTime? createdAt,
  }) {
    return Industry(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      description: description ?? this.description,
      typicalOutputsJson: typicalOutputsJson ?? this.typicalOutputsJson,
      typicalInputsJson: typicalInputsJson ?? this.typicalInputsJson,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
