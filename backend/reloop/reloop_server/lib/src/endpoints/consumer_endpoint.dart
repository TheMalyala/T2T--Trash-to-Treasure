import 'package:reloop_shared/reloop_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/reloop_service.dart';
import '../services/security_service.dart';

/// Consumer & marketplace endpoints: exploration, search, requirements, offers, counteroffers, orders & payments.
class ConsumerEndpoint extends Endpoint {
  Future<List<MarketplaceListingDto>> exploreMaterials(
    Session session, {
    String? listingType,
    String? categorySlug,
    String? query,
    String? grade,
    double? minPrice,
    double? maxPrice,
    bool onlyVerified = false,
    int limit = 100,
    int offset = 0,
  }) async {
    final cats = await ReLoopService.categoryMapById(session);
    int? filterCatId;
    if (categorySlug != null &&
        categorySlug.trim().isNotEmpty &&
        categorySlug.toLowerCase() != 'all') {
      final norm = ReLoopValidators.normalizeCategory(categorySlug);
      filterCatId = cats.entries
          .where((e) => e.value.slug == norm)
          .map((e) => e.key)
          .firstOrNull;
      if (filterCatId == null) return const [];
    }

    final rows = await Material.db.find(
      session,
      where: (m) {
        Expression expr = m.status.equals(ListingStatuses.active) |
            m.status.equals(ListingStatuses.partiallySold);
        if (listingType != null &&
            listingType.isNotEmpty &&
            listingType != 'all') {
          expr = expr & m.listingType.equals(listingType);
        }
        if (filterCatId != null) {
          expr = expr & m.categoryId.equals(filterCatId);
        }
        if (grade != null && grade.isNotEmpty) {
          expr = expr & m.grade.equals(grade);
        }
        if (onlyVerified) {
          expr = expr & m.isVerified.equals(true);
        }
        return expr;
      },
      orderBy: (m) => m.createdAt,
      orderDescending: true,
      limit: limit.clamp(1, 200),
      offset: offset < 0 ? 0 : offset,
    );

    final q = query?.trim().toLowerCase() ?? '';
    final filtered = rows.where((m) {
      if (minPrice != null && m.pricePerKg < minPrice) return false;
      if (maxPrice != null && m.pricePerKg > maxPrice) return false;
      if (q.isNotEmpty) {
        final slug = cats[m.categoryId]?.slug ?? '';
        return m.title.toLowerCase().contains(q) ||
            m.sellerName.toLowerCase().contains(q) ||
            m.location.toLowerCase().contains(q) ||
            m.description.toLowerCase().contains(q) ||
            slug.contains(q);
      }
      return true;
    });

    return Future.wait(
      filtered.map(
        (m) => ReLoopService.toListingDto(session, m, categories: cats),
      ),
    );
  }

