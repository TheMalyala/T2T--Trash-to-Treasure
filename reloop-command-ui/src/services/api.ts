import type {
  AdminInviteResult,
  AdminLogisticsOrganisationDetail,
  AdminOverviewDto,
  AdminRoleApplicationDetail,
  AuthUser,
  CollectorDashboardDto,
  CollectorProfile,
  ConsumerDashboardDto,
  MarketplaceListing,
  MaterialCategory,
  NetworkNode,
  NetworkRoute,
  OfferRecord,
  OrderRecord,
  PickupRequest,
  ProducerDashboardDto,
  PublicProfile,
  RoleApplication,
  TraceRecord,
  TransactionRecordDto,
  WasteSection,
} from '../types';

const API_BASE = (import.meta.env.VITE_API_BASE_URL as string | undefined) ?? '/api';
const TOKEN_KEY = 't2t_auth_token';

export class ApiError extends Error {
  status: number;
  constructor(message: string, status: number) {
    super(message);
    this.name = 'ApiError';
    this.status = status;
  }
}

export function getAuthToken(): string | null {
  try { return localStorage.getItem(TOKEN_KEY); } catch { return null; }
}
export function setAuthToken(token: string | null): void {
  try {
    if (token) localStorage.setItem(TOKEN_KEY, token);
    else localStorage.removeItem(TOKEN_KEY);
  } catch { /* ignore */ }
}

async function request<T>(path: string, options: RequestInit = {}): Promise<T> {
  const token = getAuthToken();
  const headers: Record<string, string> = {
    'Content-Type': 'application/json',
    ...((options.headers as Record<string, string> | undefined) ?? {}),
  };
  if (token) headers.Authorization = `Bearer ${token}`;
  const res = await fetch(`${API_BASE}${path}`, { ...options, headers });
  if (!res.ok) {
    let message = `Request failed (${res.status})`;
    try {
      const payload = (await res.json()) as { error?: string };
      if (payload.error) message = payload.error;
    } catch { /* keep default */ }
    throw new ApiError(message, res.status);
  }
  return (await res.json()) as T;
}

export interface CreateListingPayload {
  title: string;
  material: MaterialCategory;
  quantityKg: number;
  pricePerKg: number;
  location: string;
  locationTag?: string;
  latitude?: number;
  longitude?: number;
  type: 'sell' | 'buy';
  grade?: 'Grade A' | 'Grade B' | 'Baled' | 'Sorted';
  description?: string;
  seller?: string;
  sellerRole?: 'Producer' | 'Collector' | 'Municipal';
  section?: WasteSection;
  subcategory?: string;
  unit?: string;
  condition?: string;
  priceType?: 'fixed' | 'negotiable' | 'free';
  fulfillment?: 'pickup' | 'delivery' | 'both';
  availability?: string;
}

export interface UpdateListingPayload {
  title?: string;
  description?: string;
  location?: string;
  locationTag?: string;
  latitude?: number;
  longitude?: number;
  grade?: string;
  quantityKg?: number;
  pricePerKg?: number;
  status?: string;
  section?: WasteSection;
  subcategory?: string;
  unit?: string;
  condition?: string;
  priceType?: 'fixed' | 'negotiable' | 'free';
  fulfillment?: 'pickup' | 'delivery' | 'both';
  availability?: string;
}

export interface ProducerAnalyticsDto {
  totalListings: number;
  activeListings: number;
  totalVolumeKg: number;
  soldVolumeKg: number;
  totalRevenue: number;
  totalCo2OffsetKg: number;
  pendingCollectionRequests: number;
  completedTransactions: number;
}

export interface AuthRoleAssignmentDto {
  id: number;
  userId: number;
  role: string;
  assignedByUserId?: number;
  isActive: boolean;
  status: string;
  createdAt: string;
}

export interface BookPickupPayload {
  address: string;
  materials: MaterialCategory[];
  estimatedKg: number;
  slot: string;
  notes?: string;
  preferredCollectorId?: number;
}

export interface AuthResponseDto {
  token: string;
  expiresAt: string;
  user: AuthUser & { phone?: string; status?: string; createdAt?: string };
}

export interface AiDetectedItem {
  label: string;
  categorySlug: string;
  sharePct: number;
  binColor: 'Blue' | 'Green' | 'Red' | 'Black' | string;
  recyclable: boolean | 'specialist';
  action: string;
  visualCue: string;
}

export interface AiSegregationDto {
  binColor: 'Blue' | 'Green' | 'Red' | 'Black' | string;
  binName: string;
  resinOrCode: string;
  recyclable: boolean | 'specialist';
  detectedItems: AiDetectedItem[];
  preparationSteps: string[];
  contaminationRisks: string[];
  safetyWarnings: string[];
}

export interface AiFeatureAttribution {
  feature: string;
  kind: 'visual' | 'keyword' | 'policy' | 'metric' | 'uncertainty';
  impact: number;
  direction: 'supports' | 'opposes' | 'override';
  explanation: string;
}

export interface AiXaiDto {
  summary: string;
  decisionTrace: Array<{ stage: string; status: 'done' | 'warn' | 'alert' | string; detail: string }>;
  featureAttributions: AiFeatureAttribution[];
  alternatives: Array<{ label: string; categorySlug: string; probability: number; whyNotChosen: string }>;
  counterfactuals: Array<{ condition: string; newOutcome: string }>;
  uncertaintyReasons: string[];
  requiresHumanReview: boolean;
  reviewReason: string;
  humanNotice: string;
}

