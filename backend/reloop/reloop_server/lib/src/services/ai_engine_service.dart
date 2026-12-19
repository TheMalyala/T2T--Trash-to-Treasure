import 'package:reloop_shared/reloop_shared.dart';

import '../generated/protocol.dart';

/// Clean interface allowing future LLM/vision model swap-in with zero endpoint changes.
abstract interface class CircularAiProvider {
  AiRecommendation analyzeMaterial({
    required String title,
    required String description,
    String? categoryHint,
    String condition = 'sorted',
  });

  AiPriceEstimate estimatePrice({
    required String categorySlug,
    required double quantityKg,
    String grade = 'Sorted',
    double? marketAvgRatePerKg,
  });
}

/// Deterministic circular-economy decision engine backed by category heuristics.
class HeuristicCircularAiProvider implements CircularAiProvider {
  const HeuristicCircularAiProvider();

  static const Map<String, List<String>> _keywords = {
    ReLoopMaterialSlugs.eWaste: [
      'pcb',
      'motherboard',
      'laptop',
      'server',
      'battery',
      'cable',
      'copper',
      'wire',
      'electronic',
      'e-waste',
      'ram',
      'chip',
    ],
    ReLoopMaterialSlugs.metalScrap: [
      'aluminum',
      'aluminium',
      'steel',
      'iron',
      'brass',
      'scrap metal',
      'frame',
      'sheet',
      'alloy',
      'rod',
    ],
    ReLoopMaterialSlugs.plasticWaste: [
      'pet',
      'hdpe',
      'pp',
      'plastic',
      'polymer',
      'bottle',
      'flake',
      'pellet',
      'resin',
      'film',
    ],
    ReLoopMaterialSlugs.cartonWaste: [
      'carton',
      'occ',
      'corrugated',
      'cardboard',
      'box',
      'kraft',
    ],
    ReLoopMaterialSlugs.paperWaste: [
      'paper',
      'ledger',
      'office',
      'archive',
      'magazine',
      'newspaper',
      'pulp',
    ],
    ReLoopMaterialSlugs.glassWaste: [
      'glass',
      'cullet',
      'jar',
      'pane',
      'amber glass',
    ],
  };

  @override
  AiRecommendation analyzeMaterial({
    required String title,
    required String description,
    String? categoryHint,
    String condition = 'sorted',
  }) {
    final text = '$title $description ${categoryHint ?? ''}'.toLowerCase();
    var matchedSlug = categoryHint != null
        ? ReLoopValidators.normalizeCategory(categoryHint)
        : ReLoopMaterialSlugs.cartonWaste;
    var bestHits = 0;

    for (final entry in _keywords.entries) {
      final hits = entry.value.where(text.contains).length;
      if (hits > bestHits) {
        bestHits = hits;
        matchedSlug = entry.key;
      }
    }

    if (!kReLoopCategoryMeta.containsKey(matchedSlug)) {
      matchedSlug = ReLoopMaterialSlugs.cartonWaste;
    }

    final meta = kReLoopCategoryMeta[matchedSlug]!;
    final lowerCond = condition.toLowerCase();

    final primaryPath = switch (lowerCond) {
      'working' || 'intact' || 'good' => 'Reuse',
      'damaged' || 'faulty' => matchedSlug == ReLoopMaterialSlugs.eWaste ? 'Repair' : 'Repurpose',
      _ => switch (matchedSlug) {
          ReLoopMaterialSlugs.eWaste => 'Repair & Precious Metal Recovery',
          ReLoopMaterialSlugs.cartonWaste => 'Recycle (Closed-Loop Pulping)',
          ReLoopMaterialSlugs.paperWaste => 'Recycle (De-inked Pulp)',
          ReLoopMaterialSlugs.plasticWaste => 'Recycle (rPET / Pelletizing)',
          ReLoopMaterialSlugs.metalScrap => 'Recycle (Direct Smelting)',
          ReLoopMaterialSlugs.glassWaste => 'Reuse / Cullet Remelting',
          _ => 'Recycle',
        },
    };

    final confidence = bestHits >= 3
        ? 0.96
        : bestHits == 2
            ? 0.91
            : bestHits == 1
                ? 0.84
                : 0.72;

    return AiRecommendation(
      categorySlug: matchedSlug,
      confidence: confidence,
      primaryPath: primaryPath,
      rationale:
          'Classified as ${meta.label} (${(confidence * 100).round()}% confidence). Recommended circular pathway: $primaryPath to preserve embodied value and avoid landfill disposal.',
      suggestedApplications: _applicationsFor(matchedSlug),
      crossIndustryOpportunities: _crossIndustryFor(matchedSlug),
      alternativeDestinations: _destinationsFor(matchedSlug),
      estimatedCo2SavedPerKg: meta.co2Factor,
    );
  }

