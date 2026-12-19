import 'dart:convert';
import 'dart:math';

import 'package:reloop_shared/reloop_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/reloop_service.dart';
import '../services/security_service.dart';

/// Collector directory, pickup booking, assignment acceptance, partial collections, and delivery verification.
class CollectorEndpoint extends Endpoint {
  static final Random _rng = Random();

  Future<List<CollectorProfileDto>> listCollectors(Session session) async {
    final collectors = await AppUser.db.find(
      session,
      where: (u) =>
          u.primaryRole.equals(ReLoopRoles.collector) &
          u.status.equals('active'),
    );
    final results = <CollectorProfileDto>[];
    for (final c in collectors) {
      final profile = await UserProfile.db.findFirstRow(
        session,
        where: (p) => p.userId.equals(c.id!),
      );
      final accepts = ReLoopService.decodeStringList(
        profile?.acceptedMaterialsJson,
      );
      results.add(
        CollectorProfileDto(
          id: 'col-${c.id}',
          numericId: c.id!,
          name: c.fullName,
          zone: profile?.zone ?? 'Harbor District',
          vehicle: profile?.vehicleType ?? 'EV Cargo Carrier',
          rating: profile?.ratingAvg ?? 4.9,
          completedPickups: profile?.completedPickups ?? 0,
          etaMin: profile?.etaMinutes ?? 20,
          accepts: accepts.isEmpty
              ? [ReLoopMaterialSlugs.paperWaste, ReLoopMaterialSlugs.cartonWaste]
              : accepts,
          verified: c.isVerified,
        ),
      );
    }
    return results;
  }

  Future<List<PickupSummaryDto>> listPickups(
    Session session, {
    String? status,
  }) async {
    final rows = await CollectionRequest.db.find(
      session,
      where: status != null ? (c) => c.status.equals(status) : null,
      orderBy: (c) => c.createdAt,
      orderDescending: true,
    );
    return rows.map(ReLoopService.toPickupSummaryDto).toList();
  }

