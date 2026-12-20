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

abstract class CommercialRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CommercialRecord._({
    this.id,
    required this.category,
    required this.reference,
    required this.actor,
    required this.revision,
    required this.payload,
    required this.createdAt,
  });

  factory CommercialRecord({
    int? id,
    required String category,
    required String reference,
    required String actor,
    required int revision,
    required String payload,
    required DateTime createdAt,
  }) = _CommercialRecordImpl;

  factory CommercialRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommercialRecord(
      id: jsonSerialization['id'] as int?,
      category: jsonSerialization['category'] as String,
      reference: jsonSerialization['reference'] as String,
      actor: jsonSerialization['actor'] as String,
      revision: jsonSerialization['revision'] as int,
      payload: jsonSerialization['payload'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String category;

  String reference;

  String actor;

  int revision;

  String payload;

  DateTime createdAt;

  /// Returns a shallow copy of this [CommercialRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CommercialRecord copyWith({
    int? id,
    String? category,
    String? reference,
    String? actor,
    int? revision,
    String? payload,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommercialRecord',
      if (id != null) 'id': id,
      'category': category,
      'reference': reference,
      'actor': actor,
      'revision': revision,
      'payload': payload,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommercialRecord',
      if (id != null) 'id': id,
      'category': category,
      'reference': reference,
      'actor': actor,
      'revision': revision,
      'payload': payload,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommercialRecordImpl extends CommercialRecord {
  _CommercialRecordImpl({
    int? id,
    required String category,
    required String reference,
    required String actor,
    required int revision,
    required String payload,
    required DateTime createdAt,
  }) : super._(
         id: id,
         category: category,
         reference: reference,
         actor: actor,
         revision: revision,
         payload: payload,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CommercialRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CommercialRecord copyWith({
    Object? id = _Undefined,
    String? category,
    String? reference,
    String? actor,
    int? revision,
    String? payload,
    DateTime? createdAt,
  }) {
    return CommercialRecord(
      id: id is int? ? id : this.id,
      category: category ?? this.category,
      reference: reference ?? this.reference,
      actor: actor ?? this.actor,
      revision: revision ?? this.revision,
      payload: payload ?? this.payload,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