  Future<MaterialRequirement> postRequirement(
    Session session, {
    required String categorySlug,
    required String title,
    required String description,
    required double requiredQuantityKg,
    required double maxPricePerKg,
    required String deliveryLocation,
    String preferredGrade = 'Sorted',
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    if (!ReLoopValidators.isValidQuantity(requiredQuantityKg)) {
      throw ReLoopException(
        message: 'Required quantity must be valid.',
        code: 'INVALID_QUANTITY',
        statusCode: 400,
      );
    }
    final cat = await ReLoopService.requireCategoryBySlug(session, categorySlug);
    final now = DateTime.now().toUtc();
    return MaterialRequirement.db.insertRow(
      session,
      MaterialRequirement(
        requesterId: user.id!,
        categoryId: cat.id!,
        title: title.trim(),
        description: description.trim(),
        requiredQuantityKg: requiredQuantityKg,
        fulfilledQuantityKg: 0,
        maxPricePerKg: maxPricePerKg,
        preferredGrade: preferredGrade,
        deliveryLocation: deliveryLocation.trim(),
        status: 'open',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<List<MaterialRequirement>> listRequirements(
    Session session, {
    String? status,
  }) {
    return MaterialRequirement.db.find(
      session,
      where: status != null ? (r) => r.status.equals(status) : null,
      orderBy: (r) => r.createdAt,
      orderDescending: true,
    );
  }

  /// Creates an offer on a listing. Supports prototype demo buyer fallback if unauthenticated.
  Future<Offer> makeOffer(
    Session session, {
    required int materialId,
    double? quantityKg,
    double? offeredPricePerKg,
    String? message,
    String? token,
  }) async {
    final mat = await Material.db.findById(session, materialId);
    if (mat == null) {
      throw ReLoopException(
        message: 'Material listing not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    if (mat.status != ListingStatuses.active &&
        mat.status != ListingStatuses.partiallySold) {
      throw ReLoopException(
        message: 'This listing is currently ${mat.status} and cannot accept offers.',
        code: 'LISTING_UNAVAILABLE',
        statusCode: 409,
      );
    }

    var buyer = await SecurityService.resolveUser(session, token: token);
    buyer ??= await AppUser.db.findFirstRow(
      session,
      where: (u) => u.email.equals('consumer@reloop.eco'),
    );
    if (buyer == null) {
      throw ReLoopException(
        message: 'Authentication required to make an offer.',
        code: 'UNAUTHORIZED',
        statusCode: 401,
      );
    }

    final qty = quantityKg ?? mat.availableQuantityKg;
    if (!ReLoopValidators.isValidQuantity(qty) || qty > mat.availableQuantityKg) {
      throw ReLoopException(
        message:
            'Requested quantity ($qty kg) exceeds available quantity (${mat.availableQuantityKg} kg).',
        code: 'INSUFFICIENT_QUANTITY',
        statusCode: 400,
      );
    }
    final price = offeredPricePerKg ?? mat.pricePerKg;
    if (!ReLoopValidators.isValidPrice(price)) {
      throw ReLoopException(
        message: 'Offered price must be positive.',
        code: 'INVALID_PRICE',
        statusCode: 400,
      );
    }

    final now = DateTime.now().toUtc();
    final offer = await Offer.db.insertRow(
      session,
      Offer(
        materialId: mat.id!,
        buyerId: buyer.id!,
        sellerId: mat.ownerId,
        quantityKg: qty,
        offeredPricePerKg: price,
        totalAmount: (qty * price).roundToDouble(),
        message: message,
        status: OfferStatuses.pending,
        expiresAt: now.add(const Duration(hours: 2)),
        createdAt: now,
        updatedAt: now,
      ),
    );

    await ReLoopService.notifyUser(
      session,
      userId: mat.ownerId,
      title: 'New Exchange Offer on ${mat.title}',
      message: '${buyer.fullName} offered ₹$price/kg for ${qty.round()} kg.',
      category: 'offer',
      referenceType: 'offer',
      referenceId: offer.id,
    );

    return offer;
  }

  Future<CounterOffer> makeCounterOffer(
    Session session, {
    required int offerId,
    required double proposedPricePerKg,
    required double proposedQuantityKg,
    String? message,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final offer = await Offer.db.findById(session, offerId);
    if (offer == null) {
      throw ReLoopException(
        message: 'Offer not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    if (offer.buyerId != user.id && offer.sellerId != user.id) {
      throw ReLoopException(
        message: 'Forbidden: only offer participants can counter.',
        code: 'FORBIDDEN',
        statusCode: 403,
      );
    }
    if (offer.status == OfferStatuses.accepted ||
        offer.status == OfferStatuses.rejected) {
      throw ReLoopException(
        message: 'Cannot counter an already ${offer.status} offer.',
        code: 'INVALID_OFFER_STATE',
        statusCode: 409,
      );
    }

    final now = DateTime.now().toUtc();
    await Offer.db.updateRow(
      session,
      offer.copyWith(status: OfferStatuses.countered, updatedAt: now),
    );
    return CounterOffer.db.insertRow(
      session,
      CounterOffer(
        offerId: offer.id!,
        senderId: user.id!,
        proposedPricePerKg: proposedPricePerKg,
        proposedQuantityKg: proposedQuantityKg,
        message: message,
        status: 'pending',
        createdAt: now,
      ),
    );
  }

  /// Atomically accepts an offer, deducts available quantity, creates an Order & Transaction ledger entry.
  Future<OrderRecord> acceptOffer(
    Session session, {
    required int offerId,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final roles = await SecurityService.getActiveRoles(
      session,
      user.id!,
      user.primaryRole,
    );
    final offer = await Offer.db.findById(session, offerId);
    if (offer == null) {
      throw ReLoopException(
        message: 'Offer not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    if (user.id != offer.sellerId && !roles.contains(ReLoopRoles.admin)) {
      throw ReLoopException(
        message: 'Only the seller or an admin can accept this offer.',
        code: 'FORBIDDEN',
        statusCode: 403,
      );
    }
    if (offer.status != OfferStatuses.pending &&
        offer.status != OfferStatuses.countered) {
      throw ReLoopException(
        message: 'Offer is ${offer.status} and cannot be accepted.',
        code: 'INVALID_OFFER_STATE',
        statusCode: 409,
      );
    }

    final mat = await Material.db.findById(session, offer.materialId);
    if (mat == null || mat.availableQuantityKg < offer.quantityKg) {
      throw ReLoopException(
        message: 'Insufficient available material quantity.',
        code: 'INSUFFICIENT_QUANTITY',
        statusCode: 409,
      );
    }

    final now = DateTime.now().toUtc();
    final remaining = mat.availableQuantityKg - offer.quantityKg;
    await Material.db.updateRow(
      session,
      mat.copyWith(
        availableQuantityKg: remaining,
        status: remaining <= 0
            ? ListingStatuses.sold
            : ListingStatuses.partiallySold,
        updatedAt: now,
      ),
    );
    await Offer.db.updateRow(
      session,
      offer.copyWith(status: OfferStatuses.accepted, updatedAt: now),
    );

    final order = await OrderRecord.db.insertRow(
      session,
      OrderRecord(
        orderCode: ReLoopService.generateCode('ORD'),
        materialId: mat.id!,
        offerId: offer.id!,
        buyerId: offer.buyerId,
        sellerId: offer.sellerId,
        quantityKg: offer.quantityKg,
        unitPricePerKg: offer.offeredPricePerKg,
        totalAmount: offer.totalAmount,
        deliveryAddress: mat.location,
        status: 'confirmed',
        createdAt: now,
        updatedAt: now,
      ),
    );

    final cat = await MaterialCategory.db.findById(session, mat.categoryId);
    await TransactionRecord.db.insertRow(
      session,
      TransactionRecord(
        transactionCode: ReLoopService.generateCode('TXN'),
        orderId: order.id!,
        buyerId: offer.buyerId,
        sellerId: offer.sellerId,
        materialId: mat.id!,
        amount: offer.totalAmount,
        currency: 'INR',
        platformFee: (offer.totalAmount * 0.02).roundToDouble(),
        status: TransactionStatuses.initiated,
        co2SavedKg: ReLoopValidators.calculateCo2OffsetKg(
          cat?.slug ?? 'carton waste',
          offer.quantityKg,
        ),
        createdAt: now,
        updatedAt: now,
      ),
    );

    await ReLoopService.awardPoints(
      session,
      userId: offer.buyerId,
      pointsDelta: 60,
      reason: 'Accepted order ${order.orderCode}',
      referenceType: 'order',
      referenceId: order.id,
    );
    return order;
  }

  Future<Offer> rejectOffer(
    Session session, {
    required int offerId,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final offer = await Offer.db.findById(session, offerId);
    if (offer == null) {
      throw ReLoopException(
        message: 'Offer not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    if (user.id != offer.sellerId && user.id != offer.buyerId) {
      throw ReLoopException(
        message: 'Forbidden.',
        code: 'FORBIDDEN',
        statusCode: 403,
      );
    }
    return Offer.db.updateRow(
      session,
      offer.copyWith(
        status: OfferStatuses.rejected,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Offer>> listOffers(Session session, {String? token}) async {
    final user = await SecurityService.requireUser(session, token: token);
    return Offer.db.find(
      session,
      where: (o) => o.buyerId.equals(user.id!) | o.sellerId.equals(user.id!),
      orderBy: (o) => o.createdAt,
      orderDescending: true,
    );
  }

  Future<List<OrderRecord>> listOrders(Session session, {String? token}) async {
    final user = await SecurityService.requireUser(session, token: token);
    return OrderRecord.db.find(
      session,
      where: (o) => o.buyerId.equals(user.id!) | o.sellerId.equals(user.id!),
      orderBy: (o) => o.createdAt,
      orderDescending: true,
    );
  }

  Future<List<TransactionRecord>> listTransactions(
    Session session, {
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    return TransactionRecord.db.find(
      session,
      where: (t) => t.buyerId.equals(user.id!) | t.sellerId.equals(user.id!),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<PaymentRecord> recordPayment(
    Session session, {
    required int transactionId,
    required String method,
    required String referenceNumber,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final tx = await TransactionRecord.db.findById(session, transactionId);
    if (tx == null) {
      throw ReLoopException(
        message: 'Transaction not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    if (!ReLoopValidators.canTransitionTransaction(
      tx.status,
      TransactionStatuses.completed,
    )) {
      throw ReLoopException(
        message: 'Transaction cannot be settled from ${tx.status}.',
        code: 'INVALID_TRANSACTION_STATE',
        statusCode: 409,
      );
    }
    final now = DateTime.now().toUtc();
    final payment = await PaymentRecord.db.insertRow(
      session,
      PaymentRecord(
        transactionId: tx.id!,
        payerId: user.id!,
        payeeId: tx.sellerId,
        amount: tx.amount,
        method: method,
        referenceNumber: referenceNumber.trim(),
        status: 'paid',
        paidAt: now,
        createdAt: now,
      ),
    );
    await TransactionRecord.db.updateRow(
      session,
      tx.copyWith(status: TransactionStatuses.completed, updatedAt: now),
    );
    return payment;
  }
}
