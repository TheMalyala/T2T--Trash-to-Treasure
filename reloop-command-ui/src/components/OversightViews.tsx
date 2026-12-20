import React, { useEffect, useState } from 'react';
import {
  AlertCircle,
  BookOpen,
  Brain,
  ChartNoAxesCombined,
  CheckCircle2,
  ClipboardCheck,
  Download,
  FileText,
  Loader2,
  Scale,
  ShieldAlert,
  ShieldCheck,
  Sparkles,
  TriangleAlert,
  Upload,
} from 'lucide-react';
import {
  reloopApi,
  type AiCalibrationDto,
  type AiOpsBriefingDto,
  type AiRecommendationDto,
  type EvidenceEventDto,
} from '../services/api';
import { ExplainableAiPanel } from './ExplainableAiPanel';
import { useUiPreferences } from '../i18n';
import { InspectionPanel, MunicipalReferralsPanel, AdminWorkflowPanel } from './WorkflowPanels';
import { gate } from '../pilot/policy';
import { entries, totals, verify } from '../pilot/finance';
import { rules, alarms } from '../pilot/alarms';
import { wilson } from '../pilot/wilson';
import { photo as stripAndHashPhoto } from '../pilot/photo';
import { formatBp, formatInr, formatKg } from '../pilot/format';
import { lines, freight } from '../pilot/seedPilot';
import type { PickupRequest } from '../types';

const csvSafe = (v: unknown) => {
  const s = String(v ?? '');
  const neutralized = /^[=+\-@\t\r]/.test(s) ? `'${s}` : s;
  return `"${neutralized.replace(/"/g, '""')}"`;
};

/* =====================================================================
 * 1. Quality Assessment & Disputes (Scale + Uncertainty + InspectionPanel)
 * ===================================================================== */
