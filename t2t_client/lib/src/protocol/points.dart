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

abstract class PointsEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PointsEntry._({
    this.id,
    required this.person,
    required this.delta,
    required this.rule,
    required this.source,
    required this.cell,
    required this.state,
    this.reversal,
    required this.created,
  });

  factory PointsEntry({
    int? id,
    required String person,
    required int delta,
    required String rule,
    required String source,
    required String cell,
    required String state,
    String? reversal,
    required DateTime created,
  }) = _PointsEntryImpl;

  factory PointsEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return PointsEntry(
      id: jsonSerialization['id'] as int?,
      person: jsonSerialization['person'] as String,
      delta: jsonSerialization['delta'] as int,
      rule: jsonSerialization['rule'] as String,
      source: jsonSerialization['source'] as String,
      cell: jsonSerialization['cell'] as String,
      state: jsonSerialization['state'] as String,
      reversal: jsonSerialization['reversal'] as String?,
      created: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['created'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String person;

  int delta;

  String rule;

  String source;

  String cell;

  String state;

  String? reversal;

  DateTime created;

  /// Returns a shallow copy of this [PointsEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PointsEntry copyWith({
    int? id,
    String? person,
    int? delta,
    String? rule,
    String? source,
    String? cell,
    String? state,
    String? reversal,
    DateTime? created,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PointsEntry',
      if (id != null) 'id': id,
      'person': person,
      'delta': delta,
      'rule': rule,
      'source': source,
      'cell': cell,
      'state': state,
      if (reversal != null) 'reversal': reversal,
      'created': created.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PointsEntry',
      if (id != null) 'id': id,
      'person': person,
      'delta': delta,
      'rule': rule,
      'source': source,
      'cell': cell,
      'state': state,
      if (reversal != null) 'reversal': reversal,
      'created': created.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PointsEntryImpl extends PointsEntry {
  _PointsEntryImpl({
    int? id,
    required String person,
    required int delta,
    required String rule,
    required String source,
    required String cell,
    required String state,
    String? reversal,
    required DateTime created,
  }) : super._(
         id: id,
         person: person,
         delta: delta,
         rule: rule,
         source: source,
         cell: cell,
         state: state,
         reversal: reversal,
         created: created,
       );

  /// Returns a shallow copy of this [PointsEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PointsEntry copyWith({
    Object? id = _Undefined,
    String? person,
    int? delta,
    String? rule,
    String? source,
    String? cell,
    String? state,
    Object? reversal = _Undefined,
    DateTime? created,
  }) {
    return PointsEntry(
      id: id is int? ? id : this.id,
      person: person ?? this.person,
      delta: delta ?? this.delta,
      rule: rule ?? this.rule,
      source: source ?? this.source,
      cell: cell ?? this.cell,
      state: state ?? this.state,
      reversal: reversal is String? ? reversal : this.reversal,
      created: created ?? this.created,
    );
  }
}
