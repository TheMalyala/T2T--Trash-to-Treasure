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

/// Circular economy material category catalog.
abstract class MaterialCategory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MaterialCategory._({
    this.id,
    required this.slug,
    required this.label,
    required this.shortLabel,
    required this.colorHex,
    required this.avgRatePerKg,
    required this.co2Factor,
    bool? isRestricted,
    bool? requiresEprLicense,
    this.description,
    required this.createdAt,
  }) : isRestricted = isRestricted ?? false,
       requiresEprLicense = requiresEprLicense ?? false;

  factory MaterialCategory({
    int? id,
    required String slug,
    required String label,
    required String shortLabel,
    required String colorHex,
    required double avgRatePerKg,
    required double co2Factor,
    bool? isRestricted,
    bool? requiresEprLicense,
    String? description,
    required DateTime createdAt,
  }) = _MaterialCategoryImpl;

  factory MaterialCategory.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialCategory(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      label: jsonSerialization['label'] as String,
      shortLabel: jsonSerialization['shortLabel'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      avgRatePerKg: (jsonSerialization['avgRatePerKg'] as num).toDouble(),
      co2Factor: (jsonSerialization['co2Factor'] as num).toDouble(),
      isRestricted: jsonSerialization['isRestricted'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isRestricted']),
      requiresEprLicense: jsonSerialization['requiresEprLicense'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['requiresEprLicense'],
            ),
      description: jsonSerialization['description'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String slug;

  String label;

  String shortLabel;

  String colorHex;

  double avgRatePerKg;

  double co2Factor;

  bool isRestricted;

  bool requiresEprLicense;

  String? description;

  DateTime createdAt;

  /// Returns a shallow copy of this [MaterialCategory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MaterialCategory copyWith({
    int? id,
    String? slug,
    String? label,
    String? shortLabel,
    String? colorHex,
    double? avgRatePerKg,
    double? co2Factor,
    bool? isRestricted,
    bool? requiresEprLicense,
    String? description,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialCategory',
      if (id != null) 'id': id,
      'slug': slug,
      'label': label,
      'shortLabel': shortLabel,
      'colorHex': colorHex,
      'avgRatePerKg': avgRatePerKg,
      'co2Factor': co2Factor,
      'isRestricted': isRestricted,
      'requiresEprLicense': requiresEprLicense,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialCategory',
      if (id != null) 'id': id,
      'slug': slug,
      'label': label,
      'shortLabel': shortLabel,
      'colorHex': colorHex,
      'avgRatePerKg': avgRatePerKg,
      'co2Factor': co2Factor,
      'isRestricted': isRestricted,
      'requiresEprLicense': requiresEprLicense,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialCategoryImpl extends MaterialCategory {
  _MaterialCategoryImpl({
    int? id,
    required String slug,
    required String label,
    required String shortLabel,
    required String colorHex,
    required double avgRatePerKg,
    required double co2Factor,
    bool? isRestricted,
    bool? requiresEprLicense,
    String? description,
    required DateTime createdAt,
  }) : super._(
         id: id,
         slug: slug,
         label: label,
         shortLabel: shortLabel,
         colorHex: colorHex,
         avgRatePerKg: avgRatePerKg,
         co2Factor: co2Factor,
         isRestricted: isRestricted,
         requiresEprLicense: requiresEprLicense,
         description: description,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [MaterialCategory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MaterialCategory copyWith({
    Object? id = _Undefined,
    String? slug,
    String? label,
    String? shortLabel,
    String? colorHex,
    double? avgRatePerKg,
    double? co2Factor,
    bool? isRestricted,
    bool? requiresEprLicense,
    Object? description = _Undefined,
    DateTime? createdAt,
  }) {
    return MaterialCategory(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      label: label ?? this.label,
      shortLabel: shortLabel ?? this.shortLabel,
      colorHex: colorHex ?? this.colorHex,
      avgRatePerKg: avgRatePerKg ?? this.avgRatePerKg,
      co2Factor: co2Factor ?? this.co2Factor,
      isRestricted: isRestricted ?? this.isRestricted,
      requiresEprLicense: requiresEprLicense ?? this.requiresEprLicense,
      description: description is String? ? description : this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
