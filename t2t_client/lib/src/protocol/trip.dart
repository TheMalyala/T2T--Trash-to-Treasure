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

abstract class Trip
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Trip._({
    this.id,
    required this.plan,
    required this.revision,
    required this.state,
    required this.buyer,
    required this.driver,
    required this.receiver,
    required this.challenge,
    required this.expires,
    required this.evidence,
  });

  factory Trip({
    int? id,
    required String plan,
    required int revision,
    required String state,
    required String buyer,
    required String driver,
    required String receiver,
    required String challenge,
    required DateTime expires,
    required String evidence,
  }) = _TripImpl;

  factory Trip.fromJson(Map<String, dynamic> jsonSerialization) {
    return Trip(
      id: jsonSerialization['id'] as int?,
      plan: jsonSerialization['plan'] as String,
      revision: jsonSerialization['revision'] as int,
      state: jsonSerialization['state'] as String,
      buyer: jsonSerialization['buyer'] as String,
      driver: jsonSerialization['driver'] as String,
      receiver: jsonSerialization['receiver'] as String,
      challenge: jsonSerialization['challenge'] as String,
      expires: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expires'],
      ),
      evidence: jsonSerialization['evidence'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String plan;

  int revision;

  String state;

  String buyer;

  String driver;

  String receiver;

  String challenge;

  DateTime expires;

  String evidence;

  /// Returns a shallow copy of this [Trip]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Trip copyWith({
    int? id,
    String? plan,
    int? revision,
    String? state,
    String? buyer,
    String? driver,
    String? receiver,
    String? challenge,
    DateTime? expires,
    String? evidence,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Trip',
      if (id != null) 'id': id,
      'plan': plan,
      'revision': revision,
      'state': state,
      'buyer': buyer,
      'driver': driver,
      'receiver': receiver,
      'challenge': challenge,
      'expires': expires.toJson(),
      'evidence': evidence,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Trip',
      if (id != null) 'id': id,
      'plan': plan,
      'revision': revision,
      'state': state,
      'buyer': buyer,
      'driver': driver,
      'receiver': receiver,
      'challenge': challenge,
      'expires': expires.toJson(),
      'evidence': evidence,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TripImpl extends Trip {
  _TripImpl({
    int? id,
    required String plan,
    required int revision,
    required String state,
    required String buyer,
    required String driver,
    required String receiver,
    required String challenge,
    required DateTime expires,
    required String evidence,
  }) : super._(
         id: id,
         plan: plan,
         revision: revision,
         state: state,
         buyer: buyer,
         driver: driver,
         receiver: receiver,
         challenge: challenge,
         expires: expires,
         evidence: evidence,
       );

  /// Returns a shallow copy of this [Trip]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Trip copyWith({
    Object? id = _Undefined,
    String? plan,
    int? revision,
    String? state,
    String? buyer,
    String? driver,
    String? receiver,
    String? challenge,
    DateTime? expires,
    String? evidence,
  }) {
    return Trip(
      id: id is int? ? id : this.id,
      plan: plan ?? this.plan,
      revision: revision ?? this.revision,
      state: state ?? this.state,
      buyer: buyer ?? this.buyer,
      driver: driver ?? this.driver,
      receiver: receiver ?? this.receiver,
      challenge: challenge ?? this.challenge,
      expires: expires ?? this.expires,
      evidence: evidence ?? this.evidence,
    );
  }
}
