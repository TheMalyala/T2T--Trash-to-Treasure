import React, { useCallback, useEffect, useState } from 'react';
import {
  AlertCircle,
  CheckCircle2,
  ClipboardList,
  History,
  Loader2,
  MapPin,
  Package,
  Plus,
  RefreshCw,
  Scale,
  ShieldAlert,
  ShieldCheck,
  Truck,
} from 'lucide-react';
import {
  reloopApi,
  type AdminWorkflowOverviewDto,
  type MunicipalReferralDto,
  type PickupTrackingDto,
  type PooledOrderDto,
  type QualityInspectionDto,
} from '../services/api';
import type { PickupRequest } from '../types';

const card = 'rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5';
const inp =
  'w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-xs text-white placeholder-white/35 outline-none focus:border-emerald-400';
const lbl = 'text-[10px] font-bold tracking-wider text-white/50 uppercase';
const btnPrimary =
  'rounded-lg bg-[#1db947] px-3 py-1.5 text-[11px] font-extrabold text-white hover:brightness-110 disabled:opacity-50 cursor-pointer';
const btnGhost =
  'rounded-lg border border-white/15 bg-white/5 px-3 py-1.5 text-[11px] font-bold text-white/80 hover:bg-white/10 disabled:opacity-50 cursor-pointer';
const btnWarn =
  'rounded-lg border border-amber-400/40 bg-amber-500/10 px-3 py-1.5 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/20 disabled:opacity-50 cursor-pointer';

const tone = (status: string) => {
  const s = status.toLowerCase();
  if (['pass', 'approved', 'closed', 'collected', 'verified', 'completed'].includes(s))
    return 'bg-emerald-500/15 text-emerald-300';
  if (
    ['pending', 'hold', 'held', 'pending_referral', 'routed', 'collection_scheduled', 'discrepancy', 'open', 'under_review', 'partially_fulfilled'].includes(
      s,
    )
  )
    return 'bg-amber-500/15 text-amber-300';
  if (['reject', 'rejected', 'suspended'].includes(s)) return 'bg-amber-500/15 text-amber-300';
  return 'bg-white/10 text-white/70';
};

const Err: React.FC<{ msg: string | null }> = ({ msg }) =>
  msg ? (
    <p className="mt-2 flex items-center gap-1.5 rounded-lg border border-amber-400/30 bg-amber-500/10 px-3 py-1.5 text-[11px] font-semibold text-amber-200">
      <AlertCircle className="h-3.5 w-3.5 shrink-0" /> {msg}
    </p>
  ) : null;

/* =====================================================================
 * Shipment tracking + quantity verification (status-based fallback)
 * ===================================================================== */