export const QualityAssessmentView: React.FC = () => {
  const { lang, t } = useUiPreferences();
  const [pickups, setPickups] = useState<PickupRequest[]>([]);
  const [grossKg, setGrossKg] = useState(242);
  const [tareKg, setTareKg] = useState(12);
  const [impurityBp, setImpurityBp] = useState(460);
  const [uncertaintyBp, setUncertaintyBp] = useState(70);
  const [digest, setDigest] = useState<string | null>(null);
  const [preview, setPreview] = useState<string | null>(null);
  const [photoErr, setPhotoErr] = useState<string | null>(null);
  const [qualityMat, setQualityMat] = useState('plastic waste');
  const [moisturePct, setMoisturePct] = useState(1.8);
  const [qualityNotes, setQualityNotes] = useState('');
  const [aiQuality, setAiQuality] = useState<AiRecommendationDto | null>(null);
  const [aiBusy, setAiBusy] = useState(false);

  const runAiQuality = async () => {
    setAiBusy(true);
    try {
      const res = await reloopApi.assessQualityAi({
        materialSlug: qualityMat,
        grossKg,
        tareKg,
        impurityBp,
        uncertaintyBp,
        moisturePct,
        notes: qualityNotes,
        photo: preview || undefined,
        imageDigest: digest || undefined,
        language: lang,
      });
      setAiQuality(res);
    } finally {
      setAiBusy(false);
    }
  };

  const load = async () => {
    setPickups(await reloopApi.getPickups());
  };

  useEffect(() => {
    void load();
  }, []);

  const netKg = Math.max(0, grossKg - tareKg);
  const gateDecision = gate(impurityBp, uncertaintyBp, 500);

  const onPhoto = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const f = e.target.files?.[0];
    if (!f) return;
    setPhotoErr(null);
    try {
      const res = await stripAndHashPhoto(f);
      setPreview(res.url);
      setDigest(res.digest);
    } catch (err) {
      setPhotoErr(err instanceof Error ? err.message : 'Invalid file');
    }
  };

  return (
    <div className="mx-auto max-w-7xl space-y-6 px-4 py-8 sm:px-6 lg:px-8">
      <div>
        <span className="inline-flex items-center gap-1.5 rounded-full bg-emerald-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-emerald-300 uppercase">
          <ClipboardCheck className="h-3.5 w-3.5" /> Quality Assessment &amp; Disputes
        </span>
        <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
          {t('Scale Tickets, Impurity Gate & Independent Review')}
        </h1>
      </div>

      {/* Live Scale & Uncertainty Band Evaluator */}
      <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 text-xs">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
            <Scale className="h-5 w-5 text-[#f7c552]" /> Impurity Uncertainty Interval Gate (Limit: 500 bp / 5.0%)
          </h2>
          <span
            className={`rounded-full px-3 py-1 text-xs font-extrabold ${
              gateDecision === 'Pass'
                ? 'bg-emerald-500/20 text-emerald-300'
                : gateDecision === 'Fail'
                  ? 'bg-amber-500/20 text-amber-300'
                  : 'bg-amber-500/20 text-amber-300'
            }`}
          >
            Gate Decision: {gateDecision.toUpperCase()}
          </span>
        </div>

        <div className="mt-4 grid gap-4 sm:grid-cols-2 lg:grid-cols-5">
          <label>
            <span className="text-[10px] font-bold text-white/50 uppercase">Gross (kg)</span>
            <input type="number" value={grossKg} onChange={(e) => setGrossKg(Number(e.target.value) || 0)} className="mt-1 w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white" />
          </label>
          <label>
            <span className="text-[10px] font-bold text-white/50 uppercase">Tare (kg)</span>
            <input type="number" value={tareKg} onChange={(e) => setTareKg(Number(e.target.value) || 0)} className="mt-1 w-full rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white" />
          </label>
          <div className="rounded-xl border border-emerald-400/25 bg-emerald-500/10 p-2.5">
            <span className="text-[10px] font-bold text-emerald-300 uppercase">Net Mass</span>
            <p className="mt-0.5 text-lg font-extrabold text-white">{netKg} kg</p>
          </div>
          <label>
            <span className="text-[10px] font-bold text-white/50 uppercase">Impurity (bp): {impurityBp}</span>
            <input type="range" min={100} max={800} value={impurityBp} onChange={(e) => setImpurityBp(Number(e.target.value))} className="mt-2 w-full accent-emerald-400" />
          </label>
          <label>
            <span className="text-[10px] font-bold text-white/50 uppercase">Uncertainty ± (bp): {uncertaintyBp}</span>
            <input type="range" min={0} max={150} value={uncertaintyBp} onChange={(e) => setUncertaintyBp(Number(e.target.value))} className="mt-2 w-full accent-amber-400" />
          </label>
        </div>

        <div className="mt-4 flex flex-wrap items-center gap-2">
          <button
            type="button"
            onClick={() => {
              setImpurityBp(410);
              setUncertaintyBp(50);
            }}
            className="rounded-lg bg-emerald-500/20 px-3 py-1.5 font-bold text-emerald-200 cursor-pointer"
          >
            Test 410 ± 50 bp (Pass)
          </button>
          <button
            type="button"
            onClick={() => {
              setImpurityBp(460);
              setUncertaintyBp(70);
            }}
            className="rounded-lg bg-amber-500/20 px-3 py-1.5 font-bold text-amber-200 cursor-pointer"
          >
            Test 460 ± 70 bp (Hold)
          </button>
          <button
            type="button"
            onClick={() => {
              setImpurityBp(610);
              setUncertaintyBp(40);
            }}
            className="rounded-lg bg-amber-500/20 px-3 py-1.5 font-bold text-amber-200 cursor-pointer"
          >
            Test 610 ± 40 bp (Fail)
          </button>
          <label className="ml-auto inline-flex cursor-pointer items-center gap-1.5 rounded-lg border border-white/15 bg-white/5 px-3 py-1.5 font-bold text-white/80 hover:bg-white/10">
            <Upload className="h-3.5 w-3.5" /> Attach Photo (EXIF-strip)
            <input type="file" accept="image/jpeg,image/png,image/webp" onChange={onPhoto} className="hidden" />
          </label>
        </div>

        <div className="mt-4 grid gap-3 sm:grid-cols-[180px_140px_1fr_auto]">
          <select
            value={qualityMat}
            onChange={(e) => setQualityMat(e.target.value)}
            className="rounded-xl border border-white/15 bg-[#0b1214] px-3 py-2 text-white"
          >
            <option value="plastic waste">plastic waste</option>
            <option value="carton waste">carton waste</option>
            <option value="paper waste">paper waste</option>
            <option value="metal scrap">metal scrap</option>
            <option value="glass waste">glass waste</option>
            <option value="organic waste">organic waste</option>
            <option value="e-waste">e-waste</option>
          </select>
          <input
            type="number"
            step="0.1"
            value={moisturePct}
            onChange={(e) => setMoisturePct(Number(e.target.value) || 0)}
            placeholder="Moisture %"
            className="rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white"
          />
          <input
            value={qualityNotes}
            onChange={(e) => setQualityNotes(e.target.value)}
            placeholder="Sample notes (e.g. visible film, wet edge, scale SC-07)…"
            className="rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white"
          />
          <button
            type="button"
            disabled={aiBusy}
            onClick={() => void runAiQuality()}
            className="inline-flex items-center justify-center gap-1.5 rounded-xl bg-violet-500 px-4 py-2 font-extrabold text-white hover:brightness-110 disabled:opacity-50 cursor-pointer"
          >
            {aiBusy ? <Loader2 className="h-4 w-4 animate-spin" /> : <Sparkles className="h-4 w-4" />}
            AI XAI Check
          </button>
        </div>

        {photoErr && <p className="mt-2 text-amber-300">{photoErr}</p>}
        {preview && (
          <div className="mt-3 flex items-center gap-3 rounded-xl border border-white/10 bg-black/30 p-3">
            <img src={preview} alt="Quality evidence" className="h-14 w-14 rounded-lg object-cover" />
            <p className="truncate font-mono text-[11px] text-white/70">SHA-256: {digest}</p>
          </div>
        )}
        {aiQuality && (
          <div className="mt-4">
            <ExplainableAiPanel result={aiQuality} qtyKg={netKg || 1} compact />
          </div>
        )}
      </section>

      {/* Full InspectionPanel from uploaded src.zip */}
      <InspectionPanel pickups={pickups} isAdmin onChanged={load} />
    </div>
  );
};

