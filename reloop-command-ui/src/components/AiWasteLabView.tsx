import React, { useCallback, useEffect, useState } from 'react';
import {
  Brain,
  CheckCircle2,
  Eye,
  History,
  Loader2,
  RefreshCw,
  ShieldAlert,
  ShieldCheck,
  Sparkles,
  Upload,
} from 'lucide-react';
import {
  reloopApi,
  type AiAnalysisRecordDto,
  type AiCalibrationDto,
  type AiRecommendationDto,
} from '../services/api';
import { photo as stripAndHashPhoto } from '../pilot/photo';
import { ExplainableAiPanel } from './ExplainableAiPanel';
import { useUiPreferences } from '../i18n';
import type { AppTab } from '../types';

interface AiWasteLabViewProps {
  onNavigate: (tab: AppTab) => void;
}

const PRESETS = [
  { label: 'Clean HDPE #2', text: 'Clean washed HDPE #2 plastic flakes, translucent white, dry baled lot', qty: 240, grade: 'Sorted' },
  { label: 'Mixed Wet + Dry', text: 'Office kitchen bag with food vegetable peels, plastic water bottles, and wet cardboard', qty: 45, grade: 'Grade B' },
  { label: 'Li-Ion Battery', text: 'Swollen lithium ion UPS battery pack with damaged outer casing', qty: 6, grade: 'Grade B' },
  { label: 'E-Waste Monitor', text: 'Cracked 24-inch LCD computer monitor and loose circuit boards', qty: 18, grade: 'Grade B' },
  { label: 'Corrugated Cartons', text: 'Dry flattened corrugated cardboard shipping cartons, tape removed', qty: 160, grade: 'Baled' },
  { label: 'Aluminium Offcuts', text: 'Uncoated 6063 aluminium window extrusion offcuts, clean metal scrap', qty: 190, grade: 'Grade A' },
];

const BIN_GUIDE = [
  { color: 'Blue Bin', title: 'Dry Recyclables', items: 'Clean paper, cartons, HDPE/PET plastics, metals, clear glass', accent: 'border-sky-400/35 bg-sky-500/10 text-sky-300' },
  { color: 'Green Bin', title: 'Wet / Biodegradable', items: 'Uncooked vegetable peels, coffee grounds, food & garden waste', accent: 'border-emerald-400/35 bg-emerald-500/10 text-emerald-300' },
  { color: 'Specialist Bin', title: 'Controlled / E-Waste', items: 'Batteries, electronics, solvents, biomedical, asbestos — Form 1 only', accent: 'border-amber-400/40 bg-amber-500/10 text-amber-300' },
  { color: 'Black Bin', title: 'Residual / Quarantine', items: 'Multi-layer pouches, contaminated pulp, mixed unsegregated piles', accent: 'border-slate-400/35 bg-slate-500/15 text-slate-200' },
];

