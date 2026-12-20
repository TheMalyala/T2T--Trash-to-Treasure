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

abstract class Outbox
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Outbox._({this.id, required this.eventKey, this.sentAt, int? revision})
    : revision = revision ?? 1;

  factory Outbox({
    int? id,
    required String eventKey,
    DateTime? sentAt,
    int? revision,
  }) = _OutboxImpl;

  factory Outbox.fromJson(Map<String, dynamic> jsonSerialization) {
    return Outbox(
      id: jsonSerialization['id'] as int?,
      eventKey: jsonSerialization['eventKey'] as String,
      sentAt: jsonSerialization['sentAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['sentAt']),
      revision: jsonSerialization['revision'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String eventKey;

  DateTime? sentAt;

  int revision;

  /// Returns a shallow copy of this [Outbox]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Outbox copyWith({
    int? id,
    String? eventKey,
    DateTime? sentAt = const _isc.$UndefinedDateTime(),
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Outbox',
      if (id != null) 'id': id,
      'eventKey': eventKey,
      if (sentAt != null) 'sentAt': sentAt?.toJson(),
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Outbox',
      if (id != null) 'id': id,
      'eventKey': eventKey,
      if (sentAt != null) 'sentAt': sentAt?.toJson(),
      'revision': revision,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OutboxImpl extends Outbox {
  _OutboxImpl({
    int? id,
    required String eventKey,
    DateTime? sentAt,
    int? revision,
  }) : super._(id: id, eventKey: eventKey, sentAt: sentAt, revision: revision);

  /// Returns a shallow copy of this [Outbox]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Outbox copyWith({
    Object? id = _Undefined,
    String? eventKey,
    DateTime? sentAt = const _isc.$UndefinedDateTime(),
    int? revision,
  }) {
    return Outbox(
      id: id is int? ? id : this.id,
      eventKey: eventKey ?? this.eventKey,
      sentAt: sentAt is _isc.UndefinedSentinel ? this.sentAt : sentAt,
      revision: revision ?? this.revision,
    );
  }
}
