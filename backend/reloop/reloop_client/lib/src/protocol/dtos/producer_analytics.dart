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

/// Aggregated analytics returned for a producer dashboard.
abstract class ProducerAnalytics
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProducerAnalytics._({
    required this.totalListings,
    required this.activeListings,
    required this.totalVolumeKg,
    required this.soldVolumeKg,
    required this.totalRevenue,
    required this.totalCo2OffsetKg,
    required this.pendingCollectionRequests,
    required this.completedTransactions,
  });

  factory ProducerAnalytics({
    required int totalListings,
    required int activeListings,
    required double totalVolumeKg,
    required double soldVolumeKg,
    required double totalRevenue,
    required double totalCo2OffsetKg,
    required int pendingCollectionRequests,
    required int completedTransactions,
  }) = _ProducerAnalyticsImpl;

  factory ProducerAnalytics.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProducerAnalytics(
      totalListings: jsonSerialization['totalListings'] as int,
      activeListings: jsonSerialization['activeListings'] as int,
      totalVolumeKg: (jsonSerialization['totalVolumeKg'] as num).toDouble(),
      soldVolumeKg: (jsonSerialization['soldVolumeKg'] as num).toDouble(),
      totalRevenue: (jsonSerialization['totalRevenue'] as num).toDouble(),
      totalCo2OffsetKg: (jsonSerialization['totalCo2OffsetKg'] as num)
          .toDouble(),
      pendingCollectionRequests:
          jsonSerialization['pendingCollectionRequests'] as int,
      completedTransactions: jsonSerialization['completedTransactions'] as int,
    );
  }

  int totalListings;

  int activeListings;

  double totalVolumeKg;

  double soldVolumeKg;

  double totalRevenue;

  double totalCo2OffsetKg;

  int pendingCollectionRequests;

  int completedTransactions;

  /// Returns a shallow copy of this [ProducerAnalytics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProducerAnalytics copyWith({
    int? totalListings,
    int? activeListings,
    double? totalVolumeKg,
    double? soldVolumeKg,
    double? totalRevenue,
    double? totalCo2OffsetKg,
    int? pendingCollectionRequests,
    int? completedTransactions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProducerAnalytics',
      'totalListings': totalListings,
      'activeListings': activeListings,
      'totalVolumeKg': totalVolumeKg,
      'soldVolumeKg': soldVolumeKg,
      'totalRevenue': totalRevenue,
      'totalCo2OffsetKg': totalCo2OffsetKg,
      'pendingCollectionRequests': pendingCollectionRequests,
      'completedTransactions': completedTransactions,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProducerAnalytics',
      'totalListings': totalListings,
      'activeListings': activeListings,
      'totalVolumeKg': totalVolumeKg,
      'soldVolumeKg': soldVolumeKg,
      'totalRevenue': totalRevenue,
      'totalCo2OffsetKg': totalCo2OffsetKg,
      'pendingCollectionRequests': pendingCollectionRequests,
      'completedTransactions': completedTransactions,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProducerAnalyticsImpl extends ProducerAnalytics {
  _ProducerAnalyticsImpl({
    required int totalListings,
    required int activeListings,
    required double totalVolumeKg,
    required double soldVolumeKg,
    required double totalRevenue,
    required double totalCo2OffsetKg,
    required int pendingCollectionRequests,
    required int completedTransactions,
  }) : super._(
         totalListings: totalListings,
         activeListings: activeListings,
         totalVolumeKg: totalVolumeKg,
         soldVolumeKg: soldVolumeKg,
         totalRevenue: totalRevenue,
         totalCo2OffsetKg: totalCo2OffsetKg,
         pendingCollectionRequests: pendingCollectionRequests,
         completedTransactions: completedTransactions,
       );

  /// Returns a shallow copy of this [ProducerAnalytics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProducerAnalytics copyWith({
    int? totalListings,
    int? activeListings,
    double? totalVolumeKg,
    double? soldVolumeKg,
    double? totalRevenue,
    double? totalCo2OffsetKg,
    int? pendingCollectionRequests,
    int? completedTransactions,
  }) {
    return ProducerAnalytics(
      totalListings: totalListings ?? this.totalListings,
      activeListings: activeListings ?? this.activeListings,
      totalVolumeKg: totalVolumeKg ?? this.totalVolumeKg,
      soldVolumeKg: soldVolumeKg ?? this.soldVolumeKg,
      totalRevenue: totalRevenue ?? this.totalRevenue,
      totalCo2OffsetKg: totalCo2OffsetKg ?? this.totalCo2OffsetKg,
      pendingCollectionRequests:
          pendingCollectionRequests ?? this.pendingCollectionRequests,
      completedTransactions:
          completedTransactions ?? this.completedTransactions,
    );
  }
}