export const AiWasteLabView: React.FC<AiWasteLabViewProps> = ({ onNavigate }) => {
  const { lang, t } = useUiPreferences();
  const [text, setText] = useState('');
  const [qtyKg, setQtyKg] = useState(120);
  const [grade, setGrade] = useState<'Grade A' | 'Grade B' | 'Baled' | 'Sorted'>('Sorted');
  const [photoPreview, setPhotoPreview] = useState<string | null>(null);
  const [photoDigest, setPhotoDigest] = useState<string | null>(null);
  const [dupPhoto, setDupPhoto] = useState(false);
  const [photoErr, setPhotoErr] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [activeResult, setActiveResult] = useState<AiRecommendationDto | null>(null);
  const [referralCode, setReferralCode] = useState<string | null>(null);

  const [history, setHistory] = useState<AiAnalysisRecordDto[]>([]);
  const [cal, setCal] = useState<AiCalibrationDto | null>(null);
  const [domainFilter, setDomainFilter] = useState('all');

  const refreshData = useCallback(async () => {
    try {
      const [h, c] = await Promise.all([
        reloopApi.getAiAnalyses({ domain: domainFilter, limit: 25 }),
        reloopApi.getAiCalibration(),
      ]);
      setHistory(h);
      setCal(c);
    } catch {
      // ignore transient errors
    }
  }, [domainFilter]);

  useEffect(() => {
    void refreshData();
  }, [refreshData]);

  const handlePhoto = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;
    setPhotoErr(null);
    setDupPhoto(false);
    try {
      const { url, digest } = await stripAndHashPhoto(file);
      setPhotoPreview(url);
      setPhotoDigest(digest);
      const chk = await reloopApi.checkPhotoDigest(digest, file.name);
      setDupPhoto(chk.duplicate);
    } catch (err) {
      setPhotoErr(err instanceof Error ? err.message : 'Invalid photo upload');
    }
  };

  const runAnalysis = async (e?: React.FormEvent) => {
    if (e) e.preventDefault();
    if (!text.trim() && !photoPreview) return;
    setBusy(true);
    setReferralCode(null);
    try {
      const res = await reloopApi.classifyMaterial({
        title: text.trim() || 'Uploaded waste photo',
        description: text.trim(),
        photo: photoPreview || undefined,
        imageDigest: photoDigest || undefined,
        quantityKg: qtyKg,
        grade,
        domain: 'segregation',
        language: lang,
      });
      setActiveResult(res);
      await refreshData();
    } finally {
      setBusy(false);
    }
  };

  const inspectHistoryRow = (row: AiAnalysisRecordDto) => {
    setActiveResult({
      analysisId: row.id,
      analysisCode: row.analysisCode,
      categorySlug: row.categorySlug,
      confidence: row.confidence,
      confidenceBand: row.confidenceBand,
      primaryPath: row.policyStatus,
      policyStatus: row.policyStatus,
      rationale: row.xai?.summary || row.inputText,
      suggestedName: row.primaryLabel,
      estimatedCo2SavedPerKg: 0,
      co2SavedKg: row.co2SavedKg,
      provider: row.provider,
      model: row.model,
      safetyOverride: row.safetyOverride,
      hasImage: row.hasImage,
      segregation: row.segregation,
      xai: row.xai,
      priceEstimate: row.priceEstimate,
      createdAt: row.createdAt,
    });
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const createReferral = async () => {
    if (!activeResult) return;
    const ref = await reloopApi.createMunicipalReferral({
      materialSlug: activeResult.categorySlug,
      wasteType: activeResult.suggestedName || text || activeResult.categorySlug,
      quantityKg: qtyKg,
      address: 'Hyderabad Drop Point',
      city: 'Hyderabad',
      statusNotes: `Routed from AI Waste Lab (${activeResult.analysisCode || 'manual'})`,
    });
    setReferralCode(ref.referralCode);
  };

  return (
    <div className="mx-auto max-w-7xl space-y-6 px-4 py-8 sm:px-6 lg:px-8">
      {/* Header */}
      <div className="flex flex-wrap items-end justify-between gap-4">
        <div>
          <span className="inline-flex items-center gap-1.5 rounded-full bg-violet-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-violet-300 uppercase">
            <Brain className="h-3.5 w-3.5" /> {t('Multimodal Waste Recognition · Segregation · Explainable AI')}
          </span>
          <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
            {t('AI Waste Lab & XAI Audit Studio')}
          </h1>
          <p className="mt-1 max-w-3xl text-sm text-white/65">
            {t('Upload a waste photo (EXIF-stripped with SHA-256 provenance) or describe mixed items for Gemini 3.5 Flash-Lite vision recognition, bin-color segregation, hard safety overrides, and full explainable reasoning saved to PostgreSQL.')}
          </p>
        </div>
        {cal && (
          <div className="rounded-xl border border-emerald-400/30 bg-emerald-500/10 px-3.5 py-2 text-xs">
            <p className="font-bold text-emerald-300">
              ● {cal.hasGeminiConfigured ? t('Gemini 3.5 Flash-Lite Ready') : t('Deterministic Fallback Only')}
            </p>
            <p className="text-[11px] text-white/65">
              {cal.total} persisted analyses · {cal.geminiCount} Gemini · {cal.safetyOverrides} safety overrides
            </p>
          </div>
        )}
      </div>

      {/* Input Studio */}
      <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 shadow-xl">
        <div className="flex flex-wrap gap-1.5">
          {PRESETS.map((p) => (
            <button
              key={p.label}
              type="button"
              onClick={() => {
                setText(p.text);
                setQtyKg(p.qty);
                setGrade(p.grade as typeof grade);
              }}
              className="rounded-full border border-white/12 bg-white/5 px-3 py-1 text-[11px] font-bold text-white/80 hover:border-violet-400/50 hover:bg-violet-500/15 hover:text-white cursor-pointer"
            >
              {t(p.label)}
            </button>
          ))}
        </div>

        <form onSubmit={runAnalysis} className="mt-4 grid gap-4 lg:grid-cols-[1.4fr_1fr]">
          <div className="space-y-3">
            <div>
              <label className="mb-1 block text-[11px] font-bold tracking-wider text-white/55 uppercase">
                {t('Describe item, batch, or mixed pile')}
              </label>
              <textarea
                rows={3}
                value={text}
                onChange={(e) => setText(e.target.value)}
                placeholder="e.g. Clean HDPE #2 milk jugs mixed with one cardboard carton and oily wrapper…"
                className="w-full resize-none rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white placeholder-white/35 outline-none focus:border-violet-400"
              />
            </div>

            <div className="grid grid-cols-2 gap-3 sm:grid-cols-3">
              <label className="text-xs">
                <span className="text-[10px] font-bold text-white/50 uppercase">{t('Quantity (kg)')}</span>
                <input
                  type="number"
                  min={1}
                  value={qtyKg}
                  onChange={(e) => setQtyKg(Math.max(1, Number(e.target.value) || 1))}
                  className="mt-1 w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-sm text-white"
                />
              </label>
              <label className="text-xs">
                <span className="text-[10px] font-bold text-white/50 uppercase">{t('Grade')}</span>
                <select
                  value={grade}
                  onChange={(e) => setGrade(e.target.value as typeof grade)}
                  className="mt-1 w-full rounded-xl border border-white/15 bg-[#0b1214] px-3 py-2 text-sm text-white"
                >
                  <option>Grade A</option>
                  <option>Grade B</option>
                  <option>Baled</option>
                  <option>Sorted</option>
                </select>
              </label>
              <div className="col-span-2 flex items-end sm:col-span-1">
                <button
                  type="submit"
                  disabled={busy || (!text.trim() && !photoPreview)}
                  className="inline-flex w-full items-center justify-center gap-2 rounded-xl bg-[#1db947] px-4 py-2.5 text-sm font-extrabold text-white transition hover:brightness-110 disabled:opacity-50 cursor-pointer"
                >
                  {busy ? <Loader2 className="h-4 w-4 animate-spin" /> : <Sparkles className="h-4 w-4" />}
                  {busy ? t('Analyzing…') : t('Analyze with AI')}
                </button>
              </div>
            </div>
          </div>

          <div className="flex flex-col justify-center rounded-xl border border-dashed border-white/20 bg-black/30 p-4 text-xs">
            <label className="flex cursor-pointer flex-col items-center justify-center gap-2 text-center text-white/75 hover:text-emerald-300">
              <Upload className="h-6 w-6" />
              <span className="font-bold">{t('Upload Waste Photo for Vision Recognition')}</span>
              <span className="text-[11px] text-white/45">{t('JPEG / PNG / WebP ≤ 5 MB · EXIF stripped · SHA-256 verified')}</span>
              <input type="file" accept="image/jpeg,image/png,image/webp" onChange={handlePhoto} className="hidden" />
            </label>
            {photoErr && <p className="mt-2 text-center text-amber-300">{photoErr}</p>}
            {photoPreview && (
              <div className="mt-3 flex items-center gap-3 rounded-lg border border-white/10 bg-black/40 p-2.5">
                <img src={photoPreview} alt="Waste upload" className="h-16 w-16 rounded-lg object-cover" />
                <div className="min-w-0 flex-1 text-[11px]">
                  <p className="font-bold text-emerald-300">EXIF Stripped · Ready for Vision</p>
                  <p className="truncate font-mono text-white/50">{photoDigest}</p>
                  {dupPhoto ? (
                    <p className="mt-1 inline-flex items-center gap-1 rounded-full bg-amber-500/20 px-2 py-0.5 font-bold text-amber-300">
                      <ShieldAlert className="h-3 w-3" /> Duplicate photo digest
                    </p>
                  ) : (
                    <p className="mt-1 inline-flex items-center gap-1 rounded-full bg-emerald-500/15 px-2 py-0.5 font-bold text-emerald-300">
                      <ShieldCheck className="h-3 w-3" /> Unique SHA-256
                    </p>
                  )}
                  <button type="button" onClick={() => { setPhotoPreview(null); setPhotoDigest(null); }} className="ml-2 text-white/50 underline cursor-pointer">
                    Clear
                  </button>
                </div>
              </div>
            )}
          </div>
        </form>
      </section>

      {/* Active Result with Full Segregation + XAI Panel */}
      {activeResult && (
        <div className="space-y-2">
          <ExplainableAiPanel
            result={activeResult}
            qtyKg={qtyKg}
            onFeedbackSaved={() => void refreshData()}
            onCreateReferral={() => void createReferral()}
            onOpenListing={() => onNavigate('marketplace')}
          />
          {referralCode && (
            <p className="flex items-center gap-2 rounded-xl border border-emerald-400/30 bg-emerald-500/10 px-4 py-2 text-xs font-bold text-emerald-200">
              <CheckCircle2 className="h-4 w-4" /> Specialist municipal referral {referralCode} logged (public listing blocked).
            </p>
          )}
        </div>
      )}

      {/* Bin Color Quick Segregation Reference */}
      <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
        {BIN_GUIDE.map((b) => (
          <div key={b.color} className={`rounded-2xl border p-4 text-xs ${b.accent}`}>
            <p className="text-[10px] font-extrabold tracking-wider uppercase">{t(b.color)}</p>
            <p className="mt-0.5 text-sm font-extrabold text-white">{t(b.title)}</p>
            <p className="mt-1 text-[11px] text-white/70">{t(b.items)}</p>
          </div>
        ))}
      </div>

      {/* Live PostgreSQL AI Calibration Metrics */}
      {cal && (
        <section className="grid gap-4 lg:grid-cols-[1.2fr_1fr]">
          <div className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-5 text-xs">
            <h2 className="flex items-center gap-2 text-base font-extrabold text-white">
              <Brain className="h-4 w-4 text-violet-300" /> {t('Live AI Calibration & Oversight (PostgreSQL)')}
            </h2>
            <div className="mt-3 grid grid-cols-2 gap-2.5 sm:grid-cols-4">
              {[
                [t('Total Scans'), cal.total],
                [t('Gemini Calls'), cal.geminiCount],
                [t('Avg Conf.'), `${Math.round(cal.avgConfidence * 100)}%`],
                [t('Human Agree'), cal.agreementRate != null ? `${Math.round(cal.agreementRate * 100)}%` : '—'],
                [t('Vision Scans'), cal.imageCount],
                [t('Specialist Flags'), cal.specialistCount],
                [t('Overrides'), cal.overriddenCount],
                [t('Abstention'), `${Math.round(cal.abstentionRate * 100)}%`],
              ].map(([k, v]) => (
                <div key={String(k)} className="rounded-xl border border-white/10 bg-black/30 p-3">
                  <p className="text-[10px] text-white/45 uppercase">{k}</p>
                  <p className="mt-0.5 text-lg font-extrabold text-white">{v}</p>
                </div>
              ))}
            </div>
          </div>

          <div className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-5 text-xs">
            <h2 className="text-base font-extrabold text-white">{t('Confidence Histogram (Real DB Runs)')}</h2>
            <div className="mt-4 space-y-2.5">
              {cal.confidenceBins.map((b) => {
                const pct = cal.total ? Math.round((b.count / cal.total) * 100) : 0;
                return (
                  <div key={b.label} className="space-y-1">
                    <div className="flex justify-between font-semibold text-white/80">
                      <span>{b.label}</span>
                      <span className="font-mono">{b.count} ({pct}%)</span>
                    </div>
                    <div className="h-2 w-full overflow-hidden rounded-full bg-white/10">
                      <div className="h-full rounded-full bg-violet-400" style={{ width: `${pct}%` }} />
                    </div>
                  </div>
                );
              })}
            </div>
          </div>
        </section>
      )}

      {/* Persisted AI Analysis Audit Log */}
      <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 text-xs">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
            <History className="h-5 w-5 text-emerald-300" /> {t('Persisted AI Analysis Audit History')} ({history.length})
          </h2>
          <div className="flex flex-wrap items-center gap-2">
            <select
              value={domainFilter}
              onChange={(e) => setDomainFilter(e.target.value)}
              className="rounded-xl border border-white/15 bg-[#0b1214] px-3 py-1.5 text-white"
            >
              <option value="all">{t('All Domains')}</option>
              <option value="segregation">Waste Lab / Segregation</option>
              <option value="listing">Marketplace Listings</option>
              <option value="quality">Quality Assessment</option>
              <option value="cnd">C&amp;D Bulk</option>
              <option value="matching">Supplier Matching</option>
            </select>
            <button
              type="button"
              onClick={() => void refreshData()}
              className="inline-flex items-center gap-1 rounded-xl border border-white/15 bg-white/5 px-3 py-1.5 font-bold text-white hover:bg-white/10 cursor-pointer"
            >
              <RefreshCw className="h-3.5 w-3.5" /> {t('Refresh')}
            </button>
          </div>
        </div>

        <div className="mt-4 overflow-x-auto">
          <table className="w-full text-left">
            <thead className="border-b border-white/10 text-[10px] tracking-wider text-white/45 uppercase">
              <tr>
                <th className="py-2 pr-3">{t('Code')}</th>
                <th className="pr-3">{t('Domain')}</th>
                <th className="pr-3">{t('Label')}</th>
                <th className="pr-3">{t('Bin / Policy')}</th>
                <th className="pr-3">{t('Conf.')}</th>
                <th className="pr-3">{t('Feedback')}</th>
                <th className="text-right">{t('Action')}</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-white/[0.06]">
              {history.map((row) => (
                <tr key={row.id} className="hover:bg-white/[0.03]">
                  <td className="py-2.5 pr-3 font-mono text-[11px] text-white/75">{row.analysisCode}</td>
                  <td className="pr-3 capitalize text-white/70">{row.domain}</td>
                  <td className="pr-3 font-bold text-white">
                    <span className="inline-flex items-center gap-1.5">
                      {row.hasImage && <Eye className="h-3 w-3 text-sky-300" />}
                      {row.primaryLabel}
                    </span>
                  </td>
                  <td className="pr-3">
                    <span
                      className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${
                        row.policyStatus === 'Route to specialist'
                          ? 'bg-amber-500/20 text-amber-300'
                          : row.policyStatus === 'Hold'
                            ? 'bg-amber-500/20 text-amber-200'
                            : 'bg-emerald-500/15 text-emerald-300'
                      }`}
                    >
                      {row.segregation?.binColor ? `${row.segregation.binColor === 'Red' ? 'Specialist' : row.segregation.binColor} · ` : ''}{row.policyStatus}
                    </span>
                  </td>
                  <td className="pr-3 font-mono text-white/80">{Math.round(row.confidence * 100)}%</td>
                  <td className="pr-3 capitalize text-white/65">{row.humanFeedback || 'pending'}</td>
                  <td className="text-right">
                    <button
                      type="button"
                      onClick={() => inspectHistoryRow(row)}
                      className="rounded-lg border border-violet-400/35 bg-violet-500/15 px-2.5 py-1 text-[10px] font-bold text-violet-200 hover:bg-violet-500/25 cursor-pointer"
                    >
                      {t('Inspect XAI')}
                    </button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </section>
    </div>
  );
};