  /// Books a pickup request, auto-assigns a nearby collector, creates a MaterialBatch,
  /// and initializes full QR tracking + 5-step lifecycle checkpoints.
  Future<PickupSummaryDto> bookPickup(
    Session session, {
    required String address,
    required List<String> materials,
    required double estimatedKg,
    required String slot,
    String? notes,
    int? preferredCollectorId,
    String? token,
  }) async {
    if (!ReLoopValidators.isValidQuantity(estimatedKg)) {
      throw ReLoopException(
        message: 'Estimated weight must be positive and under 1,000,000 kg.',
        code: 'INVALID_QUANTITY',
        statusCode: 400,
      );
    }
    if (materials.isEmpty) {
      throw ReLoopException(
        message: 'Select at least one material stream.',
        code: 'EMPTY_MATERIALS',
        statusCode: 400,
      );
    }
    final normalizedMats =
        materials.map(ReLoopValidators.normalizeCategory).toList();

    var requester = await SecurityService.resolveUser(session, token: token);
    requester ??= await AppUser.db.findFirstRow(
      session,
      where: (u) => u.email.equals('producer@reloop.eco'),
    );
    if (requester == null) {
      throw ReLoopException(
        message: 'Authentication required to book a pickup.',
        code: 'UNAUTHORIZED',
        statusCode: 401,
      );
    }

    // Calculate payout estimate on the server using live DB category rates
    final cats = await MaterialCategory.db.find(session);
    final rateMap = {for (final c in cats) c.slug: c};
    var avgRate = 0.0;
    for (final slug in normalizedMats) {
      avgRate += rateMap[slug]?.avgRatePerKg ?? 14.0;
    }
    avgRate = avgRate / normalizedMats.length;
    final estimatedPayout = (avgRate * estimatedKg).roundToDouble();

    // Assign a collector
    AppUser? assigned;
    if (preferredCollectorId != null) {
      assigned = await AppUser.db.findById(session, preferredCollectorId);
    }
    if (assigned == null) {
      final allCols = await AppUser.db.find(
        session,
        where: (u) => u.primaryRole.equals(ReLoopRoles.collector),
      );
      if (allCols.isNotEmpty) {
        assigned = allCols[_rng.nextInt(allCols.length)];
      }
    }

    final now = DateTime.now().toUtc();
    var trackingId = ReLoopService.generateTrackingId();
    while (await CollectionRequest.db.findFirstRow(
          session,
          where: (c) => c.trackingId.equals(trackingId),
        ) !=
        null) {
      trackingId = ReLoopService.generateTrackingId();
    }

    final req = await CollectionRequest.db.insertRow(
      session,
      CollectionRequest(
        trackingId: trackingId,
        requesterId: requester.id!,
        address: address.trim(),
        materialsJson: jsonEncode(normalizedMats),
        estimatedKg: estimatedKg,
        actualCollectedKg: 0,
        estimatedPayout: estimatedPayout,
        slot: slot,
        status: assigned != null
            ? CollectionStatuses.assigned
            : CollectionStatuses.pending,
        statusStep: 0,
        isPartialAllowed: true,
        collectorName: assigned?.fullName ?? 'Pending Assignment',
        notes: notes,
        createdAt: now,
        updatedAt: now,
      ),
    );

    if (assigned != null) {
      await CollectionAssignment.db.insertRow(
        session,
        CollectionAssignment(
          collectionRequestId: req.id!,
          collectorId: assigned.id!,
          status: 'assigned',
          estimatedArrivalMinutes: 18,
          assignedAt: now,
          updatedAt: now,
        ),
      );
      await ReLoopService.notifyUser(
        session,
        userId: assigned.id!,
        title: 'New Pickup Assignment: $trackingId',
        message: 'Collect ~${estimatedKg.round()} kg from ${req.address} ($slot).',
        category: 'collection',
        referenceType: 'collection_request',
        referenceId: req.id,
      );
    }

    // Create MaterialBatch + QRTracking + 5-step lifecycle immediately
    final primarySlug = normalizedMats.first;
    final primaryCat =
        rateMap[primarySlug] ??
        await ReLoopService.requireCategoryBySlug(session, primarySlug);

    final batch = await MaterialBatch.db.insertRow(
      session,
      MaterialBatch(
        batchCode: trackingId,
        categoryId: primaryCat.id!,
        ownerId: requester.id!,
        weightKg: estimatedKg,
        remainingWeightKg: estimatedKg,
        grade: 'Sorted',
        purityPercent: 95.0,
        originLocation: req.address,
        status: 'scheduled',
        createdAt: now,
        updatedAt: now,
      ),
    );

    final qr = await QRTracking.db.insertRow(
      session,
      QRTracking(
        trackingId: trackingId,
        qrPayload: 'reloop://trace/$trackingId',
        batchId: batch.id!,
        collectionRequestId: req.id!,
        currentOwnerId: requester.id!,
        materialSlug: primarySlug,
        weightKg: estimatedKg,
        origin: req.address,
        collectorName: req.collectorName ?? 'EV Collector',
        destination: 'EcoPaper & Carton Mill',
        currentStep: 0,
        co2SavedKg: ReLoopValidators.calculateCo2OffsetKg(
          primarySlug,
          estimatedKg,
        ),
        status: 'scheduled',
        createdAt: now,
        updatedAt: now,
      ),
    );

    await ReLoopService.createDefaultLifecycleStages(
      session,
      qr: qr,
      slot: slot,
      noteStep0:
          'Pickup booked for ${normalizedMats.join(', ')} (${estimatedKg.round()} kg est.).',
      completedUpToStep: 0,
      actorUserId: requester.id,
    );

    await MaterialHistory.db.insertRow(
      session,
      MaterialHistory(
        qrTrackingId: qr.id!,
        actorUserId: requester.id,
        eventType: 'pickup_booked',
        description:
            'Pickup scheduled at ${req.address} for ${estimatedKg.round()} kg.',
        location: req.address,
        weightKg: estimatedKg,
        createdAt: now,
      ),
    );

    await ReLoopService.awardPoints(
      session,
      userId: requester.id!,
      pointsDelta: 40,
      reason: 'Scheduled scrap collection $trackingId',
      referenceType: 'collection_request',
      referenceId: req.id,
    );

    return ReLoopService.toPickupSummaryDto(req);
  }

