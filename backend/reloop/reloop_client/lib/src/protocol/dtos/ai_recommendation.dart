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
import 'package:reloop_client/src/protocol/protocol.dart' as _iik7zb9q;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Circular AI decision recommendation result.
abstract class AiRecommendation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AiRecommendation._({
    required this.categorySlug,
    required this.confidence,
    required this.primaryPath,
    required this.rationale,
    required this.suggestedApplications,
    required this.crossIndustryOpportunities,
    required this.alternativeDestinations,
    required this.estimatedCo2SavedPerKg,
  });

  factory AiRecommendation({
    required String categorySlug,
    required double confidence,
    required String primaryPath,
    required String rationale,
    required List<String> suggestedApplications,
    required List<String> crossIndustryOpportunities,
    required List<String> alternativeDestinations,
    required double estimatedCo2SavedPerKg,
  }) = _AiRecommendationImpl;

  factory AiRecommendation.fromJson(Map<String, dynamic> jsonSerialization) {
    return AiRecommendation(
      categorySlug: jsonSerialization['categorySlug'] as String,
      confidence: (jsonSerialization['confidence'] as num).toDouble(),
      primaryPath: jsonSerialization['primaryPath'] as String,
      rationale: jsonSerialization['rationale'] as String,
      suggestedApplications: _iik7zb9q.Protocol().deserialize<List<String>>(
        jsonSerialization['suggestedApplications'],
      ),
      crossIndustryOpportunities: _iik7zb9q.Protocol()
          .deserialize<List<String>>(
            jsonSerialization['crossIndustryOpportunities'],
          ),
      alternativeDestinations: _iik7zb9q.Protocol().deserialize<List<String>>(
        jsonSerialization['alternativeDestinations'],
      ),
      estimatedCo2SavedPerKg:
          (jsonSerialization['estimatedCo2SavedPerKg'] as num).toDouble(),
    );
  }

  String categorySlug;

  double confidence;

  String primaryPath;

  String rationale;

  List<String> suggestedApplications;

  List<String> crossIndustryOpportunities;

  List<String> alternativeDestinations;

  double estimatedCo2SavedPerKg;

  /// Returns a shallow copy of this [AiRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AiRecommendation copyWith({
    String? categorySlug,
    double? confidence,
    String? primaryPath,
    String? rationale,
    List<String>? suggestedApplications,
    List<String>? crossIndustryOpportunities,
    List<String>? alternativeDestinations,
    double? estimatedCo2SavedPerKg,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AiRecommendation',
      'categorySlug': categorySlug,
      'confidence': confidence,
      'primaryPath': primaryPath,
      'rationale': rationale,
      'suggestedApplications': suggestedApplications.toJson(),
      'crossIndustryOpportunities': crossIndustryOpportunities.toJson(),
      'alternativeDestinations': alternativeDestinations.toJson(),
      'estimatedCo2SavedPerKg': estimatedCo2SavedPerKg,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AiRecommendation',
      'categorySlug': categorySlug,
      'confidence': confidence,
      'primaryPath': primaryPath,
      'rationale': rationale,
      'suggestedApplications': suggestedApplications.toJson(),
      'crossIndustryOpportunities': crossIndustryOpportunities.toJson(),
      'alternativeDestinations': alternativeDestinations.toJson(),
      'estimatedCo2SavedPerKg': estimatedCo2SavedPerKg,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AiRecommendationImpl extends AiRecommendation {
  _AiRecommendationImpl({
    required String categorySlug,
    required double confidence,
    required String primaryPath,
    required String rationale,
    required List<String> suggestedApplications,
    required List<String> crossIndustryOpportunities,
    required List<String> alternativeDestinations,
    required double estimatedCo2SavedPerKg,
  }) : super._(
         categorySlug: categorySlug,
         confidence: confidence,
         primaryPath: primaryPath,
         rationale: rationale,
         suggestedApplications: suggestedApplications,
         crossIndustryOpportunities: crossIndustryOpportunities,
         alternativeDestinations: alternativeDestinations,
         estimatedCo2SavedPerKg: estimatedCo2SavedPerKg,
       );

  /// Returns a shallow copy of this [AiRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AiRecommendation copyWith({
    String? categorySlug,
    double? confidence,
    String? primaryPath,
    String? rationale,
    List<String>? suggestedApplications,
    List<String>? crossIndustryOpportunities,
    List<String>? alternativeDestinations,
    double? estimatedCo2SavedPerKg,
  }) {
    return AiRecommendation(
      categorySlug: categorySlug ?? this.categorySlug,
      confidence: confidence ?? this.confidence,
      primaryPath: primaryPath ?? this.primaryPath,
      rationale: rationale ?? this.rationale,
      suggestedApplications:
          suggestedApplications ??
          this.suggestedApplications.map((e0) => e0).toList(),
      crossIndustryOpportunities:
          crossIndustryOpportunities ??
          this.crossIndustryOpportunities.map((e0) => e0).toList(),
      alternativeDestinations:
          alternativeDestinations ??
          this.alternativeDestinations.map((e0) => e0).toList(),
      estimatedCo2SavedPerKg:
          estimatedCo2SavedPerKg ?? this.estimatedCo2SavedPerKg,
    );
  }
}