export interface AiRecommendationDto {
  analysisId?: number;
  analysisCode?: string;
  categorySlug: string;
  confidence: number;
  confidenceBand?: 'high' | 'medium' | 'low' | string;
  primaryPath: string;
  policyStatus?: string;
  rationale: string;
  suggestedApplications?: string[];
  crossIndustryOpportunities?: string[];
  alternativeDestinations?: string[];
  estimatedCo2SavedPerKg: number;
  co2SavedKg?: number;
  recommendedSection?: string;
  suggestedName?: string;
  recoveryOptions?: string[];
  provider?: string;
  model?: string;
  safetyOverride?: boolean;
  hasImage?: boolean;
  segregation?: AiSegregationDto;
  xai?: AiXaiDto;
  priceEstimate?: AiPriceEstimateDto | null;
  gateDecision?: string;
  netKg?: number;
  createdAt?: string;
}

export interface AiAnalysisRecordDto {
  id: number;
  analysisCode: string;
  domain: string;
  referenceId?: string | null;
  inputText: string;
  hasImage: boolean;
  imageDigest?: string | null;
  provider: string;
  model: string;
  primaryLabel: string;
  categorySlug: string;
  confidence: number;
  confidenceBand: string;
  policyStatus: string;
  safetyOverride: boolean;
  segregation: AiSegregationDto;
  xai: AiXaiDto;
  priceEstimate?: AiPriceEstimateDto | null;
  co2SavedKg: number;
  humanFeedback?: 'confirmed' | 'overridden' | 'escalated' | null;
  humanOverrideLabel?: string | null;
  humanNotes?: string | null;
  feedbackAt?: string | null;
  createdAt: string;
}

export interface AiCalibrationDto {
  total: number;
  geminiCount: number;
  fallbackCount: number;
  imageCount: number;
  specialistCount: number;
  safetyOverrides: number;
  reviewedCount: number;
  confirmedCount: number;
  overriddenCount: number;
  agreementRate: number | null;
  avgConfidence: number;
  abstentionRate: number;
  byCategory: Array<{ category: string; label: string; count: number }>;
  byDomain: Array<{ domain: string; count: number }>;
  confidenceBins: Array<{ label: string; count: number }>;
  hasGeminiConfigured: boolean;
}

export interface AiMatchExplainDto {
  analysisCode: string;
  requirementId: number;
  requirementTitle: string;
  categorySlug: string;
  targetKg: number;
  matchedKg: number;
  fillPct: number;
  provider: string;
  summary: string;
  poolingAdvice: string;
  recommendedCollector: { name: string; vehicle: string; etaMin: number } | null;
  candidates: Array<{
    listingId: string;
    title: string;
    material: string;
    seller: string;
    distanceKm: number;
    pricePerKg: number;
    availableKg: number;
    score: number;
    eligible: boolean;
    reasons: string[];
    exclusions: string[];
  }>;
}

export interface AiCopilotDto {
  answer: string;
  suggestions: Array<{ title: string; rationale: string; tab: string; actionLabel: string }>;
  followUps: string[];
  provider: string;
  language: string;
  generatedAt: string;
}

export interface AiOpsBriefingDto {
  riskLevel: 'low' | 'moderate' | 'high';
  riskScore: number;
  headline: string;
  findings: Array<{ severity: 'info' | 'warn' | 'critical'; title: string; evidence: string; recommendation: string }>;
  priorities: string[];
  provider: string;
  generatedAt: string;
  snapshot: Record<string, number>;
}

export interface AiPriceEstimateDto {
  categorySlug: string;
  grade: string;
  quantityKg: number;
  recommendedPricePerKg: number;
  minPricePerKg: number;
  maxPricePerKg: number;
  estimatedTotalValue: number;
  basis: string;
}

export interface ProfileRoleState {
  role: string;
  roleId?: number;
  status: string;
  approved: boolean;
  profileExists?: boolean;
  isComplete?: boolean;
  verificationStatus?: string;
}

export interface ProfileStatusDto {
  producer: ProfileRoleState;
  consumer: ProfileRoleState;
  collector: ProfileRoleState;
  admin: ProfileRoleState;
  organisation: { exists: boolean; isComplete: boolean; verificationStatus: string };
}

export interface SuitableCollectorDto {
  collectorId: number;
  name: string;
  collectorType: string;
  city: string;
  primaryLocation: string;
  capacityKg: number;
  score: number;
  materialsHandled: string[];
  vehicles: Array<{ id: number; registrationNumber: string; vehicleType: string; capacityKg: number }>;
  serviceAreas: Array<{ id: number; areaName: string; city: string; radiusKm: number }>;
  state?: string;
  maxCollectionQuantityKg?: number;
  bulkIndustrial?: boolean;
  constructionWaste?: boolean;
  supportsLoading?: boolean;
  supportsUnloading?: boolean;
  supportsSortingWeighing?: boolean;
  preferredCollectionZones?: string[];
  verificationDocs?: string[];
}

