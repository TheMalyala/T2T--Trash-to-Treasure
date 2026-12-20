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

abstract class Assessment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Assessment._({
    this.id,
    required this.lot,
    required this.supplier,
    required this.form,
    required this.spec,
    required this.revision,
    required this.declared,
    required this.assessed,
    this.receiver,
    required this.outcome,
    required this.rejected,
    required this.grams,
    required this.inspector,
    required this.procedure,
    required this.readings,
    required this.recorded,
  });

  factory Assessment({
    int? id,
    required String lot,
    required String supplier,
    required String form,
    required String spec,
    required int revision,
    required String declared,
    required String assessed,
    String? receiver,
    required String outcome,
    required int rejected,
    required int grams,
    required String inspector,
    required String procedure,
    required String readings,
    required DateTime recorded,
  }) = _AssessmentImpl;

  factory Assessment.fromJson(Map<String, dynamic> jsonSerialization) {
    return Assessment(
      id: jsonSerialization['id'] as int?,
      lot: jsonSerialization['lot'] as String,
      supplier: jsonSerialization['supplier'] as String,
      form: jsonSerialization['form'] as String,
      spec: jsonSerialization['spec'] as String,
      revision: jsonSerialization['revision'] as int,
      declared: jsonSerialization['declared'] as String,
      assessed: jsonSerialization['assessed'] as String,
      receiver: jsonSerialization['receiver'] as String?,
      outcome: jsonSerialization['outcome'] as String,
      rejected: jsonSerialization['rejected'] as int,
      grams: jsonSerialization['grams'] as int,
      inspector: jsonSerialization['inspector'] as String,
      procedure: jsonSerialization['procedure'] as String,
      readings: jsonSerialization['readings'] as String,
      recorded: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['recorded'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String lot;

  String supplier;

  String form;

  String spec;

  int revision;

  String declared;

  String assessed;

  String? receiver;

  String outcome;

  int rejected;

  int grams;

  String inspector;

  String procedure;

  String readings;

  DateTime recorded;

  /// Returns a shallow copy of this [Assessment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Assessment copyWith({
    int? id,
    String? lot,
    String? supplier,
    String? form,
    String? spec,
    int? revision,
    String? declared,
    String? assessed,
    String? receiver,
    String? outcome,
    int? rejected,
    int? grams,
    String? inspector,
    String? procedure,
    String? readings,
    DateTime? recorded,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Assessment',
      if (id != null) 'id': id,
      'lot': lot,
      'supplier': supplier,
      'form': form,
      'spec': spec,
      'revision': revision,
      'declared': declared,
      'assessed': assessed,
      if (receiver != null) 'receiver': receiver,
      'outcome': outcome,
      'rejected': rejected,
      'grams': grams,
      'inspector': inspector,
      'procedure': procedure,
      'readings': readings,
      'recorded': recorded.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Assessment',
      if (id != null) 'id': id,
      'lot': lot,
      'supplier': supplier,
      'form': form,
      'spec': spec,
      'revision': revision,
      'declared': declared,
      'assessed': assessed,
      if (receiver != null) 'receiver': receiver,
      'outcome': outcome,
      'rejected': rejected,
      'grams': grams,
      'inspector': inspector,
      'procedure': procedure,
      'readings': readings,
      'recorded': recorded.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssessmentImpl extends Assessment {
  _AssessmentImpl({
    int? id,
    required String lot,
    required String supplier,
    required String form,
    required String spec,
    required int revision,
    required String declared,
    required String assessed,
    String? receiver,
    required String outcome,
    required int rejected,
    required int grams,
    required String inspector,
    required String procedure,
    required String readings,
    required DateTime recorded,
  }) : super._(
         id: id,
         lot: lot,
         supplier: supplier,
         form: form,
         spec: spec,
         revision: revision,
         declared: declared,
         assessed: assessed,
         receiver: receiver,
         outcome: outcome,
         rejected: rejected,
         grams: grams,
         inspector: inspector,
         procedure: procedure,
         readings: readings,
         recorded: recorded,
       );

  /// Returns a shallow copy of this [Assessment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Assessment copyWith({
    Object? id = _Undefined,
    String? lot,
    String? supplier,
    String? form,
    String? spec,
    int? revision,
    String? declared,
    String? assessed,
    Object? receiver = _Undefined,
    String? outcome,
    int? rejected,
    int? grams,
    String? inspector,
    String? procedure,
    String? readings,
    DateTime? recorded,
  }) {
    return Assessment(
      id: id is int? ? id : this.id,
      lot: lot ?? this.lot,
      supplier: supplier ?? this.supplier,
      form: form ?? this.form,
      spec: spec ?? this.spec,
      revision: revision ?? this.revision,
      declared: declared ?? this.declared,
      assessed: assessed ?? this.assessed,
      receiver: receiver is String? ? receiver : this.receiver,
      outcome: outcome ?? this.outcome,
      rejected: rejected ?? this.rejected,
      grams: grams ?? this.grams,
      inspector: inspector ?? this.inspector,
      procedure: procedure ?? this.procedure,
      readings: readings ?? this.readings,
      recorded: recorded ?? this.recorded,
    );
  }
}
