import 'package:reloop_shared/reloop_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/reloop_service.dart';
import '../services/security_service.dart';

/// Rental listings, rental requests/returns, repair services & repair jobs.
class RentalRepairEndpoint extends Endpoint {
  Future<List<RentalListing>> listRentalListings(Session session) {
    return RentalListing.db.find(
      session,
      orderBy: (r) => r.createdAt,
      orderDescending: true,
    );
  }

  Future<RentalListing> createRentalListing(
    Session session, {
    required String title,
    required String description,
    required String assetType,
    required double dailyRate,
    required String location,
    double depositAmount = 0,
    int availableUnits = 1,
    String? categorySlug,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    int? catId;
    if (categorySlug != null) {
      catId = (await ReLoopService.requireCategoryBySlug(session, categorySlug)).id;
    }
    final now = DateTime.now().toUtc();
    return RentalListing.db.insertRow(
      session,
      RentalListing(
        ownerId: user.id!,
        categoryId: catId,
        title: title.trim(),
        description: description.trim(),
        assetType: assetType.trim(),
        dailyRate: dailyRate,
        depositAmount: depositAmount,
        availableUnits: availableUnits < 1 ? 1 : availableUnits,
        location: location.trim(),
        condition: 'good',
        status: 'available',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<RentalRequest> requestRental(
    Session session, {
    required int rentalListingId,
    required int unitsRequested,
    required DateTime startDate,
    required DateTime endDate,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final listing = await RentalListing.db.findById(session, rentalListingId);
    if (listing == null || listing.availableUnits < unitsRequested) {
      throw ReLoopException(
        message: 'Requested units are unavailable for rental.',
        code: 'UNAVAILABLE',
        statusCode: 409,
      );
    }
    final days = endDate.difference(startDate).inDays.clamp(1, 365);
    final now = DateTime.now().toUtc();
    final req = await RentalRequest.db.insertRow(
      session,
      RentalRequest(
        rentalListingId: listing.id!,
        renterId: user.id!,
        unitsRequested: unitsRequested,
        startDate: startDate,
        endDate: endDate,
        totalFee: listing.dailyRate * days * unitsRequested,
        depositAmount: listing.depositAmount * unitsRequested,
        status: 'requested',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await RentalListing.db.updateRow(
      session,
      listing.copyWith(
        availableUnits: listing.availableUnits - unitsRequested,
        updatedAt: now,
      ),
    );
    return req;
  }

  Future<RentalRequest> updateRentalStatus(
    Session session, {
    required int rentalRequestId,
    required String status,
    String? returnCondition,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final req = await RentalRequest.db.findById(session, rentalRequestId);
    if (req == null) {
      throw ReLoopException(
        message: 'Rental request not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    final listing = await RentalListing.db.findById(session, req.rentalListingId);
    final roles = await SecurityService.getActiveRoles(
      session,
      user.id!,
      user.primaryRole,
    );
    if (listing != null &&
        listing.ownerId != user.id &&
        req.renterId != user.id &&
        !roles.contains(ReLoopRoles.admin)) {
      throw ReLoopException(
        message: 'Forbidden.',
        code: 'FORBIDDEN',
        statusCode: 403,
      );
    }
    final now = DateTime.now().toUtc();
    if (status == 'returned' && listing != null) {
      await RentalListing.db.updateRow(
        session,
        listing.copyWith(
          availableUnits: listing.availableUnits + req.unitsRequested,
          updatedAt: now,
        ),
      );
    }
    return RentalRequest.db.updateRow(
      session,
      req.copyWith(
        status: status,
        returnCondition: returnCondition ?? req.returnCondition,
        returnedAt: status == 'returned' ? now : req.returnedAt,
        updatedAt: now,
      ),
    );
  }

  Future<List<RepairService>> listRepairServices(Session session) {
    return RepairService.db.find(
      session,
      orderBy: (s) => s.createdAt,
      orderDescending: true,
    );
  }

  Future<RepairService> createRepairService(
    Session session, {
    required String title,
    required String description,
    required String specialty,
    required String supportedCategoriesJson,
    required double baseFee,
    required String location,
    int turnaroundDays = 3,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final now = DateTime.now().toUtc();
    return RepairService.db.insertRow(
      session,
      RepairService(
        providerId: user.id!,
        title: title.trim(),
        description: description.trim(),
        specialty: specialty.trim(),
        supportedCategoriesJson: supportedCategoriesJson,
        baseFee: baseFee,
        location: location.trim(),
        turnaroundDays: turnaroundDays,
        ratingAvg: 5.0,
        status: 'active',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<RepairRequest> requestRepair(
    Session session, {
    required int repairServiceId,
    required String itemDescription,
    required String issueDetails,
    DateTime? scheduledDate,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final service = await RepairService.db.findById(session, repairServiceId);
    if (service == null) {
      throw ReLoopException(
        message: 'Repair service not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    final now = DateTime.now().toUtc();
    return RepairRequest.db.insertRow(
      session,
      RepairRequest(
        repairServiceId: service.id!,
        customerId: user.id!,
        itemDescription: itemDescription.trim(),
        issueDetails: issueDetails.trim(),
        estimatedCost: service.baseFee,
        scheduledDate: scheduledDate,
        status: 'pending',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<RepairRequest> updateRepairStatus(
    Session session, {
    required int repairRequestId,
    required String status,
    double? finalCost,
    String? token,
  }) async {
    await SecurityService.requireUser(session, token: token);
    final req = await RepairRequest.db.findById(session, repairRequestId);
    if (req == null) {
      throw ReLoopException(
        message: 'Repair request not found.',
        code: 'NOT_FOUND',
        statusCode: 404,
      );
    }
    return RepairRequest.db.updateRow(
      session,
      req.copyWith(
        status: status,
        finalCost: finalCost ?? req.finalCost,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }
}
