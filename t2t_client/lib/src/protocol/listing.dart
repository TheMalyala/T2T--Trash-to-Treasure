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

abstract class Listing
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Listing._({
    this.id,
    required this.code,
    required this.owner,
    required this.direction,
    required this.form,
    required this.grams,
    int? held,
    int? committed,
    required this.grade,
    required this.area,
    required this.state,
    required this.reason,
    required this.policy,
    required this.validUntil,
    required this.revision,
  }) : held = held ?? 0,
       committed = committed ?? 0;

  factory Listing({
    int? id,
    required String code,
    required String owner,
    required String direction,
    required String form,
    required int grams,
    int? held,
    int? committed,
    required String grade,
    required String area,
    required String state,
    required String reason,
    required String policy,
    required DateTime validUntil,
    required int revision,
  }) = _ListingImpl;

  factory Listing.fromJson(Map<String, dynamic> jsonSerialization) {
    return Listing(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      owner: jsonSerialization['owner'] as String,
      direction: jsonSerialization['direction'] as String,
      form: jsonSerialization['form'] as String,
      grams: jsonSerialization['grams'] as int,
      held: jsonSerialization['held'] as int?,
      committed: jsonSerialization['committed'] as int?,
      grade: jsonSerialization['grade'] as String,
      area: jsonSerialization['area'] as String,
      state: jsonSerialization['state'] as String,
      reason: jsonSerialization['reason'] as String,
      policy: jsonSerialization['policy'] as String,
      validUntil: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['validUntil'],
      ),
      revision: jsonSerialization['revision'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  String owner;

  String direction;

  String form;

  int grams;

  int held;

  int committed;

  String grade;

  String area;

  String state;

  String reason;

  String policy;

  DateTime validUntil;

  int revision;

  /// Returns a shallow copy of this [Listing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Listing copyWith({
    int? id,
    String? code,
    String? owner,
    String? direction,
    String? form,
    int? grams,
    int? held,
    int? committed,
    String? grade,
    String? area,
    String? state,
    String? reason,
    String? policy,
    DateTime? validUntil,
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Listing',
      if (id != null) 'id': id,
      'code': code,
      'owner': owner,
      'direction': direction,
      'form': form,
      'grams': grams,
      'held': held,
      'committed': committed,
      'grade': grade,
      'area': area,
      'state': state,
      'reason': reason,
      'policy': policy,
      'validUntil': validUntil.toJson(),
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Listing',
      if (id != null) 'id': id,
      'code': code,
      'owner': owner,
      'direction': direction,
      'form': form,
      'grams': grams,
      'held': held,
      'committed': committed,
      'grade': grade,
      'area': area,
      'state': state,
      'reason': reason,
      'policy': policy,
      'validUntil': validUntil.toJson(),
      'revision': revision,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ListingImpl extends Listing {
  _ListingImpl({
    int? id,
    required String code,
    required String owner,
    required String direction,
    required String form,
    required int grams,
    int? held,
    int? committed,
    required String grade,
    required String area,
    required String state,
    required String reason,
    required String policy,
    required DateTime validUntil,
    required int revision,
  }) : super._(
         id: id,
         code: code,
         owner: owner,
         direction: direction,
         form: form,
         grams: grams,
         held: held,
         committed: committed,
         grade: grade,
         area: area,
         state: state,
         reason: reason,
         policy: policy,
         validUntil: validUntil,
         revision: revision,
       );

  /// Returns a shallow copy of this [Listing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Listing copyWith({
    Object? id = _Undefined,
    String? code,
    String? owner,
    String? direction,
    String? form,
    int? grams,
    int? held,
    int? committed,
    String? grade,
    String? area,
    String? state,
    String? reason,
    String? policy,
    DateTime? validUntil,
    int? revision,
  }) {
    return Listing(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      owner: owner ?? this.owner,
      direction: direction ?? this.direction,
      form: form ?? this.form,
      grams: grams ?? this.grams,
      held: held ?? this.held,
      committed: committed ?? this.committed,
      grade: grade ?? this.grade,
      area: area ?? this.area,
      state: state ?? this.state,
      reason: reason ?? this.reason,
      policy: policy ?? this.policy,
      validUntil: validUntil ?? this.validUntil,
      revision: revision ?? this.revision,
    );
  }
}
