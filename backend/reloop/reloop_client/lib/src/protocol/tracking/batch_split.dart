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

/// Split event dividing a parent material batch into child sub-batches.
abstract class BatchSplit
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BatchSplit._({
    this.id,
    required this.parentBatchId,
    required this.childBatchId,
    required this.splitWeightKg,
    required this.reason,
    required this.performedByUserId,
    required this.createdAt,
  });

  factory BatchSplit({
    int? id,
    required int parentBatchId,
    required int childBatchId,
    required double splitWeightKg,
    required String reason,
    required int performedByUserId,
    required DateTime createdAt,
  }) = _BatchSplitImpl;

  factory BatchSplit.fromJson(Map<String, dynamic> jsonSerialization) {
    return BatchSplit(
      id: jsonSerialization['id'] as int?,
      parentBatchId: jsonSerialization['parentBatchId'] as int,
      childBatchId: jsonSerialization['childBatchId'] as int,
      splitWeightKg: (jsonSerialization['splitWeightKg'] as num).toDouble(),
      reason: jsonSerialization['reason'] as String,
      performedByUserId: jsonSerialization['performedByUserId'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int parentBatchId;

  int childBatchId;

  double splitWeightKg;

  String reason;

  int performedByUserId;

  DateTime createdAt;

  /// Returns a shallow copy of this [BatchSplit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BatchSplit copyWith({
    int? id,
    int? parentBatchId,
    int? childBatchId,
    double? splitWeightKg,
    String? reason,
    int? performedByUserId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BatchSplit',
      if (id != null) 'id': id,
      'parentBatchId': parentBatchId,
      'childBatchId': childBatchId,
      'splitWeightKg': splitWeightKg,
      'reason': reason,
      'performedByUserId': performedByUserId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BatchSplit',
      if (id != null) 'id': id,
      'parentBatchId': parentBatchId,
      'childBatchId': childBatchId,
      'splitWeightKg': splitWeightKg,
      'reason': reason,
      'performedByUserId': performedByUserId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BatchSplitImpl extends BatchSplit {
  _BatchSplitImpl({
    int? id,
    required int parentBatchId,
    required int childBatchId,
    required double splitWeightKg,
    required String reason,
    required int performedByUserId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         parentBatchId: parentBatchId,
         childBatchId: childBatchId,
         splitWeightKg: splitWeightKg,
         reason: reason,
         performedByUserId: performedByUserId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [BatchSplit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BatchSplit copyWith({
    Object? id = _Undefined,
    int? parentBatchId,
    int? childBatchId,
    double? splitWeightKg,
    String? reason,
    int? performedByUserId,
    DateTime? createdAt,
  }) {
    return BatchSplit(
      id: id is int? ? id : this.id,
      parentBatchId: parentBatchId ?? this.parentBatchId,
      childBatchId: childBatchId ?? this.childBatchId,
      splitWeightKg: splitWeightKg ?? this.splitWeightKg,
      reason: reason ?? this.reason,
      performedByUserId: performedByUserId ?? this.performedByUserId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
