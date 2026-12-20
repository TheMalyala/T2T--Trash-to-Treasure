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

abstract class ExchangeEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExchangeEvent._({
    this.id,
    required this.eventKey,
    required this.memberId,
    required this.action,
    required this.createdAt,
    required this.data,
  });

  factory ExchangeEvent({
    int? id,
    required String eventKey,
    required int memberId,
    required String action,
    required DateTime createdAt,
    required String data,
  }) = _ExchangeEventImpl;

  factory ExchangeEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExchangeEvent(
      id: jsonSerialization['id'] as int?,
      eventKey: jsonSerialization['eventKey'] as String,
      memberId: jsonSerialization['memberId'] as int,
      action: jsonSerialization['action'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      data: jsonSerialization['data'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String eventKey;

  int memberId;

  String action;

  DateTime createdAt;

  String data;

  /// Returns a shallow copy of this [ExchangeEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExchangeEvent copyWith({
    int? id,
    String? eventKey,
    int? memberId,
    String? action,
    DateTime? createdAt,
    String? data,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExchangeEvent',
      if (id != null) 'id': id,
      'eventKey': eventKey,
      'memberId': memberId,
      'action': action,
      'createdAt': createdAt.toJson(),
      'data': data,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExchangeEvent',
      if (id != null) 'id': id,
      'eventKey': eventKey,
      'memberId': memberId,
      'action': action,
      'createdAt': createdAt.toJson(),
      'data': data,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExchangeEventImpl extends ExchangeEvent {
  _ExchangeEventImpl({
    int? id,
    required String eventKey,
    required int memberId,
    required String action,
    required DateTime createdAt,
    required String data,
  }) : super._(
         id: id,
         eventKey: eventKey,
         memberId: memberId,
         action: action,
         createdAt: createdAt,
         data: data,
       );

  /// Returns a shallow copy of this [ExchangeEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExchangeEvent copyWith({
    Object? id = _Undefined,
    String? eventKey,
    int? memberId,
    String? action,
    DateTime? createdAt,
    String? data,
  }) {
    return ExchangeEvent(
      id: id is int? ? id : this.id,
      eventKey: eventKey ?? this.eventKey,
      memberId: memberId ?? this.memberId,
      action: action ?? this.action,
      createdAt: createdAt ?? this.createdAt,
      data: data ?? this.data,
    );
  }
}
