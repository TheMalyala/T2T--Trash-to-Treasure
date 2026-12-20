import React, { useCallback, useEffect, useMemo, useState } from 'react';
import {
  AlertCircle,
  Building2,
  CheckCircle2,
  Layers,
  Loader2,
  MapPin,
  Package,
  Plus,
  Search,
  ShieldCheck,
  Trash2,
  Truck,
  Users,
} from 'lucide-react';
import {
  reloopApi,
  type BuyerRequirementDto,
  type CollectorWorkspaceDto,
  type RequirementMatchDto,
  type SuitableCollectorDto,
} from '../services/api';
import { WASTE_CATEGORY_META } from '../data/reloopData';
import type { MaterialCategory, PickupRequest } from '../types';

const card = 'rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5';
const inp =
  'w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-xs text-white placeholder-white/35 outline-none focus:border-emerald-400';
const lbl = 'text-[10px] font-bold tracking-wider text-white/50 uppercase';
const btnPrimary =
  'rounded-lg bg-[#1db947] px-3 py-1.5 text-[11px] font-extrabold text-white hover:brightness-110 disabled:opacity-50 cursor-pointer';
const btnGhost =
  'rounded-lg border border-white/15 bg-white/5 px-3 py-1.5 text-[11px] font-bold text-white/80 hover:bg-white/10 disabled:opacity-50 cursor-pointer';
const btnDanger =
  'rounded-lg border border-amber-400/40 bg-amber-500/10 px-3 py-1.5 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/20 disabled:opacity-50 cursor-pointer';

const MATERIAL_SLUGS: Array<{ slug: string; label: string }> = [
  { slug: 'carton waste', label: 'Wood / Carton' },
  { slug: 'paper waste', label: 'Paper' },
  { slug: 'plastic waste', label: 'Plastic' },
  { slug: 'metal scrap', label: 'Metals' },
  { slug: 'glass waste', label: 'Glass' },
  { slug: 'e waste', label: 'Electronics' },
  { slug: 'organic waste', label: 'Organic' },
  { slug: 'residual waste', label: 'Construction / Residual' },
  { slug: 'industrial surplus', label: 'Industrial Surplus' },
];

const catLabel = (slug: string) =>
  WASTE_CATEGORY_META[slug as MaterialCategory]?.label ?? slug;

const statusTone = (status: string) => {
  const s = status.toLowerCase();
  if (['completed', 'delivered', 'approved', 'active', 'closed'].includes(s))
    return 'bg-emerald-500/15 text-emerald-300';
  if (['pending', 'assigned', 'accepted', 'in_transit', 'picked_up'].includes(s))
    return 'bg-amber-500/15 text-amber-300';
  if (['rejected', 'cancelled', 'suspended', 'rejected_listing'].includes(s))
    return 'bg-amber-500/15 text-amber-300';
  return 'bg-white/10 text-white/70';
};

const ErrLine: React.FC<{ msg: string | null }> = ({ msg }) =>
  msg ? (
    <p className="mt-3 flex items-center gap-1.5 rounded-lg border border-amber-400/30 bg-amber-500/10 px-3 py-1.5 text-[11px] font-semibold text-amber-200">
      <AlertCircle className="h-3.5 w-3.5 shrink-0" /> {msg}
    </p>
  ) : null;

/* =====================================================================
 * 1. Order collection workflow (assign collector + vehicle, confirm receipt)
 * ===================================================================== */
const WORKFLOW_LABEL: Record<string, string> = {
  pending: 'Awaiting collector',
  assigned: 'Collector assigned',
  accepted: 'Collector accepted',
  in_transit: 'Pickup in progress',
  picked_up: 'Picked up',
  partial_collected: 'Partially collected',
  delivered: 'Delivered — awaiting receiver confirmation',
  completed: 'Completed',
};

