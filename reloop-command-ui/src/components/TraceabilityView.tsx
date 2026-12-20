import React, { useEffect, useMemo, useState } from 'react';
import { CheckCircle2, Clock, Leaf, Radio, ScanLine, Search } from 'lucide-react';
import { TRACE_RECORDS, WASTE_CATEGORY_META } from '../data/reloopData';
import { gps } from '../pilot/domain';
import { reloopApi } from '../services/api';
import type { PickupRequest, TraceRecord } from '../types';
import { TraceabilityFlow } from './TraceabilityFlow';
import { ShipmentTrackingPanel } from './WorkflowPanels';

interface TraceabilityViewProps {
  pickups: PickupRequest[];
  initialTrackingId?: string | null;
}

export const TraceabilityView: React.FC<TraceabilityViewProps> = ({
  pickups,
  initialTrackingId,
}) => {
  const [traceRows, setTraceRows] = useState<TraceRecord[]>([]);
  const allRecords: TraceRecord[] = useMemo(() => {
    const base = traceRows.length > 0 ? traceRows : TRACE_RECORDS;
    const existingIds = new Set(base.map((r) => r.trackingId));
    const derivedFromPickups: TraceRecord[] = pickups
      .filter((p) => !existingIds.has(p.trackingId))
      .map((p) => {
        const primaryMat = p.materials[0] ?? 'carton waste';
        return {
          trackingId: p.trackingId,
          material: primaryMat,
          weightKg: p.estimatedKg,
          origin: p.address,
          collector: p.collectorName,
          destination: 'EcoPaper & Carton Mill',
          currentStep: p.statusStep,
          co2SavedKg: Math.round(p.estimatedKg * WASTE_CATEGORY_META[primaryMat].co2Factor),
          checkpoints: [
            {
              step: 0,
              title: 'Your scrap logged',
              location: p.address,
              timestamp: p.createdAt,
              note: `Pickup booked for ${p.materials.join(', ')} (${p.estimatedKg} kg est.).`,
              done: true,
            },
            {
              step: 1,
              title: 'Picked up',
              location: 'En route',
              timestamp: p.slot,
              note: `Assigned to ${p.collectorName}.`,
              done: p.statusStep >= 1,
            },
            {
              step: 2,
              title: 'Sorted & graded',
              location: 'East Rail Sorting Yard',
              timestamp: 'Pending',
              note: 'Optical sorting & moisture verification.',
              done: p.statusStep >= 2,
            },
            {
              step: 3,
              title: 'Recycled at mill',
              location: 'Verified Recycler Facility',
              timestamp: 'Pending',
              note: 'Feedstock intake confirmation.',
              done: p.statusStep >= 3,
            },
            {
              step: 4,
              title: 'Made new',
              location: 'Circular Product Line',
              timestamp: 'Pending',
              note: 'Batch converted into recycled goods.',
              done: p.statusStep >= 4,
            },
          ],
        };
      });

    return [...derivedFromPickups, ...base];
  }, [pickups, traceRows]);

  const [selectedId, setSelectedId] = useState<string | null>(
    initialTrackingId && allRecords.some((r) => r.trackingId === initialTrackingId)
      ? initialTrackingId
      : (allRecords[0]?.trackingId ?? null)
  );
  const [searchText, setSearchText] = useState('');
  const [gpsAgeSec, setGpsAgeSec] = useState(32);
  const gpsState = gps(gpsAgeSec);

  useEffect(() => {
    reloopApi.getTraceRecords().then(setTraceRows).catch(() => undefined);
    reloopApi.getAlarmsState().then((st) => setGpsAgeSec(st.metrics.gpsAgeSec)).catch(() => undefined);
  }, []);

  const updateGps = async (sec: number) => {
    setGpsAgeSec(sec);
    await reloopApi.setSetting('gps_age_sec', sec).catch(() => undefined);
  };

  const activeRecord =
    (allRecords.find((r) => r.trackingId === selectedId) ?? allRecords[0]) || null;

  const handleSearch = (e: React.FormEvent) => {
    e.preventDefault();
    const match = allRecords.find((r) =>
      r.trackingId.toLowerCase().includes(searchText.trim().toLowerCase())
    );
    if (match) setSelectedId(match.trackingId);
  };

  return (
    <div className="mx-auto max-w-6xl px-4 py-8 sm:px-6 lg:px-8">
      <div className="flex flex-col justify-between gap-4 sm:flex-row sm:items-end">
        <div>
          <span className="inline-flex items-center gap-1.5 rounded-full bg-emerald-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-emerald-300 uppercase">
            <ScanLine className="h-3.5 w-3.5" />
            Batch Verification
          </span>
          <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
            Kilogram Traceability
          </h1>
          <p className="mt-1 max-w-2xl text-sm font-medium text-white/65">
            Track every batch from your door through digitised collectors to the final recycled
            product.
          </p>
        </div>

        <form onSubmit={handleSearch} className="relative w-full sm:w-72">
          <Search className="pointer-events-none absolute top-1/2 left-3.5 h-4 w-4 -translate-y-1/2 text-white/45" />
          <input
            type="text"
            value={searchText}
            onChange={(e) => setSearchText(e.target.value)}
            placeholder="Enter Tracking ID (e.g. 8841)"
            className="w-full rounded-xl border border-white/15 bg-black/40 py-2.5 pr-4 pl-10 text-sm text-white placeholder-white/40 outline-none focus:border-emerald-400"
          />
        </form>
      </div>

      {/* Record Selector Pills */}
      <div className="mt-6 flex flex-wrap gap-2">
        {allRecords.map((rec) => (
          <button
            key={rec.trackingId}
            type="button"
            onClick={() => setSelectedId(rec.trackingId)}
            className={`rounded-full px-4 py-2 font-mono text-xs font-extrabold transition cursor-pointer ${
              activeRecord?.trackingId === rec.trackingId
                ? 'bg-[#1db947] text-white shadow-lg shadow-emerald-950/40'
                : 'border border-white/12 bg-white/[0.04] text-white/75 hover:bg-white/10'
            }`}
          >
            {rec.trackingId}
          </button>
        ))}
      </div>

      {/* Main Traceability Card */}
      {!activeRecord && (
        <div className="mt-6 flex flex-col items-center justify-center rounded-3xl border border-dashed border-white/15 py-20 text-center">
          <ScanLine className="h-8 w-8 text-white/40" />
          <p className="mt-4 text-sm font-bold text-white/70">No traceability records yet.</p>
          <p className="mt-1 text-xs font-medium text-white/45">
            Book a scrap pickup to start tracking your first kilogram.
          </p>
        </div>
      )}

      {activeRecord && (
      <div className="mt-6 overflow-hidden rounded-3xl border border-white/12 bg-[#0d1417]/95 shadow-2xl">
        <div className="flex flex-wrap items-center justify-between gap-4 border-b border-white/10 p-6">
          <div>
            <span className="font-mono text-xs font-extrabold text-[#f7c552]">
              {activeRecord.trackingId}
            </span>
            <h2 className="mt-1 text-2xl font-extrabold text-white capitalize">
              {activeRecord.weightKg} kg {activeRecord.material}
            </h2>
            <p className="mt-0.5 text-xs text-white/60">
              {activeRecord.origin} → {activeRecord.destination}
            </p>
          </div>
          <div className="inline-flex items-center gap-2 rounded-2xl border border-emerald-400/25 bg-emerald-500/12 px-4 py-2.5">
            <Leaf className="h-5 w-5 text-[#1db947]" />
            <div>
              <span className="block text-[10px] font-bold tracking-wider text-emerald-300 uppercase">
                Verified Impact
              </span>
              <span className="text-sm font-extrabold text-white">
                {activeRecord.co2SavedKg} kg CO₂ avoided
              </span>
            </div>
          </div>
        </div>

        {/* Visual 5-Step Flow directly inspired by the second uploaded image */}
        <div className="p-6">
          <TraceabilityFlow compact activeStep={activeRecord.currentStep} />

          {/* Detailed Chain-of-Custody Log */}
          <div className="mt-6 space-y-3">
            {activeRecord.checkpoints.map((cp) => (
              <div
                key={cp.step}
                className={`flex items-start gap-3.5 rounded-2xl border p-4 ${
                  cp.done
                    ? 'border-emerald-400/25 bg-emerald-500/[0.06]'
                    : 'border-white/[0.07] bg-black/25 opacity-65'
                }`}
              >
                <div className="mt-0.5 shrink-0">
                  {cp.done ? (
                    <CheckCircle2 className="h-5 w-5 text-[#1db947]" />
                  ) : (
                    <Clock className="h-5 w-5 text-white/40" />
                  )}
                </div>
                <div className="flex-1">
                  <div className="flex flex-wrap items-center justify-between gap-2">
                    <h3 className="text-sm font-extrabold text-white">{cp.title}</h3>
                    <span className="text-xs font-semibold text-white/55">{cp.timestamp}</span>
                  </div>
                  <p className="text-xs font-semibold text-emerald-300/85">{cp.location}</p>
                  <p className="mt-1 text-xs text-white/65">{cp.note}</p>
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>
      )}

      {/* GPS Freshness Guard + Shipment Tracking Panel */}
      <div className="mt-6 rounded-2xl border border-white/10 bg-[#0d1417]/95 p-5 text-xs">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div className="flex items-center gap-2">
            <Radio className={`h-4 w-4 ${gpsState === 'Fresh' ? 'text-[#1db947]' : gpsState === 'Delayed' ? 'text-amber-300' : 'text-amber-400'}`} />
            <span className="font-extrabold text-white">GPS Freshness: {gpsState} ({gpsAgeSec}s since ping)</span>
          </div>
          <div className="flex flex-wrap gap-2">
            <button type="button" onClick={() => void updateGps(32)} className="rounded-lg bg-emerald-500/20 px-3 py-1 font-bold text-emerald-200 cursor-pointer">Simulate 32s (Fresh)</button>
            <button type="button" onClick={() => void updateGps(180)} className="rounded-lg bg-amber-500/20 px-3 py-1 font-bold text-amber-200 cursor-pointer">Simulate 180s (Delayed)</button>
            <button type="button" onClick={() => void updateGps(320)} className="rounded-lg bg-amber-500/20 px-3 py-1 font-bold text-amber-200 cursor-pointer">Simulate 320s (Stale)</button>
          </div>
        </div>
        {gpsState === 'Stale' && (
          <p className="mt-2 rounded-lg border border-amber-400/30 bg-amber-500/10 px-3 py-2 font-semibold text-amber-200">
            Stale GPS (&gt;300 s): Custody transfer blocked until manual scale/QR review completes.
          </p>
        )}
      </div>

      <div className="mt-6">
        <ShipmentTrackingPanel pickups={pickups} canVerify />
      </div>
    </div>
  );
};
