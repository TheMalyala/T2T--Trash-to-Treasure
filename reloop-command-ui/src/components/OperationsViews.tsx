import React, { useEffect, useRef, useState } from 'react';
import * as L from 'leaflet';
import {
  AlertCircle,
  Brain,
  Building2,
  CheckCircle2,
  Handshake,
  Layers,
  Loader2,
  Map as MapIcon,
  Printer,
  RefreshCw,
  ShieldAlert,
  Sparkles,
  Truck,
} from 'lucide-react';
import { zones, sourceCounts } from '../pilot/seedZones';
import { minSources, pointCap } from '../pilot/domain';
import { lines, freight, output, residue } from '../pilot/seedPilot';
import { totals } from '../pilot/finance';
import { formatInr, formatKg, formatBp } from '../pilot/format';
import { PickupWorkflowPanel, RequirementsPanel, CollectorToolsPanel } from './RolePanels';
import { PooledOrdersPanel } from './WorkflowPanels';
import { ExplainableAiPanel } from './ExplainableAiPanel';
import { useUiPreferences } from '../i18n';
import { reloopApi, type AiMatchExplainDto, type AiRecommendationDto } from '../services/api';
import type { PickupRequest } from '../types';

/* =====================================================================
 * 1. Explore Heatmap (Leaflet dark corridor map + thin-cell suppression)
 * ===================================================================== */
const LAYER_LABELS = ['Supply', 'Demand', 'Active Trip', 'Civic'] as const;
const LAYER_COLORS = ['#1db947', '#f7c552', '#ff6a1a', '#ff8c3a'];