export interface RequirementMatchDto {
  requirement: BuyerRequirementDto;
  matches: Array<{
    listing: MarketplaceListing;
    listingId?: number;
    supplierUserId?: number;
    pricePerKg?: number;
    allocatedKg: number;
    estimatedCost: number;
    distanceKm: number;
    score: number;
    matchReasons: string[];
  }>;
  alternatives?: Array<{
    listing: MarketplaceListing;
    listingId?: number;
    supplierUserId?: number;
    pricePerKg?: number;
    remainingKg?: number;
    distanceKm: number;
    score: number;
    compatibility?: string;
    matchReasons: string[];
  }>;
  totalMatchedKg: number;
  shortfallKg: number;
  suppliersNeeded: number;
  multiSupplier: boolean;
  collectors: SuitableCollectorDto[];
  exactMatch?: boolean;
  generatedAt?: string;
}

export interface BuyerRequirementDto {
  id: number;
  userId: number;
  title: string;
  categorySlug: string;
  categories: string[];
  requirementMode?: string;
  quantityKg: number;
  minQuantityKg?: number;
  unit: string;
  subcategory?: string;
  qualityRequirement?: string;
  preferredQuality?: string;
  preferredGrade?: string;
  maxPricePerKg?: number;
  budget?: number;
  demandType: string;
  purchaseFrequency?: string;
  requiredDeliveryDate?: string;
  deliveryPreference: string;
  maxSupplierDistanceKm: number;
  deliveryLocation: string;
  city?: string;
  status: string;
  createdAt?: string;
}

export interface CollectorWorkspaceDto {
  profile: Record<string, any> | null;
  vehicles: Array<Record<string, any>>;
  serviceAreas: Array<Record<string, any>>;
  organisation: Record<string, any> | null;
  drivers: Array<Record<string, any>>;
  members: Array<Record<string, any>>;
}

export interface QualityInspectionDto {
  id: number;
  inspectionCode: string;
  orderId?: number | null;
  listingId?: number | null;
  batchId?: number | null;
  qrTrackingId?: number | null;
  collectionRequestId?: number | null;
  raisedByUserId: number;
  inspectorUserId?: number | null;
  materialSlug?: string | null;
  declaredWeightKg: number;
  verifiedWeightKg: number;
  grade?: string | null;
  condition?: string | null;
  contaminationLevel?: string | null;
  impurityPercent: number;
  photos: string[];
  comments?: string | null;
  decision: string;
  disputedQuantityKg: number;
  holdStatus: string;
  restrictedMaterial: boolean;
  resolvedByUserId?: number | null;
  resolvedAt?: string | null;
  evidences: Array<Record<string, any>>;
  createdAt?: string;
  updatedAt?: string;
}

export interface MunicipalReferralDto {
  id: number;
  referralCode: string;
  reporterUserId: number;
  materialSlug: string;
  wasteType: string;
  quantityKg: number;
  address: string;
  city: string;
  zone?: string | null;
  preferredProvider?: string | null;
  assignedProvider?: string | null;
  externalTicketId?: string | null;
  integrationMode: string;
  status: string;
  statusNotes?: string | null;
  evidence: Array<Record<string, any>>;
  reporterNotified: boolean;
  closureEvidence?: string | null;
  closedAt?: string | null;
  createdAt?: string;
  updatedAt?: string;
}

export interface PooledOrderDto {
  id: number;
  orderGroupCode: string;
  requirementId: number;
  buyerId: number;
  totalApprovedKg: number;
  totalShortfallKg: number;
  status: string;
  suppliers: Array<Record<string, any>>;
  buyerApprovedReopen: boolean;
  shortfallReopenedKg: number;
  notes?: string | null;
  orders?: Array<Record<string, any>>;
  approvedKg?: number;
  shortfallKg?: number;
  reopenedRequirement?: BuyerRequirementDto | null;
  buyerApprovalRequiredForShortfall?: boolean;
  createdAt?: string;
}

export interface EvidenceEventDto {
  id: number;
  eventType: string;
  actorUserId?: number | null;
  entityType: string;
  entityId?: number | null;
  referenceCode?: string | null;
  description: string;
  payload: Record<string, any>;
  createdAt: string;
}

export interface AdminWorkflowOverviewDto {
  filters: Record<string, string | null>;
  summary: Record<string, number>;
  roleApplications: Array<Record<string, any>>;
  inspections: QualityInspectionDto[];
  disputes: Array<Record<string, any>>;
  municipalReferrals: MunicipalReferralDto[];
  evidenceEvents: EvidenceEventDto[];
  pooledOrders: PooledOrderDto[];
  materialMatches: Array<Record<string, any>>;
  collectionAssignments: Array<Record<string, any>>;
  buyerRequirements: Array<Record<string, any>>;
  collections: Array<Record<string, any>>;
}

export interface PickupTrackingDto {
  pickup: PickupRequest;
  assignment: Record<string, any> | null;
  collector: Record<string, any> | null;
  qr: Record<string, any> | null;
  events: Array<{
    timestamp: string;
    stage: string;
    label: string;
    note: string;
    actorUserId?: number | null;
    weightKg?: number | null;
    location?: string | null;
  }>;
  verifications: Array<Record<string, any>>;
  trackingMode: string;
  liveGpsAvailable: boolean;
  note: string;
}

export interface AnalyticsSummaryDto {
  listings: { cnt: number; kg: number; co2: number };
  orders: { cnt: number; kg: number; val: number };
  transactions: { cnt: number; comp: number; rev: number };
  pickups: { cnt: number; comp: number };
  events: number;
  inspections: { cnt: number; pass: number; hold: number };
  referrals: number;
}

