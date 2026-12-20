export type NodeRole = 'producer' | 'collector' | 'consumer';

export type MaterialCategory =
  | 'paper waste'
  | 'e-waste'
  | 'plastic waste'
  | 'carton waste'
  | 'metal scrap'
  | 'glass waste'
  | 'organic waste'
  | 'residual waste';

export interface NetworkNode {
  id: string;
  role: NodeRole;
  name: string;
  zone: string;
  /** Coordinate on 1600x900 aerial terrain canvas */
  x: number;
  y: number;
  /** Accent variant for consumer nodes (red alert beacon vs soft emerald plant) */
  accent?: 'amber' | 'orange' | 'red' | 'green';
  materials: MaterialCategory[];
  summary: string;
  capacityLabel: string;
  status: string;
  details: { label: string; value: string }[];
  icon: 'package' | 'building' | 'home' | 'truck' | 'route' | 'recycle' | 'factory' | 'alert';
  isPrimary?: boolean;
}

export interface NetworkWaypoint {
  x: number;
  y: number;
  kind: 'lime' | 'ring';
  label?: string;
}

export interface NetworkRoute {
  id: string;
  from: string;
  to: string;
  material: MaterialCategory;
  /** SVG cubic/smooth path d string aligned strictly to terrain corridors */
  path: string;
  /** Optional extended dotted corridor trail beyond the target */
  trailPath?: string;
  volumeKg: number;
  eta: string;
  co2SavedKg: number;
  isPrimary?: boolean;
  waypoints?: NetworkWaypoint[];
}

export type AppTab =
  | 'marketplace'
  | 'repair'
  | 'biowaste'
  | 'scrap'
  | 'explore'
  | 'qr_ai'
  | 'ai_lab'
  | 'requests'
  | 'plans'
  | 'traceability'
  | 'construction'
  | 'orders'
  | 'quality'
  | 'console'
  | 'ledger'
  | 'analytics'
  | 'cases'
  | 'legal'
  | 'dashboard';

export type WasteSection = 'buy_sell' | 'repair_recycle' | 'bio_waste' | 'scrap_waste';

export type UserRole = 'Producer' | 'Collector' | 'Consumer' | 'Municipal';

export type AccountRole = 'producer' | 'consumer' | 'collector' | 'admin';

export interface AuthUser {
  id: number;
  email: string;
  fullName: string;
  primaryRole: string;
  roles: string[];
  isVerified: boolean;
}

export interface MarketplaceListing {
  id: string;
  numericId?: number;
  title: string;
  material: MaterialCategory;
  seller: string;
  sellerRole: 'Producer' | 'Collector' | 'Municipal';
  location: string;
  /** Short location label shown as a chip, e.g. "Andheri West" */
  locationTag?: string;
  latitude?: number;
  longitude?: number;
  quantityKg: number;
  availableQuantityKg?: number;
  pricePerKg: number;
  grade: 'Grade A' | 'Grade B' | 'Baled' | 'Sorted';
  verified: boolean;
  postedAgo: string;
  description: string;
  type: 'sell' | 'buy';
  co2OffsetKg: number;
  imageUrls?: string[];
  // T2T MVP section + listing detail fields
  ownerId?: number;
  section?: WasteSection;
  subcategory?: string;
  unit?: string;
  condition?: string;
  priceType?: 'fixed' | 'negotiable' | 'free';
  fulfillment?: 'pickup' | 'delivery' | 'both';
  availability?: string;
  status?: string;
}

export interface RoleApplication {
  roleId: number;
  userId: number;
  userName: string;
  userEmail: string;
  userPhone?: string | null;
  role: string;
  status: string;
  isActive?: boolean;
  reviewedByUserId?: number | null;
  reviewedAt?: string | null;
  reviewNotes?: string | null;
  createdAt: string;
}

export interface OfferRecord {
  id: number;
  materialId: number;
  buyerId: number;
  sellerId: number;
  quantityKg: number;
  offeredPricePerKg: number;
  totalAmount: number;
  message?: string;
  status: string;
  createdAt: string;
}

export interface OrderRecord {
  id: number;
  orderCode: string;
  materialId: number;
  offerId?: number;
  buyerId: number;
  sellerId: number;
  quantityKg: number;
  unitPricePerKg: number;
  totalAmount: number;
  status: string;
  createdAt: string;
}

export interface ProfileReview {
  reviewId: number;
  authorName: string;
  score: number;
  comment: string;
  createdAt: string;
}

export interface PublicProfile {
  userId: number;
  fullName: string;
  primaryRole: string;
  isVerified: boolean;
  memberSince: string;
  businessName?: string;
  businessType?: string;
  zone?: string;
  bio?: string;
  ratingAvg: number;
  ratingCount: number;
  completedPickups: number;
  listingCount: number;
  reviews: ProfileReview[];
}

