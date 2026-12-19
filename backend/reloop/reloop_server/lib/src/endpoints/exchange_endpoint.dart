import 'dart:convert';

import 'package:reloop_shared/reloop_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/reloop_service.dart';
import '../services/security_service.dart';

/// Cross-industry exchange endpoints: sectors, surplus, requirements, matching & pooling.
class ExchangeEndpoint extends Endpoint {
  Future<List<Industry>> listIndustries(Session session) {
    return Industry.db.find(session, orderBy: (i) => i.name);
  }

  Future<List<MarketplaceListingDto>> listIndustrialSurplus(
    Session session,
  ) async {
    final rows = await Material.db.find(
      session,
      where: (m) =>
          m.isIndustrialSurplus.equals(true) &
          m.status.equals(ListingStatuses.active),
      orderBy: (m) => m.createdAt,
      orderDescending: true,
    );
    final cats = await ReLoopService.categoryMapById(session);
    return Future.wait(
      rows.map((m) => ReLoopService.toListingDto(session, m, categories: cats)),
    );
  }

  Future<IndustryRequirement> postIndustryRequirement(
    Session session, {
    required int industryId,
    required String categorySlug,
    required String title,
    required String specification,
    required double quantityKg,
    required double maxPricePerKg,
    required String location,
    String frequency = 'one_time',
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final cat = await ReLoopService.requireCategoryBySlug(session, categorySlug);
    final now = DateTime.now().toUtc();
    return IndustryRequirement.db.insertRow(
      session,
      IndustryRequirement(
        industryId: industryId,
        organizationUserId: user.id!,
        categoryId: cat.id!,
        title: title.trim(),
        specification: specification.trim(),
        quantityKg: quantityKg,
        maxPricePerKg: maxPricePerKg,
        frequency: frequency,
        location: location.trim(),
        status: 'open',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<List<IndustryRequirement>> listIndustryRequirements(Session session) {
    return IndustryRequirement.db.find(
      session,
      orderBy: (r) => r.createdAt,
      orderDescending: true,
    );
  }

  Future<List<ResourceMatch>> findCrossIndustryMatches(
    Session session, {
    int? industryRequirementId,
  }) async {
    if (industryRequirementId != null) {
      final req = await IndustryRequirement.db.findById(
        session,
        industryRequirementId,
      );
      if (req == null) return const [];
      final matches = await Material.db.find(
        session,
        where: (m) =>
            m.categoryId.equals(req.categoryId) &
            m.listingType.equals('sell') &
            m.status.equals(ListingStatuses.active),
      );
      final now = DateTime.now().toUtc();
      final results = <ResourceMatch>[];
      for (final m in matches) {
        final score = m.pricePerKg <= req.maxPricePerKg ? 0.92 : 0.74;
        results.add(
          await ResourceMatch.db.insertRow(
            session,
            ResourceMatch(
              materialId: m.id!,
              industryRequirementId: req.id!,
              matchScore: score,
              rationale:
                  'Industrial surplus "${m.title}" aligns with "${req.title}".',
              estimatedCo2SavedKg: m.co2OffsetKg,
              status: 'suggested',
              createdAt: now,
              updatedAt: now,
            ),
          ),
        );
      }
      return results;
    }
    return ResourceMatch.db.find(
      session,
      orderBy: (r) => r.matchScore,
      orderDescending: true,
    );
  }

  Future<MaterialPooling> createMaterialPool(
    Session session, {
    required String categorySlug,
    required String title,
    required double targetWeightKg,
    required double initialContributionKg,
    required double offeredPricePerKg,
    required String collectionZone,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final cat = await ReLoopService.requireCategoryBySlug(session, categorySlug);
    if (!ReLoopValidators.isValidQuantity(targetWeightKg)) {
      throw ReLoopException(
        message: 'Target weight must be positive.',
        code: 'INVALID_QUANTITY',
        statusCode: 400,
      );
    }
    final now = DateTime.now().toUtc();
    return MaterialPooling.db.insertRow(
      session,
      MaterialPooling(
        poolCode: ReLoopService.generateCode('POOL'),
        categoryId: cat.id!,
        creatorUserId: user.id!,
        title: title.trim(),
        targetWeightKg: targetWeightKg,
        currentWeightKg: initialContributionKg.clamp(0, targetWeightKg),
        participantCount: 1,
        memberUserIdsJson: jsonEncode([user.id!]),
        offeredPricePerKg: offeredPricePerKg,
        collectionZone: collectionZone.trim(),
        status: initialContributionKg >= targetWeightKg ? 'ready' : 'open',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<MaterialPooling> joinMaterialPool(
    Session session, {
    required int poolId,
    required double contributionKg,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final pool = await MaterialPooling.db.findById(session, poolId);
    if (pool == null) {
      throw ReLoopException(
        message: 'Material pool not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    if (pool.status != 'open') {
      throw ReLoopException(
        message: 'Pool is ${pool.status} and cannot accept new contributions.',
        code: 'POOL_CLOSED',
        statusCode: 409,
      );
    }
    if (!ReLoopValidators.isValidQuantity(contributionKg)) {
      throw ReLoopException(
        message: 'Contribution weight must be positive.',
        code: 'INVALID_QUANTITY',
        statusCode: 400,
      );
    }
    final members = ReLoopService.decodeStringList(pool.memberUserIdsJson);
    final uidStr = user.id!.toString();
    if (!members.contains(uidStr)) members.add(uidStr);

    final newWeight = pool.currentWeightKg + contributionKg;
    return MaterialPooling.db.updateRow(
      session,
      pool.copyWith(
        currentWeightKg: newWeight,
        participantCount: members.length,
        memberUserIdsJson: jsonEncode(members),
        status: newWeight >= pool.targetWeightKg ? 'ready' : 'open',
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<MaterialPooling>> listMaterialPools(Session session) {
    return MaterialPooling.db.find(
      session,
      orderBy: (p) => p.createdAt,
      orderDescending: true,
    );
  }
}
