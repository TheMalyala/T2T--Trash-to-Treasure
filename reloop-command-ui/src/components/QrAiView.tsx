import React, { useEffect, useState } from 'react';
import QRCode from 'qrcode';
import {
  AlertCircle,
  CheckCircle2,
  Clock,
  GitBranch,
  History,
  Loader2,
  QrCode,
  RefreshCw,
  ScanLine,
  ShieldAlert,
  ShieldCheck,
  Sparkles,
  Upload,
} from 'lucide-react';
import { reloopApi, type AiPriceEstimateDto, type AiRecommendationDto } from '../services/api';
import { photo as stripAndHashPhoto } from '../pilot/photo';
import { policyFor } from '../materials';
import type { AppTab } from '../types';

interface QrAiViewProps {
  onNavigate: (tab: AppTab) => void;
}

export const QrAiView: React.FC<QrAiViewProps> = ({ onNavigate }) => {
  // === AI Waste Screening State ===
  const [itemText, setItemText] = useState('');
  const [grade, setGrade] = useState<'Grade A' | 'Grade B' | 'Baled' | 'Sorted'>('Sorted');
  const [qtyKg, setQtyKg] = useState(120);
  const [photoPreview, setPhotoPreview] = useState<string | null>(null);
  const [photoDigest, setPhotoDigest] = useState<string | null>(null);
  const [duplicatePhoto, setDuplicatePhoto] = useState(false);
  const [photoError, setPhotoError] = useState<string | null>(null);
  const [classifying, setClassifying] = useState(false);
  const [aiResult, setAiResult] = useState<(AiRecommendationDto & { policyStatus?: string }) | null>(null);
  const [priceResult, setPriceResult] = useState<AiPriceEstimateDto | null>(null);
  const [referralCreated, setReferralCreated] = useState<string | null>(null);

  // === Handover Single-Use QR State (persisted in PostgreSQL!) ===
  const [allocation, setAllocation] = useState('HYD-07 · BOARDS-v1.0');
  const [stop, setStop] = useState('W1 Balanagar → Begumpet (D1)');
  const [weightGrams, setWeightGrams] = useState(200000);
  const [challengeCode, setChallengeCode] = useState('');
  const [qrUrl, setQrUrl] = useState('');
  const [expiresAt, setExpiresAt] = useState(() => Date.now() + 120000);
  const [nowMs, setNowMs] = useState(() => Date.now());
  const [manualInput, setManualInput] = useState('');
  const [driverSigned, setDriverSigned] = useState(false);
  const [inspectorSigned, setInspectorSigned] = useState(false);
  const [qrMessage, setQrMessage] = useState<{ kind: 'ok' | 'err'; text: string } | null>(null);

  // === Batch QR Lifecycle State ===
  const [batchCategory, setBatchCategory] = useState('plastic waste');
  const [batchWeight, setBatchWeight] = useState(250);
  const [batchOrigin, setBatchOrigin] = useState('Sanath Nagar (H1)');
  const [batchDest, setBatchDest] = useState('Secunderabad Polymer Mill (D2)');
  const [generatedBatch, setGeneratedBatch] = useState<string | null>('T2T-HYD-08');
  const [batchHistory, setBatchHistory] = useState<Array<Record<string, any>>>([]);
  const [transferNote, setTransferNote] = useState('');
  const [splitKg, setSplitKg] = useState(50);
  const [batchBusy, setBatchBusy] = useState(false);
  const [batchToast, setBatchToast] = useState<string | null>(null);

  useEffect(() => {
    const id = window.setInterval(() => setNowMs(Date.now()), 1000);
    return () => window.clearInterval(id);
  }, []);

  useEffect(() => {
    const payload = JSON.stringify({
      allocation,
      stop,
      g: weightGrams,
      parties: ['Driver', 'Inspector'],
      code: challengeCode,
      exp: expiresAt,
    });
    QRCode.toDataURL(payload, { width: 220, margin: 2, color: { dark: '#07110b', light: '#ffffff' } })
      .then(setQrUrl)
      .catch(() => setQrUrl(''));
  }, [allocation, stop, weightGrams, challengeCode, expiresAt]);

  useEffect(() => {
    if (!generatedBatch) return;
    reloopApi
      .getTraceHistory(generatedBatch)
      .then(setBatchHistory)
      .catch(() => setBatchHistory([]));
  }, [generatedBatch]);

  const remainingSec = Math.max(0, Math.ceil((expiresAt - nowMs) / 1000));
  const expired = remainingSec === 0;

  const issueNewChallenge = async () => {
    try {
      const ch = await reloopApi.issueQrChallenge({ allocation, stop, weightGrams, ttlSeconds: 120 });
      setChallengeCode(ch.code);
      setExpiresAt(new Date(ch.expires_at).getTime());
      setDriverSigned(ch.driver_signed);
      setInspectorSigned(ch.inspector_signed);
      setManualInput('');
      setQrMessage({ kind: 'ok', text: `Issued challenge ${ch.code} and persisted to PostgreSQL.` });
    } catch (err) {
      setQrMessage({ kind: 'err', text: err instanceof Error ? err.message : 'Failed to issue challenge' });
    }
  };

  useEffect(() => {
    void issueNewChallenge();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  const handleSign = async (party: 'Driver' | 'Inspector') => {
    const entered = manualInput.trim().toUpperCase();
    if (!entered) {
      setQrMessage({ kind: 'err', text: 'Enter the 6-character challenge code from the QR.' });
      return;
    }
    try {
      const updated = await reloopApi.signQrChallenge(entered, party);
      setDriverSigned(updated.driver_signed);
      setInspectorSigned(updated.inspector_signed);
      setQrMessage({
        kind: 'ok',
        text: updated.consumed
          ? `Dual handover completed (${updated.code}). Saved to PostgreSQL & invalidated for reuse.`
          : `${party} signed challenge ${updated.code}. Awaiting counterparty signature.`,
      });
    } catch (err) {
      setQrMessage({ kind: 'err', text: err instanceof Error ? err.message : 'Signature rejected.' });
    }
  };

  const handleSimulateExpiry = async () => {
    if (!challengeCode) return;
    await reloopApi.expireQrChallenge(challengeCode).catch(() => undefined);
    setExpiresAt(Date.now() - 1000);
    setQrMessage({ kind: 'err', text: `Challenge ${challengeCode} expired and logged to PostgreSQL.` });
  };

  const handlePhotoUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;
    setPhotoError(null);
    setDuplicatePhoto(false);
    try {
      const { url, digest } = await stripAndHashPhoto(file);
      setPhotoPreview(url);
      setPhotoDigest(digest);
      const check = await reloopApi.checkPhotoDigest(digest, file.name);
      setDuplicatePhoto(check.duplicate);
    } catch (err) {
      setPhotoError(err instanceof Error ? err.message : 'Invalid photo');
    }
  };

  const handleClassify = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!itemText.trim() && !photoPreview) return;
    setClassifying(true);
    setReferralCreated(null);
    try {
      const rec = await reloopApi.classifyMaterial({
        title: itemText.trim() || 'Uploaded material sample',
        description: itemText.trim(),
        ...(photoPreview ? { photo: photoPreview } : {}),
      } as Parameters<typeof reloopApi.classifyMaterial>[0]);
      setAiResult(rec);
      const price = await reloopApi.estimatePrice({
        categorySlug: rec.categorySlug,
        quantityKg: qtyKg,
        grade,
      });
      setPriceResult(price);
    } finally {
      setClassifying(false);
    }
  };

  const handleCreateReferralFromAi = async () => {
    if (!aiResult) return;
    const ref = await reloopApi.createMunicipalReferral({
      materialSlug: aiResult.categorySlug,
      wasteType: aiResult.suggestedName || itemText || aiResult.categorySlug,
      quantityKg: qtyKg,
      address: 'Hyderabad Drop Point',
      city: 'Hyderabad',
      statusNotes: `Routed from QR & AI screening (${aiResult.rationale})`,
    });
    setReferralCreated(ref.referralCode);
  };

  const handleGenerateBatch = async () => {
    setBatchBusy(true);
    setBatchToast(null);
    try {
      const res = await reloopApi.generateBatchQr({
        categorySlug: batchCategory,
        weightKg: batchWeight,
        origin: batchOrigin,
        destination: batchDest,
      });
      setGeneratedBatch(res.trackingId);
      setBatchToast(`Issued batch QR ${res.trackingId} (${batchWeight} kg ${batchCategory}).`);
    } finally {
      setBatchBusy(false);
    }
  };

  const handleTransferBatch = async () => {
    if (!generatedBatch) return;
    setBatchBusy(true);
    try {
      await reloopApi.recordTraceTransfer({
        trackingId: generatedBatch,
        toUserId: 4,
        quantityKg: batchWeight,
        fromLocation: batchOrigin,
        toLocation: batchDest,
        notes: transferNote || 'Verified QR scan transfer',
      });
      setBatchHistory(await reloopApi.getTraceHistory(generatedBatch));
      setTransferNote('');
      setBatchToast(`Custody transfer logged on ${generatedBatch}.`);
    } finally {
      setBatchBusy(false);
    }
  };

  const handleSplitBatch = async () => {
    if (!generatedBatch) return;
    setBatchBusy(true);
    try {
      const res = await reloopApi.splitTraceBatch({
        parentBatchId: 302,
        splitWeightKg: splitKg,
        reason: 'Partial allocation / grade separation',
      });
      setBatchToast(`Child batch ${res.trackingId} created (${splitKg} kg split).`);
    } finally {
      setBatchBusy(false);
    }
  };

  const resultPolicy = aiResult ? policyFor(aiResult.suggestedName ?? '') : null;

  return (
    <div className="mx-auto max-w-7xl space-y-6 px-4 py-8 sm:px-6 lg:px-8">
      <div>
        <span className="inline-flex items-center gap-1.5 rounded-full bg-sky-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-sky-300 uppercase">
          <ScanLine className="h-3.5 w-3.5" /> QR &amp; AI Screening Workbench
        </span>
        <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
          QR Handovers &amp; AI Material Screening
        </h1>
        <p className="mt-1 max-w-3xl text-sm text-white/65">
          Classify waste with local policy guardrails (and optional Gemini via <code>/pilot-sort</code>), strip EXIF metadata with SHA-256 hashing, issue short-lived single-use handover QR codes, and manage batch custody transfers.
        </p>
      </div>

      {/* Top 2-column grid: AI Screening + Single-use Handover QR */}
      <div className="grid gap-6 lg:grid-cols-2">
        {/* AI Screening Card */}
        <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 shadow-xl">
          <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
            <Sparkles className="h-5 w-5 text-[#1db947]" /> AI Material Classifier &amp; Photo Screening
          </h2>
          <p className="mt-1 text-xs text-white/55">
            Photos are resized via canvas to strip EXIF metadata and hashed with SHA-256 to catch duplicate uploads. Leave out personal or clinical data.
          </p>

          <form onSubmit={handleClassify} className="mt-4 space-y-3">
            <div>
              <label className="mb-1 block text-[11px] font-bold tracking-wider text-white/55 uppercase">
                Describe material or item
              </label>
              <input
                value={itemText}
                onChange={(e) => setItemText(e.target.value)}
                placeholder="e.g. clean HDPE #2 flakes, lithium battery pack, cardboard boxes"
                className="w-full rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white placeholder-white/35 outline-none focus:border-emerald-400"
              />
            </div>

            <div className="grid grid-cols-2 gap-3">
              <div>
                <label className="mb-1 block text-[11px] font-bold tracking-wider text-white/55 uppercase">
                  Quantity (kg)
                </label>
                <input
                  type="number"
                  min={1}
                  value={qtyKg}
                  onChange={(e) => setQtyKg(Math.max(1, Number(e.target.value) || 1))}
                  className="w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-sm text-white outline-none focus:border-emerald-400"
                />
              </div>
              <div>
                <label className="mb-1 block text-[11px] font-bold tracking-wider text-white/55 uppercase">
                  Grade
                </label>
                <select
                  value={grade}
                  onChange={(e) => setGrade(e.target.value as typeof grade)}
                  className="w-full rounded-xl border border-white/15 bg-[#0b1214] px-3 py-2 text-sm text-white outline-none focus:border-emerald-400"
                >
                  <option>Grade A</option>
                  <option>Grade B</option>
                  <option>Baled</option>
                  <option>Sorted</option>
                </select>
              </div>
            </div>

            <div className="rounded-xl border border-dashed border-white/20 bg-black/30 p-3">
              <label className="flex cursor-pointer items-center justify-center gap-2 text-xs font-bold text-white/80 hover:text-emerald-300">
                <Upload className="h-4 w-4" />
                <span>Upload photo for EXIF-strip &amp; SHA-256 check (JPEG/PNG/WebP ≤ 5 MB)</span>
                <input type="file" accept="image/jpeg,image/png,image/webp" onChange={handlePhotoUpload} className="hidden" />
              </label>
              {photoError && (
                <p className="mt-2 text-xs font-semibold text-red-300">{photoError}</p>
              )}
              {photoPreview && (
                <div className="mt-3 flex items-start gap-3">
                  <img src={photoPreview} alt="Screened upload preview" className="h-20 w-20 rounded-lg border border-white/15 object-cover" />
                  <div className="min-w-0 flex-1 text-[11px]">
                    <p className="font-bold text-emerald-300">EXIF stripped · Canvas re-encoded</p>
                    <p className="mt-0.5 truncate font-mono text-white/55">SHA-256: {photoDigest}</p>
                    {duplicatePhoto ? (
                      <p className="mt-1 inline-flex items-center gap-1 rounded-full bg-red-500/20 px-2 py-0.5 font-bold text-red-300">
                        <ShieldAlert className="h-3 w-3" /> Duplicate SHA-256 detected
                      </p>
                    ) : (
                      <p className="mt-1 inline-flex items-center gap-1 rounded-full bg-emerald-500/15 px-2 py-0.5 font-bold text-emerald-300">
                        <ShieldCheck className="h-3 w-3" /> Unique image digest
                      </p>
                    )}
                  </div>
                </div>
              )}
            </div>

            <div className="flex flex-wrap gap-2">
              <button
                type="submit"
                disabled={classifying || (!itemText.trim() && !photoPreview)}
                className="inline-flex flex-1 items-center justify-center gap-2 rounded-xl bg-[#1db947] px-4 py-2.5 text-sm font-extrabold text-white transition hover:brightness-110 disabled:opacity-50 cursor-pointer"
              >
                {classifying ? <Loader2 className="h-4 w-4 animate-spin" /> : <Sparkles className="h-4 w-4" />}
                Run AI &amp; Policy Screen
              </button>
              <button
                type="button"
                onClick={() => setItemText('lithium battery pack')}
                className="rounded-xl border border-red-400/35 bg-red-500/10 px-3 py-2 text-xs font-bold text-red-200 hover:bg-red-500/20 cursor-pointer"
              >
                Test Hazard
              </button>
              <button
                type="button"
                onClick={() => setItemText('clean HDPE #2 flakes')}
                className="rounded-xl border border-emerald-400/35 bg-emerald-500/10 px-3 py-2 text-xs font-bold text-emerald-200 hover:bg-emerald-500/20 cursor-pointer"
              >
                Test HDPE
              </button>
            </div>
          </form>

          {aiResult && (
            <div className="mt-4 space-y-3 rounded-xl border border-white/12 bg-black/35 p-4 text-xs">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <div>
                  <span className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                    {aiResult.provider || 'Screening result'}
                  </span>
                  <h3 className="text-base font-extrabold text-white">
                    {aiResult.suggestedName || aiResult.categorySlug}
                  </h3>
                </div>
                <span
                  className={`rounded-full px-3 py-1 text-[11px] font-extrabold ${
                    resultPolicy === 'Route to specialist' || aiResult.primaryPath === 'Route to specialist'
                      ? 'bg-red-500/20 text-red-300'
                      : resultPolicy === 'Hold' || aiResult.primaryPath === 'Hold'
                        ? 'bg-amber-500/20 text-amber-300'
                        : 'bg-emerald-500/20 text-emerald-300'
                  }`}
                >
                  {aiResult.primaryPath}
                </span>
              </div>

              <p className="text-white/75">{aiResult.rationale}</p>

              <div className="grid grid-cols-3 gap-2">
                <div className="rounded-lg border border-white/10 bg-white/[0.03] p-2.5">
                  <p className="text-[10px] text-white/45 uppercase">Confidence</p>
                  <p className="mt-0.5 font-extrabold text-white">{Math.round(aiResult.confidence * 100)}%</p>
                </div>
                <div className="rounded-lg border border-white/10 bg-white/[0.03] p-2.5">
                  <p className="text-[10px] text-white/45 uppercase">CO₂ Saved</p>
                  <p className="mt-0.5 font-extrabold text-emerald-300">
                    {Math.round(aiResult.estimatedCo2SavedPerKg * qtyKg)} kg
                  </p>
                </div>
                <div className="rounded-lg border border-white/10 bg-white/[0.03] p-2.5">
                  <p className="text-[10px] text-white/45 uppercase">Est. Value</p>
                  <p className="mt-0.5 font-extrabold text-[#f7c552]">
                    {priceResult ? `₹${priceResult.estimatedTotalValue.toLocaleString()}` : '—'}
                  </p>
                </div>
              </div>

              <p className="text-[11px] text-white/50">
                Bounding region: Unavailable · Human authority required for final acceptance or hazardous routing.
              </p>

              {referralCreated ? (
                <p className="flex items-center gap-1.5 rounded-lg border border-emerald-400/30 bg-emerald-500/10 px-3 py-2 font-bold text-emerald-200">
                  <CheckCircle2 className="h-4 w-4" /> Specialist referral {referralCreated} created (zero public trade).
                </p>
              ) : (
                <div className="flex flex-wrap gap-2">
                  {aiResult.primaryPath === 'Route to specialist' ? (
                    <button
                      type="button"
                      onClick={() => void handleCreateReferralFromAi()}
                      className="rounded-lg bg-red-500/20 px-3 py-2 font-extrabold text-red-200 hover:bg-red-500/30 cursor-pointer"
                    >
                      Create Specialist Municipal Referral
                    </button>
                  ) : (
                    <button
                      type="button"
                      onClick={() => onNavigate('marketplace')}
                      className="rounded-lg bg-[#1db947] px-3 py-2 font-extrabold text-white hover:brightness-110 cursor-pointer"
                    >
                      Proceed to Buy / Sell Listing
                    </button>
                  )}
                  <button
                    type="button"
                    onClick={() => onNavigate('quality')}
                    className="rounded-lg border border-white/15 bg-white/5 px-3 py-2 font-bold text-white/80 hover:bg-white/10 cursor-pointer"
                  >
                    Open Quality Assessment
                  </button>
                </div>
              )}
            </div>
          )}
        </section>

        {/* Single-Use Handover QR Card */}
        <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 shadow-xl">
          <div className="flex flex-wrap items-start justify-between gap-3">
            <div>
              <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                <QrCode className="h-5 w-5 text-[#f7c552]" /> Single-Use Handover QR Challenge
              </h2>
              <p className="mt-1 text-xs text-white/55">
                Bound to allocation, stop, weight and dual parties. Expires after 120 seconds and blocks replay reuse.
              </p>
            </div>
            <span
              className={`inline-flex items-center gap-1 rounded-full px-3 py-1 font-mono text-xs font-extrabold ${
                expired ? 'bg-red-500/20 text-red-300' : 'bg-emerald-500/15 text-emerald-300'
              }`}
            >
              <Clock className="h-3.5 w-3.5" /> {expired ? 'EXPIRED' : `${remainingSec}s`}
            </span>
          </div>

          <div className="mt-4 grid gap-4 sm:grid-cols-[220px_1fr]">
            <div className="flex flex-col items-center justify-center rounded-2xl border border-white/10 bg-white p-3">
              {qrUrl ? (
                <img src={qrUrl} alt={`Handover QR code ${challengeCode}`} className="h-44 w-44" />
              ) : (
                <div className="flex h-44 w-44 items-center justify-center text-xs text-slate-600">Generating…</div>
              )}
              <span className="mt-1 font-mono text-sm font-black tracking-widest text-[#07110b]">
                {challengeCode}
              </span>
            </div>

            <div className="space-y-3 text-xs">
              <div>
                <label className="mb-1 block text-[10px] font-bold tracking-wider text-white/45 uppercase">Allocation</label>
                <input
                  value={allocation}
                  onChange={(e) => setAllocation(e.target.value)}
                  className="w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white outline-none focus:border-emerald-400"
                />
              </div>
              <div>
                <label className="mb-1 block text-[10px] font-bold tracking-wider text-white/45 uppercase">Route / Stop</label>
                <input
                  value={stop}
                  onChange={(e) => setStop(e.target.value)}
                  className="w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white outline-none focus:border-emerald-400"
                />
              </div>
              <div>
                <label className="mb-1 block text-[10px] font-bold tracking-wider text-white/45 uppercase">Bound mass (grams)</label>
                <input
                  type="number"
                  value={weightGrams}
                  onChange={(e) => setWeightGrams(Number(e.target.value) || 0)}
                  className="w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white outline-none focus:border-emerald-400"
                />
              </div>
              <div className="flex flex-wrap gap-2">
                <button
                  type="button"
                  onClick={issueNewChallenge}
                  className="inline-flex items-center gap-1.5 rounded-xl bg-white/10 px-3 py-2 font-bold text-white hover:bg-white/20 cursor-pointer"
                >
                  <RefreshCw className="h-3.5 w-3.5" /> Issue Fresh QR
                </button>
                <button
                  type="button"
                  onClick={() => void handleSimulateExpiry()}
                  className="rounded-xl border border-amber-400/35 bg-amber-500/10 px-3 py-2 font-bold text-amber-200 hover:bg-amber-500/20 cursor-pointer"
                >
                  Simulate Expiry
                </button>
              </div>
            </div>
          </div>

          <div className="mt-4 rounded-xl border border-white/10 bg-black/35 p-4 text-xs">
            <label className="mb-1 block text-[10px] font-bold tracking-wider text-white/45 uppercase">
              Manual challenge code (or scan fallback)
            </label>
            <div className="flex flex-wrap gap-2">
              <input
                value={manualInput}
                onChange={(e) => setManualInput(e.target.value.toUpperCase())}
                placeholder={`Enter ${challengeCode}`}
                className="flex-1 rounded-xl border border-white/15 bg-black/40 px-3 py-2 font-mono text-sm tracking-widest text-white outline-none focus:border-emerald-400"
              />
              <button
                type="button"
                onClick={() => setManualInput(challengeCode)}
                className="rounded-xl border border-white/15 bg-white/5 px-3 py-2 font-bold text-white/80 hover:bg-white/10 cursor-pointer"
              >
                Auto-fill
              </button>
            </div>

            <div className="mt-3 flex flex-wrap gap-2">
              <button
                type="button"
                onClick={() => handleSign('Driver')}
                className={`rounded-xl px-4 py-2 font-extrabold cursor-pointer ${
                  driverSigned ? 'bg-emerald-500/25 text-emerald-200' : 'bg-[#ff6a1a] text-white hover:brightness-110'
                }`}
              >
                {driverSigned ? '✓ Driver Signed' : 'Sign as Driver'}
              </button>
              <button
                type="button"
                onClick={() => handleSign('Inspector')}
                className={`rounded-xl px-4 py-2 font-extrabold cursor-pointer ${
                  inspectorSigned ? 'bg-emerald-500/25 text-emerald-200' : 'bg-[#1db947] text-white hover:brightness-110'
                }`}
              >
                {inspectorSigned ? '✓ Inspector Signed' : 'Sign as Inspector'}
              </button>
            </div>

            {qrMessage && (
              <p
                className={`mt-3 flex items-center gap-2 rounded-lg px-3 py-2 font-semibold ${
                  qrMessage.kind === 'ok'
                    ? 'border border-emerald-400/30 bg-emerald-500/10 text-emerald-200'
                    : 'border border-red-400/30 bg-red-500/10 text-red-200'
                }`}
              >
                {qrMessage.kind === 'ok' ? <CheckCircle2 className="h-4 w-4 shrink-0" /> : <AlertCircle className="h-4 w-4 shrink-0" />}
                {qrMessage.text}
              </p>
            )}
          </div>
        </section>
      </div>

      {/* Batch QR Create / Transfer / Split */}
      <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 shadow-xl">
        <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
          <GitBranch className="h-5 w-5 text-emerald-300" /> Batch QR Custody Lifecycle (Generate / Transfer / Split)
        </h2>
        <div className="mt-4 grid gap-4 md:grid-cols-4 text-xs">
          <input value={batchCategory} onChange={(e) => setBatchCategory(e.target.value)} placeholder="Category" className="rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white" />
          <input type="number" value={batchWeight} onChange={(e) => setBatchWeight(Number(e.target.value) || 0)} placeholder="Weight kg" className="rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white" />
          <input value={batchOrigin} onChange={(e) => setBatchOrigin(e.target.value)} placeholder="Origin" className="rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white" />
          <input value={batchDest} onChange={(e) => setBatchDest(e.target.value)} placeholder="Destination" className="rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white" />
        </div>
        <div className="mt-3 flex flex-wrap items-center gap-2 text-xs">
          <button type="button" disabled={batchBusy} onClick={() => void handleGenerateBatch()} className="rounded-xl bg-[#1db947] px-4 py-2 font-extrabold text-white hover:brightness-110 disabled:opacity-50 cursor-pointer">
            Generate Batch QR
          </button>
          <input value={transferNote} onChange={(e) => setTransferNote(e.target.value)} placeholder="Transfer note (optional)" className="rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white" />
          <button type="button" disabled={batchBusy || !generatedBatch} onClick={() => void handleTransferBatch()} className="rounded-xl border border-white/15 bg-white/5 px-4 py-2 font-bold text-white hover:bg-white/10 disabled:opacity-50 cursor-pointer">
            Record Transfer
          </button>
          <input type="number" value={splitKg} onChange={(e) => setSplitKg(Number(e.target.value) || 0)} className="w-24 rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white" />
          <button type="button" disabled={batchBusy || !generatedBatch} onClick={() => void handleSplitBatch()} className="rounded-xl border border-amber-400/35 bg-amber-500/10 px-4 py-2 font-bold text-amber-200 hover:bg-amber-500/20 disabled:opacity-50 cursor-pointer">
            Split Batch (kg)
          </button>
        </div>

        {batchToast && (
          <p className="mt-3 rounded-lg border border-emerald-400/30 bg-emerald-500/10 px-3 py-2 text-xs font-semibold text-emerald-200">
            {batchToast}
          </p>
        )}

        <div className="mt-4 rounded-xl border border-white/10 bg-black/30 p-4 text-xs">
          <p className="flex items-center gap-2 font-extrabold text-white">
            <History className="h-4 w-4 text-emerald-300" /> Chain-of-Custody History ({generatedBatch})
          </p>
          <ul className="mt-2 space-y-1.5">
            {batchHistory.length === 0 ? (
              <li className="text-white/50">No events recorded yet for this batch.</li>
            ) : (
              batchHistory.map((ev, i) => (
                <li key={i} className="flex flex-wrap justify-between gap-2 border-b border-white/[0.06] pb-1.5">
                  <span>
                    <b className="text-emerald-300">{String(ev.action)}</b> — {String(ev.note)}
                  </span>
                  <span className="text-white/45">{new Date(String(ev.at)).toLocaleString()}</span>
                </li>
              ))
            )}
          </ul>
        </div>
      </section>
    </div>
  );
};
