import type {
  CollectorProfile,
  MarketplaceListing,
  MaterialCategory,
  NetworkNode,
  NetworkRoute,
  PickupRequest,
  TraceRecord,
} from '../types';

export const WASTE_CATEGORIES: MaterialCategory[] = [
  'paper waste',
  'e-waste',
  'plastic waste',
  'carton waste',
  'metal scrap',
  'glass waste',
];

export const WASTE_CATEGORY_META: Record<
  MaterialCategory,
  { label: string; shortLabel: string; color: string; avgRatePerKg: number; co2Factor: number }
> = {
  'paper waste': {
    label: 'Paper Waste',
    shortLabel: 'Paper',
    color: '#f7c552',
    avgRatePerKg: 14,
    co2Factor: 1.4,
  },
  'e-waste': {
    label: 'E-Waste',
    shortLabel: 'E-Waste',
    color: '#f2352c',
    avgRatePerKg: 68,
    co2Factor: 3.8,
  },
  'plastic waste': {
    label: 'Plastic Waste',
    shortLabel: 'Plastic',
    color: '#ff6a1a',
    avgRatePerKg: 24,
    co2Factor: 1.9,
  },
  'carton waste': {
    label: 'Carton Waste',
    shortLabel: 'Carton',
    color: '#f59e0b',
    avgRatePerKg: 12,
    co2Factor: 1.2,
  },
  'metal scrap': {
    label: 'Metal Scrap',
    shortLabel: 'Metal',
    color: '#34d399',
    avgRatePerKg: 48,
    co2Factor: 4.1,
  },
  'glass waste': {
    label: 'Glass Waste',
    shortLabel: 'Glass',
    color: '#38bdf8',
    avgRatePerKg: 8,
    co2Factor: 0.7,
  },
};

export const TRACEABILITY_STEPS = [
  {
    key: 'scrap',
    title: 'Your scrap',
    icon: 'home' as const,
    description: 'Households, offices & factories segregate and log recyclables via ReLoop.',
    metric: 'Weighted & tagged at source',
  },
  {
    key: 'picked-up',
    title: 'Picked up',
    icon: 'truck' as const,
    description: 'Verified digitised kabadiwalas & EV fleets collect with instant digital receipt.',
    metric: '10,000+ partner collectors',
  },
  {
    key: 'sorted',
    title: 'Sorted',
    icon: 'factory' as const,
    description: 'Material Recovery Hubs grade every kilogram by polymer, fiber, or metal alloy.',
    metric: '97.4% optical sort purity',
  },
  {
    key: 'recycled',
    title: 'Recycled',
    icon: 'recycle' as const,
    description: 'Closed-loop mills convert verified lots into clean industrial feedstock.',
    metric: 'Zero landfill leakage',
  },
  {
    key: 'made-new',
    title: 'Made new',
    icon: 'bottle' as const,
    description: 'Fresh packaging, electronics parts & bottles re-enter the circular economy.',
    metric: 'Full QR chain of custody',
  },
];

// No demo data ships with the app. Live records are loaded from the backend
// and created by users through the Marketplace, Scrap, Repair/Recycle, and Biowaste flows.
export const NETWORK_NODES: NetworkNode[] = [];

export const NETWORK_ROUTES: NetworkRoute[] = [];

export const INITIAL_LISTINGS: MarketplaceListing[] = [];

export const COLLECTORS: CollectorProfile[] = [];

export const INITIAL_PICKUPS: PickupRequest[] = [];

export const TRACE_RECORDS: TraceRecord[] = [];
