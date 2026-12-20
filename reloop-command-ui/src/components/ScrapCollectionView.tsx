import React, { useCallback, useEffect, useMemo, useState } from 'react';
import { motion } from 'framer-motion';
import {
  AlertCircle,
  BadgeCheck,
  Calendar,
  CheckCircle2,
  Clock,
  Loader2,
  MapPin,
  Star,
  Truck,
} from 'lucide-react';
import { WASTE_CATEGORIES, WASTE_CATEGORY_META } from '../data/reloopData';
import { reloopApi } from '../services/api';
import type { CollectorProfile, MaterialCategory, PickupRequest } from '../types';
import { SectionView } from './SectionView';
import { TraceabilityFlow } from './TraceabilityFlow';
import { MunicipalReferralsPanel } from './WorkflowPanels';

interface ScrapCollectionViewProps {
  isAuthenticated: boolean;
  currentUserId?: number;
  onRequireAuth: () => void;
  onInspectTrace: (trackingId: string) => void;
}

const SLOTS = [
  'Today, 18:00 – 20:00',
  'Tomorrow, 08:00 – 10:30',
  'Tomorrow, 13:00 – 16:00',
  'Tomorrow, 17:00 – 19:30',
];

const SCRAP_MATERIALS: MaterialCategory[] = [...WASTE_CATEGORIES, 'residual waste'];