export interface PickupRequest {
  id: string;
  numericId?: number;
  trackingId: string;
  address: string;
  materials: MaterialCategory[];
  estimatedKg: number;
  estimatedPayout: number;
  slot: string;
  status?: string;
  statusStep: 0 | 1 | 2 | 3 | 4; // Your scrap -> Picked up -> Sorted -> Recycled -> Made new
  collectorName: string;
  createdAt: string;
  requesterId?: number;
  zone?: string;
  orderId?: number;
  vehicleId?: number;
  vehicleRegistration?: string;
  receiverConfirmedAt?: string;
  completedAt?: string;
}

export interface CollectorProfile {
  id: string;
  numericId?: number;
  name: string;
  zone: string;
  vehicle: string;
  rating: number;
  completedPickups: number;
  etaMin: number;
  accepts: MaterialCategory[];
  verified: boolean;
}

export interface TraceRecord {
  trackingId: string;
  material: MaterialCategory;
  weightKg: number;
  origin: string;
  collector: string;
  destination: string;
  currentStep: 0 | 1 | 2 | 3 | 4;
  co2SavedKg: number;
  checkpoints: {
    step: number;
    title: string;
    location: string;
    timestamp: string;
    note: string;
    done: boolean;
  }[];
}

// ---------------------------------------------------------------------------
// Live dashboard / admin DTOs (backed by PostgreSQL via Serverpod endpoints)
// ---------------------------------------------------------------------------

export interface TransactionRecordDto {
  id: number;
  transactionCode: string;
  orderId?: number | null;
  collectionRequestId?: number | null;
  buyerId: number;
  sellerId: number;
  materialId?: number | null;
  amount: number;
  currency: string;
  platformFee: number;
  status: string;
  co2SavedKg: number;
  createdAt: string;
  updatedAt?: string;
  buyerName?: string | null;
  buyerEmail?: string | null;
  sellerName?: string | null;
  sellerEmail?: string | null;
  materialTitle?: string | null;
  materialCategory?: string | null;
  orderCode?: string | null;
}

export interface DashboardOrderDto extends OrderRecord {
  buyerName?: string | null;
  buyerEmail?: string | null;
  sellerName?: string | null;
  sellerEmail?: string | null;
  materialTitle?: string | null;
}

export interface DashboardOfferDto extends OfferRecord {
  buyerName?: string | null;
  buyerEmail?: string | null;
  sellerName?: string | null;
  sellerEmail?: string | null;
  materialTitle?: string | null;
}

export interface ProducerDashboardDto {
  role: string;
  userId: number;
  generatedAt: string;
  stats: {
    totalMaterialsProduced: number;
    totalListings: number;
    activeListings: number;
    totalQuantityListedKg: number;
    availableQuantityKg: number;
    soldQuantityKg: number;
    totalTransactions: number;
    completedTransactions: number;
    totalRevenue: number;
    totalCo2OffsetKg: number;
    pendingBuyerRequests: number;
    totalOffers: number;
    totalOrders: number;
    pendingOrders: number;
    completedOrders: number;
    pendingCollectionRequests: number;
    activeCollections: number;
    completedCollections: number;
    totalCollections: number;
  };
  analytics: {
    totalListings: number;
    activeListings: number;
    totalVolumeKg: number;
    soldVolumeKg: number;
    totalRevenue: number;
    totalCo2OffsetKg: number;
    pendingCollectionRequests: number;
    completedTransactions: number;
  };
  materialBreakdown: Array<{
    categoryId: number;
    category: string;
    label: string;
    colorHex?: string | null;
    listings: number;
    quantityKg: number;
    availableQuantityKg: number;
    soldQuantityKg: number;
  }>;
  pendingBuyerRequests: DashboardOfferDto[];
  recentOrders: DashboardOrderDto[];
  transactionHistory: TransactionRecordDto[];
  collections: Array<Record<string, any>>;
  collectionStatus: {
    pending: number;
    active: number;
    completed: number;
    total: number;
  };
}

export interface ConsumerDashboardDto {
  role: string;
  userId: number;
  generatedAt: string;
  stats: {
    totalPurchases: number;
    completedPurchases: number;
    activeOrders: number;
    completedTransactions: number;
    totalTransactions: number;
    totalRequestedMaterials: number;
    activeRequests: number;
    totalRequestedQuantityKg: number;
    totalSpent: number;
    favouritesCount: number;
    buyerRequirementsCount: number;
  };
  recentOrders: DashboardOrderDto[];
  purchaseHistory: DashboardOrderDto[];
  transactionHistory: TransactionRecordDto[];
  purchaseRequests: DashboardOfferDto[];
  favouriteListings: MarketplaceListing[];
}

