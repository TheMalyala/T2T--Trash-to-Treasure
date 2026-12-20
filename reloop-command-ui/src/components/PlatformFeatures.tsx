import React from 'react';
import {
  ArrowUpRight,
  BookOpen,
  Brain,
  Building2,
  ChartNoAxesCombined,
  ClipboardCheck,
  ClipboardList,
  FileText,
  Handshake,
  Layers,
  Leaf,
  Map,
  Route,
  ScanLine,
  ShieldCheck,
  ShoppingBag,
  TriangleAlert,
  Truck,
  Wrench,
} from 'lucide-react';
import type { AppTab } from '../types';
import { useUiPreferences } from '../i18n';

interface PlatformFeaturesProps {
  onOpenFeature: (tab: AppTab) => void;
}

const FEATURE_GROUPS: Array<{
  title: string;
  subtitle: string;
  items: Array<{
    tab: AppTab;
    title: string;
    desc: string;
    badge?: string;
    icon: React.ComponentType<{ className?: string }>;
    accent: string;
  }>;
}> = [
  {
    title: 'Core Operations & Field Tools',
    subtitle: 'Verification, custody handovers, pickup dispatch, and bulk intake screening.',
    items: [
      {
        tab: 'ai_lab',
        title: 'AI Waste Lab & XAI',
        desc: 'Gemini 3.5 Flash-Lite vision waste recognition, Blue/Green/Red/Black bin segregation, feature attributions, counterfactuals, and human-in-the-loop audit log.',
        badge: 'New · AI',
        icon: Brain,
        accent: 'text-violet-300 bg-violet-500/15 border-violet-400/35',
      },
      {
        tab: 'qr_ai',
        title: 'QR & AI Scan',
        desc: 'Single-use handover QR codes (120s expiry), dual Driver/Inspector sign-off, EXIF-strip SHA-256 photo check & AI waste classifier.',
        badge: 'Featured',
        icon: ScanLine,
        accent: 'text-sky-300 bg-sky-500/15 border-sky-400/30',
      },
      {
        tab: 'quality',
        title: 'Quality Assessment',
        desc: 'Scale tickets (gross − tare), impurity ± uncertainty band gate (Pass / Hold / Fail), dispute evidence & independent reviewer decisions.',
        badge: 'Featured',
        icon: ClipboardCheck,
        accent: 'text-emerald-300 bg-emerald-500/15 border-emerald-400/30',
      },
      {
        tab: 'traceability',
        title: 'Live Tracking',
        desc: '5-step batch chain of custody, shipment timeline, quantity verification, and GPS freshness monitor (Fresh / Delayed / Stale).',
        icon: Route,
        accent: 'text-[#ff6a1a] bg-orange-500/15 border-orange-400/30',
      },
      {
        tab: 'scrap',
        title: 'Scrap Collection',
        desc: 'Doorstep & industrial pickup booking, verified collectors, and specialist municipal referral dispatch.',
        icon: Truck,
        accent: 'text-amber-300 bg-amber-500/15 border-amber-400/30',
      },
      {
        tab: 'construction',
        title: 'Construction & Bulk',
        desc: 'C&D inert purity, soil/silt & rebar thresholds, hazard flags, and collector fleet/vehicle management.',
        icon: Building2,
        accent: 'text-violet-300 bg-violet-500/15 border-violet-400/30',
      },
      {
        tab: 'orders',
        title: 'Orders & Pools',
        desc: 'HDPE-FLK-v1.2 settlement breakdown, proof coverage (93.75%), 20 kg held-gap actions, and printable invoice summaries.',
        icon: ClipboardList,
        accent: 'text-sky-300 bg-sky-500/15 border-sky-400/30',
      },
    ],
  },
  {
    title: 'Exchange & Marketplace',
    subtitle: 'Source-separated trading, corridor heatmaps, pooling, and circular asset reuse.',
    items: [
      {
        tab: 'marketplace',
        title: 'Buy / Sell Marketplace',
        desc: 'Search, filter, favourite, list with Leaflet map pin, and submit purchase requests across verified lots.',
        icon: ShoppingBag,
        accent: 'text-emerald-300 bg-emerald-500/15 border-emerald-400/30',
      },
      {
        tab: 'explore',
        title: 'Explore Heatmap',
        desc: 'Interactive Leaflet Hyderabad corridor map with thin-cell privacy suppression and non-cash reward points.',
        icon: Map,
        accent: 'text-emerald-300 bg-emerald-500/15 border-emerald-400/30',
      },
      {
        tab: 'requests',
        title: 'Reverse Request',
        desc: 'Post buyer requirements, run multi-supplier matching, inspect eligible vs excluded lots, and approve pooled orders.',
        icon: Layers,
        accent: 'text-amber-300 bg-amber-500/15 border-amber-400/30',
      },
      {
        tab: 'plans',
        title: 'Bargaining & Plans',
        desc: 'BOARDS-v1.0 pool comparison, versioned counteroffers, same-revision approvals, and atomic W1 + W2 reservation.',
        icon: Handshake,
        accent: 'text-amber-300 bg-amber-500/15 border-amber-400/30',
      },
      {
        tab: 'repair',
        title: 'Rental & Repair',
        desc: 'Repair/recycle exchange plus serial-tracked Rental, Repair & Lease asset custody register with overdue flags.',
        icon: Wrench,
        accent: 'text-sky-300 bg-sky-500/15 border-sky-400/30',
      },
      {
        tab: 'biowaste',
        title: 'Bio Waste',
        desc: 'Source-separated organic streams connected to biogas, composting, and farm-manure recovery.',
        icon: Leaf,
        accent: 'text-lime-300 bg-lime-500/15 border-lime-400/30',
      },
    ],
  },
  {
    title: 'Policy, Security & Oversight',
    subtitle: 'Regulatory policy gates, anomaly watchdogs, immutable ledger, and Wilson analytics.',
    items: [
      {
        tab: 'legal',
        title: 'Policy Library',
        desc: 'SWM Rules 2026, HOWM / E-Waste / Battery / C&D references, DPDP readiness, and versioned policy revision register.',
        badge: 'Policy',
        icon: BookOpen,
        accent: 'text-amber-300 bg-amber-500/15 border-amber-400/30',
      },
      {
        tab: 'cases',
        title: 'Issues & Municipal',
        desc: 'Hazardous specialist-only referrals (no public trade), municipal ticket tracking, and two-step closure evidence.',
        badge: 'Policy',
        icon: TriangleAlert,
        accent: 'text-amber-300 bg-amber-500/15 border-amber-400/30',
      },
      {
        tab: 'console',
        title: 'Quality & Security',
        desc: 'Anomaly rules (confirm/overturn), watchdog metrics, cyber-state controls, standards table, and workflow monitor.',
        icon: ShieldCheck,
        accent: 'text-violet-300 bg-violet-500/15 border-violet-400/30',
      },
      {
        tab: 'ledger',
        title: 'Evidence Ledger',
        desc: 'Double-entry mass & money postings, invariant balance check, live event stream, and safe CSV / JSON audit exports.',
        icon: FileText,
        accent: 'text-emerald-300 bg-emerald-500/15 border-emerald-400/30',
      },
      {
        tab: 'analytics',
        title: 'Stats & Ratings',
        desc: 'Mass reconciliation bar (500 → 405 + 45 + 30 + 20 kg), Wilson confidence ratings, and AI calibration curve.',
        icon: ChartNoAxesCombined,
        accent: 'text-emerald-300 bg-emerald-500/15 border-emerald-400/30',
      },
    ],
  },
];