export const ScrapCollectionView: React.FC<ScrapCollectionViewProps> = ({
  isAuthenticated,
  currentUserId,
  onRequireAuth,
  onInspectTrace,
}) => {
  const [pickups, setPickups] = useState<PickupRequest[]>([]);
  const [collectors, setCollectors] = useState<CollectorProfile[]>([]);
  const [loadingPickups, setLoadingPickups] = useState(true);
  const [selectedMaterials, setSelectedMaterials] = useState<MaterialCategory[]>(['residual waste']);
  const [estimatedKg, setEstimatedKg] = useState(40);
  const [address, setAddress] = useState('');
  const [city, setCity] = useState('');
  const [zone, setZone] = useState('');
  const [slot, setSlot] = useState(SLOTS[0]);
  const [submitting, setSubmitting] = useState(false);
  const [referring, setReferring] = useState(false);
  const [referralToast, setReferralToast] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [bookedToast, setBookedToast] = useState<string | null>(null);

  const loadPickups = useCallback(async () => {
    setLoadingPickups(true);
    try {
      const rows = await reloopApi.getPickups();
      setPickups(rows);
    } catch {
      setPickups([]);
    } finally {
      setLoadingPickups(false);
    }
  }, []);

  useEffect(() => {
    void loadPickups();
    reloopApi
      .getCollectors()
      .then(setCollectors)
      .catch(() => setCollectors([]));
  }, [loadPickups]);

  const toggleMaterial = (mat: MaterialCategory) => {
    setSelectedMaterials((prev) =>
      prev.includes(mat)
        ? prev.length > 1
          ? prev.filter((m) => m !== mat)
          : prev
        : [...prev, mat],
    );
  };

  const estimatedPayout = useMemo(() => {
    const avg =
      selectedMaterials.reduce((acc, m) => acc + WASTE_CATEGORY_META[m].avgRatePerKg, 0) /
      Math.max(1, selectedMaterials.length);
    return Math.round(avg * estimatedKg);
  }, [selectedMaterials, estimatedKg]);

  const handleBook = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    if (!isAuthenticated) {
      onRequireAuth();
      return;
    }
    if (!address.trim()) {
      setError('Please enter a pickup address.');
      return;
    }
    setSubmitting(true);
    try {
      const created = await reloopApi.bookPickup({
        address: address.trim(),
        materials: selectedMaterials,
        estimatedKg,
        slot,
      });
      setPickups((prev) => [created, ...prev]);
      setBookedToast(created.trackingId);
      setAddress('');
      window.setTimeout(() => setBookedToast(null), 6000);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not book pickup.');
    } finally {
      setSubmitting(false);
    }
  };

  const handleReferral = async () => {
    setError(null);
    if (!isAuthenticated) {
      onRequireAuth();
      return;
    }
    if (!address.trim()) {
      setError('Please enter the waste location before creating a municipal referral.');
      return;
    }
    setReferring(true);
    try {
      const referral = await reloopApi.createMunicipalReferral({
        wasteType: selectedMaterials.join(', '),
        quantityKg: estimatedKg,
        address: address.trim(),
        city: city.trim() || undefined,
        zone: zone.trim() || undefined,
      });
      setReferralToast(referral.referralCode ?? 'created');
      window.setTimeout(() => setReferralToast(null), 6000);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not create municipal referral.');
    } finally {
      setReferring(false);
    }
  };

  return (
    <div>
      <div className="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
        <div>
          <span className="inline-flex items-center gap-1.5 rounded-full bg-orange-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-orange-300 uppercase">
            <Truck className="h-3.5 w-3.5" />
            Doorstep & Industrial Pickup
          </span>
          <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
            Scrap Collection
          </h1>
          <p className="mt-1 max-w-2xl text-sm font-medium text-white/65">
            Report residual and recyclable waste, request an authorised collection, and track status
            end-to-end. Hazardous waste goes only to authorised handlers.
          </p>
        </div>

        <div className="mt-8 grid gap-6 lg:grid-cols-12">
          {/* Left: Schedule Pickup Form */}
          <form
            onSubmit={handleBook}
            className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 shadow-xl lg:col-span-5"
          >
            <h2 className="text-lg font-extrabold text-white">Schedule a Scrap Pickup</h2>
            <p className="mt-1 text-xs text-white/55">
              Select waste streams to calculate an instant payout estimate.
            </p>

            {error && (
              <div className="mt-3 flex items-center gap-2 rounded-xl border border-amber-400/30 bg-amber-500/10 px-3 py-2 text-xs font-semibold text-amber-200">
                <AlertCircle className="h-3.5 w-3.5 shrink-0" />
                {error}
              </div>
            )}

            <div className="mt-5">
              <label className="mb-2 block text-xs font-bold text-white/80">
                What are you handing over?
              </label>
              <div className="flex flex-wrap gap-2">
                {SCRAP_MATERIALS.map((mat) => {
                  const active = selectedMaterials.includes(mat);
                  const meta = WASTE_CATEGORY_META[mat];
                  return (
                    <button
                      key={mat}
                      type="button"
                      onClick={() => toggleMaterial(mat)}
                      className={`inline-flex items-center gap-1.5 rounded-full px-3.5 py-2 text-xs font-bold transition cursor-pointer ${
                        active
                          ? 'bg-[#1db947] text-white shadow-[0_0_16px_rgba(29,185,71,0.35)]'
                          : 'border border-white/12 bg-white/[0.04] text-white/75 hover:bg-white/10'
                      }`}
                    >
                      <span
                        className="h-2 w-2 rounded-full"
                        style={{ backgroundColor: active ? '#ffffff' : meta.color }}
                      />
                      {meta.shortLabel}
                      <span className="opacity-70">₹{meta.avgRatePerKg}/kg</span>
                    </button>
                  );
                })}
              </div>
              {selectedMaterials.includes('e-waste') && (
                <p className="mt-2 text-[11px] font-semibold text-orange-200/80">
                  E-waste / hazardous stream: assigned only to authorised handlers.
                </p>
              )}
            </div>

            <div className="mt-5">
              <div className="flex items-center justify-between text-xs font-bold">
                <span className="text-white/80">Estimated Weight</span>
                <span className="text-[#f7c552]">{estimatedKg} kg</span>
              </div>
              <input
                type="range"
                min="5"
                max="500"
                step="5"
                value={estimatedKg}
                onChange={(e) => setEstimatedKg(Number(e.target.value))}
                className="mt-2 h-2 w-full cursor-pointer appearance-none rounded-lg bg-white/15 accent-[#1db947]"
              />
              <div className="mt-1 flex justify-between text-[10px] font-semibold text-white/40">
                <span>5 kg (Home)</span>
                <span>150 kg (Office)</span>
                <span>500 kg (Factory)</span>
              </div>
            </div>

            <div className="mt-5">
              <label className="mb-1.5 block text-xs font-bold text-white/80">Pickup Address</label>
              <div className="relative">
                <MapPin className="pointer-events-none absolute top-1/2 left-3.5 h-4 w-4 -translate-y-1/2 text-white/40" />
                <input
                  type="text"
                  value={address}
                  onChange={(e) => setAddress(e.target.value)}
                  required
                  placeholder="House / street / area"
                  className="w-full rounded-xl border border-white/12 bg-black/40 py-2.5 pr-4 pl-10 text-sm text-white outline-none focus:border-emerald-400"
                />
              </div>
            </div>

            <div className="mt-3 grid grid-cols-2 gap-3">
              <div>
                <label className="mb-1.5 block text-xs font-bold text-white/80">City</label>
                <input
                  type="text"
                  value={city}
                  onChange={(e) => setCity(e.target.value)}
                  placeholder="City / municipality"
                  className="w-full rounded-xl border border-white/12 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                />
              </div>
              <div>
                <label className="mb-1.5 block text-xs font-bold text-white/80">Zone / Ward</label>
                <input
                  type="text"
                  value={zone}
                  onChange={(e) => setZone(e.target.value)}
                  placeholder="Zone or ward"
                  className="w-full rounded-xl border border-white/12 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                />
              </div>
            </div>

            <div className="mt-5">
              <label className="mb-2 block text-xs font-bold text-white/80">
                Preferred Time Slot
              </label>
              <div className="grid grid-cols-1 gap-2 sm:grid-cols-2">
                {SLOTS.map((s) => (
                  <button
                    key={s}
                    type="button"
                    onClick={() => setSlot(s)}
                    className={`flex items-center gap-2 rounded-xl border px-3 py-2.5 text-left text-[11px] font-bold transition cursor-pointer ${
                      slot === s
                        ? 'border-emerald-400 bg-emerald-500/15 text-white'
                        : 'border-white/10 bg-black/30 text-white/65 hover:border-white/25'
                    }`}
                  >
                    <Calendar className="h-3.5 w-3.5 shrink-0 text-emerald-300" />
                    <span>{s}</span>
                  </button>
                ))}
              </div>
            </div>

            <div className="mt-5 flex items-center justify-between rounded-xl border border-emerald-400/25 bg-emerald-500/10 px-4 py-3">
              <div>
                <span className="text-[10px] font-extrabold tracking-wider text-emerald-300 uppercase">
                  Estimated Payout
                </span>
                <p className="text-2xl font-extrabold text-white">
                  ₹{estimatedPayout.toLocaleString()}
                </p>
              </div>
              <span className="rounded-full bg-white/10 px-3 py-1 text-[11px] font-bold text-white/80">
                Zero pickup fee
              </span>
            </div>

            <button
              type="submit"
              disabled={submitting}
              className="mt-5 flex w-full items-center justify-center gap-2 rounded-xl bg-gradient-to-r from-[#f7c552] via-[#ff6a1a] to-[#ff8c3a] px-4 py-3 text-sm font-extrabold text-[#0b0e0f] shadow-lg transition hover:brightness-110 disabled:opacity-60 cursor-pointer"
            >
              {submitting ? (
                <Loader2 className="h-4 w-4 animate-spin" />
              ) : (
                <Truck className="h-4 w-4" />
              )}
              <span>Book EV Pickup Now</span>
            </button>

            <button
              type="button"
              disabled={referring}
              onClick={() => void handleReferral()}
              className="mt-2.5 flex w-full items-center justify-center gap-2 rounded-xl border border-sky-400/35 bg-sky-500/10 px-4 py-2.5 text-xs font-extrabold text-sky-200 transition hover:bg-sky-500/20 disabled:opacity-60 cursor-pointer"
            >
              {referring ? (
                <Loader2 className="h-4 w-4 animate-spin" />
              ) : (
                <MapPin className="h-4 w-4" />
              )}
              <span>Refer to Municipal / Authorised Provider</span>
            </button>
            <p className="mt-1.5 text-center text-[11px] text-white/45">
              Use this when the material cannot be reused, repaired or recycled and needs an
              authorised municipal handler.
            </p>

            {referralToast && (
              <motion.div
                initial={{ opacity: 0, y: 8 }}
                animate={{ opacity: 1, y: 0 }}
                className="mt-4 flex items-center gap-2 rounded-xl border border-sky-400/35 bg-sky-500/15 px-3.5 py-2.5 text-xs font-bold text-sky-200"
              >
                <CheckCircle2 className="h-4 w-4 shrink-0 text-sky-300" />
                <span>Municipal referral created: {referralToast}</span>
              </motion.div>
            )}

            {bookedToast && (
              <motion.div
                initial={{ opacity: 0, y: 8 }}
                animate={{ opacity: 1, y: 0 }}
                className="mt-4 flex items-center gap-2 rounded-xl border border-emerald-400/35 bg-emerald-500/15 px-3.5 py-2.5 text-xs font-bold text-emerald-200"
              >
                <CheckCircle2 className="h-4 w-4 shrink-0 text-[#1db947]" />
                <span>Pickup confirmed! Tracking ID: {bookedToast}</span>
              </motion.div>
            )}
            {!isAuthenticated && (
              <p className="mt-2 text-center text-[11px] text-white/45">
                Sign in to book a pickup (demo accounts available in the sign-in dialog).
              </p>
            )}
          </form>

          {/* Right: Active Pickups + Nearby Collectors */}
          <div className="space-y-6 lg:col-span-7">
            <div className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6">
              <div className="flex items-center justify-between gap-2">
                <h2 className="text-lg font-extrabold text-white">Active & Recent Pickups</h2>
                <span className="rounded-full bg-emerald-500/15 px-2.5 py-1 text-[11px] font-bold text-emerald-300">
                  {pickups.length} logged
                </span>
              </div>

              <div className="mt-4 space-y-5">
                {loadingPickups && (
                  <div className="flex items-center justify-center gap-2 py-10 text-xs font-semibold text-white/60">
                    <Loader2 className="h-4 w-4 animate-spin text-[#1db947]" /> Loading pickups…
                  </div>
                )}
                {!loadingPickups && pickups.length === 0 && (
                  <div className="rounded-2xl border border-dashed border-white/15 py-12 text-center">
                    <p className="text-sm font-bold text-white/70">No pickups booked yet.</p>
                    <p className="mt-1 text-xs font-medium text-white/45">
                      Schedule a pickup on the left and it will appear here.
                    </p>
                  </div>
                )}
                {pickups.map((pk) => (
                  <div
                    key={pk.id}
                    className="overflow-hidden rounded-2xl border border-white/10 bg-black/30"
                  >
                    <div className="flex flex-wrap items-center justify-between gap-3 px-4 py-3.5">
                      <div>
                        <div className="flex flex-wrap items-center gap-2">
                          <span className="font-mono text-xs font-extrabold text-[#f7c552]">
                            {pk.trackingId}
                          </span>
                          <span className="rounded-full bg-white/10 px-2 py-0.5 text-[10px] font-bold text-white/75 capitalize">
                            {pk.status ?? 'pending'}
                          </span>
                          <span className="text-[11px] text-white/45">• {pk.createdAt}</span>
                        </div>
                        <p className="mt-0.5 text-sm font-bold text-white">{pk.address}</p>
                        <p className="text-xs text-white/55">
                          {pk.materials.join(', ')} · {pk.estimatedKg} kg · Est. ₹
                          {pk.estimatedPayout.toLocaleString()}
                        </p>
                        <p className="text-[11px] text-white/45">
                          Collector: {pk.collectorName || 'Pending assignment'}
                          {pk.requesterId === currentUserId ? ' · Requested by you' : ''}
                        </p>
                      </div>
                      <button
                        type="button"
                        onClick={() => onInspectTrace(pk.trackingId)}
                        className="rounded-full border border-white/15 bg-white/10 px-3.5 py-1.5 text-xs font-bold text-white transition hover:bg-[#1db947] cursor-pointer"
                      >
                        Inspect Journey
                      </button>
                    </div>
                    <TraceabilityFlow compact activeStep={pk.statusStep} />
                  </div>
                ))}
              </div>
            </div>

            {/* Nearby Digitised Collectors */}
            <div className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6">
              <h2 className="text-lg font-extrabold text-white">Nearby Digitised Collectors</h2>
              <p className="mt-0.5 text-xs text-white/55">
                Verified collectors and authorised handlers from the T2T network.
              </p>

              <div className="mt-4 grid gap-3 sm:grid-cols-2">
                {collectors.length === 0 && (
                  <div className="col-span-full rounded-xl border border-dashed border-white/15 py-10 text-center">
                    <p className="text-sm font-bold text-white/70">No collectors listed yet.</p>
                    <p className="mt-1 text-xs font-medium text-white/45">
                      Verified collectors and municipal partners will appear here.
                    </p>
                  </div>
                )}
                {collectors.map((col) => (
                  <div
                    key={col.id}
                    className="rounded-xl border border-white/10 bg-black/30 p-4 transition hover:border-orange-400/40"
                  >
                    <div className="flex items-start justify-between gap-2">
                      <div>
                        <div className="flex items-center gap-1.5">
                          <span className="text-sm font-extrabold text-white">{col.name}</span>
                          {col.verified && (
                            <BadgeCheck className="h-4 w-4 shrink-0 text-[#1db947]" />
                          )}
                        </div>
                        <p className="text-xs text-white/55">{col.zone}</p>
                      </div>
                      <span className="inline-flex shrink-0 items-center gap-1 rounded-full bg-amber-500/15 px-2 py-0.5 text-[11px] font-bold text-amber-300">
                        <Star className="h-3 w-3 fill-amber-300" />
                        {col.rating}
                      </span>
                    </div>
                    <div className="mt-3 flex items-center justify-between text-[11px] font-semibold text-white/70">
                      <span>{col.vehicle}</span>
                      <span className="inline-flex items-center gap-1 text-emerald-300">
                        <Clock className="h-3 w-3" />
                        ETA {col.etaMin}m
                      </span>
                    </div>
                    <div className="mt-2.5 flex flex-wrap gap-1">
                      {col.accepts.map((m) => (
                        <span
                          key={m}
                          className="rounded-md bg-white/[0.06] px-2 py-0.5 text-[10px] font-semibold text-white/75 capitalize"
                        >
                          {WASTE_CATEGORY_META[m as MaterialCategory]?.shortLabel ?? m}
                        </span>
                      ))}
                    </div>
                  </div>
                ))}
              </div>
            </div>

            {isAuthenticated && (
              <MunicipalReferralsPanel
                compact
                defaultCity={city.trim() || undefined}
                defaultAddress={address.trim() || undefined}
                defaultWasteType={selectedMaterials.join(', ')}
                defaultQuantityKg={estimatedKg}
                onChanged={loadPickups}
              />
            )}
          </div>
        </div>
      </div>

      {/* Residual / recyclable scrap listings for this section */}
      <SectionView
        section="scrap_waste"
        isAuthenticated={isAuthenticated}
        currentUserId={currentUserId}
        onRequireAuth={onRequireAuth}
      />
    </div>
  );
};