export const ExploreHeatmapView: React.FC = () => {
  const mapEl = useRef<HTMLDivElement | null>(null);
  const mapRef = useRef<L.Map | null>(null);
  const layerGroupRef = useRef<L.LayerGroup | null>(null);
  const [layerFilter, setLayerFilter] = useState<number | 'all'>('all');
  const [selectedIdx, setSelectedIdx] = useState<number>(0);
  const [points, setPoints] = useState<number>(0);

  useEffect(() => {
    reloopApi.getRewards().then((r) => setPoints(r.total)).catch(() => undefined);
  }, []);

  const recordReward = async (delta: number, reason: string) => {
    const res = await reloopApi.addReward(delta, reason);
    setPoints(res.total);
  };

  const visibleZones = zones
    .map((z, idx) => ({
      idx,
      name: z[0],
      stream: z[1],
      grams: z[2],
      distM: z[3],
      sources: sourceCounts[idx] ?? 1,
      lon: z[5],
      lat: z[6],
      kind: z[7],
    }))
    .filter((z) => layerFilter === 'all' || z.kind === layerFilter);

  useEffect(() => {
    if (!mapEl.current || mapRef.current) return;
    const map = L.map(mapEl.current, { center: [17.46, 78.435], zoom: 12 });
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
      maxZoom: 18,
      attribution: '&copy; OpenStreetMap contributors',
    }).addTo(map);
    layerGroupRef.current = L.layerGroup().addTo(map);
    mapRef.current = map;
    return () => {
      map.remove();
      mapRef.current = null;
      layerGroupRef.current = null;
    };
  }, []);

  useEffect(() => {
    const group = layerGroupRef.current;
    if (!group) return;
    group.clearLayers();
    visibleZones.forEach((z) => {
      const color = LAYER_COLORS[z.kind] ?? '#1db947';
      const suppressed = z.sources < minSources;
      const circle = L.circle([z.lat, z.lon], {
        radius: suppressed ? 550 : Math.min(1200, Math.max(450, z.grams / 450)),
        color,
        fillColor: color,
        fillOpacity: z.idx === selectedIdx ? 0.42 : 0.22,
        weight: z.idx === selectedIdx ? 3 : 1.5,
        dashArray: suppressed ? '5 5' : undefined,
      }).addTo(group);
      circle.bindTooltip(
        `${z.name} · ${suppressed ? 'Suppressed (<3 sources)' : formatKg(z.grams)}`,
      );
      circle.on('click', () => setSelectedIdx(z.idx));
    });
    if (layerFilter === 'all' || layerFilter === 2) {
      L.polyline(
        [
          [17.47, 78.45],
          [17.49, 78.4],
          [17.44, 78.47],
        ],
        { color: '#ff6a1a', weight: 3, dashArray: '8 6' },
      ).addTo(group);
    }
  }, [layerFilter, selectedIdx, visibleZones]);

  const activeZone = visibleZones.find((z) => z.idx === selectedIdx) ?? visibleZones[0];

  return (
    <div className="mx-auto max-w-7xl space-y-6 px-4 py-8 sm:px-6 lg:px-8">
      <div className="flex flex-wrap items-end justify-between gap-4">
        <div>
          <span className="inline-flex items-center gap-1.5 rounded-full bg-emerald-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-emerald-300 uppercase">
            <MapIcon className="h-3.5 w-3.5" /> Hyderabad Corridor Heatmap
          </span>
          <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
            Explore Supply, Demand &amp; Zones
          </h1>
          <p className="mt-1 text-sm text-white/65">
            Thin cells with fewer than {minSources} contributors are automatically suppressed to protect privacy.
          </p>
        </div>

        <div className="rounded-2xl border border-emerald-400/25 bg-emerald-500/10 px-4 py-2.5 text-xs">
          <p className="font-bold text-emerald-300 uppercase">Non-cash reward points</p>
          <div className="mt-1 flex items-center gap-3">
            <span className="text-lg font-extrabold text-white">
              {points} / {pointCap} pts
            </span>
            <button
              type="button"
              onClick={() => void recordReward(10, 'Verified drop recorded on Explore Heatmap')}
              className="rounded-lg bg-[#1db947] px-2.5 py-1 text-[11px] font-extrabold text-white cursor-pointer"
            >
              +10 Verified Drop
            </button>
            <button
              type="button"
              onClick={() => void recordReward(-10, 'Reward reversal adjustment')}
              className="rounded-lg border border-white/15 bg-white/5 px-2.5 py-1 text-[11px] font-bold text-white/75 cursor-pointer"
            >
              Reverse
            </button>
          </div>
        </div>
      </div>

      <div className="flex flex-wrap gap-2">
        <button
          type="button"
          onClick={() => setLayerFilter('all')}
          className={`rounded-full px-4 py-1.5 text-xs font-extrabold cursor-pointer ${
            layerFilter === 'all' ? 'bg-white text-[#07110b]' : 'border border-white/12 bg-white/5 text-white/70'
          }`}
        >
          All Layers
        </button>
        {LAYER_LABELS.map((label, i) => (
          <button
            key={label}
            type="button"
            onClick={() => setLayerFilter(i)}
            className={`inline-flex items-center gap-2 rounded-full px-4 py-1.5 text-xs font-extrabold cursor-pointer ${
              layerFilter === i ? 'bg-white text-[#07110b]' : 'border border-white/12 bg-white/5 text-white/70'
            }`}
          >
            <span className="h-2 w-2 rounded-full" style={{ backgroundColor: LAYER_COLORS[i] }} />
            {label}
          </button>
        ))}
      </div>

      <div className="grid gap-6 lg:grid-cols-[1.5fr_1fr]">
        <div className="overflow-hidden rounded-2xl border border-white/12 bg-[#0d1417]">
          <div ref={mapEl} className="location-picker-dark h-[440px] w-full" />
        </div>

        <div className="space-y-3 rounded-2xl border border-white/10 bg-[#0d1417]/95 p-5">
          <h2 className="text-sm font-extrabold text-white uppercase tracking-wider">
            Zones ({visibleZones.length})
          </h2>
          <div className="max-h-[300px] space-y-2 overflow-y-auto pr-1">
            {visibleZones.map((z) => {
              const suppressed = z.sources < minSources;
              return (
                <button
                  key={z.name}
                  type="button"
                  onClick={() => {
                    setSelectedIdx(z.idx);
                    mapRef.current?.setView([z.lat, z.lon], 13);
                  }}
                  className={`flex w-full items-center justify-between rounded-xl border p-3 text-left text-xs transition cursor-pointer ${
                    selectedIdx === z.idx
                      ? 'border-emerald-400/60 bg-emerald-500/12'
                      : 'border-white/10 bg-black/30 hover:border-white/25'
                  }`}
                >
                  <div>
                    <p className="font-extrabold text-white">{z.name}</p>
                    <p className="text-white/55">
                      {LAYER_LABELS[z.kind]} · {z.stream} · {(z.distM / 1000).toFixed(1)} km
                    </p>
                  </div>
                  <div className="text-right">
                    {suppressed ? (
                      <span className="rounded-full bg-amber-500/20 px-2 py-0.5 text-[10px] font-bold text-amber-200">
                        Suppressed
                      </span>
                    ) : (
                      <span className="font-extrabold text-emerald-300">{formatKg(z.grams)}</span>
                    )}
                    <p className="text-[10px] text-white/45">{z.sources} sources</p>
                  </div>
                </button>
              );
            })}
          </div>
          {activeZone && (
            <div className="rounded-xl border border-white/10 bg-black/35 p-3 text-xs">
              <p className="font-extrabold text-white">{activeZone.name}</p>
              <p className="mt-1 text-white/60">
                Stream: {activeZone.stream} · Contributors: {activeZone.sources}
                {activeZone.sources < minSources ? ' (exact mass masked — thin cell protection)' : ` · Mass: ${formatKg(activeZone.grams)}`}
              </p>
            </div>
          )}
        </div>
      </div>
    </div>
  );
};

