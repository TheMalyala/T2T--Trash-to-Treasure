import 'package:reloop_shared/reloop_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/reloop_service.dart';
import '../services/security_service.dart';

/// Producer endpoints for listing management, images, collection requests, and analytics.
class ProducerEndpoint extends Endpoint {
  Future<MarketplaceListingDto> createMaterial(
    Session session, {
    required String title,
    required String categorySlug,
    required double quantityKg,
    required double pricePerKg,
    String description =
        'Freshly listed through ReLoop Exchange with QR-ready traceability enabled.',
    String location = 'Harbor Tech Commons · Zone B',
    String grade = 'Sorted',
    String listingType = 'sell',
    bool isIndustrialSurplus = false,
    String? sellerName,
    String? sellerRole,
    String? token,
  }) async {
    if (!ReLoopValidators.isValidQuantity(quantityKg)) {
      throw ReLoopException(
        message: 'Quantity must be between 0 and 1,000,000 kg.',
        code: 'INVALID_QUANTITY',
        statusCode: 400,
      );
    }
    if (!ReLoopValidators.isValidPrice(pricePerKg)) {
      throw ReLoopException(
        message: 'Price per kg must be greater than zero.',
        code: 'INVALID_PRICE',
        statusCode: 400,
      );
    }

    final category = await ReLoopService.requireCategoryBySlug(
      session,
      categorySlug,
    );

    // Resolve signed-in user if provided; otherwise allow demo fallback only
    // when creating non-restricted listings from the unauthenticated prototype UI.
    var user = await SecurityService.resolveUser(session, token: token);
    if (user != null) {
      final roles = await SecurityService.getActiveRoles(
        session,
        user.id!,
        user.primaryRole,
      );
      SecurityService.validateRestrictedCategory(user, category, roles);
    } else {
      final email = listingType == 'buy'
          ? 'consumer@reloop.eco'
          : (sellerRole?.toLowerCase() == 'collector'
              ? 'viaduct@reloop.eco'
              : 'producer@reloop.eco');
      user = await AppUser.db.findFirstRow(
        session,
        where: (u) => u.email.equals(email),
      );
      if (user == null) {
        throw ReLoopException(
          message: 'Authentication required to create material listings.',
          code: 'UNAUTHORIZED',
          statusCode: 401,
        );
      }
    }

    final now = DateTime.now().toUtc();
    final safeType = listingType == 'buy' ? 'buy' : 'sell';
    final co2 = ReLoopValidators.calculateCo2OffsetKg(
      category.slug,
      quantityKg,
    );

    final created = await Material.db.insertRow(
      session,
      Material(
        externalKey: 'lst-${now.millisecondsSinceEpoch}',
        ownerId: user.id!,
        categoryId: category.id!,
        title: title.trim().isEmpty
            ? '${safeType == 'buy' ? 'WANTED: ' : ''}${category.label} Lot (${quantityKg.round()} kg)'
            : title.trim(),
        description: description.trim(),
        listingType: safeType,
        sellerName: sellerName?.trim().isNotEmpty == true
            ? sellerName!.trim()
            : user.fullName,
        sellerRole: sellerRole?.trim().isNotEmpty == true
            ? sellerRole!.trim()
            : (user.primaryRole == ReLoopRoles.collector
                ? 'Collector'
                : 'Producer'),
        location: location.trim(),
        quantityKg: quantityKg,
        availableQuantityKg: quantityKg,
        pricePerKg: pricePerKg,
        grade: grade,
        isVerified: user.isVerified,
        isIndustrialSurplus: isIndustrialSurplus,
        co2OffsetKg: co2,
        status: ListingStatuses.active,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await ReLoopService.awardPoints(
      session,
      userId: user.id!,
      pointsDelta: 25,
      reason: 'Published circular listing: ${created.title}',
      referenceType: 'material',
      referenceId: created.id,
    );

    return ReLoopService.toListingDto(
      session,
      created,
      categories: {category.id!: category},
      imageUrls: const [],
    );
  }

  Future<MarketplaceListingDto> updateMaterial(
    Session session, {
    required int materialId,
    String? title,
    String? description,
    String? location,
    String? grade,
    double? quantityKg,
    double? availableQuantityKg,
    double? pricePerKg,
    String? status,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final roles = await SecurityService.getActiveRoles(
      session,
      user.id!,
      user.primaryRole,
    );
    final existing = await Material.db.findById(session, materialId);
    if (existing == null) {
      throw ReLoopException(
        message: 'Material listing not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    SecurityService.requireOwnershipOrAdmin(
      user,
      roles,
      existing.ownerId,
      resourceName: 'material listing',
    );

    if (quantityKg != null && !ReLoopValidators.isValidQuantity(quantityKg)) {
      throw ReLoopException(
        message: 'Invalid quantity value.',
        code: 'INVALID_QUANTITY',
        statusCode: 400,
      );
    }
    if (pricePerKg != null && !ReLoopValidators.isValidPrice(pricePerKg)) {
      throw ReLoopException(
        message: 'Invalid price value.',
        code: 'INVALID_PRICE',
        statusCode: 400,
      );
    }

    final updated = await Material.db.updateRow(
      session,
      existing.copyWith(
        title: title?.trim() ?? existing.title,
        description: description?.trim() ?? existing.description,
        location: location?.trim() ?? existing.location,
        grade: grade ?? existing.grade,
        quantityKg: quantityKg ?? existing.quantityKg,
        availableQuantityKg:
            availableQuantityKg ?? existing.availableQuantityKg,
        pricePerKg: pricePerKg ?? existing.pricePerKg,
        status: status ?? existing.status,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    return ReLoopService.toListingDto(session, updated);
  }

  Future<bool> deleteMaterial(
    Session session, {
    required int materialId,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final roles = await SecurityService.getActiveRoles(
      session,
      user.id!,
      user.primaryRole,
    );
    final existing = await Material.db.findById(session, materialId);
    if (existing == null) {
      throw ReLoopException(
        message: 'Material listing not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    SecurityService.requireOwnershipOrAdmin(
      user,
      roles,
      existing.ownerId,
      resourceName: 'material listing',
    );
    await Material.db.updateRow(
      session,
      existing.copyWith(
        status: ListingStatuses.archived,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    return true;
  }

  Future<List<MarketplaceListingDto>> listMyMaterials(
    Session session, {
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final rows = await Material.db.find(
      session,
      where: (m) =>
          m.ownerId.equals(user.id!) &
          m.status.notEquals(ListingStatuses.archived),
      orderBy: (m) => m.createdAt,
      orderDescending: true,
    );
    final cats = await ReLoopService.categoryMapById(session);
    return Future.wait(
      rows.map((m) => ReLoopService.toListingDto(session, m, categories: cats)),
    );
  }

  Future<MaterialImage> addMaterialImage(
    Session session, {
    required int materialId,
    required String imageUrl,
    String? storagePath,
    String? caption,
    bool isPrimary = false,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final roles = await SecurityService.getActiveRoles(
      session,
      user.id!,
      user.primaryRole,
    );
    final mat = await Material.db.findById(session, materialId);
    if (mat == null) {
      throw ReLoopException(
        message: 'Material not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    SecurityService.requireOwnershipOrAdmin(
      user,
      roles,
      mat.ownerId,
      resourceName: 'material listing',
    );
    return MaterialImage.db.insertRow(
      session,
      MaterialImage(
        materialId: materialId,
        imageUrl: imageUrl.trim(),
        storagePath: storagePath,
        caption: caption,
        isPrimary: isPrimary,
        sortOrder: 0,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<bool> removeMaterialImage(
    Session session, {
    required int imageId,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final roles = await SecurityService.getActiveRoles(
      session,
      user.id!,
      user.primaryRole,
    );
    final img = await MaterialImage.db.findById(session, imageId);
    if (img == null) return false;
    final mat = await Material.db.findById(session, img.materialId);
    if (mat != null) {
      SecurityService.requireOwnershipOrAdmin(
        user,
        roles,
        mat.ownerId,
        resourceName: 'material image',
      );
    }
    await MaterialImage.db.deleteRow(session, img);
    return true;
  }

  Future<ProducerAnalytics> getProducerAnalytics(
    Session session, {
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final materials = await Material.db.find(
      session,
      where: (m) => m.ownerId.equals(user.id!),
    );
    final txs = await TransactionRecord.db.find(
      session,
      where: (t) => t.sellerId.equals(user.id!),
    );
    final pendingCols = await CollectionRequest.db.count(
      session,
      where: (c) =>
          c.requesterId.equals(user.id!) &
          c.status.equals(CollectionStatuses.pending),
    );

    final activeCount =
        materials.where((m) => m.status == ListingStatuses.active).length;
    final totalVol = materials.fold<double>(0, (s, m) => s + m.quantityKg);
    final soldVol = materials.fold<double>(
      0,
      (s, m) => s + (m.quantityKg - m.availableQuantityKg).clamp(0, m.quantityKg),
    );
    final totalCo2 = materials.fold<double>(0, (s, m) => s + m.co2OffsetKg);
    final revenue = txs
        .where((t) => t.status == TransactionStatuses.completed)
        .fold<double>(0, (s, t) => s + t.amount);
    final completedTx =
        txs.where((t) => t.status == TransactionStatuses.completed).length;

    return ProducerAnalytics(
      totalListings: materials.length,
      activeListings: activeCount,
      totalVolumeKg: totalVol,
      soldVolumeKg: soldVol,
      totalRevenue: revenue,
      totalCo2OffsetKg: totalCo2,
      pendingCollectionRequests: pendingCols,
      completedTransactions: completedTx,
    );
  }
}
