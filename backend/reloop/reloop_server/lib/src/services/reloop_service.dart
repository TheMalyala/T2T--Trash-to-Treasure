import 'dart:convert';
import 'dart:math';

import 'package:reloop_shared/reloop_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Shared domain helpers reused by both Serverpod RPC endpoints and REST routes.
abstract final class ReLoopService {
  static final Random _rng = Random();

  static String formatRelativeTime(DateTime createdAt) {
    final diff = DateTime.now().toUtc().difference(createdAt.toUtc());
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    if (diff.inHours < 24) {
      return diff.inHours == 1 ? '1 hr ago' : '${diff.inHours} hrs ago';
    }
    if (diff.inDays == 1) return 'Yesterday';
    return '${diff.inDays} days ago';
  }

  static String formatShortTimestamp(DateTime dt) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final local = dt.toLocal();
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return '${local.day} ${months[local.month - 1]} · $hh:$mm';
  }

  static String generateTrackingId() {
    final year = DateTime.now().year;
    final numPart = 1000 + _rng.nextInt(9000);
    return 'RLP-$year-$numPart';
  }

  static String generateCode(String prefix) {
    final ts = DateTime.now().millisecondsSinceEpoch % 1000000;
    final rnd = 10 + _rng.nextInt(89);
    return '$prefix-$ts$rnd';
  }

  static List<String> decodeStringList(String? jsonStr) {
    if (jsonStr == null || jsonStr.trim().isEmpty) return const [];
    try {
      final decoded = jsonDecode(jsonStr);
      if (decoded is List) {
        return decoded.map((e) => e.toString()).toList();
      }
      return const [];
    } catch (_) {
      return const [];
    }
  }

  static Future<Map<int, MaterialCategory>> categoryMapById(
    Session session,
  ) async {
    final cats = await MaterialCategory.db.find(session);
    return {for (final c in cats) c.id!: c};
  }

  static Future<MaterialCategory> requireCategoryBySlug(
    Session session,
    String slugOrAlias,
  ) async {
    final normalized = ReLoopValidators.normalizeCategory(slugOrAlias);
    final cat = await MaterialCategory.db.findFirstRow(
      session,
      where: (c) => c.slug.equals(normalized),
    );
    if (cat == null) {
      throw ReLoopException(
        message: 'Unknown material category: $slugOrAlias',
        code: 'INVALID_CATEGORY',
        statusCode: 400,
      );
    }
    return cat;
  }

  static Future<MarketplaceListingDto> toListingDto(
    Session session,
    Material m, {
    Map<int, MaterialCategory>? categories,
    List<String>? imageUrls,
  }) async {
    final cat = categories?[m.categoryId] ??
        await MaterialCategory.db.findById(session, m.categoryId);
    final imgs = imageUrls ??
        (await MaterialImage.db.find(
          session,
          where: (i) => i.materialId.equals(m.id!),
          orderBy: (i) => i.sortOrder,
        ))
            .map((e) => e.imageUrl)
            .toList();

    return MarketplaceListingDto(
      id: m.externalKey ?? 'lst-${m.id}',
      numericId: m.id!,
      ownerId: m.ownerId,
      title: m.title,
      material: cat?.slug ?? ReLoopMaterialSlugs.cartonWaste,
      seller: m.sellerName,
      sellerRole: m.sellerRole,
      location: m.location,
      quantityKg: m.availableQuantityKg > 0 ? m.availableQuantityKg : m.quantityKg,
      availableQuantityKg: m.availableQuantityKg,
      pricePerKg: m.pricePerKg,
      grade: m.grade,
      verified: m.isVerified,
      postedAgo: formatRelativeTime(m.createdAt),
      description: m.description,
      type: m.listingType,
      co2OffsetKg: m.co2OffsetKg,
      status: m.status,
      isIndustrialSurplus: m.isIndustrialSurplus,
      imageUrls: imgs,
      createdAt: m.createdAt,
    );
  }

  static PickupSummaryDto toPickupSummaryDto(CollectionRequest req) {
    final mats = decodeStringList(req.materialsJson);
    final created = formatRelativeTime(req.createdAt);
    return PickupSummaryDto(
      id: 'pk-${req.id}',
      numericId: req.id!,
      trackingId: req.trackingId,
      address: req.address,
      materials: mats,
      estimatedKg: req.estimatedKg,
      actualCollectedKg: req.actualCollectedKg,
      estimatedPayout: req.estimatedPayout,
      slot: req.slot,
      status: req.status,
      statusStep: req.statusStep.clamp(0, 4),
      collectorName: req.collectorName ?? 'Assigning EV collector',
      createdAt: created == 'Just now' ? 'Just now' : formatShortTimestamp(req.createdAt),
      createdAtIso: req.createdAt,
    );
  }

  static Future<TraceRecordDto> toTraceRecordDto(
    Session session,
    QRTracking qr,
  ) async {
    final stages = await MaterialLifecycle.db.find(
      session,
      where: (l) => l.qrTrackingId.equals(qr.id!),
      orderBy: (l) => l.stepNumber,
    );

    final checkpoints = stages
        .map(
          (s) => TraceCheckpointDto(
            step: s.stepNumber,
            title: s.title,
            location: s.location,
            timestamp: s.timestampLabel,
            note: s.note,
            done: s.isCompleted,
          ),
        )
        .toList();

    return TraceRecordDto(
      trackingId: qr.trackingId,
      material: qr.materialSlug,
      weightKg: qr.weightKg,
      origin: qr.origin,
      collector: qr.collectorName,
      destination: qr.destination,
      currentStep: qr.currentStep.clamp(0, 4),
      co2SavedKg: qr.co2SavedKg,
      status: qr.status,
      qrPayload: qr.qrPayload,
      checkpoints: checkpoints,
    );
  }

  static Future<void> createDefaultLifecycleStages(
    Session session, {
    required QRTracking qr,
    required String slot,
    required String noteStep0,
    int completedUpToStep = 0,
    int? actorUserId,
  }) async {
    final now = DateTime.now().toUtc();
    final defs = <(int, String, String, String, String, String)>[
      (0, 'scrap', 'Your scrap logged', qr.origin, formatShortTimestamp(now), noteStep0),
      (1, 'picked-up', 'Picked up', 'En route', slot, 'Assigned to ${qr.collectorName}.'),
      (2, 'sorted', 'Sorted & graded', 'East Rail Sorting Yard', 'Pending', 'Optical sorting & moisture verification.'),
      (3, 'recycled', 'Recycled at mill', qr.destination, 'Pending', 'Feedstock intake confirmation.'),
      (4, 'made-new', 'Made new', 'Circular Product Line', 'Pending', 'Batch converted into recycled goods.'),
    ];
    for (final (step, key, title, loc, tsLabel, note) in defs) {
      final done = step <= completedUpToStep;
      await MaterialLifecycle.db.insertRow(
        session,
        MaterialLifecycle(
          qrTrackingId: qr.id!,
          stepNumber: step,
          stageKey: key,
          title: title,
          location: loc,
          timestampLabel: done ? tsLabel : 'Pending',
          note: note,
          isCompleted: done,
          updatedByUserId: actorUserId,
          completedAt: done ? now : null,
          createdAt: now,
        ),
      );
    }
  }

  static Future<Reward> ensureRewardWallet(
    Session session,
    int userId,
  ) async {
    final existing = await Reward.db.findFirstRow(
      session,
      where: (r) => r.userId.equals(userId),
    );
    if (existing != null) return existing;
    return Reward.db.insertRow(
      session,
      Reward(
        userId: userId,
        pointsBalance: 0,
        lifetimeEarned: 0,
        lifetimeRedeemed: 0,
        tier: 'Seed',
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  static String computeTier(int lifetimePoints) {
    if (lifetimePoints >= 5000) return 'Circular Champion';
    if (lifetimePoints >= 2000) return 'Eco Leader';
    if (lifetimePoints >= 500) return 'Green Loop';
    return 'Seed';
  }

  static Future<RewardTransaction> awardPoints(
    Session session, {
    required int userId,
    required int pointsDelta,
    required String reason,
    String? referenceType,
    int? referenceId,
  }) async {
    final wallet = await ensureRewardWallet(session, userId);
    final newBalance = max(0, wallet.pointsBalance + pointsDelta);
    final newEarned = pointsDelta > 0
        ? wallet.lifetimeEarned + pointsDelta
        : wallet.lifetimeEarned;
    final newRedeemed = pointsDelta < 0
        ? wallet.lifetimeRedeemed + pointsDelta.abs()
        : wallet.lifetimeRedeemed;

    await Reward.db.updateRow(
      session,
      wallet.copyWith(
        pointsBalance: newBalance,
        lifetimeEarned: newEarned,
        lifetimeRedeemed: newRedeemed,
        tier: computeTier(newEarned),
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    return RewardTransaction.db.insertRow(
      session,
      RewardTransaction(
        rewardId: wallet.id!,
        userId: userId,
        pointsDelta: pointsDelta,
        reason: reason,
        referenceType: referenceType,
        referenceId: referenceId,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  static Future<NotificationRecord> notifyUser(
    Session session, {
    required int userId,
    required String title,
    required String message,
    String category = 'general',
    String? referenceType,
    int? referenceId,
  }) {
    return NotificationRecord.db.insertRow(
      session,
      NotificationRecord(
        userId: userId,
        title: title,
        message: message,
        category: category,
        referenceType: referenceType,
        referenceId: referenceId,
        isRead: false,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  static Future<AdminAction> logAdminAction(
    Session session, {
    required int adminUserId,
    required String actionType,
    required String targetEntity,
    required int targetId,
    String? reason,
    Map<String, dynamic>? metadata,
  }) {
    return AdminAction.db.insertRow(
      session,
      AdminAction(
        adminUserId: adminUserId,
        actionType: actionType,
        targetEntity: targetEntity,
        targetId: targetId,
        reason: reason,
        metadataJson: metadata != null ? jsonEncode(metadata) : null,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }
}