/* =====================================================================
 * 2. Reverse Request + Bargaining & Plans
 * ===================================================================== */
export const RequestsView: React.FC = () => {
  const { lang, t } = useUiPreferences();
  const [matchExplain, setMatchExplain] = useState<AiMatchExplainDto | null>(null);
  const [matchBusy, setMatchBusy] = useState(false);

  const runExplain = async () => {
    setMatchBusy(true);
    try {
      setMatchExplain(await reloopApi.explainMatchAi(undefined, lang));
    } finally {
      setMatchBusy(false);
    }
  };

  return (
    <div className="mx-auto max-w-7xl space-y-6 px-4 py-8 sm:px-6 lg:px-8">
      <div className="flex flex-wrap items-end justify-between gap-4">
        <div>
          <span className="inline-flex items-center gap-1.5 rounded-full bg-amber-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-amber-300 uppercase">
            <Layers className="h-3.5 w-3.5" /> Reverse Requests &amp; Pooling
          </span>
          <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
            {t('Buyer Requirements & Supplier Matching')}
          </h1>
        </div>
        <button
          type="button"
          disabled={matchBusy}
          onClick={() => void runExplain()}
          className="inline-flex items-center gap-2 rounded-xl bg-violet-500 px-4 py-2.5 text-xs font-extrabold text-white hover:brightness-110 disabled:opacity-50 cursor-pointer"
        >
          {matchBusy ? <Loader2 className="h-4 w-4 animate-spin" /> : <Brain className="h-4 w-4" />}
          AI Explain Matches &amp; Exclusions
        </button>
      </div>

      {matchExplain && (
        <section className="space-y-3 rounded-2xl border border-violet-400/30 bg-violet-500/[0.06] p-5 text-xs">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <div>
              <span className="text-[10px] font-extrabold tracking-wider text-violet-300 uppercase">
                {matchExplain.provider} · {matchExplain.analysisCode}
              </span>
              <h2 className="mt-0.5 text-base font-extrabold text-white">
                {matchExplain.requirementTitle} — {matchExplain.fillPct}% fillable ({matchExplain.matchedKg} / {matchExplain.targetKg} kg)
              </h2>
            </div>
            {matchExplain.recommendedCollector && (
              <span className="rounded-full border border-emerald-400/30 bg-emerald-500/15 px-3 py-1 text-[11px] font-bold text-emerald-200">
                Suggested Fleet: {matchExplain.recommendedCollector.name} ({matchExplain.recommendedCollector.etaMin} min)
              </span>
            )}
          </div>
          <p className="text-white/80">{matchExplain.summary}</p>
          <p className="text-emerald-300">Pooling advice: {matchExplain.poolingAdvice}</p>
          <div className="grid gap-2 md:grid-cols-2">
            {matchExplain.candidates.map((c) => (
              <div key={c.listingId} className={`rounded-xl border p-3 ${c.eligible ? 'border-emerald-400/30 bg-emerald-500/[0.06]' : 'border-white/10 bg-black/30'}`}>
                <div className="flex items-center justify-between gap-2">
                  <span className="font-extrabold text-white">{c.title}</span>
                  <span className={`rounded-full px-2 py-0.5 font-mono text-[10px] font-bold ${c.eligible ? 'bg-emerald-500/20 text-emerald-300' : 'bg-amber-500/15 text-amber-300'}`}>
                    {c.eligible ? `MATCH ${c.score}%` : 'EXCLUDED'}
                  </span>
                </div>
                <p className="mt-1 text-white/60">
                  {c.seller} · {c.distanceKm} km · ₹{c.pricePerKg}/kg · {c.availableKg} kg
                </p>
                <div className="mt-1.5 flex flex-wrap gap-1">
                  {c.reasons.map((r) => (
                    <span key={r} className="rounded bg-emerald-500/15 px-1.5 py-0.5 text-[10px] text-emerald-200">✓ {r}</span>
                  ))}
                  {c.exclusions.map((ex) => (
                    <span key={ex} className="rounded bg-amber-500/20 px-1.5 py-0.5 font-mono text-[10px] text-amber-300">✕ {ex}</span>
                  ))}
                </div>
              </div>
            ))}
          </div>
        </section>
      )}

      <RequirementsPanel />
      <PooledOrdersPanel />
    </div>
  );
};

