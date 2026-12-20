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

abstract class Receipt
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Receipt._({
    this.id,
    required this.scope,
    required this.requestKey,
    required this.fingerprint,
    required this.response,
    required this.createdAt,
  });

  factory Receipt({
    int? id,
    required String scope,
    required String requestKey,
    required String fingerprint,
    required String response,
    required DateTime createdAt,
  }) = _ReceiptImpl;

  factory Receipt.fromJson(Map<String, dynamic> jsonSerialization) {
    return Receipt(
      id: jsonSerialization['id'] as int?,
      scope: jsonSerialization['scope'] as String,
      requestKey: jsonSerialization['requestKey'] as String,
      fingerprint: jsonSerialization['fingerprint'] as String,
      response: jsonSerialization['response'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String scope;

  String requestKey;

  String fingerprint;

  String response;

  DateTime createdAt;

  /// Returns a shallow copy of this [Receipt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Receipt copyWith({
    int? id,
    String? scope,
    String? requestKey,
    String? fingerprint,
    String? response,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Receipt',
      if (id != null) 'id': id,
      'scope': scope,
      'requestKey': requestKey,
      'fingerprint': fingerprint,
      'response': response,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Receipt',
      if (id != null) 'id': id,
      'scope': scope,
      'requestKey': requestKey,
      'fingerprint': fingerprint,
      'response': response,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReceiptImpl extends Receipt {
  _ReceiptImpl({
    int? id,
    required String scope,
    required String requestKey,
    required String fingerprint,
    required String response,
    required DateTime createdAt,
  }) : super._(
         id: id,
         scope: scope,
         requestKey: requestKey,
         fingerprint: fingerprint,
         response: response,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Receipt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Receipt copyWith({
    Object? id = _Undefined,
    String? scope,
    String? requestKey,
    String? fingerprint,
    String? response,
    DateTime? createdAt,
  }) {
    return Receipt(
      id: id is int? ? id : this.id,
      scope: scope ?? this.scope,
      requestKey: requestKey ?? this.requestKey,
      fingerprint: fingerprint ?? this.fingerprint,
      response: response ?? this.response,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
