import 'package:reloop_shared/reloop_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/reloop_service.dart';
import '../services/security_service.dart';

/// Admin governance endpoints protected by strict server-side RBAC.
class AdminEndpoint extends Endpoint {
  Future<List<UserPublicDto>> listUsers(Session session, {String? token}) async {
    await SecurityService.requireAnyRole(
      session,
      [ReLoopRoles.admin],
      token: token,
    );
    final users = await AppUser.db.find(session, orderBy: (u) => u.createdAt);
    final out = <UserPublicDto>[];
    for (final u in users) {
      final roles = await SecurityService.getActiveRoles(
        session,
        u.id!,
        u.primaryRole,
      );
      out.add(SecurityService.toPublicUser(u, roles));
    }
    return out;
  }

  Future<Material> moderateListing(
    Session session, {
    required int materialId,
    required String newStatus,
    String? notes,
    String? token,
  }) async {
    final admin = await SecurityService.requireAnyRole(
      session,
      [ReLoopRoles.admin],
      token: token,
    );
    final mat = await Material.db.findById(session, materialId);
    if (mat == null) {
      throw ReLoopException(
        message: 'Listing not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    final updated = await Material.db.updateRow(
      session,
      mat.copyWith(
        status: newStatus,
        moderationNotes: notes,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    await ReLoopService.logAdminAction(
      session,
      adminUserId: admin.id!,
      actionType: 'moderate_listing',
      targetEntity: 'material',
      targetId: mat.id!,
      reason: notes,
      metadata: {'newStatus': newStatus},
    );
    return updated;
  }

  Future<VerificationDocument> decideVerification(
    Session session, {
    required int documentId,
    required bool approve,
    String? notes,
    String? token,
  }) async {
    final admin = await SecurityService.requireAnyRole(
      session,
      [ReLoopRoles.admin],
      token: token,
    );
    final doc = await VerificationDocument.db.findById(session, documentId);
    if (doc == null) {
      throw ReLoopException(
        message: 'Verification document not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    final now = DateTime.now().toUtc();
    final updated = await VerificationDocument.db.updateRow(
      session,
      doc.copyWith(
        status: approve ? 'approved' : 'rejected',
        reviewNotes: notes,
        reviewedByUserId: admin.id,
        reviewedAt: now,
        updatedAt: now,
      ),
    );
    if (approve) {
      final user = await AppUser.db.findById(session, doc.userId);
      if (user != null) {
        await AppUser.db.updateRow(
          session,
          user.copyWith(isVerified: true, updatedAt: now),
        );
      }
      if (doc.businessProfileId != null) {
        final bp = await BusinessProfile.db.findById(
          session,
          doc.businessProfileId!,
        );
        if (bp != null) {
          await BusinessProfile.db.updateRow(
            session,
            bp.copyWith(
              verificationStatus: 'verified',
              verifiedAt: now,
              updatedAt: now,
            ),
          );
        }
      }
    }
    await ReLoopService.logAdminAction(
      session,
      adminUserId: admin.id!,
      actionType: approve ? 'approve_verification' : 'reject_verification',
      targetEntity: 'verification_document',
      targetId: doc.id!,
      reason: notes,
    );
    return updated;
  }

  Future<Dispute> resolveDispute(
    Session session, {
    required int disputeId,
    required String newStatus,
    required String resolutionNotes,
    String? token,
  }) async {
    final admin = await SecurityService.requireAnyRole(
      session,
      [ReLoopRoles.admin],
      token: token,
    );
    final dispute = await Dispute.db.findById(session, disputeId);
    if (dispute == null) {
      throw ReLoopException(
        message: 'Dispute not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    if (!ReLoopValidators.canTransitionDispute(dispute.status, newStatus)) {
      throw ReLoopException(
        message: 'Cannot transition dispute from ${dispute.status} to $newStatus.',
        code: 'INVALID_DISPUTE_STATE',
        statusCode: 409,
      );
    }
    final now = DateTime.now().toUtc();
    final updated = await Dispute.db.updateRow(
      session,
      dispute.copyWith(
        status: newStatus,
        resolutionNotes: resolutionNotes.trim(),
        resolvedByUserId: admin.id,
        resolvedAt: now,
        updatedAt: now,
      ),
    );
    await ReLoopService.logAdminAction(
      session,
      adminUserId: admin.id!,
      actionType: 'resolve_dispute',
      targetEntity: 'dispute',
      targetId: dispute.id!,
      reason: resolutionNotes,
      metadata: {'newStatus': newStatus},
    );
    return updated;
  }

  Future<List<TransactionRecord>> listAllTransactions(
    Session session, {
    String? token,
  }) async {
    await SecurityService.requireAnyRole(
      session,
      [ReLoopRoles.admin],
      token: token,
    );
    return TransactionRecord.db.find(
      session,
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<RewardTransaction> adjustRewardPoints(
    Session session, {
    required int userId,
    required int pointsDelta,
    required String reason,
    String? token,
  }) async {
    final admin = await SecurityService.requireAnyRole(
      session,
      [ReLoopRoles.admin],
      token: token,
    );
    final tx = await ReLoopService.awardPoints(
      session,
      userId: userId,
      pointsDelta: pointsDelta,
      reason: reason,
      referenceType: 'admin_adjustment',
      referenceId: admin.id,
    );
    await ReLoopService.logAdminAction(
      session,
      adminUserId: admin.id!,
      actionType: 'adjust_rewards',
      targetEntity: 'reward',
      targetId: tx.rewardId,
      reason: reason,
      metadata: {'pointsDelta': pointsDelta},
    );
    return tx;
  }

  Future<List<Facility>> listFacilities(Session session) {
    return Facility.db.find(session, orderBy: (f) => f.name);
  }

  Future<Facility> createFacility(
    Session session, {
    required String code,
    required String name,
    required String facilityType,
    required String zone,
    required String address,
    required String acceptedCategoriesJson,
    required double dailyCapacityKg,
    String? certifications,
    String? token,
  }) async {
    final admin = await SecurityService.requireAnyRole(
      session,
      [ReLoopRoles.admin],
      token: token,
    );
    final now = DateTime.now().toUtc();
    final fac = await Facility.db.insertRow(
      session,
      Facility(
        code: code.trim().toUpperCase(),
        name: name.trim(),
        facilityType: facilityType.trim(),
        zone: zone.trim(),
        address: address.trim(),
        acceptedCategoriesJson: acceptedCategoriesJson,
        dailyCapacityKg: dailyCapacityKg,
        currentLoadKg: 0,
        isCertified: true,
        certifications: certifications,
        status: 'active',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await ReLoopService.logAdminAction(
      session,
      adminUserId: admin.id!,
      actionType: 'create_facility',
      targetEntity: 'facility',
      targetId: fac.id!,
    );
    return fac;
  }

  Future<PlatformAnalytics> getPlatformAnalytics(
    Session session, {
    String? token,
  }) async {
    await SecurityService.requireAnyRole(
      session,
      [ReLoopRoles.admin],
      token: token,
    );
    final now = DateTime.now().toUtc();
    final users = await AppUser.db.count(session);
    final activeListings = await Material.db.count(
      session,
      where: (m) => m.status.equals(ListingStatuses.active),
    );
    final collections = await CollectionRequest.db.count(session);
    final materials = await Material.db.find(session);
    final txs = await TransactionRecord.db.find(session);
    final openDisputes = await Dispute.db.count(
      session,
      where: (d) =>
          d.status.equals(DisputeStatuses.open) |
          d.status.equals(DisputeStatuses.underReview),
    );
    final facilities = await Facility.db.count(
      session,
      where: (f) => f.status.equals('active'),
    );

    final totalKg = materials.fold<double>(0, (s, m) => s + m.quantityKg);
    final totalCo2 = materials.fold<double>(0, (s, m) => s + m.co2OffsetKg);
    final txVol = txs.fold<double>(0, (s, t) => s + t.amount);

    return PlatformAnalytics.db.insertRow(
      session,
      PlatformAnalytics(
        snapshotDate: now,
        totalUsers: users,
        activeListings: activeListings,
        totalCollections: collections,
        totalMaterialKg: totalKg,
        totalCo2SavedKg: totalCo2,
        totalTransactionVolume: txVol,
        openDisputes: openDisputes,
        activeFacilities: facilities,
        createdAt: now,
      ),
    );
  }
}