/* =====================================================================
 * 2. Evidence & Financial Ledger
 * ===================================================================== */
export const EvidenceLedgerView: React.FC = () => {
  const [events, setEvents] = useState<EvidenceEventDto[]>([]);
  const [q, setQ] = useState('');
  const journal = entries(lines);
  const status = verify(lines, [], journal);
  const t = totals(lines, freight);

  useEffect(() => {
    reloopApi.getEvidenceEvents().then(setEvents).catch(() => setEvents([]));
  }, []);

  const filtered = events.filter(
    (e) =>
      !q.trim() ||
      `${e.eventType} ${e.referenceCode ?? ''} ${e.description}`.toLowerCase().includes(q.toLowerCase()),
  );

  const downloadFile = (name: string, content: string, mime: string) => {
    const a = document.createElement('a');
    a.href = URL.createObjectURL(new Blob([content], { type: mime }));
    a.download = name;
    a.click();
    URL.revokeObjectURL(a.href);
  };

  const exportCsv = () => {
    const head = ['id', 'eventType', 'referenceCode', 'description', 'createdAt'].join(',');
    const rows = filtered.map((e) => [e.id, e.eventType, e.referenceCode ?? '', e.description, e.createdAt].map(csvSafe).join(','));
    downloadFile('t2t-evidence-ledger.csv', [head, ...rows].join('\n'), 'text/csv');
  };

  const exportJson = () => {
    downloadFile(
      't2t-audit-pack.json',
      JSON.stringify({ status, totals: t, journal, events: filtered }, null, 2),
      'application/json',
    );
  };

  return (
    <div className="mx-auto max-w-7xl space-y-6 px-4 py-8 sm:px-6 lg:px-8">
      <div className="flex flex-wrap items-end justify-between gap-4">
        <div>
          <span className="inline-flex items-center gap-1.5 rounded-full bg-emerald-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-emerald-300 uppercase">
            <FileText className="h-3.5 w-3.5" /> Evidence &amp; Financial Ledger
          </span>
          <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
            Immutable Postings &amp; Audit Exports
          </h1>
        </div>
        <div className="flex flex-wrap gap-2">
          <button type="button" onClick={exportCsv} className="inline-flex items-center gap-1.5 rounded-xl border border-white/15 bg-white/5 px-4 py-2 text-xs font-bold text-white hover:bg-white/10 cursor-pointer">
            <Download className="h-4 w-4" /> Export CSV (Safe)
          </button>
          <button type="button" onClick={exportJson} className="inline-flex items-center gap-1.5 rounded-xl bg-[#1db947] px-4 py-2 text-xs font-extrabold text-white hover:brightness-110 cursor-pointer">
            <Download className="h-4 w-4" /> Export Audit Pack · JSON
          </button>
        </div>
      </div>

      <div className="grid gap-4 sm:grid-cols-4">
        <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
          <p className="text-[10px] font-bold text-white/45 uppercase">Journal Check</p>
          <p className="mt-1 text-xl font-extrabold text-emerald-300">{status}</p>
        </div>
        <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
          <p className="text-[10px] font-bold text-white/45 uppercase">Accepted Mass</p>
          <p className="mt-1 text-xl font-extrabold text-white">{formatKg(t.accepted)}</p>
        </div>
        <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
          <p className="text-[10px] font-bold text-white/45 uppercase">Total Landed</p>
          <p className="mt-1 text-xl font-extrabold text-[#f7c552]">{formatInr(t.landed)}</p>
        </div>
        <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
          <p className="text-[10px] font-bold text-white/45 uppercase">Evidence Events</p>
          <p className="mt-1 text-xl font-extrabold text-white">{events.length}</p>
        </div>
      </div>

      <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 text-xs">
        <h2 className="text-lg font-extrabold text-white">Double-Entry Journal Postings</h2>
        <div className="mt-3 grid gap-2 sm:grid-cols-2">
          {journal.map((j, i) => (
            <div key={i} className="flex items-center justify-between rounded-xl border border-white/10 bg-black/30 px-3.5 py-2.5">
              <span className="text-white/80">
                <b>{j.from}</b> → <b>{j.to}</b>
              </span>
              <span className="font-mono font-extrabold text-emerald-300">
                {j.unit === 'g' ? formatKg(j.amount) : formatInr(j.amount)}
              </span>
            </div>
          ))}
        </div>
      </section>

      <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 text-xs">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <h2 className="text-lg font-extrabold text-white">Live Evidence Event Stream</h2>
          <input
            value={q}
            onChange={(e) => setQ(e.target.value)}
            placeholder="Filter by code, event or description…"
            className="rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white outline-none focus:border-emerald-400"
          />
        </div>
        <div className="mt-4 space-y-2">
          {filtered.map((ev) => (
            <div key={ev.id} className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-white/10 bg-black/30 p-3.5">
              <div>
                <p className="font-bold text-white">
                  <span className="mr-2 rounded bg-emerald-500/15 px-1.5 py-0.5 font-mono text-[10px] text-emerald-300">
                    {ev.eventType}
                  </span>
                  {ev.referenceCode && <span className="text-[#f7c552]">{ev.referenceCode} · </span>}
                  {ev.description}
                </p>
              </div>
              <span className="text-white/45">{new Date(ev.createdAt).toLocaleString()}</span>
            </div>
          ))}
        </div>
      </section>
    </div>
  );
};