export const ShipmentTrackingPanel: React.FC<{
  pickups: PickupRequest[];
  canVerify?: boolean;
  title?: string;
  onChanged?: () => void | Promise<void>;
}> = ({ pickups, canVerify, title = 'Shipment Tracking & Quantity Verification', onChanged }) => {
  const [tracking, setTracking] = useState<Record<number, PickupTrackingDto>>({});
  const [loadingId, setLoadingId] = useState<number | null>(null);
  const [verifyId, setVerifyId] = useState<number | null>(null);
  const [weight, setWeight] = useState('');
  const [notes, setNotes] = useState('');
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [notice, setNotice] = useState<string | null>(null);

  const loadTracking = useCallback(async (id: number) => {
    setLoadingId(id);
    setError(null);
    try {
      const data = await reloopApi.getPickupTracking(id);
      setTracking((prev) => ({ ...prev, [id]: data }));
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not load shipment tracking.');
    } finally {
      setLoadingId(null);
    }
  }, []);

  const submitVerify = async (id: number) => {
    if (!(Number(weight) > 0)) {
      setError('Enter a verified weight greater than zero.');
      return;
    }
    setBusy(true);
    setError(null);
    setNotice(null);
    try {
      const res = await reloopApi.verifyPickupQuantity(id, {
        verifiedWeightKg: Number(weight),
        notes: notes.trim() || undefined,
      });
      setNotice(
        `Quantity recorded: ${res.verification.status} (verified ${res.verification.verifiedWeightKg} kg vs claimed ${res.verification.claimedWeightKg} kg).`,
      );
      setVerifyId(null);
      setWeight('');
      setNotes('');
      await loadTracking(id);
      await onChanged?.();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not verify quantity.');
    } finally {
      setBusy(false);
    }
  };

  const list = pickups.filter((p) => p.numericId != null);

  return (
    <div className={card}>
      <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
        <Truck className="h-4 w-4 text-emerald-300" /> {title}
      </h2>
      <p className="mt-1 text-[11px] text-white/50">
        Status-based custody timeline: request, assignment, pickup, QR scans, quantity verification,
        delivery and receiver acknowledgement. Live GPS is not available, so status events are shown
        as the tracking fallback.
      </p>
      <Err msg={error} />
      {notice && (
        <p className="mt-2 rounded-lg border border-emerald-400/30 bg-emerald-500/10 px-3 py-1.5 text-[11px] font-semibold text-emerald-200">
          {notice}
        </p>
      )}
      {list.length === 0 ? (
        <p className="mt-3 text-xs text-white/50">No pickups available for tracking yet.</p>
      ) : (
        <div className="mt-4 space-y-3">
          {list.map((pk) => {
            const id = pk.numericId!;
            const t = tracking[id];
            return (
              <div key={pk.id} className="rounded-xl border border-white/10 bg-black/30 p-4 text-xs">
                <div className="flex flex-wrap items-start justify-between gap-3">
                  <div>
                    <p className="font-mono text-[11px] font-extrabold text-[#f7c552]">
                      {pk.trackingId}
                    </p>
                    <p className="mt-1 font-extrabold text-white">{pk.address}</p>
                    <p className="mt-0.5 text-white/55">
                      {pk.materials.join(', ')} · {pk.estimatedKg} kg ·{' '}
                      {pk.collectorName || 'Unassigned'}
                    </p>
                    <span
                      className={`mt-1.5 inline-block rounded-full px-2 py-0.5 text-[10px] font-bold ${tone(pk.status ?? 'pending')}`}
                    >
                      {(pk.status ?? 'pending').replace(/_/g, ' ')}
                    </span>
                  </div>
                  <div className="flex flex-wrap gap-2">
                    <button
                      type="button"
                      className={btnGhost}
                      disabled={loadingId === id}
                      onClick={() => void loadTracking(id)}
                    >
                      {loadingId === id ? (
                        <Loader2 className="mr-1 inline h-3 w-3 animate-spin" />
                      ) : (
                        <RefreshCw className="mr-1 inline h-3 w-3" />
                      )}
                      {t ? 'Refresh timeline' : 'Track shipment'}
                    </button>
                    {canVerify && (
                      <button
                        type="button"
                        className={btnPrimary}
                        onClick={() => {
                          setVerifyId(verifyId === id ? null : id);
                          setWeight(String(pk.estimatedKg || ''));
                          setNotes('');
                        }}
                      >
                        <Scale className="mr-1 inline h-3 w-3" /> Verify quantity
                      </button>
                    )}
                  </div>
                </div>

                {verifyId === id && (
                  <div className="mt-3 grid gap-2 border-t border-white/10 pt-3 sm:grid-cols-3">
                    <label>
                      <span className={lbl}>Verified weight (kg)</span>
                      <input
                        type="number"
                        min="0"
                        step="0.1"
                        className={`${inp} mt-1`}
                        value={weight}
                        onChange={(e) => setWeight(e.target.value)}
                      />
                    </label>
                    <label>
                      <span className={lbl}>Notes</span>
                      <input
                        className={`${inp} mt-1`}
                        value={notes}
                        onChange={(e) => setNotes(e.target.value)}
                        placeholder="Scale used, moisture observed…"
                      />
                    </label>
                    <div className="flex items-end">
                      <button
                        type="button"
                        className={btnPrimary}
                        disabled={busy}
                        onClick={() => void submitVerify(id)}
                      >
                        {busy ? (
                          <Loader2 className="mr-1 inline h-3 w-3 animate-spin" />
                        ) : (
                          <CheckCircle2 className="mr-1 inline h-3 w-3" />
                        )}
                        Save verification
                      </button>
                    </div>
                  </div>
                )}

                {t && (
                  <div className="mt-3 border-t border-white/10 pt-3">
                    <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                      Custody timeline ({t.events.length} events) · {t.trackingMode}
                    </p>
                    {t.collector && (
                      <p className="mt-1 text-[11px] text-white/60">
                        Collector: {String(t.collector.name ?? 'Collector')}
                        {t.collector.collectorType
                          ? ` · ${String(t.collector.collectorType).replace(/_/g, ' ')}`
                          : ''}
                        {t.collector.phone ? ` · ${String(t.collector.phone)}` : ''}
                      </p>
                    )}
                    <ol className="mt-2 space-y-1.5">
                      {t.events.map((ev, idx) => (
                        <li key={`${ev.stage}-${idx}`} className="flex gap-2">
                          <span className="mt-1 h-1.5 w-1.5 shrink-0 rounded-full bg-emerald-400" />
                          <div>
                            <p className="font-bold text-white">
                              {ev.label}
                              {ev.weightKg != null ? (
                                <span className="ml-1.5 font-semibold text-emerald-300">
                                  {ev.weightKg} kg
                                </span>
                              ) : null}
                            </p>
                            <p className="text-[11px] text-white/55">{ev.note}</p>
                            <p className="text-[10px] text-white/35">
                              {new Date(ev.timestamp).toLocaleString()}
                            </p>
                          </div>
                        </li>
                      ))}
                    </ol>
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
 * Quality inspection & dispute workflow
 * ===================================================================== */
export const InspectionPanel: React.FC<{
  pickups?: PickupRequest[];
  orders?: Array<{ id: number; orderCode?: string; title?: string }>;
  isAdmin?: boolean;
  onChanged?: () => void | Promise<void>;
}> = ({ pickups = [], orders = [], isAdmin = false, onChanged }) => {
  const [rows, setRows] = useState<QualityInspectionDto[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [notice, setNotice] = useState<string | null>(null);

  // Create form
  const [refType, setRefType] = useState<'pickup' | 'order' | 'listing'>('pickup');
  const [refId, setRefId] = useState('');
  const [declared, setDeclared] = useState('');
  const [grade, setGrade] = useState('');
  const [condition, setCondition] = useState('');
  const [contamination, setContamination] = useState('');
  const [impurity, setImpurity] = useState('');
  const [disputed, setDisputed] = useState('');
  const [comments, setComments] = useState('');
  const [photos, setPhotos] = useState('');

  // Per-inspection drafts
  const [evidenceDraft, setEvidenceDraft] = useState<Record<number, { url: string; note: string }>>({});
  const [decideDraft, setDecideDraft] = useState<
    Record<
      number,
      {
        decision: string;
        resolutionAction: string;
        verifiedWeightKg: string;
        comments: string;
        wasteType: string;
        address: string;
        city: string;
      }
    >
  >({});

  const load = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      setRows(await reloopApi.getInspections());
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not load inspections.');
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    void load();
  }, [load]);

  const createInspection = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setNotice(null);
    const payload: Record<string, unknown> = {
      declaredWeightKg: Number(declared) || 0,
      grade: grade.trim() || undefined,
      condition: condition.trim() || undefined,
      contaminationLevel: contamination.trim() || undefined,
      impurityPercent: Number(impurity) || 0,
      disputedQuantityKg: Number(disputed) || 0,
      comments: comments.trim() || undefined,
      photos: photos
        .split(',')
        .map((x) => x.trim())
        .filter(Boolean),
    };
    if (refType === 'pickup') payload.collectionRequestId = Number(refId);
    if (refType === 'order') payload.orderId = Number(refId);
    if (refType === 'listing') payload.listingId = Number(refId);
    if (!refId || Number(refId) <= 0) {
      setError('Select or enter a reference ID for the material record.');
      return;
    }
    setBusy(true);
    try {
      const created = await reloopApi.createInspection(payload);
      setNotice(
        `Inspection ${created.inspectionCode} opened (${created.restrictedMaterial ? 'restricted-material controls applied' : created.decision}).`,
      );
      setRefId('');
      setDeclared('');
      setComments('');
      setPhotos('');
      await load();
      await onChanged?.();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not create inspection.');
    } finally {
      setBusy(false);
    }
  };

  const addEvidence = async (id: number) => {
    const d = evidenceDraft[id];
    if (!d || (!d.url.trim() && !d.note.trim())) {
      setError('Provide an evidence URL or note.');
      return;
    }
    setBusy(true);
    setError(null);
    try {
      await reloopApi.addInspectionEvidence(id, {
        evidenceType: 'photo',
        evidenceUrl: d.url.trim() || undefined,
        description: d.note.trim() || undefined,
      });
      setEvidenceDraft((prev) => ({ ...prev, [id]: { url: '', note: '' } }));
      await load();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not add evidence.');
    } finally {
      setBusy(false);
    }
  };

  const decide = async (row: QualityInspectionDto) => {
    const d = decideDraft[row.id] ?? {
      decision: 'pass',
      resolutionAction: 'release',
      verifiedWeightKg: '',
      comments: '',
      wasteType: '',
      address: '',
      city: '',
    };
    setBusy(true);
    setError(null);
    setNotice(null);
    try {
      const res = await reloopApi.decideInspection(row.id, {
        decision: d.decision,
        resolutionAction: d.resolutionAction,
        verifiedWeightKg: Number(d.verifiedWeightKg) || undefined,
        comments: d.comments.trim() || undefined,
        wasteType: d.decision === 'reject' && d.resolutionAction === 'municipal_referral' ? d.wasteType || undefined : undefined,
        address: d.address.trim() || undefined,
        city: d.city.trim() || undefined,
      });
      setNotice(
        `Inspection ${row.inspectionCode} decided ${res.decision.toUpperCase()}${
          res.municipalReferral ? ` · referral ${res.municipalReferral.referralCode} created` : ''
        }.`,
      );
      await load();
      await onChanged?.();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not record inspection decision.');
    } finally {
      setBusy(false);
    }
  };

  const patchDraft = (id: number, patch: Record<string, string>) =>
    setDecideDraft((prev) => ({
      ...prev,
      [id]: {
        ...(prev[id] ?? {
          decision: 'pass',
          resolutionAction: 'release',
          verifiedWeightKg: '',
          comments: '',
          wasteType: '',
          address: '',
          city: '',
        }),
        ...patch,
      },
    }));

  return (
    <div className={card}>
      <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
        <ShieldAlert className="h-4 w-4 text-amber-300" /> Quality Inspection & Dispute Workflow
      </h2>
      <p className="mt-1 text-[11px] text-white/50">
        Raise a quality ticket, attach inspection photos, place disputed quantity on hold, and let an
        authorised inspector/admin record a verified outcome. Inventory updates only after a verified
        decision. Restricted or hazardous materials never auto-pass as ordinary scrap.
      </p>
      <Err msg={error} />
      {notice && (
        <p className="mt-2 rounded-lg border border-emerald-400/30 bg-emerald-500/10 px-3 py-1.5 text-[11px] font-semibold text-emerald-200">
          {notice}
        </p>
      )}

      <form onSubmit={(e) => void createInspection(e)} className="mt-4 rounded-xl border border-white/10 bg-black/30 p-4">
        <p className="text-[11px] font-extrabold text-white">Raise a new inspection</p>
        <div className="mt-3 grid gap-3 sm:grid-cols-3">
          <label>
            <span className={lbl}>Reference type</span>
            <select
              className={`${inp} mt-1`}
              value={refType}
              onChange={(e) => {
                setRefType(e.target.value as 'pickup' | 'order' | 'listing');
                setRefId('');
              }}
            >
              <option value="pickup">Collection request</option>
              <option value="order">Order</option>
              <option value="listing">Listing</option>
            </select>
          </label>
          <label>
            <span className={lbl}>Reference</span>
            {refType === 'pickup' && pickups.length > 0 ? (
              <select
                className={`${inp} mt-1`}
                value={refId}
                onChange={(e) => {
                  setRefId(e.target.value);
                  const pk = pickups.find((p) => String(p.numericId) === e.target.value);
                  if (pk && !declared) setDeclared(String(pk.estimatedKg));
                }}
              >
                <option value="">Select pickup…</option>
                {pickups
                  .filter((p) => p.numericId != null)
                  .map((p) => (
                    <option key={p.id} value={p.numericId}>
                      {p.trackingId} · {p.estimatedKg} kg
                    </option>
                  ))}
              </select>
            ) : refType === 'order' && orders.length > 0 ? (
              <select
                className={`${inp} mt-1`}
                value={refId}
                onChange={(e) => setRefId(e.target.value)}
              >
                <option value="">Select order…</option>
                {orders.map((o) => (
                  <option key={o.id} value={o.id}>
                    {o.orderCode ?? `Order #${o.id}`}
                  </option>
                ))}
              </select>
            ) : (
              <input
                type="number"
                min="1"
                className={`${inp} mt-1`}
                value={refId}
                onChange={(e) => setRefId(e.target.value)}
                placeholder="Record ID"
              />
            )}
          </label>
          <label>
            <span className={lbl}>Declared weight (kg)</span>
            <input
              type="number"
              min="0"
              step="0.1"
              className={`${inp} mt-1`}
              value={declared}
              onChange={(e) => setDeclared(e.target.value)}
              placeholder="Auto-filled from pickup"
            />
          </label>
          <label>
            <span className={lbl}>Grade</span>
            <input className={`${inp} mt-1`} value={grade} onChange={(e) => setGrade(e.target.value)} placeholder="Grade A / B" />
          </label>
          <label>
            <span className={lbl}>Condition</span>
            <input className={`${inp} mt-1`} value={condition} onChange={(e) => setCondition(e.target.value)} placeholder="Dry, baled, mixed" />
          </label>
          <label>
            <span className={lbl}>Contamination / impurity level</span>
            <input className={`${inp} mt-1`} value={contamination} onChange={(e) => setContamination(e.target.value)} placeholder="Low / medium / high" />
          </label>
          <label>
            <span className={lbl}>Impurity %</span>
            <input type="number" min="0" step="0.1" className={`${inp} mt-1`} value={impurity} onChange={(e) => setImpurity(e.target.value)} />
          </label>
          <label>
            <span className={lbl}>Disputed quantity (kg)</span>
            <input type="number" min="0" step="0.1" className={`${inp} mt-1`} value={disputed} onChange={(e) => setDisputed(e.target.value)} placeholder="0 = full hold if hold" />
          </label>
          <label>
            <span className={lbl}>Inspection photos (URLs, comma separated)</span>
            <input className={`${inp} mt-1`} value={photos} onChange={(e) => setPhotos(e.target.value)} placeholder="https://…/photo.jpg" />
          </label>
          <label className="sm:col-span-3">
            <span className={lbl}>Inspector / reporter comments</span>
            <input className={`${inp} mt-1`} value={comments} onChange={(e) => setComments(e.target.value)} placeholder="Moisture observed in lower layer…" />
          </label>
        </div>
        <button type="submit" disabled={busy} className={`${btnPrimary} mt-3`}>
          {busy ? <Loader2 className="mr-1 inline h-3 w-3 animate-spin" /> : <Plus className="mr-1 inline h-3 w-3" />}
          Open inspection ticket
        </button>
      </form>

      <div className="mt-4 space-y-3">
        {loading && (
          <p className="flex items-center gap-2 text-xs text-white/60">
            <Loader2 className="h-4 w-4 animate-spin text-[#1db947]" /> Loading inspections…
          </p>
        )}
        {!loading && rows.length === 0 && (
          <p className="text-xs text-white/50">No quality inspections yet.</p>
        )}
        {rows.map((row) => {
          const resolved = row.decision === 'pass' || row.decision === 'reject';
          const dd = decideDraft[row.id];
          const ev = evidenceDraft[row.id] ?? { url: '', note: '' };
          return (
            <div key={row.id} className="rounded-xl border border-white/10 bg-black/30 p-4 text-xs">
              <div className="flex flex-wrap items-start justify-between gap-2">
                <div>
                  <p className="font-mono text-[11px] font-extrabold text-[#f7c552]">
                    {row.inspectionCode}
                    {row.restrictedMaterial && (
                      <span className="ml-2 rounded-full bg-amber-500/20 px-2 py-0.5 font-sans text-[10px] font-bold text-amber-200">
                        restricted material controls
                      </span>
                    )}
                  </p>
                  <p className="mt-1 text-white/70">
                    Declared {row.declaredWeightKg} kg
                    {row.verifiedWeightKg > 0 ? ` · Verified ${row.verifiedWeightKg} kg` : ''}
                    {row.materialSlug ? ` · ${row.materialSlug}` : ''}
                    {row.grade ? ` · Grade ${row.grade}` : ''}
                    {row.condition ? ` · ${row.condition}` : ''}
                  </p>
                  <p className="mt-0.5 text-white/45">
                    Disputed {row.disputedQuantityKg} kg · Hold: {row.holdStatus}
                    {row.orderId ? ` · Order #${row.orderId}` : ''}
                    {row.collectionRequestId ? ` · Pickup #${row.collectionRequestId}` : ''}
                    {row.listingId ? ` · Listing #${row.listingId}` : ''}
                    {row.comments ? ` · ${row.comments}` : ''}
                  </p>
                </div>
                <span className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${tone(row.decision)}`}>
                  {row.decision}
                </span>
              </div>

              {row.evidences.length > 0 && (
                <ul className="mt-2 space-y-1 border-t border-white/10 pt-2">
                  {row.evidences.map((e, idx) => (
                    <li key={String(e.id ?? idx)} className="text-[11px] text-white/60">
                      <span className="font-bold text-white/80">{String(e.evidenceType ?? 'evidence')}:</span>{' '}
                      {String(e.url ?? '')} {String(e.description ?? '')}
                    </li>
                  ))}
                </ul>
              )}

              <div className="mt-3 flex flex-wrap items-end gap-2 border-t border-white/10 pt-3">
                <label className="min-w-[160px] flex-1">
                  <span className={lbl}>Evidence URL</span>
                  <input
                    className={`${inp} mt-1`}
                    value={ev.url}
                    onChange={(e) =>
                      setEvidenceDraft((prev) => ({
                        ...prev,
                        [row.id]: { ...ev, url: e.target.value },
                      }))
                    }
                    placeholder="https://…/evidence.jpg"
                  />
                </label>
                <label className="min-w-[140px] flex-1">
                  <span className={lbl}>Note</span>
                  <input
                    className={`${inp} mt-1`}
                    value={ev.note}
                    onChange={(e) =>
                      setEvidenceDraft((prev) => ({
                        ...prev,
                        [row.id]: { ...ev, note: e.target.value },
                      }))
                    }
                    placeholder="Photo of weighed bale"
                  />
                </label>
                <button type="button" className={btnGhost} disabled={busy} onClick={() => void addEvidence(row.id)}>
                  Add evidence
                </button>
              </div>

              {isAdmin && !resolved && (
                <div className="mt-3 rounded-xl border border-emerald-400/20 bg-emerald-500/5 p-3">
                  <p className="flex items-center gap-1.5 text-[11px] font-extrabold text-emerald-200">
                    <ShieldCheck className="h-3.5 w-3.5" /> Inspector / admin decision
                  </p>
                  <div className="mt-2 grid gap-2 sm:grid-cols-4">
                    <label>
                      <span className={lbl}>Decision</span>
                      <select
                        className={`${inp} mt-1`}
                        value={dd?.decision ?? 'pass'}
                        onChange={(e) => patchDraft(row.id, { decision: e.target.value })}
                      >
                        <option value="pass">Pass</option>
                        <option value="hold">Hold</option>
                        <option value="reject">Reject</option>
                      </select>
                    </label>
                    <label>
                      <span className={lbl}>Resolution action</span>
                      <select
                        className={`${inp} mt-1`}
                        value={dd?.resolutionAction ?? 'release'}
                        onChange={(e) => patchDraft(row.id, { resolutionAction: e.target.value })}
                      >
                        {['release', 'return', 'reroute', 'municipal_referral', 'recycle', 'reject'].map((a) => (
                          <option key={a} value={a}>
                            {a.replace(/_/g, ' ')}
                          </option>
                        ))}
                      </select>
                    </label>
                    <label>
                      <span className={lbl}>Verified weight (kg)</span>
                      <input
                        type="number"
                        min="0"
                        step="0.1"
                        className={`${inp} mt-1`}
                        value={dd?.verifiedWeightKg ?? ''}
                        onChange={(e) => patchDraft(row.id, { verifiedWeightKg: e.target.value })}
                        placeholder={String(row.declaredWeightKg)}
                      />
                    </label>
                    <label>
                      <span className={lbl}>Decision comments</span>
                      <input
                        className={`${inp} mt-1`}
                        value={dd?.comments ?? ''}
                        onChange={(e) => patchDraft(row.id, { comments: e.target.value })}
                        placeholder="Verified on scale"
                      />
                    </label>
                    {(dd?.decision === 'reject' && dd?.resolutionAction === 'municipal_referral') && (
                      <>
                        <label>
                          <span className={lbl}>Waste type</span>
                          <input
                            className={`${inp} mt-1`}
                            value={dd?.wasteType ?? ''}
                            onChange={(e) => patchDraft(row.id, { wasteType: e.target.value })}
                            placeholder="Contaminated MSW"
                          />
                        </label>
                        <label>
                          <span className={lbl}>Referral address</span>
                          <input
                            className={`${inp} mt-1`}
                            value={dd?.address ?? ''}
                            onChange={(e) => patchDraft(row.id, { address: e.target.value })}
                          />
                        </label>
                        <label>
                          <span className={lbl}>Referral city</span>
                          <input
                            className={`${inp} mt-1`}
                            value={dd?.city ?? ''}
                            onChange={(e) => patchDraft(row.id, { city: e.target.value })}
                          />
                        </label>
                      </>
                    )}
                  </div>
                  <div className="mt-2 flex flex-wrap gap-2">
                    <button
                      type="button"
                      className={btnPrimary}
                      disabled={busy}
                      onClick={() => void decide(row)}
                    >
                      Record decision
                    </button>
                    <span className="text-[10px] text-white/45">
                      Hold keeps quantity quarantined. Reject + return restores listing stock. Reject +
                      municipal referral creates a tracked referral ticket.
                    </span>
                  </div>
                </div>
              )}
              {!isAdmin && !resolved && (
                <p className="mt-2 text-[10px] text-white/40">
                  Awaiting review by an admin or authorised inspector.
                </p>
              )}
            </div>
          );
        })}
      </div>
    </div>
  );
};

/* =====================================================================
 * Municipal referrals & service routing
 * ===================================================================== */
const REFERRAL_STATUSES = [
  'pending_referral',
  'routed',
  'collection_scheduled',
  'collected',
  'closed',
  'rejected',
];

export const MunicipalReferralsPanel: React.FC<{
  isAdmin?: boolean;
  defaultCity?: string;
  defaultAddress?: string;
  defaultWasteType?: string;
  defaultQuantityKg?: number;
  compact?: boolean;
  onChanged?: () => void | Promise<void>;
}> = ({
  isAdmin = false,
  defaultCity = '',
  defaultAddress = '',
  defaultWasteType = '',
  defaultQuantityKg,
  compact = false,
  onChanged,
}) => {
  const [rows, setRows] = useState<MunicipalReferralDto[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [notice, setNotice] = useState<string | null>(null);

  const [wasteType, setWasteType] = useState(defaultWasteType);
  const [qty, setQty] = useState(defaultQuantityKg ? String(defaultQuantityKg) : '');
  const [address, setAddress] = useState(defaultAddress);
  const [city, setCity] = useState(defaultCity);
  const [zone, setZone] = useState('');
  const [provider, setProvider] = useState('');
  const [ticketId, setTicketId] = useState('');

  const [drafts, setDrafts] = useState<
    Record<
      number,
      {
        status: string;
        assignedProvider: string;
        externalTicketId: string;
        statusNotes: string;
        closureEvidence: string;
      }
    >
  >({});

  const load = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      setRows(await reloopApi.getMunicipalReferrals());
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not load municipal referrals.');
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    void load();
  }, [load]);

  const create = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setNotice(null);
    if (!wasteType.trim() || !address.trim() || !city.trim() || !(Number(qty) > 0)) {
      setError('Waste type, quantity, address and city are required.');
      return;
    }
    setBusy(true);
    try {
      const created = await reloopApi.createMunicipalReferral({
        wasteType: wasteType.trim(),
        quantityKg: Number(qty),
        address: address.trim(),
        city: city.trim(),
        zone: zone.trim() || undefined,
        preferredProvider: provider.trim() || undefined,
        externalTicketId: ticketId.trim() || undefined,
      });
      setNotice(
        `Referral ${created.referralCode} created (${created.status.replace(/_/g, ' ')} · ${created.integrationMode.replace(/_/g, ' ')}).`,
      );
      if (!compact) {
        setWasteType('');
        setQty('');
        setAddress('');
      }
      setTicketId('');
      await load();
      await onChanged?.();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not create referral.');
    } finally {
      setBusy(false);
    }
  };

  const updateStatus = async (row: MunicipalReferralDto) => {
    const d = drafts[row.id] ?? {
      status: row.status,
      assignedProvider: row.assignedProvider ?? '',
      externalTicketId: row.externalTicketId ?? '',
      statusNotes: row.statusNotes ?? '',
      closureEvidence: row.closureEvidence ?? '',
    };
    setBusy(true);
    setError(null);
    setNotice(null);
    try {
      const updated = await reloopApi.updateMunicipalReferralStatus(row.id, {
        status: d.status,
        assignedProvider: d.assignedProvider.trim() || undefined,
        externalTicketId: d.externalTicketId.trim() || undefined,
        statusNotes: d.statusNotes.trim() || undefined,
        closureEvidence: d.closureEvidence.trim() || undefined,
      });
      setNotice(`Referral ${updated.referralCode} updated to ${updated.status.replace(/_/g, ' ')}.`);
      await load();
      await onChanged?.();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not update referral status.');
    } finally {
      setBusy(false);
    }
  };

  const addEvidence = async (row: MunicipalReferralDto) => {
    const d = drafts[row.id];
    if (!d || (!d.closureEvidence.trim() && !d.statusNotes.trim())) {
      setError('Enter closure evidence or a note first.');
      return;
    }
    setBusy(true);
    setError(null);
    try {
      await reloopApi.addReferralEvidence(row.id, {
        evidenceType: 'document',
        evidenceUrl: d.closureEvidence.trim() || undefined,
        description: d.statusNotes.trim() || undefined,
      });
      await load();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not add referral evidence.');
    } finally {
      setBusy(false);
    }
  };

  const patch = (id: number, row: MunicipalReferralDto, p: Record<string, string>) =>
    setDrafts((prev) => ({
      ...prev,
      [id]: {
        ...(prev[id] ?? {
          status: row.status,
          assignedProvider: row.assignedProvider ?? '',
          externalTicketId: row.externalTicketId ?? '',
          statusNotes: row.statusNotes ?? '',
          closureEvidence: row.closureEvidence ?? '',
        }),
        ...p,
      },
    }));

  return (
    <div className={compact ? 'rounded-xl border border-white/10 bg-black/30 p-4' : card}>
      <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
        <ClipboardList className="h-4 w-4 text-orange-300" /> Municipal Referral & Service Routing
      </h2>
      <p className="mt-1 text-[11px] text-white/50">
        For material that cannot be reused, repaired or recycled, route it to a municipal or
        authorised provider. Admin-managed manual fallback is used when no external integration is
        configured. Referrals only close with provider confirmation or closure evidence.
      </p>
      <Err msg={error} />
      {notice && (
        <p className="mt-2 rounded-lg border border-emerald-400/30 bg-emerald-500/10 px-3 py-1.5 text-[11px] font-semibold text-emerald-200">
          {notice}
        </p>
      )}

      <form onSubmit={(e) => void create(e)} className="mt-4 rounded-xl border border-white/10 bg-black/30 p-4">
        <p className="text-[11px] font-extrabold text-white">Create referral</p>
        <div className="mt-3 grid gap-3 sm:grid-cols-3">
          <label>
            <span className={lbl}>Waste / material type</span>
            <input className={`${inp} mt-1`} value={wasteType} onChange={(e) => setWasteType(e.target.value)} placeholder="Contaminated residual waste" />
          </label>
          <label>
            <span className={lbl}>Quantity (kg)</span>
            <input type="number" min="0" step="0.1" className={`${inp} mt-1`} value={qty} onChange={(e) => setQty(e.target.value)} />
          </label>
          <label>
            <span className={lbl}>Preferred provider (optional)</span>
            <input className={`${inp} mt-1`} value={provider} onChange={(e) => setProvider(e.target.value)} placeholder="Municipal corporation / authorised handler" />
          </label>
          <label className="sm:col-span-2">
            <span className={lbl}>Address</span>
            <input className={`${inp} mt-1`} value={address} onChange={(e) => setAddress(e.target.value)} />
          </label>
          <label>
            <span className={lbl}>City</span>
            <input className={`${inp} mt-1`} value={city} onChange={(e) => setCity(e.target.value)} />
          </label>
          <label>
            <span className={lbl}>Zone (optional)</span>
            <input className={`${inp} mt-1`} value={zone} onChange={(e) => setZone(e.target.value)} />
          </label>
          <label>
            <span className={lbl}>External ticket ID (optional)</span>
            <input className={`${inp} mt-1`} value={ticketId} onChange={(e) => setTicketId(e.target.value)} placeholder="If you already have a provider ticket" />
          </label>
        </div>
        <button type="submit" disabled={busy} className={`${btnPrimary} mt-3`}>
          {busy ? <Loader2 className="mr-1 inline h-3 w-3 animate-spin" /> : <Plus className="mr-1 inline h-3 w-3" />}
          Create municipal referral
        </button>
      </form>

      <div className="mt-4 space-y-3">
        {loading && (
          <p className="flex items-center gap-2 text-xs text-white/60">
            <Loader2 className="h-4 w-4 animate-spin text-[#1db947]" /> Loading referrals…
          </p>
        )}
        {!loading && rows.length === 0 && (
          <p className="text-xs text-white/50">No municipal referrals yet.</p>
        )}
        {rows.map((row) => {
          const d = drafts[row.id];
          const editable = isAdmin && row.status !== 'closed';
          return (
            <div key={row.id} className="rounded-xl border border-white/10 bg-black/30 p-4 text-xs">
              <div className="flex flex-wrap items-start justify-between gap-2">
                <div>
                  <p className="font-mono text-[11px] font-extrabold text-[#f7c552]">{row.referralCode}</p>
                  <p className="mt-1 font-extrabold text-white">
                    {row.wasteType} · {row.quantityKg} kg
                  </p>
                  <p className="mt-0.5 flex items-center gap-1 text-white/55">
                    <MapPin className="h-3 w-3" /> {row.address}, {row.city}
                    {row.zone ? ` · ${row.zone}` : ''}
                  </p>
                  <p className="mt-0.5 text-white/45">
                    Mode: {row.integrationMode.replace(/_/g, ' ')}
                    {row.assignedProvider ? ` · Provider: ${row.assignedProvider}` : ''}
                    {row.externalTicketId ? ` · Ticket: ${row.externalTicketId}` : ''}
                    {row.closureEvidence ? ` · Closure evidence: ${row.closureEvidence}` : ''}
                    {row.statusNotes ? ` · ${row.statusNotes}` : ''}
                  </p>
                </div>
                <span className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${tone(row.status)}`}>
                  {row.status.replace(/_/g, ' ')}
                </span>
              </div>
              {row.evidence.length > 0 && (
                <p className="mt-2 text-[10px] text-white/45">
                  Evidence records: {row.evidence.length}
                </p>
              )}
              {editable && (
                <div className="mt-3 border-t border-white/10 pt-3">
                  <div className="grid gap-2 sm:grid-cols-3">
                    <label>
                      <span className={lbl}>Status</span>
                      <select
                        className={`${inp} mt-1`}
                        value={d?.status ?? row.status}
                        onChange={(e) => patch(row.id, row, { status: e.target.value })}
                      >
                        {REFERRAL_STATUSES.map((s) => (
                          <option key={s} value={s}>
                            {s.replace(/_/g, ' ')}
                          </option>
                        ))}
                      </select>
                    </label>
                    <label>
                      <span className={lbl}>Assigned provider</span>
                      <input
                        className={`${inp} mt-1`}
                        value={d?.assignedProvider ?? row.assignedProvider ?? ''}
                        onChange={(e) => patch(row.id, row, { assignedProvider: e.target.value })}
                      />
                    </label>
                    <label>
                      <span className={lbl}>External ticket ID</span>
                      <input
                        className={`${inp} mt-1`}
                        value={d?.externalTicketId ?? row.externalTicketId ?? ''}
                        onChange={(e) => patch(row.id, row, { externalTicketId: e.target.value })}
                      />
                    </label>
                    <label className="sm:col-span-2">
                      <span className={lbl}>Status notes</span>
                      <input
                        className={`${inp} mt-1`}
                        value={d?.statusNotes ?? row.statusNotes ?? ''}
                        onChange={(e) => patch(row.id, row, { statusNotes: e.target.value })}
                      />
                    </label>
                    <label>
                      <span className={lbl}>Closure evidence (required to close)</span>
                      <input
                        className={`${inp} mt-1`}
                        value={d?.closureEvidence ?? row.closureEvidence ?? ''}
                        onChange={(e) => patch(row.id, row, { closureEvidence: e.target.value })}
                        placeholder="Receipt / collection slip / provider confirmation"
                      />
                    </label>
                  </div>
                  <div className="mt-2 flex flex-wrap gap-2">
                    <button type="button" className={btnPrimary} disabled={busy} onClick={() => void updateStatus(row)}>
                      Save status
                    </button>
                    <button type="button" className={btnGhost} disabled={busy} onClick={() => void addEvidence(row)}>
                      Add evidence only
                    </button>
                    <span className="text-[10px] text-white/45">
                      Closing notifies the reporter; status changes never mark completed without provider
                      confirmation/evidence.
                    </span>
                  </div>
                </div>
              )}
              {!isAdmin && row.status !== 'closed' && (
                <p className="mt-2 text-[10px] text-white/40">
                  Tracked by admin; you will be notified as the referral progresses.
                </p>
              )}
            </div>
          );
        })}
      </div>
    </div>
  );
};

/* =====================================================================
 * Pooled orders & shortfall reopening
 * ===================================================================== */
export const PooledOrdersPanel: React.FC<{ currentUserId?: number; onChanged?: () => void | Promise<void> }> = ({
  currentUserId,
  onChanged,
}) => {
  const [rows, setRows] = useState<PooledOrderDto[]>([]);
  const [loading, setLoading] = useState(true);
  const [busy, setBusy] = useState<number | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [notice, setNotice] = useState<string | null>(null);

  const load = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      setRows(await reloopApi.getPooledOrders());
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not load pooled orders.');
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    void load();
  }, [load]);

  const reopen = async (row: PooledOrderDto) => {
    setBusy(row.id);
    setError(null);
    setNotice(null);
    try {
      const res = await reloopApi.reopenPooledShortfall(row.id, {});
      setNotice(
        `Shortfall reopened in requirement #${res.reopenedRequirement?.id ?? '—'} for ${row.totalShortfallKg} kg.`,
      );
      await load();
      await onChanged?.();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not reopen shortfall.');
    } finally {
      setBusy(null);
    }
  };

  return (
    <div className={card}>
      <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
        <Package className="h-4 w-4 text-emerald-300" /> Pooled Orders
      </h2>
      <p className="mt-1 text-[11px] text-white/50">
        Approved pooled orders reserve producer stock atomically and track each supplier contribution
        independently. Any shortfall stays pending until the buyer explicitly approves reopening it —
        approved order quantities and terms are never changed automatically.
      </p>
      <Err msg={error} />
      {notice && (
        <p className="mt-2 rounded-lg border border-emerald-400/30 bg-emerald-500/10 px-3 py-1.5 text-[11px] font-semibold text-emerald-200">
          {notice}
        </p>
      )}
      {loading ? (
        <p className="mt-3 flex items-center gap-2 text-xs text-white/60">
          <Loader2 className="h-4 w-4 animate-spin text-[#1db947]" /> Loading pooled orders…
        </p>
      ) : rows.length === 0 ? (
        <p className="mt-3 text-xs text-white/50">No pooled orders approved yet.</p>
      ) : (
        <div className="mt-4 space-y-3">
          {rows.map((row) => {
            const isBuyer = currentUserId == null || row.buyerId === currentUserId;
            return (
              <div key={row.id} className="rounded-xl border border-white/10 bg-black/30 p-4 text-xs">
                <div className="flex flex-wrap items-start justify-between gap-2">
                  <div>
                    <p className="font-mono text-[11px] font-extrabold text-[#f7c552]">
                      {row.orderGroupCode}
                    </p>
                    <p className="mt-1 font-extrabold text-white">
                      {row.totalApprovedKg} kg approved · shortfall {row.totalShortfallKg} kg
                    </p>
                    <p className="mt-0.5 text-white/50">
                      Requirement #{row.requirementId} · {row.suppliers.length} supplier contribution(s)
                      {row.notes ? ` · ${row.notes}` : ''}
                    </p>
                  </div>
                  <span className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${tone(row.status)}`}>
                    {row.status.replace(/_/g, ' ')}
                  </span>
                </div>
                <ul className="mt-2 space-y-1 border-t border-white/10 pt-2">
                  {row.suppliers.map((s, idx) => (
                    <li key={idx} className="text-[11px] text-white/65">
                      <span className="font-bold text-white">{String(s.supplierName ?? 'Supplier')}</span>{' '}
                      · {String(s.listingTitle ?? '')} · {String(s.allocatedKg ?? '')} kg · ₹
                      {String(s.estimatedCost ?? '')} · order {String(s.orderCode ?? '')} ·{' '}
                      {String(s.status ?? '')}
                    </li>
                  ))}
                </ul>
                {row.totalShortfallKg > 0 && !row.buyerApprovedReopen && isBuyer && (
                  <div className="mt-3 flex flex-wrap items-center gap-2 border-t border-white/10 pt-3">
                    <button
                      type="button"
                      className={btnWarn}
                      disabled={busy === row.id}
                      onClick={() => void reopen(row)}
                    >
                      {busy === row.id ? (
                        <Loader2 className="mr-1 inline h-3 w-3 animate-spin" />
                      ) : (
                        <RefreshCw className="mr-1 inline h-3 w-3" />
                      )}
                      Approve reopening remaining requirement
                    </button>
                    <span className="text-[10px] text-white/45">
                      Creates a new open requirement for the shortfall; existing orders stay unchanged.
                    </span>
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
 * Admin workflow monitoring dashboard
 * ===================================================================== */
export const AdminWorkflowPanel: React.FC<{ onChanged?: () => void | Promise<void> }> = ({ onChanged }) => {
  const [data, setData] = useState<AdminWorkflowOverviewDto | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [notice, setNotice] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [roleStatus, setRoleStatus] = useState('');
  const [inspectionStatus, setInspectionStatus] = useState('');
  const [referralStatus, setReferralStatus] = useState('');
  const [disputeDraft, setDisputeDraft] = useState<Record<number, { status: string; notes: string }>>({});

  const load = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      const res = await reloopApi.getAdminWorkflow({
        roleStatus: roleStatus || undefined,
        inspectionStatus: inspectionStatus || undefined,
        referralStatus: referralStatus || undefined,
      });
      setData(res);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not load admin workflow overview.');
    } finally {
      setLoading(false);
    }
  }, [roleStatus, inspectionStatus, referralStatus]);

  useEffect(() => {
    void load();
  }, [load]);

  const resolveDispute = async (d: Record<string, any>) => {
    const draft = disputeDraft[Number(d.id)] ?? { status: 'resolved', notes: '' };
    if (!draft.notes.trim()) {
      setError('Resolution notes are required.');
      return;
    }
    setBusy(true);
    setError(null);
    setNotice(null);
    try {
      await reloopApi.resolveDispute(Number(d.id), {
        status: draft.status,
        resolutionNotes: draft.notes,
      });
      setNotice(`Dispute ${String(d.disputeCode ?? d.id)} updated to ${draft.status}.`);
      await load();
      await onChanged?.();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not resolve dispute.');
    } finally {
      setBusy(false);
    }
  };

  const summary = data?.summary ?? {};
  const summaryCards: Array<{ key: string; label: string }> = [
    { key: 'roleApplications', label: 'Role applications' },
    { key: 'pendingRoleApplications', label: 'Pending roles' },
    { key: 'verifiedUsers', label: 'Verified users' },
    { key: 'pendingInspections', label: 'Pending inspections' },
    { key: 'openDisputes', label: 'Open disputes' },
    { key: 'openReferrals', label: 'Open referrals' },
    { key: 'pooledOrders', label: 'Pooled orders' },
    { key: 'materialMatches', label: 'Material matches' },
    { key: 'buyerRequirements', label: 'Buyer requirements' },
    { key: 'collectionAssignments', label: 'Collector assignments' },
    { key: 'evidenceEvents', label: 'Evidence events' },
  ];

  return (
    <div className={card}>
      <div className="flex flex-wrap items-start justify-between gap-2">
        <div>
          <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
            <History className="h-4 w-4 text-violet-300" /> Operations & Evidence Ledger
          </h2>
          <p className="mt-1 text-[11px] text-white/50">
            Role/verification filters, inspections, disputes, municipal referrals, pooled orders,
            matches, assignments and the activity/evidence history.
          </p>
        </div>
        <button type="button" className={btnGhost} disabled={loading} onClick={() => void load()}>
          {loading ? <Loader2 className="mr-1 inline h-3 w-3 animate-spin" /> : <RefreshCw className="mr-1 inline h-3 w-3" />}
          Refresh
        </button>
      </div>
      <Err msg={error} />
      {notice && (
        <p className="mt-2 rounded-lg border border-emerald-400/30 bg-emerald-500/10 px-3 py-1.5 text-[11px] font-semibold text-emerald-200">
          {notice}
        </p>
      )}

      <div className="mt-3 flex flex-wrap gap-2">
        <select className={`${inp} max-w-[180px]`} value={roleStatus} onChange={(e) => setRoleStatus(e.target.value)}>
          <option value="">All role statuses</option>
          {['pending', 'approved', 'rejected', 'suspended'].map((s) => (
            <option key={s} value={s}>{s}</option>
          ))}
        </select>
        <select className={`${inp} max-w-[180px]`} value={inspectionStatus} onChange={(e) => setInspectionStatus(e.target.value)}>
          <option value="">All inspection statuses</option>
          {['pending', 'hold', 'pass', 'reject'].map((s) => (
            <option key={s} value={s}>{s}</option>
          ))}
        </select>
        <select className={`${inp} max-w-[200px]`} value={referralStatus} onChange={(e) => setReferralStatus(e.target.value)}>
          <option value="">All referral statuses</option>
          {REFERRAL_STATUSES.map((s) => (
            <option key={s} value={s}>{s.replace(/_/g, ' ')}</option>
          ))}
        </select>
      </div>

      {data && (
        <>
          <div className="mt-4 grid gap-2 sm:grid-cols-3 lg:grid-cols-4">
            {summaryCards.map((c) => (
              <div key={c.key} className="rounded-xl border border-white/10 bg-black/30 p-3">
                <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">{c.label}</p>
                <p className="mt-1 text-xl font-extrabold text-white">{summary[c.key] ?? 0}</p>
              </div>
            ))}
          </div>

          <div className="mt-5 grid gap-4 lg:grid-cols-2">
            <div className="rounded-xl border border-white/10 bg-black/30 p-4">
              <p className="text-[11px] font-extrabold text-white">Disputes ({data.disputes.length})</p>
              {data.disputes.length === 0 && <p className="mt-2 text-[11px] text-white/45">No disputes.</p>}
              <div className="mt-2 space-y-2">
                {data.disputes.map((d) => {
                  const id = Number(d.id);
                  const draft = disputeDraft[id] ?? { status: 'resolved', notes: '' };
                  const open = !['resolved', 'rejected', 'closed'].includes(String(d.status));
                  return (
                    <div key={id} className="rounded-lg border border-white/10 bg-white/[0.03] p-3 text-[11px]">
                      <div className="flex flex-wrap items-center justify-between gap-2">
                        <p className="font-bold text-white">
                          {String(d.disputeCode ?? `#${id}`)} · {String(d.reason ?? '')}
                        </p>
                        <span className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${tone(String(d.status ?? 'open'))}`}>
                          {String(d.status ?? 'open')}
                        </span>
                      </div>
                      <p className="mt-1 text-white/55">{String(d.description ?? '')}</p>
                      {Array.isArray(d.evidences) && d.evidences.length > 0 && (
                        <p className="mt-1 text-[10px] text-white/40">
                          Evidence items: {d.evidences.length}
                        </p>
                      )}
                      {open && (
                        <div className="mt-2 flex flex-wrap items-end gap-2">
                          <select
                            className={`${inp} max-w-[130px]`}
                            value={draft.status}
                            onChange={(e) =>
                              setDisputeDraft((prev) => ({ ...prev, [id]: { ...draft, status: e.target.value } }))
                            }
                          >
                            {['under_review', 'resolved', 'rejected'].map((s) => (
                              <option key={s} value={s}>{s.replace('_', ' ')}</option>
                            ))}
                          </select>
                          <input
                            className={`${inp} min-w-[140px] flex-1`}
                            value={draft.notes}
                            onChange={(e) =>
                              setDisputeDraft((prev) => ({ ...prev, [id]: { ...draft, notes: e.target.value } }))
                            }
                            placeholder="Resolution notes / evidence summary"
                          />
                          <button type="button" className={btnPrimary} disabled={busy} onClick={() => void resolveDispute(d)}>
                            Resolve
                          </button>
                        </div>
                      )}
                    </div>
                  );
                })}
              </div>
            </div>

            <div className="rounded-xl border border-white/10 bg-black/30 p-4">
              <p className="text-[11px] font-extrabold text-white">
                Pooled orders ({data.pooledOrders.length}) & matches ({data.materialMatches.length})
              </p>
              <div className="mt-2 max-h-64 space-y-2 overflow-y-auto">
                {data.pooledOrders.map((p) => (
                  <div key={p.id} className="rounded-lg border border-white/10 bg-white/[0.03] p-2.5 text-[11px]">
                    <p className="font-mono font-bold text-[#f7c552]">{p.orderGroupCode}</p>
                    <p className="text-white/65">
                      Req #{p.requirementId} · approved {p.totalApprovedKg} kg · shortfall {p.totalShortfallKg} kg ·{' '}
                      {p.status.replace(/_/g, ' ')}
                    </p>
                  </div>
                ))}
                {data.pooledOrders.length === 0 && (
                  <p className="text-[11px] text-white/45">No pooled orders yet.</p>
                )}
                {data.materialMatches.slice(0, 12).map((m) => (
                  <div key={String(m.id)} className="rounded-lg border border-white/10 bg-white/[0.03] p-2.5 text-[11px]">
                    <p className="text-white/70">
                      Match req #{String(m.requirementId)} ↔ listing #{String(m.listingId)} · {String(m.allocatedKg)} kg ·
                      score {String(m.score)} · {String(m.status)}
                    </p>
                  </div>
                ))}
              </div>
            </div>
          </div>

          <div className="mt-4 grid gap-4 lg:grid-cols-2">
            <div className="rounded-xl border border-white/10 bg-black/30 p-4">
              <p className="text-[11px] font-extrabold text-white">Activity & evidence ledger</p>
              <ul className="mt-2 max-h-72 space-y-2 overflow-y-auto">
                {data.evidenceEvents.slice(0, 40).map((ev) => (
                  <li key={ev.id} className="border-l-2 border-emerald-400/40 pl-2 text-[11px]">
                    <p className="font-bold text-white">
                      {ev.eventType.replace(/_/g, ' ')}
                      {ev.referenceCode ? (
                        <span className="ml-1.5 font-mono text-[10px] text-[#f7c552]">{ev.referenceCode}</span>
                      ) : null}
                    </p>
                    <p className="text-white/60">{ev.description}</p>
                    <p className="text-[10px] text-white/35">
                      {new Date(ev.createdAt).toLocaleString()} · {ev.entityType}
                      {ev.entityId != null ? ` #${ev.entityId}` : ''}
                    </p>
                  </li>
                ))}
                {data.evidenceEvents.length === 0 && (
                  <p className="text-[11px] text-white/45">No evidence events recorded yet.</p>
                )}
              </ul>
            </div>

            <div className="rounded-xl border border-white/10 bg-black/30 p-4">
              <p className="text-[11px] font-extrabold text-white">
                Collection assignments ({data.collectionAssignments.length}) · Requirements (
                {data.buyerRequirements.length})
              </p>
              <div className="mt-2 max-h-72 space-y-1.5 overflow-y-auto text-[11px]">
                {data.collectionAssignments.slice(0, 20).map((a) => (
                  <p key={String(a.id)} className="text-white/65">
                    Pickup #{String(a.collectionRequestId)} ← {String(a.collectorName ?? `collector #${String(a.collectorId)}`)} ·{' '}
                    {String(a.status ?? 'assigned')}
                  </p>
                ))}
                {data.buyerRequirements.slice(0, 20).map((r) => (
                  <p key={String(r.id)} className="text-white/65">
                    Req #{String(r.id)} · {String(r.title)} · {String(r.quantityKg)} {String(r.unit ?? 'kg')} ·{' '}
                    {String(r.status)}
                  </p>
                ))}
              </div>
            </div>
          </div>

          <div className="mt-4">
            <InspectionPanel isAdmin onChanged={load} />
          </div>
          <div className="mt-4">
            <MunicipalReferralsPanel isAdmin onChanged={load} compact />
          </div>
        </>
      )}
    </div>
  );
};
