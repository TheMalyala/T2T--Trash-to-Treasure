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

/// Daily or periodic platform-wide sustainability and operations analytics snapshot.
abstract class PlatformAnalytics
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlatformAnalytics._({
    this.id,
    required this.snapshotDate,
    required this.totalUsers,
    required this.activeListings,
    required this.totalCollections,
    required this.totalMaterialKg,
    required this.totalCo2SavedKg,
    required this.totalTransactionVolume,
    required this.openDisputes,
    required this.activeFacilities,
    required this.createdAt,
  });

  factory PlatformAnalytics({
    int? id,
    required DateTime snapshotDate,
    required int totalUsers,
    required int activeListings,
    required int totalCollections,
    required double totalMaterialKg,
    required double totalCo2SavedKg,
    required double totalTransactionVolume,
    required int openDisputes,
    required int activeFacilities,
    required DateTime createdAt,
  }) = _PlatformAnalyticsImpl;

  factory PlatformAnalytics.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlatformAnalytics(
      id: jsonSerialization['id'] as int?,
      snapshotDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['snapshotDate'],
      ),
      totalUsers: jsonSerialization['totalUsers'] as int,
      activeListings: jsonSerialization['activeListings'] as int,
      totalCollections: jsonSerialization['totalCollections'] as int,
      totalMaterialKg: (jsonSerialization['totalMaterialKg'] as num).toDouble(),
      totalCo2SavedKg: (jsonSerialization['totalCo2SavedKg'] as num).toDouble(),
      totalTransactionVolume:
          (jsonSerialization['totalTransactionVolume'] as num).toDouble(),
      openDisputes: jsonSerialization['openDisputes'] as int,
      activeFacilities: jsonSerialization['activeFacilities'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  DateTime snapshotDate;

  int totalUsers;

  int activeListings;

  int totalCollections;

  double totalMaterialKg;

  double totalCo2SavedKg;

  double totalTransactionVolume;

  int openDisputes;

  int activeFacilities;

  DateTime createdAt;

  /// Returns a shallow copy of this [PlatformAnalytics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlatformAnalytics copyWith({
    int? id,
    DateTime? snapshotDate,
    int? totalUsers,
    int? activeListings,
    int? totalCollections,
    double? totalMaterialKg,
    double? totalCo2SavedKg,
    double? totalTransactionVolume,
    int? openDisputes,
    int? activeFacilities,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlatformAnalytics',
      if (id != null) 'id': id,
      'snapshotDate': snapshotDate.toJson(),
      'totalUsers': totalUsers,
      'activeListings': activeListings,
      'totalCollections': totalCollections,
      'totalMaterialKg': totalMaterialKg,
      'totalCo2SavedKg': totalCo2SavedKg,
      'totalTransactionVolume': totalTransactionVolume,
      'openDisputes': openDisputes,
      'activeFacilities': activeFacilities,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlatformAnalytics',
      if (id != null) 'id': id,
      'snapshotDate': snapshotDate.toJson(),
      'totalUsers': totalUsers,
      'activeListings': activeListings,
      'totalCollections': totalCollections,
      'totalMaterialKg': totalMaterialKg,
      'totalCo2SavedKg': totalCo2SavedKg,
      'totalTransactionVolume': totalTransactionVolume,
      'openDisputes': openDisputes,
      'activeFacilities': activeFacilities,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlatformAnalyticsImpl extends PlatformAnalytics {
  _PlatformAnalyticsImpl({
    int? id,
    required DateTime snapshotDate,
    required int totalUsers,
    required int activeListings,
    required int totalCollections,
    required double totalMaterialKg,
    required double totalCo2SavedKg,
    required double totalTransactionVolume,
    required int openDisputes,
    required int activeFacilities,
    required DateTime createdAt,
  }) : super._(
         id: id,
         snapshotDate: snapshotDate,
         totalUsers: totalUsers,
         activeListings: activeListings,
         totalCollections: totalCollections,
         totalMaterialKg: totalMaterialKg,
         totalCo2SavedKg: totalCo2SavedKg,
         totalTransactionVolume: totalTransactionVolume,
         openDisputes: openDisputes,
         activeFacilities: activeFacilities,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PlatformAnalytics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlatformAnalytics copyWith({
    Object? id = _Undefined,
    DateTime? snapshotDate,
    int? totalUsers,
    int? activeListings,
    int? totalCollections,
    double? totalMaterialKg,
    double? totalCo2SavedKg,
    double? totalTransactionVolume,
    int? openDisputes,
    int? activeFacilities,
    DateTime? createdAt,
  }) {
    return PlatformAnalytics(
      id: id is int? ? id : this.id,
      snapshotDate: snapshotDate ?? this.snapshotDate,
      totalUsers: totalUsers ?? this.totalUsers,
      activeListings: activeListings ?? this.activeListings,
      totalCollections: totalCollections ?? this.totalCollections,
      totalMaterialKg: totalMaterialKg ?? this.totalMaterialKg,
      totalCo2SavedKg: totalCo2SavedKg ?? this.totalCo2SavedKg,
      totalTransactionVolume:
          totalTransactionVolume ?? this.totalTransactionVolume,
      openDisputes: openDisputes ?? this.openDisputes,
      activeFacilities: activeFacilities ?? this.activeFacilities,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