/* =====================================================================
 * 3. Quality & Security Console (+ AdminWorkflowPanel)
 * ===================================================================== */
export const SecurityConsoleView: React.FC = () => {
  const [tab, setTab] = useState<'Alarms & Rules' | 'Live Nodes' | 'Workflow Monitor' | 'Standards'>('Alarms & Rules');
  const [cyberState, setCyberState] = useState<'NORMAL' | 'ELEVATED_WATCH' | 'FROZEN_PENDING_REVIEW'>('NORMAL');
  const [ruleAction, setRuleAction] = useState<Record<string, string>>({});
  const [metrics, setMetrics] = useState({ duplicatePhotos: 0, qrAnomalies: 0, openDisputes: 0, gpsAgeSec: 32, negativeStock: 0 });
  const triggered = alarms();

  useEffect(() => {
    reloopApi.getAlarmsState().then((st) => {
      if (st.cyberState === 'ELEVATED_WATCH' || st.cyberState === 'FROZEN_PENDING_REVIEW' || st.cyberState === 'NORMAL') {
        setCyberState(st.cyberState);
      }
      setRuleAction(st.decisions || {});
      setMetrics(st.metrics);
    }).catch(() => undefined);
  }, []);

  const updateCyberState = async (s: 'NORMAL' | 'ELEVATED_WATCH' | 'FROZEN_PENDING_REVIEW') => {
    setCyberState(s);
    await reloopApi.setSetting('cyber_state', s).catch(() => undefined);
  };

  const reviewRule = async (id: string, decision: string) => {
    setRuleAction((p) => ({ ...p, [id]: decision }));
    await reloopApi.decideAlarm(id, decision).catch(() => undefined);
  };

  const confirmed = Object.values(ruleAction).filter((v) => v === 'Confirm Anomaly').length;
  const overturned = Object.values(ruleAction).filter((v) => v === 'Overturn').length;

  return (
    <div className="mx-auto max-w-7xl space-y-6 px-4 py-8 sm:px-6 lg:px-8">
      <div className="flex flex-wrap items-end justify-between gap-4">
        <div>
          <span className="inline-flex items-center gap-1.5 rounded-full bg-violet-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-violet-300 uppercase">
            <ShieldCheck className="h-3.5 w-3.5" /> Quality &amp; Security Console
          </span>
          <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
            Watchdogs, Anomaly Rules &amp; Workflow Oversight
          </h1>
        </div>
        <div className="flex items-center gap-2 rounded-full border border-white/12 bg-black/40 p-1 text-[11px] font-extrabold">
          {(['NORMAL', 'ELEVATED_WATCH', 'FROZEN_PENDING_REVIEW'] as const).map((s) => (
            <button
              key={s}
              type="button"
              onClick={() => void updateCyberState(s)}
              className={`rounded-full px-3 py-1.5 cursor-pointer ${
                cyberState === s
                  ? s === 'FROZEN_PENDING_REVIEW'
                    ? 'bg-amber-500 text-white'
                    : s === 'ELEVATED_WATCH'
                      ? 'bg-amber-500 text-[#07110b]'
                      : 'bg-[#1db947] text-white'
                  : 'text-white/60 hover:text-white'
              }`}
            >
              {s.replace(/_/g, ' ')}
            </button>
          ))}
        </div>
      </div>

      <div className="flex flex-wrap gap-2">
        {(['Alarms & Rules', 'Live Nodes', 'Standards', 'Workflow Monitor'] as const).map((t) => (
          <button
            key={t}
            type="button"
            onClick={() => setTab(t)}
            className={`rounded-full px-4 py-2 text-xs font-extrabold cursor-pointer ${
              tab === t ? 'bg-[#1db947] text-white' : 'border border-white/12 bg-white/5 text-white/75'
            }`}
          >
            {t}
          </button>
        ))}
      </div>

      {tab === 'Alarms & Rules' && (
        <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 text-xs">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <h2 className="text-lg font-extrabold text-white">Seeded Anomaly Rules ({rules.length} active · {triggered.length} above limit)</h2>
            <span className="rounded-full bg-white/10 px-3 py-1 font-bold text-white/80">
              Confirmed: {confirmed} · Overturned: {overturned}
            </span>
          </div>
          <div className="mt-4 grid gap-3 sm:grid-cols-2">
            {rules.map(([id, detail, value, limit]) => {
              const hot = value > limit;
              return (
                <div key={id} className={`rounded-xl border p-4 ${hot ? 'border-amber-400/35 bg-amber-500/[0.06]' : 'border-white/10 bg-black/30'}`}>
                  <div className="flex items-center justify-between">
                    <span className="font-mono text-sm font-extrabold text-white">{id}</span>
                    <span className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${hot ? 'bg-amber-500/20 text-amber-200' : 'bg-emerald-500/20 text-emerald-300'}`}>
                      {value} / limit {limit}
                    </span>
                  </div>
                  <p className="mt-1 text-white/65">{detail}</p>
                  <div className="mt-3 flex flex-wrap gap-2">
                    <button type="button" onClick={() => void reviewRule(id, 'Confirm Anomaly')} className="rounded-lg bg-amber-500/20 px-2.5 py-1 font-bold text-amber-200 cursor-pointer">
                      Confirm Anomaly
                    </button>
                    <button type="button" onClick={() => void reviewRule(id, 'Overturn')} className="rounded-lg border border-white/15 bg-white/5 px-2.5 py-1 font-bold text-white/75 cursor-pointer">
                      Overturn
                    </button>
                    {ruleAction[id] && (
                      <span className="ml-auto self-center font-bold text-emerald-300">{ruleAction[id]}</span>
                    )}
                  </div>
                </div>
              );
            })}
          </div>
        </section>
      )}

      {tab === 'Live Nodes' && (
        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4 text-xs">
          {[
            { label: 'Negative Stock', val: String(metrics.negativeStock), ok: metrics.negativeStock === 0, note: 'Computed from t2t_app_listings' },
            { label: 'Duplicate SHA-256', val: String(metrics.duplicatePhotos), ok: metrics.duplicatePhotos === 0, note: 'From photo digest registry' },
            { label: 'QR Anomalies', val: String(metrics.qrAnomalies), ok: metrics.qrAnomalies === 0, note: 'Expired / replay-blocked logs' },
            { label: 'GPS Age (sec)', val: `${metrics.gpsAgeSec}s`, ok: metrics.gpsAgeSec <= 300, note: `Open disputes: ${metrics.openDisputes}` },
          ].map((w) => (
            <div key={w.label} className={`rounded-2xl border p-5 ${w.ok ? 'border-emerald-400/25 bg-emerald-500/[0.06]' : 'border-amber-400/30 bg-amber-500/[0.07]'}`}>
              <p className="text-[10px] font-bold text-white/50 uppercase">{w.label}</p>
              <p className="mt-1.5 text-3xl font-extrabold text-white">{w.val}</p>
              <p className="mt-1 text-white/60">{w.note}</p>
            </div>
          ))}
        </div>
      )}

      {tab === 'Standards' && (
        <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 text-xs space-y-2">
          <h2 className="text-lg font-extrabold text-white">Policy Gates &amp; Material Thresholds (HYD-1)</h2>
          {[
            ['HDPE-FLK-v1.2', 'Impurity ≤ 5.0% (500 bp)', 'Eligible to list / Hold on overlap'],
            ['BOARDS-v1.0', 'Road radius ≤ 10 km, dry intact', 'W3 (11.4 km) excluded EXCEEDS_RADIUS'],
            ['CND-v1.0', 'Inert purity ≥ 92%, soil/metal ≤ 5%', 'Hold above threshold'],
            ['RESTRICTED-v1.0', 'Battery, biomedical, e-waste, solvent', 'ROUTE_TO_SPECIALIST (no public trade)'],
          ].map(([spec, gateTxt, outcome]) => (
            <div key={spec} className="flex flex-wrap items-center justify-between rounded-xl border border-white/10 bg-black/30 p-3.5">
              <span className="font-mono font-extrabold text-[#f7c552]">{spec}</span>
              <span className="text-white/75">{gateTxt}</span>
              <span className="font-bold text-emerald-300">{outcome}</span>
            </div>
          ))}
        </section>
      )}

      {tab === 'Workflow Monitor' && <AdminWorkflowPanel />}
    </div>
  );
};

/* =====================================================================
 * 4. Stats & Ratings (Wilson bounds + AI calibration + Mass reconciliation)
 * ===================================================================== */
export const AnalyticsView: React.FC = () => {
  const { lang, t: tr } = useUiPreferences();
  const [summary, setSummary] = useState<{
    listings: { cnt: number; kg: number; co2: number };
    orders: { cnt: number; kg: number; val: number };
    transactions: { cnt: number; comp: number; rev: number };
    pickups: { cnt: number; comp: number };
    events: number;
    inspections: { cnt: number; pass: number; hold: number };
    referrals: number;
  } | null>(null);

  const [cal, setCal] = useState<AiCalibrationDto | null>(null);
  const [briefing, setBriefing] = useState<AiOpsBriefingDto | null>(null);
  const [briefBusy, setBriefBusy] = useState(false);

  useEffect(() => {
    reloopApi.getAnalyticsSummary().then(setSummary).catch(() => undefined);
    reloopApi.getAiCalibration().then(setCal).catch(() => undefined);
  }, []);

  const runBriefing = async () => {
    setBriefBusy(true);
    try {
      setBriefing(await reloopApi.getAiOpsBriefing(lang));
    } finally {
      setBriefBusy(false);
    }
  };

  const w50 = wilson(48, 50) ?? [0, 0];
  const w2 = wilson(2, 2) ?? [0, 0];
  const t = totals(lines, freight);

  return (
    <div className="mx-auto max-w-7xl space-y-6 px-4 py-8 sm:px-6 lg:px-8">
      <div>
        <span className="inline-flex items-center gap-1.5 rounded-full bg-emerald-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-emerald-300 uppercase">
          <ChartNoAxesCombined className="h-3.5 w-3.5" /> Stats, Ratings &amp; Calibration
        </span>
        <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
          {tr('Pilot Analytics & Mass Reconciliation')}
        </h1>
      </div>

      {summary && (
        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4 text-xs">
          {[
            ['Active Listings (DB)', summary.listings.cnt, `${Math.round(summary.listings.kg)} kg · ${Math.round(summary.listings.co2)} kg CO₂`],
            ['Orders & Revenue (DB)', `₹${Math.round(summary.transactions.rev).toLocaleString()}`, `${summary.orders.cnt} orders · ${summary.transactions.comp} completed`],
            ['Inspections (DB)', summary.inspections.cnt, `${summary.inspections.pass} pass · ${summary.inspections.hold} hold`],
            ['Logged Events (DB)', summary.events, `${summary.pickups.cnt} pickups · ${summary.referrals} referrals`],
          ].map(([k, v, h]) => (
            <div key={String(k)} className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
              <p className="text-[10px] font-bold text-white/45 uppercase">{k}</p>
              <p className="mt-1 text-2xl font-extrabold text-white">{v}</p>
              <p className="mt-0.5 text-white/55">{h}</p>
            </div>
          ))}
        </div>
      )}

      {/* Mass reconciliation bar */}
      <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 text-xs">
        <h2 className="text-lg font-extrabold text-white">Circularity &amp; Mass Reconciliation (500 kg HDPE Origin)</h2>
        <div className="mt-4 flex h-8 w-full overflow-hidden rounded-full border border-white/15">
          <div className="bg-[#1db947] flex items-center justify-center font-bold text-white" style={{ width: '81%' }}>
            405 kg Output
          </div>
          <div className="bg-[#f7c552] flex items-center justify-center font-bold text-[#07110b]" style={{ width: '9%' }}>
            45
          </div>
          <div className="bg-sky-400 flex items-center justify-center font-bold text-[#07110b]" style={{ width: '6%' }}>
            30
          </div>
          <div className="bg-amber-500 flex items-center justify-center font-bold text-white" style={{ width: '4%' }}>
            20
          </div>
        </div>
        <div className="mt-3 grid gap-3 sm:grid-cols-4">
          <p><b className="text-[#1db947]">405 kg</b> verified output ({formatBp(t.yieldBp)} yield of covered)</p>
          <p><b className="text-[#f7c552]">45 kg</b> logged residue</p>
          <p><b className="text-sky-300">30 kg</b> awaiting proof ({formatBp(t.coverage)} covered)</p>
          <p><b className="text-amber-400">20 kg</b> held / disputed (not restocked)</p>
        </div>
      </section>

      {/* Wilson Lower-Bound Ratings */}
      <div className="grid gap-6 lg:grid-cols-2">
        <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 text-xs space-y-3">
          <h2 className="text-lg font-extrabold text-white">Two-Sided Wilson Confidence Intervals (z = 1.96)</h2>
          {[
            { label: 'On-Time Delivery (48 / 50)', band: w50, color: 'bg-[#1db947]' },
            { label: 'New Supplier (2 / 2 — wider band)', band: w2, color: 'bg-[#f7c552]' },
          ].map((r) => (
            <div key={r.label} className="space-y-1">
              <div className="flex justify-between font-bold text-white">
                <span>{r.label}</span>
                <span className="text-emerald-300">
                  {formatBp(r.band[0])} – {formatBp(r.band[1])}
                </span>
              </div>
              <div className="relative h-3 rounded-full bg-white/10">
                <div
                  className={`absolute top-0 bottom-0 rounded-full ${r.color}`}
                  style={{ left: `${r.band[0] / 100}%`, width: `${Math.max(2, (r.band[1] - r.band[0]) / 100)}%` }}
                />
              </div>
            </div>
          ))}
          <p className="text-white/50">
            Zero-history participants display <b>Insufficient history</b>; open disputed orders are excluded from ranking.
          </p>
        </section>

        <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 text-xs">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
              <Brain className="h-5 w-5 text-violet-300" /> AI Calibration &amp; Oversight (Live DB)
            </h2>
            <button
              type="button"
              disabled={briefBusy}
              onClick={() => void runBriefing()}
              className="inline-flex items-center gap-1.5 rounded-xl bg-violet-500 px-3 py-1.5 text-[11px] font-extrabold text-white hover:brightness-110 disabled:opacity-50 cursor-pointer"
            >
              {briefBusy ? <Loader2 className="h-3.5 w-3.5 animate-spin" /> : <Sparkles className="h-3.5 w-3.5" />}
              Generate AI Briefing
            </button>
          </div>
          <div className="mt-3 grid grid-cols-3 gap-2">
            {[
              ['Total AI Scans', cal ? String(cal.total) : '—'],
              ['Gemini Calls', cal ? String(cal.geminiCount) : '—'],
              ['Avg Conf.', cal ? `${Math.round(cal.avgConfidence * 100)}%` : '—'],
              ['Human Agree', cal?.agreementRate != null ? `${Math.round(cal.agreementRate * 100)}%` : '—'],
              ['Abstention', cal ? `${Math.round(cal.abstentionRate * 100)}%` : '—'],
              ['Safety Overrides', cal ? String(cal.safetyOverrides) : '—'],
            ].map(([k, v]) => (
              <div key={k} className="rounded-xl border border-white/10 bg-black/30 p-3">
                <p className="text-[10px] text-white/45 uppercase">{k}</p>
                <p className="mt-0.5 text-lg font-extrabold text-white">{v}</p>
              </div>
            ))}
          </div>
          {cal && (
            <div className="mt-4 space-y-2">
              <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                Live Confidence Distribution
              </p>
              <div className="grid grid-cols-4 gap-2">
                {cal.confidenceBins.map((b) => {
                  const pct = cal.total ? Math.round((b.count / cal.total) * 100) : 0;
                  return (
                    <div key={b.label} className="rounded-lg border border-white/10 bg-black/30 p-2 text-center">
                      <div className="mx-auto flex h-12 w-full items-end justify-center rounded bg-white/[0.04] p-1">
                        <div className="w-full rounded-sm bg-violet-400" style={{ height: `${Math.max(6, pct)}%` }} />
                      </div>
                      <p className="mt-1 text-[10px] text-white/60">{b.label}</p>
                      <p className="font-mono text-[10px] font-bold text-white">{b.count}</p>
                    </div>
                  );
                })}
              </div>
            </div>
          )}
        </section>
      </div>

      {briefing && (
        <section className="rounded-2xl border border-violet-400/30 bg-violet-500/[0.07] p-6 text-xs space-y-3">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <div>
              <p className="text-[10px] font-extrabold tracking-wider text-violet-300 uppercase">
                {briefing.provider} · Risk Score {briefing.riskScore}/100 ({briefing.riskLevel.toUpperCase()})
              </p>
              <h3 className="mt-0.5 text-base font-extrabold text-white">{briefing.headline}</h3>
            </div>
            <span className="font-mono text-[10px] text-white/50">
              {new Date(briefing.generatedAt).toLocaleString()}
            </span>
          </div>
          <div className="grid gap-2.5 md:grid-cols-3">
            {briefing.findings.map((f, i) => (
              <div key={i} className="rounded-xl border border-white/10 bg-black/30 p-3">
                <span className={`rounded-full px-2 py-0.5 text-[9px] font-extrabold uppercase ${f.severity === 'critical' ? 'bg-amber-500/20 text-amber-300' : f.severity === 'warn' ? 'bg-amber-500/20 text-amber-200' : 'bg-sky-500/15 text-sky-300'}`}>
                  {f.severity}
                </span>
                <p className="mt-1.5 font-extrabold text-white">{f.title}</p>
                <p className="mt-0.5 text-white/65">{f.evidence}</p>
                <p className="mt-1 text-emerald-300">→ {f.recommendation}</p>
              </div>
            ))}
          </div>
        </section>
      )}
    </div>
  );
};

/* =====================================================================
 * 5. Issues & Municipal Referrals + Policy Library
 * ===================================================================== */
export const CasesAndPolicyView: React.FC = () => {
  const { t } = useUiPreferences();
  return (
  <div className="mx-auto max-w-7xl space-y-6 px-4 py-8 sm:px-6 lg:px-8">
    <div>
      <span className="inline-flex items-center gap-1.5 rounded-full bg-amber-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-amber-300 uppercase">
        <TriangleAlert className="h-3.5 w-3.5" /> {t('Issues & Municipal')}
      </span>
      <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
        {t('Hazardous Referrals & Civic Ticket Tracking')}
      </h1>
    </div>
    <div className="rounded-2xl border border-amber-400/40 bg-amber-500/10 p-4 text-xs text-amber-200 flex items-center gap-3">
      <ShieldAlert className="h-5 w-5 shrink-0" />
      <span>
        <b>Specialist Only — No Public Trade:</b> Battery, biomedical, asbestos, and e-waste hazards stay REPORT_ONLY with ≤ 90-day tracking and require municipal clearance before closure.
      </span>
    </div>
    <MunicipalReferralsPanel isAdmin />
  </div>
  );
};

export const PolicyLibraryView: React.FC = () => {
  const [notes, setNotes] = useState<string[]>([]);
  const [draft, setDraft] = useState('');

  useEffect(() => {
    reloopApi
      .getPolicies()
      .then((rows) => setNotes(rows.map((r) => `${new Date(r.createdAt).toLocaleString()} · ${r.actor} · ${r.note}`)))
      .catch(() => undefined);
  }, []);

  const addRevision = async () => {
    if (!draft.trim()) return;
    const saved = await reloopApi.addPolicyRevision(draft.trim());
    setNotes((prev) => [`${new Date(saved.createdAt).toLocaleString()} · ${saved.actor} · ${saved.note}`, ...prev]);
    setDraft('');
  };

  return (
    <div className="mx-auto max-w-7xl space-y-6 px-4 py-8 sm:px-6 lg:px-8">
      <div>
        <span className="inline-flex items-center gap-1.5 rounded-full bg-amber-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-amber-300 uppercase">
          <BookOpen className="h-3.5 w-3.5" /> Policy &amp; Regulatory Library
        </span>
        <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
          Pilot Framework References (Verify Before Live Use)
        </h1>
      </div>

      <div className="grid gap-4 md:grid-cols-2 text-xs">
        {[
          ['SWM Rules 2026', 'Source separation, bulk-generator obligations, and verifiable dry/wet streams.'],
          ['HOWM / Hazardous & Biomedical', 'Restricted wastes route strictly to authorised handlers (Form 1 manifest).'],
          ['E-Waste & Battery Rules', 'Take-back through authorised recyclers only; blocked from general trade.'],
          ['DPDP Readiness', 'Thin-cell map suppression (<3 contributors), EXIF stripping, zero PII in demo.'],
        ].map(([title, body]) => (
          <div key={title} className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-5">
            <h2 className="text-base font-extrabold text-white">{title}</h2>
            <p className="mt-1 text-white/65">{body}</p>
            <p className="mt-2 inline-flex items-center gap-1 rounded-full bg-amber-500/15 px-2.5 py-0.5 text-[10px] font-bold text-amber-200">
              <AlertCircle className="h-3 w-3" /> Pilot reference — verify with counsel before live launch
            </p>
          </div>
        ))}
      </div>

      <section className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 text-xs space-y-3">
        <h2 className="text-lg font-extrabold text-white">Policy Revision Register</h2>
        <div className="flex flex-wrap gap-2">
          <input value={draft} onChange={(e) => setDraft(e.target.value)} placeholder="Log policy review note or approver…" className="flex-1 rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white" />
          <button type="button" onClick={() => void addRevision()} className="inline-flex items-center gap-1.5 rounded-xl bg-[#1db947] px-4 py-2 font-extrabold text-white cursor-pointer">
            <CheckCircle2 className="h-4 w-4" /> Record Revision
          </button>
        </div>
        <ul className="space-y-1.5">
          {notes.map((n, i) => (
            <li key={i} className="rounded-lg border border-white/10 bg-black/30 px-3 py-2 text-white/75">
              {n}
            </li>
          ))}
        </ul>
      </section>
    </div>
  );
};
