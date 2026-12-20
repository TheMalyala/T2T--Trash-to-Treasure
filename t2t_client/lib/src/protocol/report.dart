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

abstract class HotspotReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HotspotReport._({
    this.id,
    required this.code,
    required this.actor,
    required this.created,
  });

  factory HotspotReport({
    int? id,
    required String code,
    required String actor,
    required DateTime created,
  }) = _HotspotReportImpl;

  factory HotspotReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return HotspotReport(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      actor: jsonSerialization['actor'] as String,
      created: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['created'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  String actor;

  DateTime created;

  /// Returns a shallow copy of this [HotspotReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HotspotReport copyWith({
    int? id,
    String? code,
    String? actor,
    DateTime? created,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HotspotReport',
      if (id != null) 'id': id,
      'code': code,
      'actor': actor,
      'created': created.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HotspotReport',
      if (id != null) 'id': id,
      'code': code,
      'actor': actor,
      'created': created.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HotspotReportImpl extends HotspotReport {
  _HotspotReportImpl({
    int? id,
    required String code,
    required String actor,
    required DateTime created,
  }) : super._(id: id, code: code, actor: actor, created: created);

  /// Returns a shallow copy of this [HotspotReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HotspotReport copyWith({
    Object? id = _Undefined,
    String? code,
    String? actor,
    DateTime? created,
  }) {
    return HotspotReport(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      actor: actor ?? this.actor,
      created: created ?? this.created,
    );
  }
}
