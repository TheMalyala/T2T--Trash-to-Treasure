/// Canonical roles supported across the ReLoop platform.
abstract final class ReLoopRoles {
  static const producer = 'producer';
  static const collector = 'collector';
  static const consumer = 'consumer';
  static const admin = 'admin';

  static const all = <String>[producer, collector, consumer, admin];

  static const selfAssignable = <String>[producer, collector, consumer];
}

/// Canonical material category slugs matching the frontend UI.
abstract final class ReLoopMaterialSlugs {
  static const paperWaste = 'paper waste';
  static const eWaste = 'e-waste';
  static const plasticWaste = 'plastic waste';
  static const cartonWaste = 'carton waste';
  static const metalScrap = 'metal scrap';
  static const glassWaste = 'glass waste';

  static const all = <String>[
    paperWaste,
    eWaste,
    plasticWaste,
    cartonWaste,
    metalScrap,
    glassWaste,
  ];

  /// Categories requiring verified accounts or EPR compliance before trading.
  static const restricted = <String>{eWaste};
}

/// Allowed collection lifecycle transitions.
abstract final class CollectionStatuses {
  static const pending = 'pending';
  static const assigned = 'assigned';
  static const accepted = 'accepted';
  static const rejected = 'rejected';
  static const pickedUp = 'picked_up';
  static const partialCollected = 'partial_collected';
  static const inTransit = 'in_transit';
  static const sorted = 'sorted';
  static const delivered = 'delivered';
  static const recycled = 'recycled';
  static const madeNew = 'made_new';
  static const cancelled = 'cancelled';

  static const Map<String, int> stepIndex = {
    pending: 0,
    assigned: 0,
    accepted: 0,
    pickedUp: 1,
    partialCollected: 1,
    inTransit: 1,
    sorted: 2,
    delivered: 3,
    recycled: 3,
    madeNew: 4,
  };
}

/// Allowed offer statuses.
abstract final class OfferStatuses {
  static const pending = 'pending';
  static const countered = 'countered';
  static const accepted = 'accepted';
  static const rejected = 'rejected';
  static const withdrawn = 'withdrawn';
}

/// Allowed transaction & order statuses.
abstract final class TransactionStatuses {
  static const initiated = 'initiated';
  static const escrowHeld = 'escrow_held';
  static const inProgress = 'in_progress';
  static const completed = 'completed';
  static const cancelled = 'cancelled';
  static const disputed = 'disputed';
  static const refunded = 'refunded';
}

/// Allowed dispute statuses.
abstract final class DisputeStatuses {
  static const open = 'open';
  static const underReview = 'under_review';
  static const resolved = 'resolved';
  static const rejected = 'rejected';
  static const closed = 'closed';
}

/// Allowed listing moderation/availability statuses.
abstract final class ListingStatuses {
  static const active = 'active';
  static const reserved = 'reserved';
  static const partiallySold = 'partially_sold';
  static const sold = 'sold';
  static const paused = 'paused';
  static const pendingReview = 'pending_review';
  static const rejected = 'rejected';
  static const archived = 'archived';
}

/// Metadata used for CO2 offset and price recommendation fallback calculations.
class CategoryMeta {
  final String slug;
  final String label;
  final String shortLabel;
  final String colorHex;
  final double avgRatePerKg;
  final double co2Factor;
  final bool isRestricted;

  const CategoryMeta({
    required this.slug,
    required this.label,
    required this.shortLabel,
    required this.colorHex,
    required this.avgRatePerKg,
    required this.co2Factor,
    required this.isRestricted,
  });
}

const Map<String, CategoryMeta> kReLoopCategoryMeta = {
  ReLoopMaterialSlugs.paperWaste: CategoryMeta(
    slug: ReLoopMaterialSlugs.paperWaste,
    label: 'Paper Waste',
    shortLabel: 'Paper',
    colorHex: '#f7c552',
    avgRatePerKg: 14.0,
    co2Factor: 1.4,
    isRestricted: false,
  ),
  ReLoopMaterialSlugs.eWaste: CategoryMeta(
    slug: ReLoopMaterialSlugs.eWaste,
    label: 'E-Waste',
    shortLabel: 'E-Waste',
    colorHex: '#f2352c',
    avgRatePerKg: 68.0,
    co2Factor: 3.8,
    isRestricted: true,
  ),
  ReLoopMaterialSlugs.plasticWaste: CategoryMeta(
    slug: ReLoopMaterialSlugs.plasticWaste,
    label: 'Plastic Waste',
    shortLabel: 'Plastic',
    colorHex: '#ff6a1a',
    avgRatePerKg: 24.0,
    co2Factor: 1.9,
    isRestricted: false,
  ),
  ReLoopMaterialSlugs.cartonWaste: CategoryMeta(
    slug: ReLoopMaterialSlugs.cartonWaste,
    label: 'Carton Waste',
    shortLabel: 'Carton',
    colorHex: '#f59e0b',
    avgRatePerKg: 12.0,
    co2Factor: 1.2,
    isRestricted: false,
  ),
  ReLoopMaterialSlugs.metalScrap: CategoryMeta(
    slug: ReLoopMaterialSlugs.metalScrap,
    label: 'Metal Scrap',
    shortLabel: 'Metal',
    colorHex: '#34d399',
    avgRatePerKg: 48.0,
    co2Factor: 4.1,
    isRestricted: false,
  ),
  ReLoopMaterialSlugs.glassWaste: CategoryMeta(
    slug: ReLoopMaterialSlugs.glassWaste,
    label: 'Glass Waste',
    shortLabel: 'Glass',
    colorHex: '#38bdf8',
    avgRatePerKg: 8.0,
    co2Factor: 0.7,
    isRestricted: false,
  ),
};