export const PlansView: React.FC = () => {
  const [revision, setRevision] = useState(1);
  const [rate, setRate] = useState(10.6);
  const [slot, setSlot] = useState('20 Dec · 18:00–20:00');
  const [approvals, setApprovals] = useState<string[]>(['Buyer']);
  const [w2Lost, setW2Lost] = useState(false);
  const [reserved, setReserved] = useState(false);
  const [routeAlt, setRouteAlt] = useState(false);

  useEffect(() => {
    reloopApi.getPlan('boards').then((pl) => {
      setRevision(pl.revision);
      setRate(Number(pl.rate));
      setSlot(pl.slot);
      setApprovals(pl.approvals ?? ['Buyer']);
      setW2Lost(pl.w2_lost);
      setReserved(pl.reserved);
      setRouteAlt(pl.route_alt);
    }).catch(() => undefined);
  }, []);

  const persist = async (patch: Partial<{ revision: number; rate: number; slot: string; approvals: string[]; w2_lost: boolean; reserved: boolean; route_alt: boolean }>) => {
    const next = {
      revision: patch.revision ?? revision,
      rate: patch.rate ?? rate,
      slot: patch.slot ?? slot,
      approvals: patch.approvals ?? approvals,
      w2_lost: patch.w2_lost ?? w2Lost,
      reserved: patch.reserved ?? reserved,
      route_alt: patch.route_alt ?? routeAlt,
    };
    setRevision(next.revision);
    setRate(next.rate);
    setSlot(next.slot);
    setApprovals(next.approvals);
    setW2Lost(next.w2_lost);
    setReserved(next.reserved);
    setRouteAlt(next.route_alt);
    await reloopApi.savePlan('boards', next).catch(() => undefined);
  };

  const toggleApprove = (party: string) => {
    const next = approvals.includes(party) ? approvals.filter((p) => p !== party) : [...approvals, party];
    void persist({ approvals: next });
  };

  const proposeRevision = () => {
    void persist({ revision: revision + 1, approvals: ['Buyer'], reserved: false });
  };

  const canReserve = approvals.length === 3 && !w2Lost;

  return (
    <div className="mx-auto max-w-7xl space-y-6 px-4 py-8 sm:px-6 lg:px-8">
      <div>
        <span className="inline-flex items-center gap-1.5 rounded-full bg-amber-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-amber-300 uppercase">
          <Handshake className="h-3.5 w-3.5" /> Bargaining &amp; Pool Plans
        </span>
        <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
          BOARDS-v1.0 · 200 kg Corridor Pool
        </h1>
        <p className="mt-1 text-sm text-white/65">
          Compare feasible pickup sequences, propose versioned quote revisions, collect same-revision approvals, and reserve both lots atomically.
        </p>
      </div>

      <div className="grid gap-6 lg:grid-cols-2">
        <div className="space-y-3 rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6">
          <div className="flex items-center justify-between">
            <h2 className="text-lg font-extrabold text-white">Candidate Lots (10 km radius)</h2>
            <button
              type="button"
              onClick={() => setRouteAlt((v) => !v)}
              className="rounded-lg border border-white/15 bg-white/5 px-3 py-1.5 text-xs font-bold text-white/80 hover:bg-white/10 cursor-pointer"
            >
              {routeAlt ? 'Order: W2 → W1 (alt)' : 'Order: W1 → W2 (win)'}
            </button>
          </div>
          {[
            { id: 'W1 · Balanagar', kg: 120, km: 4.2, ok: true, note: 'Eligible · primary stop' },
            { id: 'W2 · Kukatpally', kg: 80, km: 8.7, ok: !w2Lost, note: w2Lost ? 'NO_STOCK (simulated loss)' : 'Eligible · pooled stop' },
            { id: 'W3 · Miyapur', kg: 90, km: 11.4, ok: false, note: 'EXCEEDS_RADIUS (11.4 km > 10 km)' },
          ].map((lot) => (
            <div
              key={lot.id}
              className={`flex items-center justify-between rounded-xl border p-4 text-xs ${
                lot.ok ? 'border-emerald-400/25 bg-emerald-500/[0.06]' : 'border-amber-400/25 bg-amber-500/[0.06]'
              }`}
            >
              <div>
                <p className="text-sm font-extrabold text-white">{lot.id}</p>
                <p className="text-white/60">
                  {lot.kg} kg · {lot.km} km road
                </p>
              </div>
              <span className={`rounded-full px-2.5 py-1 text-[11px] font-bold ${lot.ok ? 'bg-emerald-500/20 text-emerald-300' : 'bg-amber-500/20 text-amber-300'}`}>
                {lot.note}
              </span>
            </div>
          ))}
          <button
            type="button"
            onClick={() => void persist({ w2_lost: !w2Lost })}
            className="rounded-xl border border-amber-400/35 bg-amber-500/10 px-4 py-2 text-xs font-extrabold text-amber-200 hover:bg-amber-500/20 cursor-pointer"
          >
            {w2Lost ? 'Restore W2 stock' : 'Simulate W2 stock loss'}
          </button>
        </div>

        <div className="space-y-4 rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 text-xs">
          <div className="flex items-center justify-between">
            <h2 className="text-lg font-extrabold text-white">Quote Revision v{revision}</h2>
            <span className="rounded-full bg-white/10 px-3 py-1 font-bold text-[#f7c552]">
              ₹{Math.round(rate * 200).toLocaleString()} est. landed
            </span>
          </div>

          <div className="grid grid-cols-2 gap-3">
            <label>
              <span className="text-[10px] font-bold text-white/50 uppercase">Rate (₹/kg)</span>
              <input
                type="number"
                step="0.1"
                value={rate}
                onChange={(e) => setRate(Number(e.target.value) || 0)}
                className="mt-1 w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white"
              />
            </label>
            <label>
              <span className="text-[10px] font-bold text-white/50 uppercase">Pickup Window</span>
              <input
                value={slot}
                onChange={(e) => setSlot(e.target.value)}
                className="mt-1 w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white"
              />
            </label>
          </div>

          <button
            type="button"
            onClick={proposeRevision}
            className="inline-flex items-center gap-1.5 rounded-xl border border-white/15 bg-white/5 px-4 py-2 font-bold text-white hover:bg-white/10 cursor-pointer"
          >
            <RefreshCw className="h-3.5 w-3.5" /> Propose Revision v{revision + 1} (resets approvals)
          </button>

          <div>
            <p className="mb-2 text-[10px] font-bold tracking-wider text-white/50 uppercase">
              Same-Revision Approvals ({approvals.length}/3)
            </p>
            <div className="flex flex-wrap gap-2">
              {['Buyer', 'Producer A', 'Producer B'].map((party) => {
                const ok = approvals.includes(party);
                return (
                  <button
                    key={party}
                    type="button"
                    onClick={() => toggleApprove(party)}
                    className={`rounded-xl px-3.5 py-2 font-extrabold cursor-pointer ${
                      ok ? 'bg-[#1db947] text-white' : 'border border-white/15 bg-black/30 text-white/75'
                    }`}
                  >
                    {ok ? `✓ ${party} approved v${revision}` : `Approve as ${party}`}
                  </button>
                );
              })}
            </div>
          </div>

          <button
            type="button"
            disabled={!canReserve}
            onClick={() => void persist({ reserved: true })}
            className="w-full rounded-xl bg-[#1db947] py-3 text-sm font-extrabold text-white transition hover:brightness-110 disabled:opacity-40 cursor-pointer"
          >
            Accept &amp; Reserve Pool (W1 + W2 Atomic Hold)
          </button>
          {w2Lost && (
            <p className="flex items-center gap-1.5 font-semibold text-amber-300">
              <AlertCircle className="h-4 w-4" /> Reservation blocked: W2 lost stock — partial atomic hold prevented.
            </p>
          )}
          {reserved && (
            <p className="flex items-center gap-1.5 rounded-xl border border-emerald-400/30 bg-emerald-500/12 px-4 py-2.5 font-bold text-emerald-200">
              <CheckCircle2 className="h-4 w-4" /> W1 (120 kg) + W2 (80 kg) reserved atomically at ₹{rate}/kg ({slot}).
            </p>
          )}
        </div>
      </div>
    </div>
  );
};

