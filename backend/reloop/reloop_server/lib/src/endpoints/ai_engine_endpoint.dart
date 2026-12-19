import 'package:reloop_shared/reloop_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/ai_engine_service.dart';

/// AI Circular Decision Engine endpoints backed by a pluggable provider interface.
class AiEngineEndpoint extends Endpoint {
  static final CircularAiProvider _provider = const HeuristicCircularAiProvider();

  Future<AiRecommendation> classifyAndRecommend(
    Session session, {
    required String title,
    String description = '',
    String? categoryHint,
    String condition = 'sorted',
  }) async {
    return _provider.analyzeMaterial(
      title: title,
      description: description,
      categoryHint: categoryHint,
      condition: condition,
    );
  }

  Future<AiPriceEstimate> estimatePrice(
    Session session, {
    required String categorySlug,
    required double quantityKg,
    String grade = 'Sorted',
  }) async {
    final norm = ReLoopValidators.normalizeCategory(categorySlug);
    final cat = await MaterialCategory.db.findFirstRow(
      session,
      where: (c) => c.slug.equals(norm),
    );
    return _provider.estimatePrice(
      categorySlug: norm,
      quantityKg: quantityKg,
      grade: grade,
      marketAvgRatePerKg: cat?.avgRatePerKg,
    );
  }

  Future<List<ResourceMatch>> matchMaterialsForRequirement(
    Session session, {
    required int materialRequirementId,
  }) async {
    final req = await MaterialRequirement.db.findById(
      session,
      materialRequirementId,
    );
    if (req == null) {
      throw ReLoopException(
        message: 'Material requirement not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }

    final candidates = await Material.db.find(
      session,
      where: (m) =>
          m.categoryId.equals(req.categoryId) &
          m.listingType.equals('sell') &
          m.status.equals(ListingStatuses.active),
    );
    final cat = await MaterialCategory.db.findById(session, req.categoryId);
    final now = DateTime.now().toUtc();
    final created = <ResourceMatch>[];

    for (final m in candidates) {
      var score = 0.65;
      if (m.pricePerKg <= req.maxPricePerKg) score += 0.2;
      if (m.availableQuantityKg >= req.requiredQuantityKg) score += 0.1;
      if (m.grade.toLowerCase() == req.preferredGrade.toLowerCase()) {
        score += 0.05;
      }
      final matchKg = m.availableQuantityKg < req.requiredQuantityKg
          ? m.availableQuantityKg
          : req.requiredQuantityKg;
      final row = await ResourceMatch.db.insertRow(
        session,
        ResourceMatch(
          materialId: m.id!,
          materialRequirementId: req.id!,
          matchScore: score.clamp(0.0, 1.0),
          rationale:
              'Matched ${m.title} (${m.availableQuantityKg.round()} kg @ ₹${m.pricePerKg}/kg) against requirement "${req.title}".',
          estimatedSavingsAmount:
              ((req.maxPricePerKg - m.pricePerKg).clamp(0, 1000) * matchKg)
                  .roundToDouble(),
          estimatedCo2SavedKg: ReLoopValidators.calculateCo2OffsetKg(
            cat?.slug ?? 'carton waste',
            matchKg,
          ),
          status: 'suggested',
          createdAt: now,
          updatedAt: now,
        ),
      );
      created.add(row);
    }
    return created;
  }
}
