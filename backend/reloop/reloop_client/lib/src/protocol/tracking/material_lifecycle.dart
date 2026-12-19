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

/// Lifecycle stage record tracking a batch from source to remanufacture.
abstract class MaterialLifecycle
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MaterialLifecycle._({
    this.id,
    required this.qrTrackingId,
    required this.stepNumber,
    required this.stageKey,
    required this.title,
    required this.location,
    required this.timestampLabel,
    required this.note,
    bool? isCompleted,
    this.updatedByUserId,
    this.completedAt,
    required this.createdAt,
  }) : isCompleted = isCompleted ?? false;

  factory MaterialLifecycle({
    int? id,
    required int qrTrackingId,
    required int stepNumber,
    required String stageKey,
    required String title,
    required String location,
    required String timestampLabel,
    required String note,
    bool? isCompleted,
    int? updatedByUserId,
    DateTime? completedAt,
    required DateTime createdAt,
  }) = _MaterialLifecycleImpl;

  factory MaterialLifecycle.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialLifecycle(
      id: jsonSerialization['id'] as int?,
      qrTrackingId: jsonSerialization['qrTrackingId'] as int,
      stepNumber: jsonSerialization['stepNumber'] as int,
      stageKey: jsonSerialization['stageKey'] as String,
      title: jsonSerialization['title'] as String,
      location: jsonSerialization['location'] as String,
      timestampLabel: jsonSerialization['timestampLabel'] as String,
      note: jsonSerialization['note'] as String,
      isCompleted: jsonSerialization['isCompleted'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isCompleted']),
      updatedByUserId: jsonSerialization['updatedByUserId'] as int?,
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int qrTrackingId;

  int stepNumber;

  String stageKey;

  String title;

  String location;

  String timestampLabel;

  String note;

  bool isCompleted;

  int? updatedByUserId;

  DateTime? completedAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [MaterialLifecycle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MaterialLifecycle copyWith({
    int? id,
    int? qrTrackingId,
    int? stepNumber,
    String? stageKey,
    String? title,
    String? location,
    String? timestampLabel,
    String? note,
    bool? isCompleted,
    int? updatedByUserId,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialLifecycle',
      if (id != null) 'id': id,
      'qrTrackingId': qrTrackingId,
      'stepNumber': stepNumber,
      'stageKey': stageKey,
      'title': title,
      'location': location,
      'timestampLabel': timestampLabel,
      'note': note,
      'isCompleted': isCompleted,
      if (updatedByUserId != null) 'updatedByUserId': updatedByUserId,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialLifecycle',
      if (id != null) 'id': id,
      'qrTrackingId': qrTrackingId,
      'stepNumber': stepNumber,
      'stageKey': stageKey,
      'title': title,
      'location': location,
      'timestampLabel': timestampLabel,
      'note': note,
      'isCompleted': isCompleted,
      if (updatedByUserId != null) 'updatedByUserId': updatedByUserId,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialLifecycleImpl extends MaterialLifecycle {
  _MaterialLifecycleImpl({
    int? id,
    required int qrTrackingId,
    required int stepNumber,
    required String stageKey,
    required String title,
    required String location,
    required String timestampLabel,
    required String note,
    bool? isCompleted,
    int? updatedByUserId,
    DateTime? completedAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         qrTrackingId: qrTrackingId,
         stepNumber: stepNumber,
         stageKey: stageKey,
         title: title,
         location: location,
         timestampLabel: timestampLabel,
         note: note,
         isCompleted: isCompleted,
         updatedByUserId: updatedByUserId,
         completedAt: completedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [MaterialLifecycle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MaterialLifecycle copyWith({
    Object? id = _Undefined,
    int? qrTrackingId,
    int? stepNumber,
    String? stageKey,
    String? title,
    String? location,
    String? timestampLabel,
    String? note,
    bool? isCompleted,
    Object? updatedByUserId = _Undefined,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return MaterialLifecycle(
      id: id is int? ? id : this.id,
      qrTrackingId: qrTrackingId ?? this.qrTrackingId,
      stepNumber: stepNumber ?? this.stepNumber,
      stageKey: stageKey ?? this.stageKey,
      title: title ?? this.title,
      location: location ?? this.location,
      timestampLabel: timestampLabel ?? this.timestampLabel,
      note: note ?? this.note,
      isCompleted: isCompleted ?? this.isCompleted,
      updatedByUserId: updatedByUserId is int?
          ? updatedByUserId
          : this.updatedByUserId,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
