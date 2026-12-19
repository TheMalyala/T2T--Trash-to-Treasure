export type NodeRole = 'producer' | 'collector' | 'consumer';

export type MaterialCategory =
  | 'paper waste'
  | 'e-waste'
  | 'plastic waste'
  | 'carton waste'
  | 'metal scrap'
  | 'glass waste';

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
  | 'traceability';

export type UserRole = 'Producer' | 'Collector' | 'Consumer' | 'Municipal';

export interface MarketplaceListing {
  id: string;
  numericId?: number;
  title: string;
  material: MaterialCategory;
  seller: string;
  sellerRole: 'Producer' | 'Collector' | 'Municipal';
  location: string;
  quantityKg: number;
  pricePerKg: number;
  grade: 'Grade A' | 'Grade B' | 'Baled' | 'Sorted';
  verified: boolean;
  postedAgo: string;
  description: string;
  type: 'sell' | 'buy';
  co2OffsetKg: number;
  imageUrls?: string[];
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
