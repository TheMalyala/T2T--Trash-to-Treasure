import 'constants.dart';

/// Shared server/client validation utilities for ReLoop domain entities.
abstract final class ReLoopValidators {
  static final RegExp _emailRegex = RegExp(
    r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
  );

  static bool isValidEmail(String email) => _emailRegex.hasMatch(email.trim());

  static bool isValidRole(String role) =>
      ReLoopRoles.all.contains(role.toLowerCase().trim());

  static bool isValidQuantity(double kg) => kg.isFinite && kg > 0 && kg <= 1000000;

  static bool isValidPrice(double price) => price.isFinite && price > 0;

  static bool isValidRating(int stars) => stars >= 1 && stars <= 5;

  static String normalizeCategory(String input) {
    final clean = input.trim().toLowerCase();
    if (kReLoopCategoryMeta.containsKey(clean)) return clean;
    switch (clean) {
      case 'paper':
        return ReLoopMaterialSlugs.paperWaste;
      case 'ewaste':
      case 'electronic waste':
        return ReLoopMaterialSlugs.eWaste;
      case 'plastic':
        return ReLoopMaterialSlugs.plasticWaste;
      case 'carton':
      case 'cardboard':
        return ReLoopMaterialSlugs.cartonWaste;
      case 'metal':
        return ReLoopMaterialSlugs.metalScrap;
      case 'glass':
        return ReLoopMaterialSlugs.glassWaste;
      default:
        return clean;
    }
  }

  static double calculateCo2OffsetKg(String categorySlug, double quantityKg) {
    final meta = kReLoopCategoryMeta[normalizeCategory(categorySlug)];
    final factor = meta?.co2Factor ?? 1.2;
    return (quantityKg * factor).roundToDouble();
  }

  static bool canTransitionDispute(String currentStatus, String nextStatus) {
    const allowed = <String, Set<String>>{
      DisputeStatuses.open: {
        DisputeStatuses.underReview,
        DisputeStatuses.resolved,
        DisputeStatuses.rejected,
      },
      DisputeStatuses.underReview: {
        DisputeStatuses.resolved,
        DisputeStatuses.rejected,
      },
      DisputeStatuses.resolved: {DisputeStatuses.closed},
      DisputeStatuses.rejected: {DisputeStatuses.closed},
      DisputeStatuses.closed: {},
    };
    return allowed[currentStatus]?.contains(nextStatus) ?? false;
  }

  static bool canTransitionTransaction(String currentStatus, String nextStatus) {
    const allowed = <String, Set<String>>{
      TransactionStatuses.initiated: {
        TransactionStatuses.escrowHeld,
        TransactionStatuses.inProgress,
        TransactionStatuses.completed,
        TransactionStatuses.cancelled,
        TransactionStatuses.disputed,
      },
      TransactionStatuses.escrowHeld: {
        TransactionStatuses.inProgress,
        TransactionStatuses.completed,
        TransactionStatuses.disputed,
        TransactionStatuses.refunded,
      },
      TransactionStatuses.inProgress: {
        TransactionStatuses.completed,
        TransactionStatuses.disputed,
        TransactionStatuses.cancelled,
      },
      TransactionStatuses.disputed: {
        TransactionStatuses.completed,
        TransactionStatuses.refunded,
        TransactionStatuses.cancelled,
      },
      TransactionStatuses.completed: {},
      TransactionStatuses.cancelled: {},
      TransactionStatuses.refunded: {},
    };
    return allowed[currentStatus]?.contains(nextStatus) ?? false;
  }
}
