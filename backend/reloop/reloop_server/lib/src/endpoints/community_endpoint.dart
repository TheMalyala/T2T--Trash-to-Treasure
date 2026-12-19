import 'package:reloop_shared/reloop_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/reloop_service.dart';
import '../services/security_service.dart';

/// Trust & community endpoints: ratings, reviews, disputes, evidence, rewards & notifications.
class CommunityEndpoint extends Endpoint {
  Future<Rating> submitRating(
    Session session, {
    required int targetUserId,
    required int score,
    int? transactionId,
    int? collectionRequestId,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    if (!ReLoopValidators.isValidRating(score)) {
      throw ReLoopException(
        message: 'Rating score must be between 1 and 5.',
        code: 'INVALID_RATING',
        statusCode: 400,
      );
    }
    final rating = await Rating.db.insertRow(
      session,
      Rating(
        raterId: user.id!,
        targetUserId: targetUserId,
        transactionId: transactionId,
        collectionRequestId: collectionRequestId,
        score: score,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    final allRatings = await Rating.db.find(
      session,
      where: (r) => r.targetUserId.equals(targetUserId),
    );
    final avg = allRatings.fold<int>(0, (s, r) => s + r.score) /
        allRatings.length;
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (p) => p.userId.equals(targetUserId),
    );
    if (profile != null) {
      await UserProfile.db.updateRow(
        session,
        profile.copyWith(ratingAvg: (avg * 10).roundToDouble() / 10),
      );
    }
    return rating;
  }

  Future<Review> submitReview(
    Session session, {
    required int targetUserId,
    required String comment,
    int? ratingId,
    String? tagsJson,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    return Review.db.insertRow(
      session,
      Review(
        authorId: user.id!,
        targetUserId: targetUserId,
        ratingId: ratingId,
        comment: comment.trim(),
        tagsJson: tagsJson,
        isVisible: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Review>> listReviews(Session session, int targetUserId) {
    return Review.db.find(
      session,
      where: (r) =>
          r.targetUserId.equals(targetUserId) & r.isVisible.equals(true),
      orderBy: (r) => r.createdAt,
      orderDescending: true,
    );
  }

  Future<Dispute> createDispute(
    Session session, {
    required String reason,
    required String description,
    int? againstUserId,
    int? transactionId,
    int? collectionRequestId,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final now = DateTime.now().toUtc();
    final dispute = await Dispute.db.insertRow(
      session,
      Dispute(
        disputeCode: ReLoopService.generateCode('DSP'),
        raisedByUserId: user.id!,
        againstUserId: againstUserId,
        transactionId: transactionId,
        collectionRequestId: collectionRequestId,
        reason: reason.trim(),
        description: description.trim(),
        status: DisputeStatuses.open,
        createdAt: now,
        updatedAt: now,
      ),
    );
    if (transactionId != null) {
      final tx = await TransactionRecord.db.findById(session, transactionId);
      if (tx != null &&
          ReLoopValidators.canTransitionTransaction(
            tx.status,
            TransactionStatuses.disputed,
          )) {
        await TransactionRecord.db.updateRow(
          session,
          tx.copyWith(status: TransactionStatuses.disputed, updatedAt: now),
        );
      }
    }
    return dispute;
  }

  Future<DisputeEvidence> addDisputeEvidence(
    Session session, {
    required int disputeId,
    required String evidenceType,
    required String evidenceUrl,
    String? description,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    return DisputeEvidence.db.insertRow(
      session,
      DisputeEvidence(
        disputeId: disputeId,
        submittedByUserId: user.id!,
        evidenceType: evidenceType.trim(),
        evidenceUrl: evidenceUrl.trim(),
        description: description,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Dispute>> listMyDisputes(Session session, {String? token}) async {
    final user = await SecurityService.requireUser(session, token: token);
    return Dispute.db.find(
      session,
      where: (d) =>
          d.raisedByUserId.equals(user.id!) |
          d.againstUserId.equals(user.id!),
      orderBy: (d) => d.createdAt,
      orderDescending: true,
    );
  }

  Future<Reward> getRewardWallet(Session session, {String? token}) async {
    final user = await SecurityService.requireUser(session, token: token);
    return ReLoopService.ensureRewardWallet(session, user.id!);
  }

  Future<List<RewardTransaction>> listRewardTransactions(
    Session session, {
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    return RewardTransaction.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<List<NotificationRecord>> listNotifications(
    Session session, {
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    return NotificationRecord.db.find(
      session,
      where: (n) => n.userId.equals(user.id!),
      orderBy: (n) => n.createdAt,
      orderDescending: true,
    );
  }

  Future<NotificationRecord?> markNotificationRead(
    Session session, {
    required int notificationId,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final n = await NotificationRecord.db.findById(session, notificationId);
    if (n == null || n.userId != user.id) return null;
    return NotificationRecord.db.updateRow(session, n.copyWith(isRead: true));
  }
}
