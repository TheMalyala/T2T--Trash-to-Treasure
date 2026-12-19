import type {
  CollectorProfile,
  MarketplaceListing,
  MaterialCategory,
  NetworkNode,
  NetworkRoute,
  PickupRequest,
  TraceRecord,
} from '../types';

const API_BASE = (import.meta.env.VITE_API_BASE_URL as string | undefined) ?? '/api';
const TOKEN_KEY = 'reloop_auth_token';

export class ApiError extends Error {
  status: number;
  code?: string;

  constructor(message: string, status: number, code?: string) {
    super(message);
    this.name = 'ApiError';
    this.status = status;
    this.code = code;
  }
}

export function getAuthToken(): string | null {
  try {
    return localStorage.getItem(TOKEN_KEY);
  } catch {
    return null;
  }
}

export function setAuthToken(token: string | null): void {
  try {
    if (token) localStorage.setItem(TOKEN_KEY, token);
    else localStorage.removeItem(TOKEN_KEY);
  } catch {
    // ignore storage errors
  }
}

async function request<T>(
  path: string,
  options: RequestInit = {}
): Promise<T> {
  const token = getAuthToken();
  const headers: Record<string, string> = {
    'Content-Type': 'application/json',
    ...((options.headers as Record<string, string> | undefined) ?? {}),
  };
  if (token) {
    headers.Authorization = `Bearer ${token}`;
  }

  const res = await fetch(`${API_BASE}${path}`, {
    ...options,
    headers,
  });

  if (!res.ok) {
    let message = `Request failed (${res.status})`;
    let code: string | undefined;
    try {
      const payload = (await res.json()) as { error?: string; code?: string };
      if (payload.error) message = payload.error;
      if (payload.code) code = payload.code;
    } catch {
      // keep default message
    }
    throw new ApiError(message, res.status, code);
  }

  return (await res.json()) as T;
}

export interface CreateListingPayload {
  title: string;
  material: MaterialCategory;
  quantityKg: number;
  pricePerKg: number;
  location: string;
  type: 'sell' | 'buy';
  grade?: 'Grade A' | 'Grade B' | 'Baled' | 'Sorted';
  description?: string;
  seller?: string;
  sellerRole?: 'Producer' | 'Collector' | 'Municipal';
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
  user: {
    id: number;
    email: string;
    fullName: string;
    primaryRole: string;
    roles: string[];
    isVerified: boolean;
  };
}

export interface AiRecommendationDto {
  categorySlug: string;
  confidence: number;
  primaryPath: string;
  rationale: string;
  suggestedApplications: string[];
  crossIndustryOpportunities: string[];
  alternativeDestinations: string[];
  estimatedCo2SavedPerKg: number;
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

export const reloopApi = {
  // Health
  health: () => request<{ status: string; framework: string; database: string }>('/health'),

  // Auth
  login: async (email: string, password: string) => {
    const res = await request<AuthResponseDto>('/auth/login', {
      method: 'POST',
      body: JSON.stringify({ email, password }),
    });
    setAuthToken(res.token);
    return res;
  },
  register: async (payload: {
    email: string;
    password: string;
    fullName: string;
    role: string;
    phone?: string;
  }) => {
    const res = await request<AuthResponseDto>('/auth/register', {
      method: 'POST',
      body: JSON.stringify(payload),
    });
    setAuthToken(res.token);
    return res;
  },
  me: () => request<AuthResponseDto['user']>('/auth/me'),
  logout: () => setAuthToken(null),

  // Live Aerial Network
  getNetworkNodes: () => request<NetworkNode[]>('/network/nodes'),
  getNetworkRoutes: () => request<NetworkRoute[]>('/network/routes'),

  // Marketplace
  getListings: (params?: {
    type?: 'all' | 'sell' | 'buy';
    category?: 'all' | MaterialCategory;
    q?: string;
  }) => {
    const search = new URLSearchParams();
    if (params?.type && params.type !== 'all') search.set('type', params.type);
    if (params?.category && params.category !== 'all') search.set('category', params.category);
    if (params?.q?.trim()) search.set('q', params.q.trim());
    const qs = search.toString();
    return request<MarketplaceListing[]>(`/marketplace/listings${qs ? `?${qs}` : ''}`);
  },
  createListing: (payload: CreateListingPayload) =>
    request<MarketplaceListing>('/marketplace/listings', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  makeOffer: (payload: {
    materialId: number;
    quantityKg?: number;
    offeredPricePerKg?: number;
    message?: string;
  }) =>
    request<{ id: number; status: string; totalAmount: number }>('/marketplace/offers', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),

  // Scrap Collection & Collectors
  getCollectors: () => request<CollectorProfile[]>('/collectors'),
  getPickups: () => request<PickupRequest[]>('/pickups'),
  bookPickup: (payload: BookPickupPayload) =>
    request<PickupRequest>('/pickups', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),

  // QR Traceability
  getTraceRecords: () => request<TraceRecord[]>('/traceability'),
  getTraceById: (trackingId: string) =>
    request<TraceRecord>(`/traceability/${encodeURIComponent(trackingId)}`),

  // AI Circular Decision Engine
  classifyMaterial: (payload: {
    title: string;
    description?: string;
    categoryHint?: string;
    condition?: string;
  }) =>
    request<AiRecommendationDto>('/ai/classify', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  estimatePrice: (payload: {
    categorySlug: string;
    quantityKg: number;
    grade?: string;
  }) =>
    request<AiPriceEstimateDto>('/ai/estimate-price', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),

  // Cross-Industry Exchange, Rentals, Repairs & Facilities
  getIndustries: () => request<unknown[]>('/exchange/industries'),
  getIndustrialSurplus: () => request<MarketplaceListing[]>('/exchange/surplus'),
  getMaterialPools: () => request<unknown[]>('/exchange/pools'),
  getRentals: () => request<unknown[]>('/rentals'),
  getRepairs: () => request<unknown[]>('/repairs'),
  getFacilities: () => request<unknown[]>('/admin/facilities'),
};