export interface QrChallengeDto {
  code: string;
  allocation: string;
  stop: string;
  weight_grams: number;
  expires_at: string;
  driver_signed: boolean;
  inspector_signed: boolean;
  consumed: boolean;
}

export const resetLocalBackend = () =>
  request<{ success: boolean }>('/reset-demo', { method: 'POST' });

export const reloopApi = {
  health: () => request<{ status: string; framework: string; database: string; events: number }>('/health'),

  login: async (email: string, password: string) => {
    const res = await request<AuthResponseDto>('/auth/login', { method: 'POST', body: JSON.stringify({ email, password }) });
    setAuthToken(res.token);
    return res;
  },
  register: async (payload: { email: string; password: string; fullName: string; role?: string; roles?: string[]; phone?: string }) => {
    const res = await request<AuthResponseDto>('/auth/register', { method: 'POST', body: JSON.stringify(payload) });
    setAuthToken(res.token);
    return res;
  },
  me: () => request<AuthResponseDto['user']>('/auth/me'),
  logout: async () => {
    await request<{ success: boolean }>('/auth/logout', { method: 'POST' }).catch(() => undefined);
    setAuthToken(null);
  },
  getRoles: () => request<AuthRoleAssignmentDto[]>('/auth/roles'),
  applyForRole: (role: string) => request<AuthRoleAssignmentDto>('/auth/roles/apply', { method: 'POST', body: JSON.stringify({ role }) }),
  switchRole: async (role: string) => {
    const res = await request<AuthResponseDto>('/auth/roles/switch', { method: 'POST', body: JSON.stringify({ role }) });
    setAuthToken(res.token);
    return res;
  },
  getPublicProfile: (userId: number) => request<PublicProfile>(`/users/${userId}/profile`),
  updateProfile: (payload: { fullName?: string; phone?: string }) => request<AuthResponseDto['user']>('/users/profile', { method: 'PUT', body: JSON.stringify(payload) }),
  upsertBusinessProfile: (payload: Record<string, unknown>) => request<unknown>('/users/business', { method: 'POST', body: JSON.stringify(payload) }),

  getNetworkNodes: () => request<NetworkNode[]>('/network/nodes'),
  getNetworkRoutes: () => request<NetworkRoute[]>('/network/routes'),

  getListings: (params?: { type?: 'all' | 'sell' | 'buy'; category?: string; q?: string; section?: WasteSection; sellerId?: number; minPrice?: number; maxPrice?: number; verified?: boolean }) => {
    const sp = new URLSearchParams();
    if (params?.type && params.type !== 'all') sp.set('type', params.type);
    if (params?.category && params.category !== 'all') sp.set('category', params.category);
    if (params?.q?.trim()) sp.set('q', params.q.trim());
    if (params?.section) sp.set('section', params.section);
    if (params?.sellerId != null) sp.set('sellerId', String(params.sellerId));
    if (params?.minPrice != null) sp.set('minPrice', String(params.minPrice));
    if (params?.maxPrice != null) sp.set('maxPrice', String(params.maxPrice));
    if (params?.verified) sp.set('verified', 'true');
    return request<MarketplaceListing[]>(`/marketplace/listings${sp.toString() ? `?${sp}` : ''}`);
  },
  createListing: (payload: CreateListingPayload) => request<MarketplaceListing>('/marketplace/listings', { method: 'POST', body: JSON.stringify(payload) }),
  updateListing: (id: number, payload: UpdateListingPayload) => request<MarketplaceListing>(`/marketplace/listings/${id}`, { method: 'PUT', body: JSON.stringify(payload) }),
  deleteListing: (id: number) => request<{ success: boolean }>(`/marketplace/listings/${id}`, { method: 'DELETE' }),
  getMyListings: () => request<MarketplaceListing[]>('/producer/listings'),
  getProducerAnalytics: () => request<ProducerAnalyticsDto>('/producer/analytics'),
  uploadListingImage: async (materialId: number, file: File) => {
    const res = await fetch(`${API_BASE}/marketplace/listings/${materialId}/images`, {
      method: 'POST',
      headers: { 'Content-Type': file.type || 'application/octet-stream' },
      body: file,
    });
    if (!res.ok) throw new ApiError(`Image upload failed (${res.status})`, res.status);
    return (await res.json()) as { id: number; materialId: number; imageUrl: string; isPrimary: boolean };
  },
  makeOffer: (payload: { materialId: number; quantityKg?: number; offeredPricePerKg?: number; message?: string }) =>
    request<OfferRecord>('/marketplace/offers', { method: 'POST', body: JSON.stringify(payload) }),
  getOffers: () => request<OfferRecord[]>('/offers'),
  acceptOffer: (id: number) => request<OrderRecord>(`/offers/${id}/accept`, { method: 'POST' }),
  rejectOffer: (id: number) => request<OfferRecord>(`/offers/${id}/reject`, { method: 'POST' }),
  getOrders: () => request<OrderRecord[]>('/orders'),
  updateOrderStatus: (id: number, status: string) => request<OrderRecord>(`/orders/${id}/status`, { method: 'PATCH', body: JSON.stringify({ status }) }),
  getFavourites: () => request<MarketplaceListing[]>('/favourites'),
  addFavourite: (materialId: number) => request<{ id: number; materialId: number; userId: number }>('/favourites', { method: 'POST', body: JSON.stringify({ materialId }) }),
  removeFavourite: (materialId: number) => request<{ success: boolean }>(`/favourites/${materialId}`, { method: 'DELETE' }),
  submitReview: (payload: { targetUserId: number; score: number; comment?: string }) => request<unknown>('/reviews', { method: 'POST', body: JSON.stringify(payload) }),

  getCollectors: () => request<CollectorProfile[]>('/collectors'),
  getPickups: (status?: string) => request<PickupRequest[]>(`/pickups${status ? `?status=${encodeURIComponent(status)}` : ''}`),
  bookPickup: (payload: BookPickupPayload) => request<PickupRequest>('/pickups', { method: 'POST', body: JSON.stringify(payload) }),
  claimPickup: (id: number) => request<PickupRequest>(`/pickups/${id}/claim`, { method: 'POST' }),
  updatePickupStatus: (id: number, status: string) => request<PickupRequest>(`/pickups/${id}/status`, { method: 'PATCH', body: JSON.stringify({ status }) }),
  assignCollector: (id: number, collectorId: number, vehicleId?: number) => request<Record<string, any>>(`/pickups/${id}/assign`, { method: 'POST', body: JSON.stringify({ collectorId, vehicleId }) }),
  confirmReceipt: (id: number) => request<PickupRequest>(`/pickups/${id}/receiver-confirm`, { method: 'POST' }),
  verifyPickupQuantity: (id: number, payload: Record<string, unknown>) => request<{ verification: Record<string, any>; pickup: PickupRequest }>(`/pickups/${id}/verify-quantity`, { method: 'POST', body: JSON.stringify(payload) }),
  getPickupTracking: (id: number) => request<PickupTrackingDto>(`/pickups/${id}/tracking`),

  getTraceRecords: () => request<TraceRecord[]>('/traceability'),
  getTraceById: (id: string) => request<TraceRecord>(`/traceability/${encodeURIComponent(id)}`),
  generateBatchQr: (payload: { categorySlug: string; weightKg: number; origin: string; destination?: string; materialId?: number }) =>
    request<{ trackingId: string }>('/traceability/qr', { method: 'POST', body: JSON.stringify(payload) }),
  recordTraceTransfer: (payload: { trackingId: string; toUserId: number; quantityKg: number; fromLocation: string; toLocation: string; transferType?: string; notes?: string }) =>
    request<Record<string, any>>('/traceability/transfer', { method: 'POST', body: JSON.stringify(payload) }),
  splitTraceBatch: (payload: { parentBatchId: number; splitWeightKg: number; reason: string }) =>
    request<{ trackingId: string }>('/traceability/split', { method: 'POST', body: JSON.stringify(payload) }),
  getTraceHistory: (id: string) => request<Array<Record<string, any>>>(`/traceability/${encodeURIComponent(id)}/history`),

  // Real DB-backed QR challenges & photo SHA-256 registry
  issueQrChallenge: (payload: { allocation: string; stop: string; weightGrams: number; ttlSeconds?: number }) =>
    request<QrChallengeDto>('/qr-challenges', { method: 'POST', body: JSON.stringify(payload) }),
  expireQrChallenge: (code: string) =>
    request<QrChallengeDto>(`/qr-challenges/${encodeURIComponent(code)}/expire`, { method: 'POST' }),
  signQrChallenge: (code: string, party: 'Driver' | 'Inspector') =>
    request<QrChallengeDto>(`/qr-challenges/${encodeURIComponent(code)}/sign`, { method: 'POST', body: JSON.stringify({ party }) }),
  checkPhotoDigest: (digest: string, label: string) =>
    request<{ duplicate: boolean; firstSeenAt?: string }>('/photos/check-digest', { method: 'POST', body: JSON.stringify({ digest, label }) }),

  classifyMaterial: (payload: {
    title: string;
    description?: string;
    categoryHint?: string;
    condition?: string;
    photo?: string;
    imageDigest?: string;
    quantityKg?: number;
    grade?: string;
    domain?: string;
    referenceId?: string;
    language?: 'en' | 'te' | 'hi';
  }) => request<AiRecommendationDto>('/ai/classify', { method: 'POST', body: JSON.stringify(payload) }),
  getAiAnalyses: (params?: { domain?: string; policyStatus?: string; limit?: number }) => {
    const sp = new URLSearchParams();
    if (params?.domain) sp.set('domain', params.domain);
    if (params?.policyStatus) sp.set('policyStatus', params.policyStatus);
    if (params?.limit != null) sp.set('limit', String(params.limit));
    return request<AiAnalysisRecordDto[]>(`/ai/analyses${sp.toString() ? `?${sp}` : ''}`);
  },
  submitAiFeedback: (id: number, payload: { decision: 'confirmed' | 'overridden' | 'escalated'; overrideLabel?: string; notes?: string }) =>
    request<AiAnalysisRecordDto>(`/ai/analyses/${id}/feedback`, { method: 'POST', body: JSON.stringify(payload) }),
  getAiCalibration: () => request<AiCalibrationDto>('/ai/calibration'),
  assessQualityAi: (payload: {
    materialSlug: string;
    grossKg: number;
    tareKg: number;
    impurityBp: number;
    uncertaintyBp: number;
    moisturePct?: number;
    notes?: string;
    photo?: string;
    imageDigest?: string;
    referenceId?: string;
    language?: 'en' | 'te' | 'hi';
  }) => request<AiRecommendationDto>('/ai/quality-assess', { method: 'POST', body: JSON.stringify(payload) }),
  explainMatchAi: (requirementId?: number, language?: 'en' | 'te' | 'hi') =>
    request<AiMatchExplainDto>('/ai/match-explain', { method: 'POST', body: JSON.stringify({ requirementId, language }) }),
  assessCndAi: (payload: { tonnes: number; purityPct: number; soilPct: number; metalPct: number; hazardFlag: boolean; notes?: string; photo?: string; language?: 'en' | 'te' | 'hi' }) =>
    request<AiRecommendationDto>('/ai/cnd-assess', { method: 'POST', body: JSON.stringify(payload) }),
  getAiOpsBriefing: (language?: 'en' | 'te' | 'hi') =>
    request<AiOpsBriefingDto>('/ai/ops-briefing', { method: 'POST', body: JSON.stringify({ language }) }),
  askAiCopilot: (payload: { question: string; role?: string; activeTab?: string; language?: 'en' | 'te' | 'hi' }) =>
    request<AiCopilotDto>('/ai/suggest', { method: 'POST', body: JSON.stringify(payload) }),
  estimatePrice: (payload: { categorySlug: string; quantityKg: number; grade?: string }) =>
    request<AiPriceEstimateDto>('/ai/estimate-price', { method: 'POST', body: JSON.stringify(payload) }),

  getIndustries: () => request<unknown[]>('/exchange/industries'),
  getIndustrialSurplus: () => request<MarketplaceListing[]>('/exchange/surplus'),
  getMaterialPools: () => request<unknown[]>('/exchange/pools'),
  getRentals: () => request<unknown[]>('/rentals'),
  getRepairs: () => request<unknown[]>('/repairs'),
  getFacilities: () => request<unknown[]>('/admin/facilities'),

  getAssets: () => request<Array<{ id: number; serial: string; asset: string; mode: 'rental' | 'repair' | 'lease'; condition: string; dueDate: string; status: string }>>('/assets'),
  createAsset: (payload: { serial: string; asset: string; mode: string; condition: string; dueDate: string }) =>
    request<{ id: number; serial: string; asset: string; mode: 'rental' | 'repair' | 'lease'; condition: string; dueDate: string; status: string }>('/assets', { method: 'POST', body: JSON.stringify(payload) }),

  getPolicies: () => request<Array<{ id: number; note: string; actor: string; createdAt: string }>>('/policies'),
  addPolicyRevision: (note: string) => request<{ id: number; note: string; actor: string; createdAt: string }>('/policies', { method: 'POST', body: JSON.stringify({ note }) }),

  getAlarmsState: () => request<{ cyberState: string; decisions: Record<string, string>; metrics: { duplicatePhotos: number; qrAnomalies: number; openDisputes: number; gpsAgeSec: number; negativeStock: number } }>('/alarms'),
  decideAlarm: (ruleId: string, decision: string) => request<{ ruleId: string; decision: string }>(`/alarms/${encodeURIComponent(ruleId)}`, { method: 'POST', body: JSON.stringify({ decision }) }),
  setSetting: (key: string, value: unknown) => request<{ key: string; value: unknown }>(`/settings/${encodeURIComponent(key)}`, { method: 'PUT', body: JSON.stringify({ value }) }),

  getRewards: () => request<{ total: number; cap: number; entries: Array<{ id: number; delta: number; reason: string; created_at: string }> }>('/rewards'),
  addReward: (delta: number, reason: string) => request<{ total: number; cap: number; entries: Array<{ id: number; delta: number; reason: string; created_at: string }> }>('/rewards', { method: 'POST', body: JSON.stringify({ delta, reason }) }),

  checkCndIntake: (payload: { tonnes: number; purityPct: number; soilPct: number; metalPct: number; hazardFlag: boolean }) =>
    request<{ state: string; note: string }>('/cnd/check', { method: 'POST', body: JSON.stringify(payload) }),

  getPlan: (id: string) => request<{ id: string; revision: number; rate: number; slot: string; approvals: string[]; w2_lost: boolean; reserved: boolean; route_alt: boolean }>(`/plans/${encodeURIComponent(id)}`),
  savePlan: (id: string, payload: Record<string, unknown>) => request<{ id: string; revision: number; rate: number; slot: string; approvals: string[]; w2_lost: boolean; reserved: boolean; route_alt: boolean }>(`/plans/${encodeURIComponent(id)}`, { method: 'PUT', body: JSON.stringify(payload) }),

  getAnalyticsSummary: () => request<AnalyticsSummaryDto>('/analytics/summary'),

  getAdminUsers: () => request<AuthResponseDto['user'][]>('/admin/users'),
  getAdminListings: () => request<MarketplaceListing[]>('/admin/listings'),
  moderateListing: (id: number, status: string, notes?: string) => request<unknown>(`/admin/listings/${id}/moderate`, { method: 'POST', body: JSON.stringify({ status, notes }) }),
  getRoleApplications: (status?: string) => request<RoleApplication[]>(`/roles/applications${status ? `?status=${encodeURIComponent(status)}` : ''}`),
  updateRoleStatus: (id: number, status: string, reason?: string) => request<AuthRoleAssignmentDto>(`/roles/${id}/status`, { method: 'PATCH', body: JSON.stringify({ status, reason }) }),

  getProducerDashboard: () => request<ProducerDashboardDto>('/dashboard/producer'),
  getConsumerDashboard: () => request<ConsumerDashboardDto>('/dashboard/consumer'),
  getCollectorDashboard: () => request<CollectorDashboardDto>('/dashboard/collector'),
  getAdminOverview: () => request<AdminOverviewDto>('/admin/overview'),
  getAdminRoleApplications: (params?: { role?: string; status?: string }) => {
    const sp = new URLSearchParams();
    if (params?.role) sp.set('role', params.role);
    if (params?.status) sp.set('status', params.status);
    return request<AdminRoleApplicationDetail[]>(`/admin/role-applications${sp.toString() ? `?${sp}` : ''}`);
  },
  getAdminRoleApplication: (id: number) => request<AdminRoleApplicationDetail>(`/admin/role-applications/${id}`),
  decideRoleApplication: (id: number, status: string, reason?: string) => request<AdminRoleApplicationDetail>(`/admin/role-applications/${id}/decision`, { method: 'POST', body: JSON.stringify({ status, reason }) }),
  getAdminLogisticsOrganisations: (status?: string) => request<AdminLogisticsOrganisationDetail[]>(`/admin/logistics-organisations${status ? `?status=${encodeURIComponent(status)}` : ''}`),
  decideLogisticsOrganisation: (id: number, status: string, reason?: string) => request<AdminLogisticsOrganisationDetail>(`/admin/logistics-organisations/${id}/decision`, { method: 'POST', body: JSON.stringify({ status, reason }) }),
  getAdminTransactions: (params?: { status?: string; limit?: number }) => {
    const sp = new URLSearchParams();
    if (params?.status) sp.set('status', params.status);
    return request<TransactionRecordDto[]>(`/admin/transactions${sp.toString() ? `?${sp}` : ''}`);
  },
  inviteAdmin: (payload: { email: string; fullName?: string; password?: string; promoteExisting?: boolean }) => request<AdminInviteResult>('/admin/invite', { method: 'POST', body: JSON.stringify(payload) }),

  getProfileStatus: () => request<ProfileStatusDto>('/roles/profile-status'),
  getProducerOnboarding: () => request<{ profile: Record<string, any> | null }>('/onboarding/producer'),
  saveProducerOnboarding: (payload: Record<string, unknown>) => request<{ profile: Record<string, any> }>('/onboarding/producer', { method: 'PUT', body: JSON.stringify(payload) }),
  getConsumerOnboarding: () => request<{ profile: Record<string, any> | null }>('/onboarding/consumer'),
  saveConsumerOnboarding: (payload: Record<string, unknown>) => request<{ profile: Record<string, any> }>('/onboarding/consumer', { method: 'PUT', body: JSON.stringify(payload) }),
  getCollectorWorkspace: () => request<CollectorWorkspaceDto>('/collector/workspace'),
  saveCollectorOnboarding: (payload: Record<string, unknown>) => request<CollectorWorkspaceDto>('/onboarding/collector', { method: 'PUT', body: JSON.stringify(payload) }),
  addCollectorVehicle: (payload: Record<string, unknown>) => request<Record<string, any>>('/collector/vehicles', { method: 'POST', body: JSON.stringify(payload) }),
  deleteCollectorVehicle: (id: number) => request<{ success: boolean }>(`/collector/vehicles/${id}`, { method: 'DELETE' }),
  addCollectorServiceArea: (payload: Record<string, unknown>) => request<Record<string, any>>('/collector/service-areas', { method: 'POST', body: JSON.stringify(payload) }),
  deleteCollectorServiceArea: (id: number) => request<{ success: boolean }>(`/collector/service-areas/${id}`, { method: 'DELETE' }),
  saveLogisticsOrganisation: (payload: Record<string, unknown>) => request<Record<string, any>>('/logistics/organisation', { method: 'PUT', body: JSON.stringify(payload) }),
  addLogisticsVehicle: (orgId: number, payload: Record<string, unknown>) => request<Record<string, any>>('/logistics/vehicles', { method: 'POST', body: JSON.stringify({ ...payload, organisationId: orgId }) }),
  addLogisticsDriver: (payload: Record<string, unknown>) => request<Record<string, any>>('/logistics/drivers', { method: 'POST', body: JSON.stringify(payload) }),
  deleteLogisticsDriver: (id: number) => request<{ success: boolean }>(`/logistics/drivers/${id}`, { method: 'DELETE' }),
  addOrganisationMember: (orgId: number, payload: Record<string, unknown>) => request<Record<string, any>>(`/logistics/${orgId}/members`, { method: 'POST', body: JSON.stringify(payload) }),
  deleteOrganisationMember: (id: number) => request<{ success: boolean }>(`/logistics/members/${id}`, { method: 'DELETE' }),

  getBuyerRequirements: () => request<BuyerRequirementDto[]>('/buyer/requirements'),
  createBuyerRequirement: (payload: Record<string, unknown>) => request<BuyerRequirementDto>('/buyer/requirements', { method: 'POST', body: JSON.stringify(payload) }),
  updateBuyerRequirement: (id: number, payload: Record<string, unknown>) => request<BuyerRequirementDto>(`/buyer/requirements/${id}`, { method: 'PUT', body: JSON.stringify(payload) }),
  deleteBuyerRequirement: (id: number) => request<{ success: boolean }>(`/buyer/requirements/${id}`, { method: 'DELETE' }),
  updateBuyerPreferences: (payload: Record<string, unknown>) => request<Record<string, any>>('/buyer/preferences', { method: 'PUT', body: JSON.stringify(payload) }),
  matchRequirement: (id: number) => request<RequirementMatchDto>(`/matching/requirement/${id}`),
  getSuitableCollectors: (params?: { category?: string; quantityKg?: number; location?: string; city?: string }) => {
    const sp = new URLSearchParams();
    if (params?.category) sp.set('category', params.category);
    if (params?.quantityKg != null) sp.set('quantityKg', String(params.quantityKg));
    return request<SuitableCollectorDto[]>(`/matching/collectors${sp.toString() ? `?${sp}` : ''}`);
  },
  getPools: () => request<Array<Record<string, any>>>('/pools'),
  createPool: (payload: Record<string, unknown>) => request<Record<string, any>>('/pools', { method: 'POST', body: JSON.stringify(payload) }),
  contributeToPool: (id: number, payload: Record<string, unknown>) => request<Record<string, any>>(`/pools/${id}/contributions`, { method: 'POST', body: JSON.stringify(payload) }),
  getPooledOrders: () => request<PooledOrderDto[]>('/pooled-orders'),
  approvePooledOrder: (reqId: number, payload: Record<string, unknown>) => request<PooledOrderDto>(`/requirements/${reqId}/approve-pooled-order`, { method: 'POST', body: JSON.stringify(payload) }),
  reopenPooledShortfall: (id: number, payload: Record<string, unknown>) => request<PooledOrderDto>(`/pooled-orders/${id}/reopen-shortfall`, { method: 'POST', body: JSON.stringify(payload) }),
  getRequirementMatches: async (id: number) => (await request<RequirementMatchDto>(`/matching/requirement/${id}`)).matches as Array<Record<string, any>>,

  createInspection: (payload: Record<string, unknown>) => request<QualityInspectionDto>('/inspections', { method: 'POST', body: JSON.stringify(payload) }),
  getInspections: (params?: { status?: string; orderId?: number }) => {
    const sp = new URLSearchParams();
    if (params?.status) sp.set('status', params.status);
    if (params?.orderId != null) sp.set('orderId', String(params.orderId));
    return request<QualityInspectionDto[]>(`/inspections${sp.toString() ? `?${sp}` : ''}`);
  },
  addInspectionEvidence: (id: number, payload: Record<string, unknown>) => request<QualityInspectionDto>(`/inspections/${id}/evidence`, { method: 'POST', body: JSON.stringify(payload) }),
  decideInspection: (id: number, payload: Record<string, unknown>) => request<QualityInspectionDto & { municipalReferral?: MunicipalReferralDto }>(`/inspections/${id}/decision`, { method: 'POST', body: JSON.stringify(payload) }),

  createDispute: (payload: Record<string, unknown>) => request<Record<string, any>>('/community/disputes', { method: 'POST', body: JSON.stringify(payload) }),
  getMyDisputes: () => request<Array<Record<string, any>>>('/community/disputes'),
  addDisputeEvidence: (id: number, payload: Record<string, unknown>) => request<Record<string, any>>(`/community/disputes/${id}/evidence`, { method: 'POST', body: JSON.stringify(payload) }),
  resolveDispute: (id: number, payload: { status: string; resolutionNotes: string }) => request<Record<string, any>>(`/admin/disputes/${id}/resolve`, { method: 'POST', body: JSON.stringify(payload) }),

  createMunicipalReferral: (payload: Record<string, unknown>) => request<MunicipalReferralDto>('/municipal-referrals', { method: 'POST', body: JSON.stringify(payload) }),
  getMunicipalReferrals: (status?: string) => request<MunicipalReferralDto[]>(`/municipal-referrals${status ? `?status=${encodeURIComponent(status)}` : ''}`),
  updateMunicipalReferralStatus: (id: number, payload: Record<string, unknown>) => request<MunicipalReferralDto>(`/municipal-referrals/${id}/status`, { method: 'PATCH', body: JSON.stringify(payload) }),
  addReferralEvidence: (id: number, payload: Record<string, unknown>) => request<MunicipalReferralDto>(`/municipal-referrals/${id}/evidence`, { method: 'POST', body: JSON.stringify(payload) }),

  getEvidenceEvents: (params?: { entityType?: string; entityId?: number; eventType?: string }) => {
    const sp = new URLSearchParams();
    if (params?.entityType) sp.set('entityType', params.entityType);
    if (params?.entityId != null) sp.set('entityId', String(params.entityId));
    if (params?.eventType) sp.set('eventType', params.eventType);
    return request<EvidenceEventDto[]>(`/evidence/events${sp.toString() ? `?${sp}` : ''}`);
  },
  getAdminProfiles: () => request<Record<string, any>>('/admin/profiles'),
  adminVerify: (payload: { entityType: string; entityId: number; approve: boolean; notes?: string }) =>
    request<Record<string, any>>('/admin/verify', { method: 'POST', body: JSON.stringify(payload) }),
  getAdminWorkflow: (params?: { roleStatus?: string; verificationStatus?: string; inspectionStatus?: string; referralStatus?: string }) => {
    const sp = new URLSearchParams();
    if (params?.roleStatus) sp.set('roleStatus', params.roleStatus);
    if (params?.inspectionStatus) sp.set('inspectionStatus', params.inspectionStatus);
    if (params?.referralStatus) sp.set('referralStatus', params.referralStatus);
    return request<AdminWorkflowOverviewDto>(`/admin/workflow${sp.toString() ? `?${sp}` : ''}`);
  },
};