  Future<CollectionAssignment> respondToAssignment(
    Session session, {
    required int assignmentId,
    required bool accept,
    String? rejectionReason,
    String? token,
  }) async {
    final user = await SecurityService.requireAnyRole(
      session,
      [ReLoopRoles.collector],
      token: token,
    );
    final assignment = await CollectionAssignment.db.findById(
      session,
      assignmentId,
    );
    if (assignment == null) {
      throw ReLoopException(
        message: 'Assignment not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    final roles = await SecurityService.getActiveRoles(
      session,
      user.id!,
      user.primaryRole,
    );
    SecurityService.requireOwnershipOrAdmin(
      user,
      roles,
      assignment.collectorId,
      resourceName: 'collection assignment',
    );

    final now = DateTime.now().toUtc();
    final updated = await CollectionAssignment.db.updateRow(
      session,
      assignment.copyWith(
        status: accept ? 'accepted' : 'rejected',
        rejectionReason: accept ? null : rejectionReason,
        acceptedAt: accept ? now : null,
        rejectedAt: accept ? null : now,
        updatedAt: now,
      ),
    );

    final req = await CollectionRequest.db.findById(
      session,
      assignment.collectionRequestId,
    );
    if (req != null) {
      await CollectionRequest.db.updateRow(
        session,
        req.copyWith(
          status: accept
              ? CollectionStatuses.accepted
              : CollectionStatuses.pending,
          collectorName: accept ? user.fullName : 'Reassigning...',
          updatedAt: now,
        ),
      );
    }
    return updated;
  }

  Future<CollectionRecord> recordCollection(
    Session session, {
    required int collectionRequestId,
    required double collectedWeightKg,
    bool isPartial = false,
    bool confirmDelivery = false,
    int? destinationFacilityId,
    String? notes,
    String? token,
  }) async {
    final user = await SecurityService.requireAnyRole(
      session,
      [ReLoopRoles.collector],
      token: token,
    );
    if (!ReLoopValidators.isValidQuantity(collectedWeightKg)) {
      throw ReLoopException(
        message: 'Collected weight must be greater than zero.',
        code: 'INVALID_QUANTITY',
        statusCode: 400,
      );
    }

    final req = await CollectionRequest.db.findById(
      session,
      collectionRequestId,
    );
    if (req == null) {
      throw ReLoopException(
        message: 'Collection request not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    if (isPartial && !req.isPartialAllowed) {
      throw ReLoopException(
        message: 'Partial collection is not enabled for this request.',
        code: 'PARTIAL_NOT_ALLOWED',
        statusCode: 400,
      );
    }

    final now = DateTime.now().toUtc();
    final newTotalCollected = req.actualCollectedKg + collectedWeightKg;
    final status = confirmDelivery
        ? CollectionStatuses.delivered
        : (isPartial && newTotalCollected < req.estimatedKg
            ? CollectionStatuses.partialCollected
            : CollectionStatuses.pickedUp);
    final step = confirmDelivery ? 3 : 1;

    final ratio = req.estimatedKg > 0 ? collectedWeightKg / req.estimatedKg : 1.0;
    final payout = (req.estimatedPayout * ratio).roundToDouble();

    final record = await CollectionRecord.db.insertRow(
      session,
      CollectionRecord(
        collectionRequestId: req.id!,
        collectorId: user.id!,
        collectedWeightKg: collectedWeightKg,
        isPartial: isPartial,
        pickupConfirmedAt: now,
        deliveryConfirmedAt: confirmDelivery ? now : null,
        payoutAmount: payout,
        destinationFacilityId: destinationFacilityId,
        notes: notes,
        createdAt: now,
      ),
    );

    await QuantityVerification.db.insertRow(
      session,
      QuantityVerification(
        collectionRecordId: record.id!,
        verifiedByUserId: user.id!,
        claimedWeightKg: req.estimatedKg,
        verifiedWeightKg: collectedWeightKg,
        discrepancyKg: collectedWeightKg - req.estimatedKg,
        method: 'digital_scale',
        status: 'verified',
        notes: notes,
        verifiedAt: now,
      ),
    );

    await CollectionRequest.db.updateRow(
      session,
      req.copyWith(
        actualCollectedKg: newTotalCollected,
        status: status,
        statusStep: step,
        updatedAt: now,
      ),
    );

    // Sync QR lifecycle
    final qr = await QRTracking.db.findFirstRow(
      session,
      where: (q) => q.collectionRequestId.equals(req.id!),
    );
    if (qr != null) {
      await QRTracking.db.updateRow(
        session,
        qr.copyWith(
          currentStep: step,
          currentOwnerId: user.id!,
          status: status,
          updatedAt: now,
        ),
      );
      final stages = await MaterialLifecycle.db.find(
        session,
        where: (l) =>
            l.qrTrackingId.equals(qr.id!) & l.stepNumber.equals(step),
      );
      if (stages.isNotEmpty) {
        await MaterialLifecycle.db.updateRow(
          session,
          stages.first.copyWith(
            isCompleted: true,
            timestampLabel: ReLoopService.formatShortTimestamp(now),
            note:
                'Verified ${collectedWeightKg.toStringAsFixed(1)} kg on digital scale${isPartial ? " (partial)" : ""}.',
            updatedByUserId: user.id,
            completedAt: now,
          ),
        );
      }
      await MaterialHistory.db.insertRow(
        session,
        MaterialHistory(
          qrTrackingId: qr.id!,
          actorUserId: user.id,
          eventType: isPartial ? 'partial_collection' : 'pickup_confirmed',
          description: 'Recorded ${collectedWeightKg.toStringAsFixed(1)} kg.',
          location: req.address,
          weightKg: collectedWeightKg,
          createdAt: now,
        ),
      );
    }

    return record;
  }

  Future<List<CollectionRecord>> getCollectionHistory(
    Session session, {
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    return CollectionRecord.db.find(
      session,
      where: (r) => r.collectorId.equals(user.id!),
      orderBy: (r) => r.createdAt,
      orderDescending: true,
    );
  }
}