export const PlatformFeatures: React.FC<PlatformFeaturesProps> = ({ onOpenFeature }) => {
  const { t } = useUiPreferences();
  return (
  <section id="platform-features" className="border-t border-white/10 bg-[#070b0d] py-20 text-white">
    <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
      <div className="flex flex-col items-start justify-between gap-4 sm:flex-row sm:items-end">
        <div>
          <span className="inline-flex items-center gap-2 rounded-full border border-emerald-400/30 bg-emerald-500/10 px-3 py-1 text-[11px] font-extrabold tracking-wider text-emerald-300 uppercase">
            {t('Full Workspace Directory')}
          </span>
          <h2 className="mt-3 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
            {t('Every tool, one click away')}
          </h2>
          <p className="mt-1.5 max-w-2xl text-sm text-white/60">
            {t('Jump straight into QR & AI screening, Quality Assessment, Policy Library, live maps, pooling, security watchdogs, or role dashboards — no login wall required.')}
          </p>
        </div>
        <button
          type="button"
          onClick={() => onOpenFeature('qr_ai')}
          className="inline-flex shrink-0 items-center gap-2 rounded-full bg-[#1db947] px-5 py-2.5 text-sm font-extrabold text-white shadow-[0_0_24px_rgba(29,185,71,0.35)] transition hover:brightness-110 cursor-pointer"
        >
          <span>{t('Open QR & AI Scan')}</span>
          <ArrowUpRight className="h-4 w-4" />
        </button>
      </div>

      <div className="mt-12 space-y-12">
        {FEATURE_GROUPS.map((group) => (
          <div key={group.title}>
            <div className="mb-4 flex flex-wrap items-baseline justify-between gap-2 border-b border-white/10 pb-3">
              <h3 className="text-lg font-extrabold text-white">{t(group.title)}</h3>
              <p className="text-xs text-white/50">{group.subtitle}</p>
            </div>
            <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
              {group.items.map((item) => {
                const Icon = item.icon;
                return (
                  <button
                    key={item.tab}
                    type="button"
                    onClick={() => onOpenFeature(item.tab)}
                    className="group flex flex-col justify-between rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5 text-left transition hover:border-emerald-400/50 hover:bg-[#101a1e] cursor-pointer"
                  >
                    <div>
                      <div className="flex items-start justify-between gap-3">
                        <span className={`inline-flex h-10 w-10 items-center justify-center rounded-xl border ${item.accent}`}>
                          <Icon className="h-5 w-5" />
                        </span>
                        <div className="flex items-center gap-2">
                          {item.badge && (
                            <span className="rounded-full bg-emerald-500/15 px-2.5 py-0.5 text-[10px] font-extrabold text-emerald-300 uppercase">
                              {item.badge}
                            </span>
                          )}
                          <ArrowUpRight className="h-4 w-4 text-white/35 transition group-hover:translate-x-0.5 group-hover:-translate-y-0.5 group-hover:text-emerald-300" />
                        </div>
                      </div>
                      <h4 className="mt-4 text-base font-extrabold text-white">{t(item.title)}</h4>
                      <p className="mt-1.5 text-xs leading-relaxed text-white/60">{item.desc}</p>
                    </div>
                  </button>
                );
              })}
            </div>
          </div>
        ))}
      </div>
    </div>
  </section>
  );
};