export const PickupWorkflowPanel: React.FC<{
  pickups: PickupRequest[];
  canAssign: boolean;
  canConfirmReceipt: boolean;
  onChanged: () => void | Promise<void>;
}> = ({ pickups, canAssign, canConfirmReceipt, onChanged }) => {
  const [collectors, setCollectors] = useState<Record<number, SuitableCollectorDto[]>>({});
  const [vehiclePick, setVehiclePick] = useState<Record<string, number>>({});
  const [busy, setBusy] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);

  const findCollectors = async (pk: PickupRequest) => {
    const id = pk.numericId!;
    setBusy(`find-${id}`);
    setError(null);
    try {
      const list = await reloopApi.getSuitableCollectors({
        category: pk.materials.join(','),
        quantityKg: pk.estimatedKg,
        location: pk.address,
      });
      setCollectors((prev) => ({ ...prev, [id]: list }));
      const nextPicks = { ...vehiclePick };
      for (const c of list) {
        const key = `${id}-${c.collectorId}`;
        if (!nextPicks[key] && c.vehicles[0]) nextPicks[key] = c.vehicles[0].id;
      }
      setVehiclePick(nextPicks);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not load suitable collectors.');
    } finally {
      setBusy(null);
    }
  };

  const assign = async (pk: PickupRequest, c: SuitableCollectorDto) => {
    const id = pk.numericId!;
    setBusy(`assign-${id}`);
    setError(null);
    try {
      const vehicleId = vehiclePick[`${id}-${c.collectorId}`] ?? c.vehicles[0]?.id;
      await reloopApi.assignCollector(id, c.collectorId, vehicleId);
      await onChanged();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not assign collector.');
    } finally {
      setBusy(null);
    }
  };

  const confirm = async (pk: PickupRequest) => {
    const id = pk.numericId!;
    setBusy(`confirm-${id}`);
    setError(null);
    try {
      await reloopApi.confirmReceipt(id);
      await onChanged();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not confirm receipt.');
    } finally {
      setBusy(null);
    }
  };

  return (
    <div className={card}>
      <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
        <Layers className="h-4 w-4 text-emerald-300" /> Order Collection Workflow
      </h2>
      <p className="mt-1 text-[11px] text-white/50">
        Request → Producer accepts → Collection created → Assign collector & vehicle → Pickup →
        Delivery → Receiver confirms receipt → Completed.
      </p>
      <ErrLine msg={error} />
      {pickups.length === 0 ? (
        <p className="mt-3 text-xs text-white/50">
          No order-linked collection requests yet. Once a producer accepts a purchase request, a
          collection request with QR batch tracking is created automatically.
        </p>
      ) : (
        <div className="mt-4 space-y-3">
          {pickups.map((pk) => {
            const id = pk.numericId;
            if (id == null) return null;
            const st = (pk.status ?? 'pending').toLowerCase();
            const list = collectors[id];
            const assignable = canAssign && (st === 'pending' || st === 'assigned');
            const receivable = canConfirmReceipt && st === 'delivered';
            return (
              <div key={pk.id} className="rounded-xl border border-white/10 bg-black/30 p-4 text-xs">
                <div className="flex flex-wrap items-start justify-between gap-3">
                  <div>
                    <p className="font-mono text-[11px] font-extrabold text-[#f7c552]">
                      {pk.trackingId}
                      {pk.orderId != null && (
                        <span className="ml-2 font-sans font-bold text-white/45">
                          Order #{pk.orderId}
                        </span>
                      )}
                    </p>
                    <p className="mt-1 font-extrabold text-white">{pk.address}</p>
                    <p className="mt-1 text-white/60">
                      {pk.materials.map(catLabel).join(', ')} · {pk.estimatedKg} kg · ₹
                      {Math.round(pk.estimatedPayout).toLocaleString()}
                    </p>
                    <p className="mt-1 text-white/45">
                      Collector: {pk.collectorName || 'Unassigned'}
                      {pk.vehicleRegistration ? ` · Vehicle ${pk.vehicleRegistration}` : ''}
                    </p>
                    <span
                      className={`mt-1.5 inline-block rounded-full px-2 py-0.5 text-[10px] font-bold ${statusTone(st)}`}
                    >
                      {WORKFLOW_LABEL[st] ?? st.replace(/_/g, ' ')}
                    </span>
                  </div>
                  <div className="flex flex-wrap gap-2">
                    {assignable && (
                      <button
                        type="button"
                        disabled={busy != null}
                        onClick={() => void findCollectors(pk)}
                        className={btnPrimary}
                      >
                        {busy === `find-${id}` ? (
                          <Loader2 className="mr-1 inline h-3 w-3 animate-spin" />
                        ) : (
                          <Search className="mr-1 inline h-3 w-3" />
                        )}
                        Find suitable collectors
                      </button>
                    )}
                    {receivable && (
                      <button
                        type="button"
                        disabled={busy != null}
                        onClick={() => void confirm(pk)}
                        className={btnPrimary}
                      >
                        <CheckCircle2 className="mr-1 inline h-3 w-3" /> Confirm Receipt
                      </button>
                    )}
                  </div>
                </div>

                {pk.receiverConfirmedAt && (
                  <p className="mt-2 text-[11px] font-semibold text-emerald-300">
                    Receipt confirmed at {new Date(pk.receiverConfirmedAt).toLocaleString()} —
                    transaction completed.
                  </p>
                )}

                {list && assignable && (
                  <div className="mt-3 space-y-2 border-t border-white/10 pt-3">
                    <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                      Suitable collectors ({list.length})
                    </p>
                    {list.length === 0 && (
                      <p className="text-[11px] text-white/50">
                        No collector currently matches this material / quantity / location. Try a
                        collector with a larger vehicle or matching materials handled.
                      </p>
                    )}
                    {list.map((c) => {
                      const key = `${id}-${c.collectorId}`;
                      return (
                        <div
                          key={c.collectorId}
                          className="flex flex-wrap items-center justify-between gap-2 rounded-lg border border-white/10 bg-white/[0.03] p-3"
                        >
                          <div>
                            <p className="font-extrabold text-white">
                              {c.name}{' '}
                              <span className="font-semibold text-white/50">
                                · {c.collectorType.replace(/_/g, ' ')} · score {c.score}
                              </span>
                            </p>
                            <p className="mt-0.5 text-white/55">
                              {c.primaryLocation}, {c.city} · max {Math.round(c.capacityKg)} kg ·{' '}
                              {c.materialsHandled.map(catLabel).join(', ') || 'all materials'}
                            </p>
                          </div>
                          <div className="flex flex-wrap items-center gap-2">
                            <select
                              value={vehiclePick[key] ?? c.vehicles[0]?.id ?? ''}
                              onChange={(e) =>
                                setVehiclePick((p) => ({ ...p, [key]: Number(e.target.value) }))
                              }
                              className="rounded-lg border border-white/15 bg-[#0b1214] px-2 py-1.5 text-[11px] text-white outline-none"
                            >
                              {c.vehicles.map((v) => (
                                <option key={v.id} value={v.id}>
                                  {v.registrationNumber} · {v.vehicleType} · {Math.round(v.capacityKg)} kg
                                </option>
                              ))}
                            </select>
                            <button
                              type="button"
                              disabled={busy != null}
                              onClick={() => void assign(pk, c)}
                              className={btnPrimary}
                            >
                              {busy === `assign-${id}` ? 'Assigning…' : 'Assign'}
                            </button>
                          </div>
                        </div>
                      );
                    })}
                  </div>
                )}
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
};

/* =====================================================================
 * 2. Buyer material requirements + rule-based matching
 * ===================================================================== */
export const RequirementsPanel: React.FC = () => {
  const [reqs, setReqs] = useState<BuyerRequirementDto[]>([]);
  const [loading, setLoading] = useState(true);
  const [busy, setBusy] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [formOpen, setFormOpen] = useState(false);
  const [editingId, setEditingId] = useState<number | null>(null);
  const [matches, setMatches] = useState<Record<number, RequirementMatchDto>>({});

  const [title, setTitle] = useState('');
  const [categorySlug, setCategorySlug] = useState('carton waste');
  const [quantityKg, setQuantityKg] = useState('100');
  const [unit, setUnit] = useState('kg');
  const [preferredGrade, setPreferredGrade] = useState('Any');
  const [maxPrice, setMaxPrice] = useState('');
  const [budget, setBudget] = useState('');
  const [demandType, setDemandType] = useState('one_time');
  const [deliveryPref, setDeliveryPref] = useState('delivery');
  const [maxDistance, setMaxDistance] = useState('25');
  const [deliveryLocation, setDeliveryLocation] = useState('');
  const [city, setCity] = useState('');

  const load = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      setReqs(await reloopApi.getBuyerRequirements());
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not load requirements.');
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    void load();
  }, [load]);

  const resetForm = () => {
    setEditingId(null);
    setTitle('');
    setCategorySlug('carton waste');
    setQuantityKg('100');
    setUnit('kg');
    setPreferredGrade('Any');
    setMaxPrice('');
    setBudget('');
    setDemandType('one_time');
    setDeliveryPref('delivery');
    setMaxDistance('25');
    setDeliveryLocation('');
    setCity('');
  };

  const startEdit = (r: BuyerRequirementDto) => {
    setEditingId(r.id);
    setTitle(r.title);
    setCategorySlug(r.categorySlug === 'multiple' ? 'all' : r.categorySlug);
    setQuantityKg(String(r.quantityKg));
    setUnit(r.unit || 'kg');
    setPreferredGrade(r.preferredGrade ?? 'Any');
    setMaxPrice(r.maxPricePerKg != null ? String(r.maxPricePerKg) : '');
    setBudget(r.budget != null ? String(r.budget) : '');
    setDemandType(r.demandType);
    setDeliveryPref(r.deliveryPreference);
    setMaxDistance(String(r.maxSupplierDistanceKm));
    setDeliveryLocation(r.deliveryLocation);
    setCity(r.city ?? '');
    setFormOpen(true);
  };

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    setBusy('save');
    setError(null);
    try {
      const payload: Record<string, unknown> = {
        title,
        categorySlug,
        categories: categorySlug === 'all' ? [] : [categorySlug],
        interestedInAll: categorySlug === 'all',
        quantityKg: Number(quantityKg),
        unit,
        preferredGrade,
        maxPricePerKg: maxPrice.trim() ? Number(maxPrice) : null,
        budget: budget.trim() ? Number(budget) : null,
        demandType,
        deliveryPreference: deliveryPref,
        maxSupplierDistanceKm: Number(maxDistance) || 25,
        deliveryLocation,
        city,
      };
      if (editingId != null) {
        await reloopApi.updateBuyerRequirement(editingId, payload);
      } else {
        await reloopApi.createBuyerRequirement(payload);
      }
      setFormOpen(false);
      resetForm();
      await load();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not save requirement.');
    } finally {
      setBusy(null);
    }
  };

  const remove = async (id: number) => {
    setBusy(`del-${id}`);
    setError(null);
    try {
      await reloopApi.deleteBuyerRequirement(id);
      await load();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not delete requirement.');
    } finally {
      setBusy(null);
    }
  };

  const findMatches = async (id: number) => {
    setBusy(`match-${id}`);
    setError(null);
    try {
      const res = await reloopApi.matchRequirement(id);
      setMatches((prev) => ({ ...prev, [id]: res }));
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not run matching.');
    } finally {
      setBusy(null);
    }
  };

  return (
    <div className={card}>
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div>
          <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
            <Package className="h-4 w-4 text-[#f7c552]" /> Material Requirements & Matching
          </h2>
          <p className="mt-1 text-[11px] text-white/50">
            Add or update what you want to buy. Rule-based matching finds producer listings
            (multiple suppliers allowed) and suitable collectors.
          </p>
        </div>
        <button
          type="button"
          onClick={() => {
            resetForm();
            setFormOpen((v) => !v);
          }}
          className={btnPrimary}
        >
          <Plus className="mr-1 inline h-3 w-3" /> {formOpen ? 'Close form' : 'Add requirement'}
        </button>
      </div>
      <ErrLine msg={error} />

      {formOpen && (
        <form onSubmit={(e) => void submit(e)} className="mt-4 rounded-xl border border-white/10 bg-black/30 p-4">
          <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
            <label className="block">
              <span className={lbl}>Title</span>
              <input className={`${inp} mt-1`} value={title} onChange={(e) => setTitle(e.target.value)} placeholder="Need carton bales" required />
            </label>
            <label className="block">
              <span className={lbl}>Material category</span>
              <select className={`${inp} mt-1`} value={categorySlug} onChange={(e) => setCategorySlug(e.target.value)}>
                {MATERIAL_SLUGS.map((m) => (
                  <option key={m.slug} value={m.slug}>{m.label}</option>
                ))}
                <option value="all">All categories</option>
              </select>
            </label>
            <label className="block">
              <span className={lbl}>Quantity</span>
              <div className="mt-1 flex gap-2">
                <input type="number" min="1" className={inp} value={quantityKg} onChange={(e) => setQuantityKg(e.target.value)} required />
                <select className={inp} value={unit} onChange={(e) => setUnit(e.target.value)}>
                  <option value="kg">kg</option>
                  <option value="tonne">tonne</option>
                </select>
              </div>
            </label>
            <label className="block">
              <span className={lbl}>Preferred grade</span>
              <select className={`${inp} mt-1`} value={preferredGrade} onChange={(e) => setPreferredGrade(e.target.value)}>
                {['Any', 'Grade A', 'Grade B', 'Sorted', 'Baled'].map((g) => (
                  <option key={g} value={g}>{g}</option>
                ))}
              </select>
            </label>
            <label className="block">
              <span className={lbl}>Max price / kg (₹, optional)</span>
              <input type="number" min="0" className={`${inp} mt-1`} value={maxPrice} onChange={(e) => setMaxPrice(e.target.value)} />
            </label>
            <label className="block">
              <span className={lbl}>Budget (₹, optional)</span>
              <input type="number" min="0" className={`${inp} mt-1`} value={budget} onChange={(e) => setBudget(e.target.value)} />
            </label>
            <label className="block">
              <span className={lbl}>Demand type</span>
              <select className={`${inp} mt-1`} value={demandType} onChange={(e) => setDemandType(e.target.value)}>
                <option value="one_time">One-time</option>
                <option value="recurring">Recurring</option>
              </select>
            </label>
            <label className="block">
              <span className={lbl}>Delivery preference</span>
              <select className={`${inp} mt-1`} value={deliveryPref} onChange={(e) => setDeliveryPref(e.target.value)}>
                <option value="delivery">Delivery</option>
                <option value="self_pickup">Self-pickup</option>
              </select>
            </label>
            <label className="block">
              <span className={lbl}>Max supplier distance (km)</span>
              <input type="number" min="1" className={`${inp} mt-1`} value={maxDistance} onChange={(e) => setMaxDistance(e.target.value)} />
            </label>
            <label className="block">
              <span className={lbl}>Delivery location</span>
              <input className={`${inp} mt-1`} value={deliveryLocation} onChange={(e) => setDeliveryLocation(e.target.value)} placeholder="Andheri West" required />
            </label>
            <label className="block">
              <span className={lbl}>City</span>
              <input className={`${inp} mt-1`} value={city} onChange={(e) => setCity(e.target.value)} placeholder="Mumbai" />
            </label>
          </div>
          <div className="mt-3 flex gap-2">
            <button type="submit" disabled={busy === 'save'} className={btnPrimary}>
              {busy === 'save' ? 'Saving…' : editingId != null ? 'Update requirement' : 'Save requirement'}
            </button>
            {editingId != null && (
              <button type="button" onClick={() => { resetForm(); setFormOpen(false); }} className={btnGhost}>
                Cancel edit
              </button>
            )}
          </div>
        </form>
      )}

      {loading ? (
        <p className="mt-4 flex items-center gap-2 text-xs text-white/55">
          <Loader2 className="h-4 w-4 animate-spin text-[#1db947]" /> Loading requirements…
        </p>
      ) : reqs.length === 0 ? (
        <p className="mt-4 text-xs text-white/50">
          No requirements yet. Click “Add requirement” to start matching producer listings.
        </p>
      ) : (
        <div className="mt-4 space-y-3">
          {reqs.map((r) => {
            const m = matches[r.id];
            return (
              <div key={r.id} className="rounded-xl border border-white/10 bg-black/30 p-4 text-xs">
                <div className="flex flex-wrap items-start justify-between gap-3">
                  <div>
                    <p className="font-extrabold text-white">{r.title}</p>
                    <p className="mt-1 text-white/60">
                      {r.categories.length ? r.categories.map(catLabel).join(', ') : 'All categories'} ·{' '}
                      {r.quantityKg} {r.unit} · grade {r.preferredGrade ?? 'any'} ·{' '}
                      {r.demandType.replace('_', ' ')} · {r.deliveryPreference.replace('_', ' ')} ·{' '}
                      {r.deliveryLocation}
                      {r.city ? `, ${r.city}` : ''} · ≤ {Math.round(r.maxSupplierDistanceKm)} km
                      {r.maxPricePerKg != null ? ` · ≤ ₹${r.maxPricePerKg}/kg` : ''}
                    </p>
                    <span className={`mt-1.5 inline-block rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusTone(r.status)}`}>
                      {r.status}
                    </span>
                  </div>
                  <div className="flex flex-wrap gap-2">
                    <button
                      type="button"
                      disabled={busy != null}
                      onClick={() => void findMatches(r.id)}
                      className={btnPrimary}
                    >
                      {busy === `match-${r.id}` ? (
                        <Loader2 className="mr-1 inline h-3 w-3 animate-spin" />
                      ) : (
                        <Search className="mr-1 inline h-3 w-3" />
                      )}
                      Find matches
                    </button>
                    <button type="button" onClick={() => startEdit(r)} className={btnGhost}>
                      Edit
                    </button>
                    <button
                      type="button"
                      disabled={busy != null}
                      onClick={() => void remove(r.id)}
                      className={btnDanger}
                    >
                      <Trash2 className="mr-1 inline h-3 w-3" /> Delete
                    </button>
                  </div>
                </div>

                {m && (
                  <div className="mt-3 space-y-2 border-t border-white/10 pt-3">
                    <p className="text-[11px] font-bold text-white/80">
                      Matched {Math.round(m.totalMatchedKg)} / {m.requirement.quantityKg}{' '}
                      {m.requirement.unit}
                      {m.shortfallKg > 0 && (
                        <span className="ml-2 text-amber-300">
                          shortfall {Math.round(m.shortfallKg)} {m.requirement.unit}
                        </span>
                      )}
                      <span className="ml-2 text-white/55">
                        · {m.suppliersNeeded} supplier{m.suppliersNeeded === 1 ? '' : 's'}
                      </span>
                      {m.multiSupplier && (
                        <span className="ml-2 rounded-full bg-emerald-500/15 px-2 py-0.5 text-[10px] text-emerald-300">
                          Pooled from {m.suppliersNeeded} listings
                        </span>
                      )}
                    </p>
                    {m.matches.length === 0 ? (
                      <p className="text-[11px] text-white/50">
                        No active producer listings match this requirement right now.
                      </p>
                    ) : (
                      <div className="space-y-1.5">
                        {m.matches.map((a) => (
                          <div key={a.listing.id} className="flex flex-wrap items-center justify-between gap-2 rounded-lg border border-white/10 bg-white/[0.03] p-2.5">
                            <div>
                              <p className="font-extrabold text-white">{a.listing.title}</p>
                              <p className="text-white/55">
                                {a.listing.seller} · {a.listing.location} · ₹{a.listing.pricePerKg}/kg · grade {a.listing.grade}
                              </p>
                              <p className="mt-0.5 text-[10px] text-emerald-300">
                                {a.matchReasons.join(' · ')}
                              </p>
                            </div>
                            <div className="text-right">
                              <p className="font-extrabold text-[#f7c552]">
                                {Math.round(a.allocatedKg)} kg allocated
                              </p>
                              <p className="text-white/55">
                                ₹{Math.round(a.estimatedCost).toLocaleString()} · ~{Math.round(a.distanceKm)} km · score {a.score}
                              </p>
                            </div>
                          </div>
                        ))}
                      </div>
                    )}
                    <p className="pt-1 text-[10px] font-bold tracking-wider text-white/45 uppercase">
                      Suitable collectors ({m.collectors.length})
                    </p>
                    {m.collectors.length === 0 ? (
                      <p className="text-[11px] text-white/50">No suitable collectors for this quantity/category yet.</p>
                    ) : (
                      <div className="flex flex-wrap gap-2">
                        {m.collectors.slice(0, 6).map((c) => (
                          <span key={c.collectorId} className="rounded-full border border-white/12 bg-white/[0.04] px-2.5 py-1 text-[10px] font-bold text-white/80">
                            {c.name} · {c.city} · {Math.round(c.capacityKg)} kg
                          </span>
                        ))}
                      </div>
                    )}
                  </div>
                )}
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
};

/* =====================================================================
 * 3. Material pooling + contributions
 * ===================================================================== */
export const PoolPanel: React.FC = () => {
  const [pools, setPools] = useState<Array<Record<string, any>>>([]);
  const [loading, setLoading] = useState(true);
  const [busy, setBusy] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [title, setTitle] = useState('');
  const [categorySlug, setCategorySlug] = useState('carton waste');
  const [targetWeightKg, setTargetWeightKg] = useState('1000');
  const [collectionZone, setCollectionZone] = useState('');
  const [offeredPricePerKg, setOfferedPricePerKg] = useState('10');
  const [contribQty, setContribQty] = useState<Record<number, string>>({});

  const load = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      setPools(await reloopApi.getPools());
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not load pools.');
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    void load();
  }, [load]);

  const create = async (e: React.FormEvent) => {
    e.preventDefault();
    setBusy('create');
    setError(null);
    try {
      await reloopApi.createPool({
        title,
        categorySlug,
        targetWeightKg: Number(targetWeightKg),
        collectionZone,
        offeredPricePerKg: Number(offeredPricePerKg) || 0,
      });
      setTitle('');
      setCollectionZone('');
      await load();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not create pool.');
    } finally {
      setBusy(null);
    }
  };

  const contribute = async (poolId: number) => {
    const qty = Number(contribQty[poolId]);
    if (!qty || qty <= 0) {
      setError('Enter a positive contribution quantity.');
      return;
    }
    setBusy(`c-${poolId}`);
    setError(null);
    try {
      await reloopApi.contributeToPool(poolId, { quantityKg: qty });
      setContribQty((p) => ({ ...p, [poolId]: '' }));
      await load();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not contribute to pool.');
    } finally {
      setBusy(null);
    }
  };

  return (
    <div className={card}>
      <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
        <Layers className="h-4 w-4 text-sky-300" /> Material Pooling
      </h2>
      <p className="mt-1 text-[11px] text-white/50">
        Pool smaller quantities from several producers to meet a larger buyer requirement.
        Contributions are recorded per member.
      </p>
      <ErrLine msg={error} />
      <form onSubmit={(e) => void create(e)} className="mt-4 grid gap-3 rounded-xl border border-white/10 bg-black/30 p-4 sm:grid-cols-2 lg:grid-cols-5">
        <label className="block">
          <span className={lbl}>Pool title</span>
          <input className={`${inp} mt-1`} value={title} onChange={(e) => setTitle(e.target.value)} placeholder="Carton pool — Andheri" required />
        </label>
        <label className="block">
          <span className={lbl}>Category</span>
          <select className={`${inp} mt-1`} value={categorySlug} onChange={(e) => setCategorySlug(e.target.value)}>
            {MATERIAL_SLUGS.map((m) => (
              <option key={m.slug} value={m.slug}>{m.label}</option>
            ))}
          </select>
        </label>
        <label className="block">
          <span className={lbl}>Target (kg)</span>
          <input type="number" min="1" className={`${inp} mt-1`} value={targetWeightKg} onChange={(e) => setTargetWeightKg(e.target.value)} required />
        </label>
        <label className="block">
          <span className={lbl}>Collection zone</span>
          <input className={`${inp} mt-1`} value={collectionZone} onChange={(e) => setCollectionZone(e.target.value)} placeholder="Andheri West" required />
        </label>
        <label className="block">
          <span className={lbl}>Offered ₹/kg</span>
          <div className="mt-1 flex gap-2">
            <input type="number" min="0" className={inp} value={offeredPricePerKg} onChange={(e) => setOfferedPricePerKg(e.target.value)} />
            <button type="submit" disabled={busy === 'create'} className={btnPrimary}>
              Create
            </button>
          </div>
        </label>
      </form>

      {loading ? (
        <p className="mt-4 flex items-center gap-2 text-xs text-white/55">
          <Loader2 className="h-4 w-4 animate-spin text-[#1db947]" /> Loading pools…
        </p>
      ) : pools.length === 0 ? (
        <p className="mt-4 text-xs text-white/50">No pools yet. Create the first pooling request above.</p>
      ) : (
        <div className="mt-4 space-y-3">
          {pools.map((p) => {
            const id = Number(p.id);
            const pct = p.targetWeightKg > 0 ? Math.min(100, Math.round((p.currentWeightKg / p.targetWeightKg) * 100)) : 0;
            const contribs: Array<Record<string, any>> = Array.isArray(p.contributions) ? p.contributions : [];
            return (
              <div key={id} className="rounded-xl border border-white/10 bg-black/30 p-4 text-xs">
                <div className="flex flex-wrap items-start justify-between gap-3">
                  <div>
                    <p className="font-extrabold text-white">
                      {p.title}{' '}
                      <span className="font-mono text-[10px] font-bold text-[#f7c552]">{p.poolCode}</span>
                    </p>
                    <p className="mt-1 text-white/60">
                      {p.collectionZone} · ₹{p.offeredPricePerKg}/kg · {p.participantCount} participant(s) ·{' '}
                      {Math.round(p.currentWeightKg)} / {Math.round(p.targetWeightKg)} kg ({pct}%)
                    </p>
                    <span className={`mt-1.5 inline-block rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusTone(p.status)}`}>
                      {p.status}
                    </span>
                    <div className="mt-2 h-1.5 w-56 overflow-hidden rounded-full bg-white/10">
                      <div className="h-full rounded-full bg-[#1db947]" style={{ width: `${pct}%` }} />
                    </div>
                  </div>
                  {p.status === 'open' && (
                    <div className="flex items-center gap-2">
                      <input
                        type="number"
                        min="1"
                        placeholder="kg"
                        value={contribQty[id] ?? ''}
                        onChange={(e) => setContribQty((prev) => ({ ...prev, [id]: e.target.value }))}
                        className="w-24 rounded-lg border border-white/15 bg-black/40 px-2 py-1.5 text-xs text-white outline-none focus:border-emerald-400"
                      />
                      <button
                        type="button"
                        disabled={busy != null}
                        onClick={() => void contribute(id)}
                        className={btnPrimary}
                      >
                        {busy === `c-${id}` ? 'Adding…' : 'Contribute'}
                      </button>
                    </div>
                  )}
                </div>
                {contribs.length > 0 && (
                  <div className="mt-3 border-t border-white/10 pt-2">
                    <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                      Contribution records ({contribs.length})
                    </p>
                    <div className="mt-1.5 space-y-1">
                      {contribs.map((c) => (
                        <p key={c.id} className="text-[11px] text-white/60">
                          User #{c.contributorUserId} · {c.quantityKg} kg @ ₹{c.pricePerKg}/kg ·{' '}
                          <span className="capitalize text-emerald-300">{c.status}</span>
                        </p>
                      ))}
                    </div>
                  </div>
                )}
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
};

/* =====================================================================
 * 4. Collector tools: vehicles, service areas, organisation staff/fleet
 * ===================================================================== */
export const CollectorToolsPanel: React.FC<{ onChanged?: () => void | Promise<void> }> = ({
  onChanged,
}) => {
  const [ws, setWs] = useState<CollectorWorkspaceDto | null>(null);
  const [loading, setLoading] = useState(true);
  const [busy, setBusy] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);

  // Vehicle form
  const [vReg, setVReg] = useState('');
  const [vType, setVType] = useState('mini_truck');
  const [vCap, setVCap] = useState('500');
  const [vLoad, setVLoad] = useState('');
  const [vUnload, setVUnload] = useState('');
  const [vDriver, setVDriver] = useState('');
  const [vDriverPhone, setVDriverPhone] = useState('');
  // Service area form
  const [aName, setAName] = useState('');
  const [aCity, setACity] = useState('');
  const [aPin, setAPin] = useState('');
  const [aRadius, setARadius] = useState('10');
  // Driver form (organisation)
  const [dName, setDName] = useState('');
  const [dPhone, setDPhone] = useState('');
  const [dLicense, setDLicense] = useState('');
  const [dVehicle, setDVehicle] = useState('');
  // Member form
  const [mName, setMName] = useState('');
  const [mRole, setMRole] = useState('staff');
  const [mPhone, setMPhone] = useState('');
  const [mEmail, setMEmail] = useState('');

  const load = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      setWs(await reloopApi.getCollectorWorkspace());
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not load collector workspace.');
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    void load();
  }, [load]);

  const run = async (key: string, fn: () => Promise<unknown>) => {
    setBusy(key);
    setError(null);
    try {
      await fn();
      await load();
      await onChanged?.();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Action failed.');
    } finally {
      setBusy(null);
    }
  };

  const org = ws?.organisation;
  const orgId = org?.id != null ? Number(org.id) : null;
  const vehicles = ws?.vehicles ?? [];
  const areas = ws?.serviceAreas ?? [];
  const drivers = ws?.drivers ?? [];
  const members = ws?.members ?? [];
  const orgVehicles = useMemo(
    () => vehicles.filter((v) => orgId != null && Number(v.organisationId) === orgId),
    [vehicles, orgId],
  );

  if (loading) {
    return (
      <div className={card}>
        <p className="flex items-center gap-2 text-xs text-white/55">
          <Loader2 className="h-4 w-4 animate-spin text-[#1db947]" /> Loading collector workspace…
        </p>
      </div>
    );
  }

  return (
    <div className="space-y-6">
      <div className={card}>
        <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
          <Truck className="h-4 w-4 text-orange-300" /> Vehicles ({vehicles.length})
        </h2>
        <p className="mt-1 text-[11px] text-white/50">
          A collector can operate multiple vehicles. Matching uses your largest active vehicle.
        </p>
        <ErrLine msg={error} />
        <div className="mt-3 grid gap-2 sm:grid-cols-2 lg:grid-cols-3">
          {vehicles.map((v) => (
            <div key={v.id} className="flex items-start justify-between gap-2 rounded-xl border border-white/10 bg-black/30 p-3 text-xs">
              <div>
                <p className="font-extrabold text-white">{v.registrationNumber}</p>
                <p className="mt-0.5 text-white/55">
                  {String(v.vehicleType).replace(/_/g, ' ')} · {Math.round(Number(v.capacityKg))} kg
                  {v.organisationId != null ? ` · Org #${v.organisationId}` : ''}
                </p>
                {(v.loadingFacility || v.unloadingFacility) && (
                  <p className="mt-0.5 text-white/45">
                    {[v.loadingFacility, v.unloadingFacility].filter(Boolean).join(' / ')}
                  </p>
                )}
                {v.driverName && (
                  <p className="mt-0.5 text-white/45">
                    Driver: {v.driverName} {v.driverPhone ? `· ${v.driverPhone}` : ''}
                  </p>
                )}
              </div>
              <button
                type="button"
                disabled={busy != null}
                onClick={() => void run(`dv-${v.id}`, () => reloopApi.deleteCollectorVehicle(Number(v.id)))}
                className={btnDanger}
              >
                <Trash2 className="h-3 w-3" />
              </button>
            </div>
          ))}
          {vehicles.length === 0 && <p className="text-xs text-white/50">No vehicles added yet.</p>}
        </div>
        <form
          onSubmit={(e) => {
            e.preventDefault();
            void run('addv', async () => {
              await reloopApi.addCollectorVehicle({
                registrationNumber: vReg,
                vehicleType: vType,
                capacityKg: Number(vCap),
                loadingFacility: vLoad,
                unloadingFacility: vUnload,
                driverName: vDriver,
                driverPhone: vDriverPhone,
              });
              setVReg('');
              setVDriver('');
              setVDriverPhone('');
            });
          }}
          className="mt-4 grid gap-2 rounded-xl border border-white/10 bg-black/30 p-3 sm:grid-cols-3 lg:grid-cols-7"
        >
          <input className={inp} placeholder="Reg no. (MH 01 AB 1234)" value={vReg} onChange={(e) => setVReg(e.target.value)} required />
          <select className={inp} value={vType} onChange={(e) => setVType(e.target.value)}>
            {['cycle_cart', 'e_rickshaw', 'pickup', 'mini_truck', 'tempo', 'truck', 'van'].map((t) => (
              <option key={t} value={t}>{t.replace('_', ' ')}</option>
            ))}
          </select>
          <input type="number" min="1" className={inp} placeholder="Capacity kg" value={vCap} onChange={(e) => setVCap(e.target.value)} required />
          <input className={inp} placeholder="Loading facility" value={vLoad} onChange={(e) => setVLoad(e.target.value)} />
          <input className={inp} placeholder="Unloading facility" value={vUnload} onChange={(e) => setVUnload(e.target.value)} />
          <input className={inp} placeholder="Driver name" value={vDriver} onChange={(e) => setVDriver(e.target.value)} />
          <div className="flex gap-2">
            <input className={inp} placeholder="Driver phone" value={vDriverPhone} onChange={(e) => setVDriverPhone(e.target.value)} />
            <button type="submit" disabled={busy != null} className={btnPrimary}>
              {busy === 'addv' ? '…' : <Plus className="h-3 w-3" />}
            </button>
          </div>
        </form>
      </div>

      <div className={card}>
        <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
          <MapPin className="h-4 w-4 text-sky-300" /> Service Areas ({areas.length})
        </h2>
        <div className="mt-3 flex flex-wrap gap-2">
          {areas.map((a) => (
            <span key={a.id} className="inline-flex items-center gap-1.5 rounded-full border border-white/12 bg-white/[0.04] px-3 py-1 text-[11px] font-bold text-white/80">
              {a.areaName}, {a.city} · {Math.round(Number(a.radiusKm))} km
              <button
                type="button"
                disabled={busy != null}
                onClick={() => void run(`da-${a.id}`, () => reloopApi.deleteCollectorServiceArea(Number(a.id)))}
                className="text-amber-300 hover:text-amber-200 cursor-pointer"
              >
                ×
              </button>
            </span>
          ))}
          {areas.length === 0 && <p className="text-xs text-white/50">No service areas added yet.</p>}
        </div>
        <form
          onSubmit={(e) => {
            e.preventDefault();
            void run('adda', async () => {
              await reloopApi.addCollectorServiceArea({
                areaName: aName,
                city: aCity,
                pinCode: aPin,
                radiusKm: Number(aRadius) || 10,
              });
              setAName('');
              setAPin('');
            });
          }}
          className="mt-3 grid gap-2 rounded-xl border border-white/10 bg-black/30 p-3 sm:grid-cols-5"
        >
          <input className={inp} placeholder="Area name" value={aName} onChange={(e) => setAName(e.target.value)} required />
          <input className={inp} placeholder="City" value={aCity} onChange={(e) => setACity(e.target.value)} required />
          <input className={inp} placeholder="PIN code" value={aPin} onChange={(e) => setAPin(e.target.value)} />
          <input type="number" min="1" className={inp} placeholder="Radius km" value={aRadius} onChange={(e) => setARadius(e.target.value)} />
          <button type="submit" disabled={busy != null} className={btnPrimary}>
            {busy === 'adda' ? 'Adding…' : 'Add area'}
          </button>
        </form>
      </div>

      {org && orgId != null && (
        <div className={card}>
          <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
            <Building2 className="h-4 w-4 text-emerald-300" /> Logistics Organisation: {org.name}
          </h2>
          <p className="mt-1 text-[11px] text-white/55">
            Reg {org.registrationNumber || '—'}
            {org.gstNumber ? ` · GST ${org.gstNumber}` : ''} · Verification:{' '}
            <span className={`rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusTone(org.verificationStatus ?? 'pending')}`}>
              {org.verificationStatus ?? 'pending'}
            </span>
          </p>
          <p className="mt-1 text-[11px] text-white/50">
            Locations: {(org.operatingLocations ?? []).join(', ') || '—'} · Service areas:{' '}
            {(org.serviceAreas ?? []).join(', ') || '—'} · Collection:{' '}
            {(org.collectionCapabilities ?? []).join(', ') || '—'} · Delivery:{' '}
            {(org.deliveryCapabilities ?? []).join(', ') || '—'} · Pricing:{' '}
            {(org.pricing ?? []).join(', ') || '—'} · Docs: {(org.verificationDocs ?? []).join(', ') || '—'}
          </p>

          <div className="mt-4 grid gap-4 lg:grid-cols-2">
            <div>
              <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                Organisation fleet ({orgVehicles.length})
              </p>
              <div className="mt-2 space-y-1.5">
                {orgVehicles.map((v) => (
                  <div key={v.id} className="flex items-center justify-between gap-2 rounded-lg border border-white/10 bg-black/30 p-2.5 text-xs">
                    <span className="font-bold text-white">
                      {v.registrationNumber} · {String(v.vehicleType).replace(/_/g, ' ')} · {Math.round(Number(v.capacityKg))} kg
                    </span>
                    <button
                      type="button"
                      disabled={busy != null}
                      onClick={() => void run(`dv-${v.id}`, () => reloopApi.deleteCollectorVehicle(Number(v.id)))}
                      className={btnDanger}
                    >
                      <Trash2 className="h-3 w-3" />
                    </button>
                  </div>
                ))}
                {orgVehicles.length === 0 && <p className="text-[11px] text-white/50">No organisation vehicles yet.</p>}
              </div>
              <form
                onSubmit={(e) => {
                  e.preventDefault();
                  void run('addov', async () => {
                    await reloopApi.addLogisticsVehicle(orgId, {
                      registrationNumber: vReg,
                      vehicleType: vType,
                      capacityKg: Number(vCap),
                      loadingFacility: vLoad,
                      unloadingFacility: vUnload,
                      driverName: vDriver,
                      driverPhone: vDriverPhone,
                    });
                    setVReg('');
                  });
                }}
                className="mt-2 grid gap-2 rounded-xl border border-white/10 bg-black/30 p-3 sm:grid-cols-2"
              >
                <input className={inp} placeholder="Org vehicle reg no." value={vReg} onChange={(e) => setVReg(e.target.value)} required />
                <select className={inp} value={vType} onChange={(e) => setVType(e.target.value)}>
                  {['pickup', 'mini_truck', 'tempo', 'truck', 'van'].map((t) => (
                    <option key={t} value={t}>{t.replace('_', ' ')}</option>
                  ))}
                </select>
                <input type="number" min="1" className={inp} placeholder="Capacity kg" value={vCap} onChange={(e) => setVCap(e.target.value)} required />
                <input className={inp} placeholder="Driver name (optional)" value={vDriver} onChange={(e) => setVDriver(e.target.value)} />
                <button type="submit" disabled={busy != null} className={`${btnPrimary} sm:col-span-2`}>
                  {busy === 'addov' ? 'Adding…' : 'Add organisation vehicle'}
                </button>
              </form>
            </div>

            <div>
              <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                Drivers ({drivers.length})
              </p>
              <div className="mt-2 space-y-1.5">
                {drivers.map((d) => (
                  <div key={d.id} className="flex items-center justify-between gap-2 rounded-lg border border-white/10 bg-black/30 p-2.5 text-xs">
                    <span className="text-white/80">
                      <b className="text-white">{d.name}</b> · {d.phone}
                      {d.licenseNumber ? ` · DL ${d.licenseNumber}` : ''}
                      {d.assignedVehicleId ? ` · vehicle #${d.assignedVehicleId}` : ''}
                    </span>
                    <button
                      type="button"
                      disabled={busy != null}
                      onClick={() => void run(`dd-${d.id}`, () => reloopApi.deleteLogisticsDriver(Number(d.id)))}
                      className={btnDanger}
                    >
                      <Trash2 className="h-3 w-3" />
                    </button>
                  </div>
                ))}
                {drivers.length === 0 && <p className="text-[11px] text-white/50">No drivers added yet.</p>}
              </div>
              <form
                onSubmit={(e) => {
                  e.preventDefault();
                  void run('addd', async () => {
                    await reloopApi.addLogisticsDriver({
                      organisationId: orgId,
                      name: dName,
                      phone: dPhone,
                      licenseNumber: dLicense,
                      assignedVehicleId: dVehicle ? Number(dVehicle) : undefined,
                    });
                    setDName('');
                    setDPhone('');
                    setDLicense('');
                  });
                }}
                className="mt-2 grid gap-2 rounded-xl border border-white/10 bg-black/30 p-3 sm:grid-cols-2"
              >
                <input className={inp} placeholder="Driver name" value={dName} onChange={(e) => setDName(e.target.value)} required />
                <input className={inp} placeholder="Phone" value={dPhone} onChange={(e) => setDPhone(e.target.value)} required />
                <input className={inp} placeholder="Licence number" value={dLicense} onChange={(e) => setDLicense(e.target.value)} />
                <select className={inp} value={dVehicle} onChange={(e) => setDVehicle(e.target.value)}>
                  <option value="">No vehicle assigned</option>
                  {orgVehicles.map((v) => (
                    <option key={v.id} value={v.id}>{v.registrationNumber}</option>
                  ))}
                </select>
                <button type="submit" disabled={busy != null} className={`${btnPrimary} sm:col-span-2`}>
                  {busy === 'addd' ? 'Adding…' : 'Add driver'}
                </button>
              </form>

              <p className="mt-4 flex items-center gap-1.5 text-[10px] font-bold tracking-wider text-white/45 uppercase">
                <Users className="h-3 w-3" /> Authorised staff ({members.length})
              </p>
              <div className="mt-2 space-y-1.5">
                {members.map((m) => (
                  <div key={m.id} className="flex items-center justify-between gap-2 rounded-lg border border-white/10 bg-black/30 p-2.5 text-xs">
                    <span className="text-white/80">
                      <b className="text-white">{m.name}</b> · {m.role}
                      {m.email ? ` · ${m.email}` : ''}
                      {m.phone ? ` · ${m.phone}` : ''} · {m.isAuthorised ? 'authorised' : 'not authorised'}
                    </span>
                    <button
                      type="button"
                      disabled={busy != null}
                      onClick={() => void run(`dm-${m.id}`, () => reloopApi.deleteOrganisationMember(Number(m.id)))}
                      className={btnDanger}
                    >
                      <Trash2 className="h-3 w-3" />
                    </button>
                  </div>
                ))}
                {members.length === 0 && <p className="text-[11px] text-white/50">No staff members yet.</p>}
              </div>
              <form
                onSubmit={(e) => {
                  e.preventDefault();
                  void run('addm', async () => {
                    await reloopApi.addOrganisationMember(orgId, {
                      name: mName,
                      role: mRole,
                      phone: mPhone,
                      email: mEmail,
                      isAuthorised: true,
                    });
                    setMName('');
                    setMPhone('');
                    setMEmail('');
                  });
                }}
                className="mt-2 grid gap-2 rounded-xl border border-white/10 bg-black/30 p-3 sm:grid-cols-2"
              >
                <input className={inp} placeholder="Staff name" value={mName} onChange={(e) => setMName(e.target.value)} required />
                <select className={inp} value={mRole} onChange={(e) => setMRole(e.target.value)}>
                  {['staff', 'dispatcher', 'manager', 'driver'].map((r) => (
                    <option key={r} value={r}>{r}</option>
                  ))}
                </select>
                <input className={inp} placeholder="Phone" value={mPhone} onChange={(e) => setMPhone(e.target.value)} />
                <input className={inp} placeholder="Email (links existing account)" value={mEmail} onChange={(e) => setMEmail(e.target.value)} />
                <button type="submit" disabled={busy != null} className={`${btnPrimary} sm:col-span-2`}>
                  {busy === 'addm' ? 'Adding…' : 'Add authorised staff'}
                </button>
              </form>
            </div>
          </div>
        </div>
      )}

      {!org && (
        <div className={card}>
          <p className="text-xs text-white/60">
            Managing a logistics company (Delhivery / E-kart style)? Switch your collector type to{' '}
            <b className="text-white">Logistics company</b> or{' '}
            <b className="text-white">Third-party collection agency</b> using “Edit profile” to
            register your organisation, then manage fleet, drivers and authorised staff here.
          </p>
        </div>
      )}
    </div>
  );
};

/* =====================================================================
 * 5. Admin verification dashboard
 * ===================================================================== */
export const AdminProfilesPanel: React.FC<{ onChanged?: () => void | Promise<void> }> = ({
  onChanged,
}) => {
  const [data, setData] = useState<Record<string, any[]> | null>(null);
  const [loading, setLoading] = useState(true);
  const [busy, setBusy] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);

  const load = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      setData((await reloopApi.getAdminProfiles()) as Record<string, any[]>);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not load verification data.');
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    void load();
  }, [load]);

  const verify = async (entityType: string, entityId: number, approve: boolean) => {
    setBusy(`${entityType}-${entityId}`);
    setError(null);
    try {
      await reloopApi.adminVerify({ entityType, entityId, approve });
      await load();
      await onChanged?.();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Verification failed.');
    } finally {
      setBusy(null);
    }
  };

  if (loading) {
    return (
      <div className={card}>
        <p className="flex items-center gap-2 text-xs text-white/55">
          <Loader2 className="h-4 w-4 animate-spin text-[#1db947]" /> Loading verification queue…
        </p>
      </div>
    );
  }

  const rows = data ?? {};
  const sections: Array<{
    key: string;
    entityType: string;
    title: string;
    label: (r: Record<string, any>) => string;
    detail: (r: Record<string, any>) => string;
    statusOf: (r: Record<string, any>) => string;
  }> = [
    {
      key: 'producers',
      entityType: 'producer',
      title: 'Producer verification',
      label: (r) => r.organisationName || r.contactName || `Producer #${r.id}`,
      detail: (r) =>
        `${r.entityType} · ${r.city} · ${(r.materialCategories ?? []).join(', ')} · ${r.generationFrequency}`,
      statusOf: (r) => r.verificationStatus ?? 'pending',
    },
    {
      key: 'consumers',
      entityType: 'consumer',
      title: 'Consumer / business verification',
      label: (r) => r.businessName || r.contactName || `Consumer #${r.id}`,
      detail: (r) =>
        `${r.buyerType} · ${r.receivingCity} · ${(r.preferredCategories ?? []).join(', ') || 'all categories'}`,
      statusOf: (r) => r.verificationStatus ?? 'pending',
    },
    {
      key: 'collectors',
      entityType: 'collector',
      title: 'Collector verification',
      label: (r) => r.companyName || r.displayName || `Collector #${r.id}`,
      detail: (r) =>
        `${String(r.collectorType).replace(/_/g, ' ')} · ${r.city} · ${Math.round(Number(r.serviceRadiusKm))} km radius · ${(r.materialsHandled ?? []).join(', ') || 'all materials'}`,
      statusOf: (r) => r.verificationStatus ?? 'pending',
    },
    {
      key: 'organisations',
      entityType: 'organisation',
      title: 'Logistics organisation verification',
      label: (r) => r.name || `Organisation #${r.id}`,
      detail: (r) =>
        `Reg ${r.registrationNumber || '—'} · ${(r.operatingLocations ?? []).join(', ') || '—'} · pricing ${(r.pricing ?? []).join(', ') || '—'} · docs ${(r.verificationDocs ?? []).join(', ') || '—'}`,
      statusOf: (r) => r.verificationStatus ?? 'pending',
    },
    {
      key: 'businessProfiles',
      entityType: 'business',
      title: 'Business profile verification',
      label: (r) => r.businessName || `Business #${r.id}`,
      detail: (r) => `${r.businessType} · ${r.address} · ${r.zone || ''}`,
      statusOf: (r) => r.verificationStatus ?? 'pending',
    },
    {
      key: 'verificationDocuments',
      entityType: 'document',
      title: 'Verification documents',
      label: (r) => `${r.documentType} · ${r.documentNumber || r.documentUrl}`,
      detail: (r) => `User #${r.userId} · ${r.documentUrl}`,
      statusOf: (r) => r.status ?? 'pending',
    },
  ];

  return (
    <div className="space-y-6">
      <div className={card}>
        <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
          <ShieldCheck className="h-4 w-4 text-emerald-300" /> Profile & Entity Verification
        </h2>
        <p className="mt-1 text-[11px] text-white/50">
          Approve or reject producer, consumer/business, collector, logistics organisation and
          document verifications. Decisions notify the owner.
        </p>
        <ErrLine msg={error} />
        <div className="mt-4 space-y-5">
          {sections.map((sec) => {
            const list = rows[sec.key] ?? [];
            return (
              <div key={sec.key}>
                <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                  {sec.title} ({list.length})
                </p>
                {list.length === 0 ? (
                  <p className="mt-1.5 text-[11px] text-white/45">None yet.</p>
                ) : (
                  <div className="mt-2 space-y-2">
                    {list.map((r) => {
                      const id = Number(r.id);
                      const status = String(sec.statusOf(r));
                      return (
                        <div key={`${sec.key}-${id}`} className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-white/10 bg-black/30 p-3 text-xs">
                          <div className="min-w-0">
                            <p className="font-extrabold text-white">
                              {sec.label(r)}{' '}
                              <span className="font-normal text-white/45">
                                {r.userName ? `· ${r.userName} (${r.userEmail ?? '—'})` : ''}
                              </span>
                            </p>
                            <p className="mt-0.5 text-white/55">{sec.detail(r)}</p>
                            <span className={`mt-1 inline-block rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusTone(status)}`}>
                              {status}
                            </span>
                            {r.verificationNotes && (
                              <span className="ml-2 text-[10px] text-white/45">Notes: {r.verificationNotes}</span>
                            )}
                          </div>
                          <div className="flex gap-2">
                            {status !== 'approved' && (
                              <button
                                type="button"
                                disabled={busy != null}
                                onClick={() => void verify(sec.entityType, id, true)}
                                className={btnPrimary}
                              >
                                Approve
                              </button>
                            )}
                            {status !== 'rejected' && (
                              <button
                                type="button"
                                disabled={busy != null}
                                onClick={() => void verify(sec.entityType, id, false)}
                                className={btnDanger}
                              >
                                Reject
                              </button>
                            )}
                          </div>
                        </div>
                      );
                    })}
                  </div>
                )}
              </div>
            );
          })}
        </div>
      </div>

      <div className="grid gap-6 lg:grid-cols-2">
        <div className={card}>
          <h3 className="flex items-center gap-2 text-base font-extrabold text-white">
            <Truck className="h-4 w-4 text-orange-300" /> Vehicles ({rows.vehicles?.length ?? 0})
          </h3>
          <div className="mt-3 space-y-1.5 text-xs">
            {(rows.vehicles ?? []).map((v) => (
              <p key={v.id} className="rounded-lg border border-white/10 bg-black/30 p-2.5 text-white/70">
                <b className="text-white">{v.registrationNumber}</b> · {String(v.vehicleType).replace(/_/g, ' ')} ·{' '}
                {Math.round(Number(v.capacityKg))} kg · {v.organisationId != null ? `Org #${v.organisationId}` : `Owner ${v.userName ?? `#${v.ownerUserId}`}`}
              </p>
            ))}
            {(rows.vehicles ?? []).length === 0 && <p className="text-white/45">No vehicles registered.</p>}
          </div>
        </div>
        <div className={card}>
          <h3 className="flex items-center gap-2 text-base font-extrabold text-white">
            <MapPin className="h-4 w-4 text-sky-300" /> Service Areas ({rows.serviceAreas?.length ?? 0})
          </h3>
          <div className="mt-3 space-y-1.5 text-xs">
            {(rows.serviceAreas ?? []).map((a) => (
              <p key={a.id} className="rounded-lg border border-white/10 bg-black/30 p-2.5 text-white/70">
                <b className="text-white">{a.areaName}</b>, {a.city} · {Math.round(Number(a.radiusKm))} km ·{' '}
                {a.userName ?? `Collector #${a.collectorUserId}`}
              </p>
            ))}
            {(rows.serviceAreas ?? []).length === 0 && <p className="text-white/45">No service areas yet.</p>}
          </div>
        </div>
      </div>

      <div className={card}>
        <h3 className="flex items-center gap-2 text-base font-extrabold text-white">
          <Package className="h-4 w-4 text-[#f7c552]" /> Buyer Requirements ({rows.buyerRequirements?.length ?? 0})
        </h3>
        <div className="mt-3 space-y-1.5 text-xs">
          {(rows.buyerRequirements ?? []).map((r) => (
            <div key={r.id} className="flex flex-wrap items-center justify-between gap-2 rounded-lg border border-white/10 bg-black/30 p-2.5 text-white/70">
              <span>
                <b className="text-white">{r.title}</b> · {r.userName ?? `User #${r.userId}`} ·{' '}
                {(r.categories ?? []).map(catLabel).join(', ') || 'all categories'} · {r.quantityKg} {r.unit} ·{' '}
                {r.deliveryLocation}
                {r.city ? `, ${r.city}` : ''}
              </span>
              <span className={`rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusTone(r.status)}`}>
                {r.status}
              </span>
            </div>
          ))}
          {(rows.buyerRequirements ?? []).length === 0 && <p className="text-white/45">No buyer requirements yet.</p>}
        </div>
      </div>
    </div>
  );
};