  @override
  AiPriceEstimate estimatePrice({
    required String categorySlug,
    required double quantityKg,
    String grade = 'Sorted',
    double? marketAvgRatePerKg,
  }) {
    final slug = ReLoopValidators.normalizeCategory(categorySlug);
    final meta = kReLoopCategoryMeta[slug];
    final baseRate = marketAvgRatePerKg ?? meta?.avgRatePerKg ?? 14.0;

    final gradeMultiplier = switch (grade.toLowerCase()) {
      'grade a' => 1.15,
      'baled' => 1.08,
      'sorted' => 1.0,
      'grade b' => 0.88,
      _ => 0.82,
    };
    final volumeBonus = quantityKg >= 2000
        ? 1.07
        : quantityKg >= 1000
            ? 1.04
            : 1.0;

    final rec = _round2(baseRate * gradeMultiplier * volumeBonus);
    final minP = _round2(rec * 0.9);
    final maxP = _round2(rec * 1.12);

    return AiPriceEstimate(
      categorySlug: slug,
      grade: grade,
      quantityKg: quantityKg,
      recommendedPricePerKg: rec,
      minPricePerKg: minP,
      maxPricePerKg: maxP,
      estimatedTotalValue: _round2(rec * quantityKg),
      basis:
          'Based on live category benchmark (₹${baseRate.toStringAsFixed(1)}/kg), $grade quality factor (${gradeMultiplier}x), and lot volume adjustment (${volumeBonus}x).',
    );
  }

  static double _round2(double value) => (value * 100).roundToDouble() / 100;

  static List<String> _applicationsFor(String slug) => switch (slug) {
        ReLoopMaterialSlugs.cartonWaste => [
            'Recycled corrugated shipping boxes (OCC 11)',
            'Molded pulp protective packaging trays',
            'Acoustic insulation panels for offices',
          ],
        ReLoopMaterialSlugs.paperWaste => [
            'Recycled office stationery and kraft envelopes',
            'Newspaper and tissue stock pulp',
            'Eco-friendly egg cartons and paperboard',
          ],
        ReLoopMaterialSlugs.eWaste => [
            'Refurbished enterprise IT components',
            'Secondary copper, gold & aluminum recovery',
            'Certified spare parts for repair networks',
          ],
        ReLoopMaterialSlugs.plasticWaste => [
            'Food-grade rPET beverage bottles',
            'Recycled textile yarn & apparel fibers',
            'Injection-molded warehouse pallets and crates',
          ],
        ReLoopMaterialSlugs.metalScrap => [
            'Extruded architectural aluminum frames',
            'Automotive casting alloys',
            'Structural rebar and industrial fasteners',
          ],
        ReLoopMaterialSlugs.glassWaste => [
            'Closed-loop beverage jars and bottles',
            'Fiberglass thermal insulation wool',
            'Reflective road aggregate and terrazzo tiles',
          ],
        _ => ['Industrial feedstock recovery'],
      };

  static List<String> _crossIndustryFor(String slug) => switch (slug) {
        ReLoopMaterialSlugs.cartonWaste => [
            'E-Commerce Fulfillment → Paper Pulping Mills',
            'Logistics Hubs → Molded Pulp Cushioning Makers',
          ],
        ReLoopMaterialSlugs.paperWaste => [
            'Corporate Offices → Packaging Board Mills',
            'Print Presses → Construction Insulation Boards',
          ],
        ReLoopMaterialSlugs.eWaste => [
            'Tech Parks → Authorized Precious Metal Refineries',
            'Data Centers → School/SME Refurbishment Drives',
          ],
        ReLoopMaterialSlugs.plasticWaste => [
            'Hospitality & Beverage → Textile Yarn Spinners',
            'Coastal Markets → rPET Pelletizing Plants',
          ],
        ReLoopMaterialSlugs.metalScrap => [
            'Construction Renovation → Extrusion Foundries',
            'Manufacturing Plants → Automotive Die-Casters',
          ],
        ReLoopMaterialSlugs.glassWaste => [
            'Hospitality → Bottling Remelt Furnaces',
            'Port Warehouses → Green Concrete Aggregate Plants',
          ],
        _ => ['Cross-sector industrial symbiosis matching'],
      };

  static List<String> _destinationsFor(String slug) => switch (slug) {
        ReLoopMaterialSlugs.cartonWaste => [
            'EcoPaper & Carton Mill',
            'Apex Circular Recovery',
            'BayBridge Micro-Hub',
          ],
        ReLoopMaterialSlugs.paperWaste => [
            'EcoPaper & Carton Mill',
            'East Rail Sorting Yard',
          ],
        ReLoopMaterialSlugs.eWaste => [
            'GreenVolt Metal Recovery',
            'Apex Circular Recovery',
          ],
        ReLoopMaterialSlugs.plasticWaste => [
            'Apex Circular Recovery',
            'BayBridge Micro-Hub',
          ],
        ReLoopMaterialSlugs.metalScrap => [
            'GreenVolt Metal Recovery',
            'East Rail Sorting Yard',
          ],
        ReLoopMaterialSlugs.glassWaste => [
            'GreenVolt Metal Recovery',
            'BayBridge Micro-Hub',
          ],
        _ => ['Apex Circular Recovery'],
      };
}