/* =====================================================================
 * 3. Construction & Bulk Intake + Fleet Tools
 * ===================================================================== */
export const ConstructionView: React.FC = () => {
  const { lang, t } = useUiPreferences();
  const [tonnes, setTonnes] = useState(12);
  const [purityPct, setPurityPct] = useState(96);
  const [soilPct, setSoilPct] = useState(3);
  const [metalPct, setMetalPct] = useState(2);
  const [hazardFlag, setHazardFlag] = useState(false);
  const [result, setResult] = useState<{ state: string; note: string } | null>(null);
  const [aiCnd, setAiCnd] = useState<AiRecommendationDto | null>(null);
  const [aiCndBusy, setAiCndBusy] = useState(false);

  const checkIntake = async () => {
    const res = await reloopApi.checkCndIntake({ tonnes, purityPct, soilPct, metalPct, hazardFlag });
    setResult(res);
  };

  const runAiCnd = async () => {
    setAiCndBusy(true);
    try {
      const res = await reloopApi.assessCndAi({ tonnes, purityPct, soilPct, metalPct, hazardFlag, language: lang });
      setAiCnd(res);
    } finally {
      setAiCndBusy(false);
    }
  };

  return (
    <div className="mx-auto max-w-7xl space-y-6 px-4 py-8 sm:px-6 lg:px-8">
      <div>
        <span className="inline-flex items-center gap-1.5 rounded-full bg-violet-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-violet-300 uppercase">
          <Building2 className="h-3.5 w-3.5" /> Construction &amp; Bulk Fleet
        </span>
        <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
          {t('Bulk C&D Intake & Collector Fleet Tools')}
        </h1>
      </div>

      <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 text-xs">
        <h2 className="text-lg font-extrabold text-white">C&amp;D Policy Gate Check (≤ 5% soil/metal illustrative)</h2>
        <div className="mt-4 grid gap-3 sm:grid-cols-4">
          <label>
            <span className="text-[10px] font-bold text-white/50 uppercase">Mass (tonnes)</span>
            <input type="number" value={tonnes} onChange={(e) => setTonnes(Number(e.target.value) || 0)} className="mt-1 w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white" />
          </label>
          <label>
            <span className="text-[10px] font-bold text-white/50 uppercase">Inert Purity (%)</span>
            <input type="number" value={purityPct} onChange={(e) => setPurityPct(Number(e.target.value) || 0)} className="mt-1 w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white" />
          </label>
          <label>
            <span className="text-[10px] font-bold text-white/50 uppercase">Soil / Silt (%)</span>
            <input type="number" value={soilPct} onChange={(e) => setSoilPct(Number(e.target.value) || 0)} className="mt-1 w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white" />
          </label>
          <label>
            <span className="text-[10px] font-bold text-white/50 uppercase">Rebar / Metal (%)</span>
            <input type="number" value={metalPct} onChange={(e) => setMetalPct(Number(e.target.value) || 0)} className="mt-1 w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white" />
          </label>
        </div>
        <div className="mt-3 flex flex-wrap items-center gap-4">
          <label className="inline-flex items-center gap-2 font-bold text-amber-200">
            <input type="checkbox" checked={hazardFlag} onChange={(e) => setHazardFlag(e.target.checked)} />
            Hazard flag (asbestos / lead paint / solvent)
          </label>
          <button type="button" onClick={checkIntake} className="rounded-xl bg-[#1db947] px-4 py-2 font-extrabold text-white hover:brightness-110 cursor-pointer">
            Check Intake
          </button>
          <button
            type="button"
            disabled={aiCndBusy}
            onClick={() => void runAiCnd()}
            className="inline-flex items-center gap-1.5 rounded-xl bg-violet-500 px-4 py-2 font-extrabold text-white hover:brightness-110 disabled:opacity-50 cursor-pointer"
          >
            {aiCndBusy ? <Loader2 className="h-3.5 w-3.5 animate-spin" /> : <Sparkles className="h-3.5 w-3.5" />}
            AI C&amp;D Segregation &amp; XAI
          </button>
        </div>
        {result && (
          <p
            className={`mt-3 flex items-center gap-2 rounded-xl border px-4 py-2.5 font-bold ${
              result.state === 'ELIGIBLE_TO_LIST'
                ? 'border-emerald-400/30 bg-emerald-500/10 text-emerald-200'
                : result.state === 'HOLD'
                  ? 'border-amber-400/30 bg-amber-500/10 text-amber-200'
                  : 'border-amber-400/30 bg-amber-500/10 text-amber-200'
            }`}
          >
            <ShieldAlert className="h-4 w-4 shrink-0" /> {result.state}: {result.note}
          </p>
        )}
        {aiCnd && (
          <div className="mt-4">
            <ExplainableAiPanel result={aiCnd} qtyKg={tonnes * 1000} compact />
          </div>
        )}
      </section>

      <CollectorToolsPanel />
    </div>
  );
};

