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

/// In-app user notification record.
abstract class NotificationRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NotificationRecord._({
    this.id,
    required this.userId,
    required this.title,
    required this.message,
    String? category,
    this.referenceType,
    this.referenceId,
    bool? isRead,
    required this.createdAt,
  }) : category = category ?? 'general',
       isRead = isRead ?? false;

  factory NotificationRecord({
    int? id,
    required int userId,
    required String title,
    required String message,
    String? category,
    String? referenceType,
    int? referenceId,
    bool? isRead,
    required DateTime createdAt,
  }) = _NotificationRecordImpl;

  factory NotificationRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return NotificationRecord(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      title: jsonSerialization['title'] as String,
      message: jsonSerialization['message'] as String,
      category: jsonSerialization['category'] as String?,
      referenceType: jsonSerialization['referenceType'] as String?,
      referenceId: jsonSerialization['referenceId'] as int?,
      isRead: jsonSerialization['isRead'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isRead']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  String title;

  String message;

  String category;

  String? referenceType;

  int? referenceId;

  bool isRead;

  DateTime createdAt;

  /// Returns a shallow copy of this [NotificationRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NotificationRecord copyWith({
    int? id,
    int? userId,
    String? title,
    String? message,
    String? category,
    String? referenceType,
    int? referenceId,
    bool? isRead,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationRecord',
      if (id != null) 'id': id,
      'userId': userId,
      'title': title,
      'message': message,
      'category': category,
      if (referenceType != null) 'referenceType': referenceType,
      if (referenceId != null) 'referenceId': referenceId,
      'isRead': isRead,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationRecord',
      if (id != null) 'id': id,
      'userId': userId,
      'title': title,
      'message': message,
      'category': category,
      if (referenceType != null) 'referenceType': referenceType,
      if (referenceId != null) 'referenceId': referenceId,
      'isRead': isRead,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NotificationRecordImpl extends NotificationRecord {
  _NotificationRecordImpl({
    int? id,
    required int userId,
    required String title,
    required String message,
    String? category,
    String? referenceType,
    int? referenceId,
    bool? isRead,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         title: title,
         message: message,
         category: category,
         referenceType: referenceType,
         referenceId: referenceId,
         isRead: isRead,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [NotificationRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NotificationRecord copyWith({
    Object? id = _Undefined,
    int? userId,
    String? title,
    String? message,
    String? category,
    Object? referenceType = _Undefined,
    Object? referenceId = _Undefined,
    bool? isRead,
    DateTime? createdAt,
  }) {
    return NotificationRecord(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      message: message ?? this.message,
      category: category ?? this.category,
      referenceType: referenceType is String?
          ? referenceType
          : this.referenceType,
      referenceId: referenceId is int? ? referenceId : this.referenceId,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
