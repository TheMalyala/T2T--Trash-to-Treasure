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

/// Uploaded or linked image associated with a material listing.
abstract class MaterialImage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MaterialImage._({
    this.id,
    required this.materialId,
    required this.imageUrl,
    this.storagePath,
    this.caption,
    bool? isPrimary,
    int? sortOrder,
    required this.createdAt,
  }) : isPrimary = isPrimary ?? false,
       sortOrder = sortOrder ?? 0;

  factory MaterialImage({
    int? id,
    required int materialId,
    required String imageUrl,
    String? storagePath,
    String? caption,
    bool? isPrimary,
    int? sortOrder,
    required DateTime createdAt,
  }) = _MaterialImageImpl;

  factory MaterialImage.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialImage(
      id: jsonSerialization['id'] as int?,
      materialId: jsonSerialization['materialId'] as int,
      imageUrl: jsonSerialization['imageUrl'] as String,
      storagePath: jsonSerialization['storagePath'] as String?,
      caption: jsonSerialization['caption'] as String?,
      isPrimary: jsonSerialization['isPrimary'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPrimary']),
      sortOrder: jsonSerialization['sortOrder'] as int?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int materialId;

  String imageUrl;

  String? storagePath;

  String? caption;

  bool isPrimary;

  int sortOrder;

  DateTime createdAt;

  /// Returns a shallow copy of this [MaterialImage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MaterialImage copyWith({
    int? id,
    int? materialId,
    String? imageUrl,
    String? storagePath,
    String? caption,
    bool? isPrimary,
    int? sortOrder,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialImage',
      if (id != null) 'id': id,
      'materialId': materialId,
      'imageUrl': imageUrl,
      if (storagePath != null) 'storagePath': storagePath,
      if (caption != null) 'caption': caption,
      'isPrimary': isPrimary,
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialImage',
      if (id != null) 'id': id,
      'materialId': materialId,
      'imageUrl': imageUrl,
      if (storagePath != null) 'storagePath': storagePath,
      if (caption != null) 'caption': caption,
      'isPrimary': isPrimary,
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialImageImpl extends MaterialImage {
  _MaterialImageImpl({
    int? id,
    required int materialId,
    required String imageUrl,
    String? storagePath,
    String? caption,
    bool? isPrimary,
    int? sortOrder,
    required DateTime createdAt,
  }) : super._(
         id: id,
         materialId: materialId,
         imageUrl: imageUrl,
         storagePath: storagePath,
         caption: caption,
         isPrimary: isPrimary,
         sortOrder: sortOrder,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [MaterialImage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MaterialImage copyWith({
    Object? id = _Undefined,
    int? materialId,
    String? imageUrl,
    Object? storagePath = _Undefined,
    Object? caption = _Undefined,
    bool? isPrimary,
    int? sortOrder,
    DateTime? createdAt,
  }) {
    return MaterialImage(
      id: id is int? ? id : this.id,
      materialId: materialId ?? this.materialId,
      imageUrl: imageUrl ?? this.imageUrl,
      storagePath: storagePath is String? ? storagePath : this.storagePath,
      caption: caption is String? ? caption : this.caption,
      isPrimary: isPrimary ?? this.isPrimary,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