/* =====================================================================
 * 4. Orders & Canonical HDPE Reconciliation
 * ===================================================================== */
export const OrdersView: React.FC = () => {
  const [pickups, setPickups] = useState<PickupRequest[]>([]);
  const [gapAction, setGapAction] = useState<'none' | 'reopen' | 'close'>('none');
  const t = totals(lines, freight);

  const load = async () => {
    setPickups(await reloopApi.getPickups());
  };

  useEffect(() => {
    void load();
  }, []);

  return (
    <div className="mx-auto max-w-7xl space-y-6 px-4 py-8 sm:px-6 lg:px-8">
      <div className="flex flex-wrap items-end justify-between gap-4">
        <div>
          <span className="inline-flex items-center gap-1.5 rounded-full bg-sky-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-sky-300 uppercase">
            <Truck className="h-3.5 w-3.5" /> Orders &amp; Settlement
          </span>
          <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
            HDPE-FLK-v1.2 Order &amp; Collection Workflow
          </h1>
        </div>
        <button
          type="button"
          onClick={() => window.print()}
          className="inline-flex items-center gap-2 rounded-xl border border-white/15 bg-white/5 px-4 py-2 text-xs font-bold text-white hover:bg-white/10 cursor-pointer"
        >
          <Printer className="h-4 w-4" /> Print Invoice Summary
        </button>
      </div>

      {/* Canonical HDPE KPI cards */}
      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        {[
          { label: 'Material Subtotal', val: formatInr(t.material), hint: '480 kg accepted @ ₹6/kg' },
          { label: 'Landed Total', val: formatInr(t.landed), hint: `Includes ${formatInr(freight)} freight` },
          { label: 'Unit Landed Cost', val: `${formatInr(Math.round(t.unit / 10))}/kg`, hint: 'Accepted basis' },
          { label: 'Proof Coverage', val: formatBp(t.coverage), hint: `${formatKg(output + residue)} / ${formatKg(t.accepted)}` },
        ].map((c) => (
          <div key={c.label} className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
            <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">{c.label}</p>
            <p className="mt-1.5 text-2xl font-extrabold text-white">{c.val}</p>
            <p className="mt-0.5 text-xs text-white/55">{c.hint}</p>
          </div>
        ))}
      </div>

      {/* Share breakdown + gap action */}
      <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 text-xs">
        <h2 className="text-lg font-extrabold text-white">Line-Item Shares</h2>
        <div className="mt-3 overflow-x-auto">
          <table className="w-full text-left">
            <thead className="border-b border-white/10 text-[10px] tracking-wider text-white/45 uppercase">
              <tr>
                <th className="py-2">Supplier</th>
                <th>Dispatched</th>
                <th>Accepted</th>
                <th>Held Gap</th>
                <th className="text-right">Payable</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-white/[0.06]">
              {lines.map((l) => (
                <tr key={l.party}>
                  <td className="py-2.5 font-extrabold text-white">{l.party}</td>
                  <td>{formatKg(l.g)}</td>
                  <td className="text-emerald-300">{formatKg(l.accepted)}</td>
                  <td className="text-amber-300">{formatKg(l.g - l.accepted)}</td>
                  <td className="text-right font-extrabold text-[#f7c552]">
                    {formatInr(Math.floor((l.accepted * l.rate + 500) / 1000))}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>

        <div className="mt-4 flex flex-wrap gap-2">
          <button
            type="button"
            onClick={() => setGapAction('reopen')}
            className="rounded-xl bg-[#1db947] px-4 py-2 font-extrabold text-white cursor-pointer"
          >
            Approve reopening 20 kg gap
          </button>
          <button
            type="button"
            onClick={() => setGapAction('close')}
            className="rounded-xl border border-white/15 bg-white/5 px-4 py-2 font-bold text-white/85 cursor-pointer"
          >
            Close 20 kg unfilled
          </button>
        </div>
        {gapAction !== 'none' && (
          <p className="mt-3 rounded-lg border border-emerald-400/30 bg-emerald-500/10 px-3 py-2 font-semibold text-emerald-200">
            {gapAction === 'reopen'
              ? 'Linked replacement draft approved for 20 kg (zero auto-restock).'
              : '20 kg marked closed_unfilled in demand reconciliation.'}
          </p>
        )}
      </section>

      <PickupWorkflowPanel pickups={pickups} canAssign canConfirmReceipt onChanged={load} />
      <PooledOrdersPanel onChanged={load} />
    </div>
  );
};
