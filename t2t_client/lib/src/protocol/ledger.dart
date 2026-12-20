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

abstract class LedgerEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LedgerEntry._({
    this.id,
    required this.plan,
    required this.lot,
    required this.account,
    required this.unit,
    required this.amount,
    required this.source,
    required this.actor,
    required this.createdAt,
  });

  factory LedgerEntry({
    int? id,
    required String plan,
    required String lot,
    required String account,
    required String unit,
    required int amount,
    required String source,
    required String actor,
    required DateTime createdAt,
  }) = _LedgerEntryImpl;

  factory LedgerEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return LedgerEntry(
      id: jsonSerialization['id'] as int?,
      plan: jsonSerialization['plan'] as String,
      lot: jsonSerialization['lot'] as String,
      account: jsonSerialization['account'] as String,
      unit: jsonSerialization['unit'] as String,
      amount: jsonSerialization['amount'] as int,
      source: jsonSerialization['source'] as String,
      actor: jsonSerialization['actor'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String plan;

  String lot;

  String account;

  String unit;

  int amount;

  String source;

  String actor;

  DateTime createdAt;

  /// Returns a shallow copy of this [LedgerEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LedgerEntry copyWith({
    int? id,
    String? plan,
    String? lot,
    String? account,
    String? unit,
    int? amount,
    String? source,
    String? actor,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LedgerEntry',
      if (id != null) 'id': id,
      'plan': plan,
      'lot': lot,
      'account': account,
      'unit': unit,
      'amount': amount,
      'source': source,
      'actor': actor,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LedgerEntry',
      if (id != null) 'id': id,
      'plan': plan,
      'lot': lot,
      'account': account,
      'unit': unit,
      'amount': amount,
      'source': source,
      'actor': actor,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LedgerEntryImpl extends LedgerEntry {
  _LedgerEntryImpl({
    int? id,
    required String plan,
    required String lot,
    required String account,
    required String unit,
    required int amount,
    required String source,
    required String actor,
    required DateTime createdAt,
  }) : super._(
         id: id,
         plan: plan,
         lot: lot,
         account: account,
         unit: unit,
         amount: amount,
         source: source,
         actor: actor,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [LedgerEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LedgerEntry copyWith({
    Object? id = _Undefined,
    String? plan,
    String? lot,
    String? account,
    String? unit,
    int? amount,
    String? source,
    String? actor,
    DateTime? createdAt,
  }) {
    return LedgerEntry(
      id: id is int? ? id : this.id,
      plan: plan ?? this.plan,
      lot: lot ?? this.lot,
      account: account ?? this.account,
      unit: unit ?? this.unit,
      amount: amount ?? this.amount,
      source: source ?? this.source,
      actor: actor ?? this.actor,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