export interface CollectorDashboardDto {
  role: string;
  userId: number;
  generatedAt: string;
  stats: {
    assignedCollections: number;
    totalJobs: number;
    pendingPickups: number;
    inProgressPickups: number;
    completedPickups: number;
    deliveriesCompleted: number;
    totalCollectedKg: number;
    totalEarnings: number;
    openRequestsAvailable: number;
    vehiclesCount: number;
    serviceAreasCount: number;
  };
  roleStatus: string;
  canAccessCollectionFeatures: boolean;
  application: {
    roleId?: number | null;
    status: string;
    isActive: boolean;
    submittedAt?: string | null;
    reviewedAt?: string | null;
    reviewNotes?: string | null;
    reviewedByName?: string | null;
    verificationStatus?: string | null;
    verificationNotes?: string | null;
    organisationStatus?: string | null;
  };
  profile: Record<string, any> | null;
  vehicles: Array<Record<string, any>>;
  serviceAreas: Array<Record<string, any>>;
  organisation: Record<string, any> | null;
  assignedCollections: Array<Record<string, any>>;
  collectionHistory: Array<Record<string, any>>;
  collections: Array<Record<string, any>>;
  records: Array<Record<string, any>>;
}

export interface AdminOverviewDto {
  totalUsers: number;
  totalProducers: number;
  totalConsumers: number;
  totalCollectors: number;
  pendingCollectorApplications: number;
  approvedCollectors: number;
  rejectedApplications: number;
  suspendedCollectors: number;
  pendingLogisticsOrganisations: number;
  approvedLogisticsOrganisations: number;
  totalLogisticsOrganisations: number;
  totalActiveListings: number;
  totalListings: number;
  totalTransactions: number;
  completedTransactions: number;
  totalCollectionRequests: number;
  pendingCollectionRequests: number;
  pendingRoleApplications: number;
  generatedAt: string;
}

export interface AdminRoleApplicationDetail {
  roleId: number;
  userId: number;
  userName: string;
  userEmail: string;
  userPhone?: string | null;
  accountStatus?: string;
  userVerified?: boolean;
  role: string;
  status: string;
  isActive: boolean;
  submittedAt: string;
  createdAt: string;
  assignedByUserId?: number | null;
  assignedByName?: string | null;
  reviewedByUserId?: number | null;
  reviewedByName?: string | null;
  reviewedAt?: string | null;
  reviewNotes?: string | null;
  collectorType?: string | null;
  displayName?: string | null;
  fullName?: string | null;
  companyName?: string | null;
  organisationName?: string | null;
  contactEmail?: string | null;
  contactPhone?: string | null;
  companyRegistrationNumber?: string | null;
  vehicleType?: string | null;
  vehicleRegistrationNumber?: string | null;
  vehicleCapacityKg?: number | null;
  materialsHandled?: string[];
  collectionCapabilities?: string[];
  operatingLocation?: string | null;
  city?: string | null;
  state?: string | null;
  pinCode?: string | null;
  businessAddress?: string | null;
  serviceRadiusKm?: number | null;
  serviceAreas?: Array<Record<string, any>>;
  availability?: string | null;
  operatingSchedule?: string | null;
  preferredCollectionZones?: string[];
  verificationStatus?: string | null;
  verificationNotes?: string | null;
  profileComplete?: boolean;
  applicationSubmittedAt?: string | null;
  collectorProfile?: Record<string, any> | null;
  vehicles?: Array<Record<string, any>>;
  verificationDocuments?: Array<Record<string, any>>;
  organisation?: Record<string, any> | null;
  history?: Array<Record<string, any>>;
  producerProfile?: Record<string, any>;
  consumerProfile?: Record<string, any>;
}

export interface AdminLogisticsOrganisationDetail {
  id: number;
  name: string;
  ownerUserId?: number;
  ownerName?: string | null;
  ownerEmail?: string | null;
  ownerPhone?: string | null;
  verificationStatus: string;
  verificationNotes?: string | null;
  reviewedByName?: string | null;
  reviewedAt?: string | null;
  registrationNumber?: string | null;
  gstNumber?: string | null;
  contactPerson?: string | null;
  contactPhone?: string | null;
  contactEmail?: string | null;
  businessAddress?: string | null;
  operatingLocations?: string[];
  serviceAreas?: string[];
  collectionCapabilities?: string[];
  deliveryCapabilities?: string[];
  pricing?: string[];
  verificationDocs?: string[];
  serviceAvailability?: string | null;
  vehicles?: Array<Record<string, any>>;
  drivers?: Array<Record<string, any>>;
  members?: Array<Record<string, any>>;
  history?: Array<Record<string, any>>;
  createdAt?: string;
  [key: string]: any;
}

export interface AdminInviteResult {
  created: boolean;
  promoted: boolean;
  alreadyAdmin: boolean;
  userId: number;
  email: string;
  fullName: string;
  roles: string[];
  temporaryPassword?: string | null;
}
