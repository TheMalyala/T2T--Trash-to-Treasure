import React, { useState } from 'react';
import {
  AlertTriangle,
  Brain,
  CheckCircle2,
  Eye,
  GitFork,
  HelpCircle,
  Info,
  ShieldAlert,
  ShieldCheck,
  Sparkles,
  ThumbsDown,
  ThumbsUp,
  TriangleAlert,
} from 'lucide-react';
import { reloopApi, type AiRecommendationDto } from '../services/api';
import { useUiPreferences } from '../i18n';

interface ExplainableAiPanelProps {
  result: AiRecommendationDto;
  qtyKg?: number;
  compact?: boolean;
  onFeedbackSaved?: (decision: 'confirmed' | 'overridden' | 'escalated', overrideLabel?: string) => void;
  onCreateReferral?: () => void;
  onOpenListing?: () => void;
}

const BIN_STYLE: Record<string, { bg: string; border: string; text: string; dot: string; label: string }> = {
  Blue: {
    bg: 'bg-sky-500/15',
    border: 'border-sky-400/40',
    text: 'text-sky-300',
    dot: 'bg-sky-400',
    label: 'BLUE BIN · DRY RECYCLABLE',
  },
  Green: {
    bg: 'bg-emerald-500/15',
    border: 'border-emerald-400/40',
    text: 'text-emerald-300',
    dot: 'bg-emerald-400',
    label: 'GREEN BIN · WET / ORGANIC',
  },
  Red: {
    bg: 'bg-amber-500/15',
    border: 'border-amber-400/45',
    text: 'text-amber-300',
    dot: 'bg-amber-500',
    label: 'SPECIALIST BIN · CONTROLLED / E-WASTE',
  },
  Black: {
    bg: 'bg-slate-500/20',
    border: 'border-slate-400/35',
    text: 'text-slate-200',
    dot: 'bg-slate-400',
    label: 'BLACK BIN · RESIDUAL / HOLD',
  },
};

const OVERRIDE_OPTIONS = [
  'paper waste',
  'carton waste',
  'plastic waste',
  'metal scrap',
  'glass waste',
  'organic waste',
  'e-waste',
  'residual waste',
];

export const ExplainableAiPanel: React.FC<ExplainableAiPanelProps> = ({
  result,
  qtyKg = 100,
  compact = false,
  onFeedbackSaved,
  onCreateReferral,
  onOpenListing,
}) => {
  const { t } = useUiPreferences();
  const [xaiTab, setXaiTab] = useState<'why' | 'alts' | 'counter'>('why');
  const [feedback, setFeedback] = useState<'confirmed' | 'overridden' | 'escalated' | null>(null);
  const [showOverride, setShowOverride] = useState(false);
  const [overrideLabel, setOverrideLabel] = useState(result.categorySlug || 'plastic waste');
  const [overrideNotes, setOverrideNotes] = useState('');
  const [savingFb, setSavingFb] = useState(false);

  const seg = result.segregation;
  const xai = result.xai;
  const binKey = seg?.binColor || 'Blue';
  const bin = BIN_STYLE[binKey] ?? BIN_STYLE.Blue;
  const policy = result.policyStatus || result.primaryPath || 'Eligible to list';
  const isSpecialist = policy === 'Route to specialist';
  const isHold = policy === 'Hold';
  const confPct = Math.round((result.confidence ?? 0) * 100);

  const submitFeedback = async (decision: 'confirmed' | 'overridden' | 'escalated') => {
    if (!result.analysisId) {
      setFeedback(decision);
      onFeedbackSaved?.(decision, decision === 'overridden' ? overrideLabel : undefined);
      return;
    }
    setSavingFb(true);
    try {
      await reloopApi.submitAiFeedback(result.analysisId, {
        decision,
        overrideLabel: decision === 'overridden' ? overrideLabel : undefined,
        notes: overrideNotes.trim() || undefined,
      });
      setFeedback(decision);
      setShowOverride(false);
      onFeedbackSaved?.(decision, decision === 'overridden' ? overrideLabel : undefined);
    } finally {
      setSavingFb(false);
    }
  };

  return (
    <div className="space-y-4 rounded-2xl border border-violet-400/25 bg-[#0b1216]/95 p-4 text-xs text-white shadow-xl sm:p-5">
      {/* Header Row */}
      <div className="flex flex-wrap items-start justify-between gap-3">
        <div className="min-w-0 flex-1">
          <div className="flex flex-wrap items-center gap-1.5">
            <span className="inline-flex items-center gap-1 rounded-full bg-violet-500/20 px-2.5 py-0.5 text-[10px] font-extrabold tracking-wider text-violet-200 uppercase">
              <Brain className="h-3 w-3" /> {result.provider || 'AI Engine'}
            </span>
            {result.hasImage && (
              <span className="inline-flex items-center gap-1 rounded-full bg-sky-500/15 px-2 py-0.5 text-[10px] font-bold text-sky-300">
                <Eye className="h-3 w-3" /> Vision Active
              </span>
            )}
            {result.safetyOverride && (
              <span className="inline-flex items-center gap-1 rounded-full bg-amber-500/20 px-2 py-0.5 text-[10px] font-extrabold text-amber-300">
                <ShieldAlert className="h-3 w-3" /> Safety Override
              </span>
            )}
            {result.analysisCode && (
              <span className="font-mono text-[10px] text-white/45">{result.analysisCode}</span>
            )}
          </div>
          <h3 className="mt-1.5 text-lg font-extrabold tracking-tight text-white">
            {result.suggestedName || result.categorySlug}
          </h3>
          <p className="mt-0.5 text-xs leading-relaxed text-white/75">{xai?.summary || result.rationale}</p>
        </div>

        <div className="flex flex-col items-end gap-1.5">
          <span
            className={`rounded-full px-3 py-1 text-[11px] font-extrabold ${
              isSpecialist
                ? 'bg-amber-500/20 text-amber-300 border border-amber-400/35'
                : isHold
                  ? 'bg-amber-500/20 text-amber-200 border border-amber-400/35'
                  : 'bg-emerald-500/20 text-emerald-300 border border-emerald-400/35'
            }`}
          >
            {policy}
          </span>
          <span className="text-[11px] font-bold text-white/60">
            Confidence: <b className="text-white">{confPct}%</b> ({result.confidenceBand || (confPct >= 82 ? 'high' : confPct >= 60 ? 'medium' : 'low')})
          </span>
        </div>
      </div>

      {/* Segregation Bin & Key KPIs */}
      <div className="grid gap-2.5 sm:grid-cols-2 lg:grid-cols-4">
        <div className={`rounded-xl border p-3 ${bin.bg} ${bin.border}`}>
          <p className="flex items-center gap-1.5 text-[10px] font-extrabold tracking-wider uppercase text-white/70">
            <span className={`h-2.5 w-2.5 rounded-full ${bin.dot}`} />
            {t('Segregation Bin')}
          </p>
          <p className={`mt-1 font-extrabold ${bin.text}`}>{seg?.binName || bin.label}</p>
          <p className="mt-0.5 font-mono text-[10px] text-white/60">{seg?.resinOrCode || result.categorySlug}</p>
        </div>
        <div className="rounded-xl border border-white/10 bg-black/30 p-3">
          <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">{t('Recyclability')}</p>
          <p className="mt-1 text-sm font-extrabold text-white">
            {seg?.recyclable === 'specialist'
              ? 'Authorised Only'
              : seg?.recyclable
                ? 'Recyclable / Reusable'
                : 'Residual / Review'}
          </p>
          <p className="mt-0.5 text-[10px] text-white/50">Category: {result.categorySlug}</p>
        </div>
        <div className="rounded-xl border border-white/10 bg-black/30 p-3">
          <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">{t('Est. CO₂ Saved')}</p>
          <p className="mt-1 text-sm font-extrabold text-emerald-300">
            {Math.round(result.co2SavedKg ?? (result.estimatedCo2SavedPerKg || 0) * qtyKg)} kg CO₂e
          </p>
          <p className="mt-0.5 text-[10px] text-white/50">Basis: {qtyKg} kg</p>
        </div>
        <div className="rounded-xl border border-white/10 bg-black/30 p-3">
          <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">{t('Est. Market Value')}</p>
          <p className="mt-1 text-sm font-extrabold text-[#f7c552]">
            {isSpecialist
              ? 'No public trade'
              : result.priceEstimate
                ? `₹${result.priceEstimate.estimatedTotalValue.toLocaleString()}`
                : '—'}
          </p>
          <p className="mt-0.5 text-[10px] text-white/50">
            {isSpecialist
              ? 'Specialist disposal'
              : result.priceEstimate
                ? `₹${result.priceEstimate.recommendedPricePerKg}/kg avg`
                : 'Reference corridor rate'}
          </p>
        </div>
      </div>

      {/* Multi-Item Segregation Breakdown */}
      {seg?.detectedItems && seg.detectedItems.length > 0 && (
        <div className="rounded-xl border border-white/10 bg-black/25 p-3.5">
          <p className="flex items-center gap-1.5 text-[11px] font-extrabold tracking-wider text-white/80 uppercase">
            <Sparkles className="h-3.5 w-3.5 text-emerald-300" /> {t('Detected Items & Segregation Stream')} ({seg.detectedItems.length})
          </p>
          <div className="mt-2.5 space-y-2">
            {seg.detectedItems.map((it, idx) => {
              const ib = BIN_STYLE[it.binColor] ?? BIN_STYLE.Blue;
              return (
                <div key={`${it.label}-${idx}`} className="space-y-1">
                  <div className="flex flex-wrap items-center justify-between gap-2">
                    <span className="font-bold text-white">
                      {it.label}{' '}
                      <span className="font-normal text-white/50">— {it.visualCue}</span>
                    </span>
                    <div className="flex items-center gap-1.5">
                      <span className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${ib.bg} ${ib.text}`}>
                        {it.binColor === 'Red' ? 'Specialist' : it.binColor} Bin · {it.action}
                      </span>
                      <span className="font-mono font-bold text-white/80">{it.sharePct}%</span>
                    </div>
                  </div>
                  <div className="h-1.5 w-full overflow-hidden rounded-full bg-white/10">
                    <div className={`h-full rounded-full ${ib.dot}`} style={{ width: `${Math.min(100, it.sharePct)}%` }} />
                  </div>
                </div>
              );
            })}
          </div>
        </div>
      )}

      {/* Preparation / Contamination / Safety */}
      {!compact && seg && (
        <div className="grid gap-3 md:grid-cols-3">
          <div className="rounded-xl border border-white/10 bg-black/25 p-3">
            <p className="text-[10px] font-extrabold tracking-wider text-emerald-300 uppercase">{t('Preparation Steps')}</p>
            <ul className="mt-1.5 space-y-1 text-[11px] text-white/75">
              {(seg.preparationSteps || []).map((s, i) => (
                <li key={i} className="flex items-start gap-1.5">
                  <CheckCircle2 className="mt-0.5 h-3 w-3 shrink-0 text-emerald-400" />
                  <span>{s}</span>
                </li>
              ))}
            </ul>
          </div>
          <div className="rounded-xl border border-white/10 bg-black/25 p-3">
            <p className="text-[10px] font-extrabold tracking-wider text-amber-300 uppercase">{t('Contamination Risks')}</p>
            <ul className="mt-1.5 space-y-1 text-[11px] text-white/75">
              {(seg.contaminationRisks || []).map((s, i) => (
                <li key={i} className="flex items-start gap-1.5">
                  <TriangleAlert className="mt-0.5 h-3 w-3 shrink-0 text-amber-400" />
                  <span>{s}</span>
                </li>
              ))}
            </ul>
          </div>
          <div className="rounded-xl border border-white/10 bg-black/25 p-3">
            <p className="text-[10px] font-extrabold tracking-wider text-amber-300 uppercase">{t('Safety & PPE Notes')}</p>
            <ul className="mt-1.5 space-y-1 text-[11px] text-white/75">
              {(seg.safetyWarnings || []).map((s, i) => (
                <li key={i} className="flex items-start gap-1.5">
                  <AlertTriangle className="mt-0.5 h-3 w-3 shrink-0 text-amber-400" />
                  <span>{s}</span>
                </li>
              ))}
            </ul>
          </div>
        </div>
      )}

      {/* Explainable AI (XAI) Section */}
      {xai && (
        <div className="rounded-xl border border-violet-400/25 bg-violet-500/[0.06] p-3.5">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <p className="flex items-center gap-1.5 text-[11px] font-extrabold tracking-wider text-violet-200 uppercase">
              <Brain className="h-3.5 w-3.5" /> {t('Explainable AI (XAI) Reasoning Trace')}
            </p>
            <div className="flex flex-wrap gap-1">
              {[
                { id: 'why', label: t('Why This Decision'), icon: Info },
                { id: 'alts', label: t('Alternatives & Uncertainty'), icon: HelpCircle },
                { id: 'counter', label: t('What Changes It'), icon: GitFork },
              ].map(({ id, label, icon: Icon }) => (
                <button
                  key={id}
                  type="button"
                  onClick={() => setXaiTab(id as typeof xaiTab)}
                  className={`inline-flex items-center gap-1 rounded-lg px-2.5 py-1 text-[10px] font-bold transition cursor-pointer ${
                    xaiTab === id
                      ? 'bg-violet-500/35 text-white border border-violet-300/40'
                      : 'bg-black/25 text-white/65 hover:text-white border border-white/10'
                  }`}
                >
                  <Icon className="h-3 w-3" /> {label}
                </button>
              ))}
            </div>
          </div>

          {xaiTab === 'why' && (
            <div className="mt-3 grid gap-3 lg:grid-cols-2">
              {/* Feature Attribution Bars */}
              <div className="space-y-2">
                <p className="text-[10px] font-bold tracking-wider text-white/50 uppercase">{t('Feature Attributions')}</p>
                {(xai.featureAttributions || []).map((f, idx) => {
                  const pct = Math.min(100, Math.abs(f.impact));
                  const barColor =
                    f.direction === 'override'
                      ? 'bg-amber-500'
                      : f.direction === 'opposes' || f.impact < 0
                        ? 'bg-amber-400'
                        : 'bg-emerald-400';
                  return (
                    <div key={idx} className="rounded-lg border border-white/10 bg-black/30 p-2.5">
                      <div className="flex items-center justify-between gap-2">
                        <span className="font-bold text-white">{f.feature}</span>
                        <span className="rounded bg-white/10 px-1.5 py-0.5 font-mono text-[9px] uppercase text-white/75">
                          {f.kind} · {f.impact > 0 ? `+${f.impact}` : f.impact}
                        </span>
                      </div>
                      <div className="mt-1.5 h-1.5 w-full overflow-hidden rounded-full bg-white/10">
                        <div className={`h-full rounded-full ${barColor}`} style={{ width: `${pct}%` }} />
                      </div>
                      {f.explanation && <p className="mt-1 text-[10px] text-white/60">{f.explanation}</p>}
                    </div>
                  );
                })}
              </div>

              {/* Decision Trace Stepper */}
              <div className="space-y-2">
                <p className="text-[10px] font-bold tracking-wider text-white/50 uppercase">{t('Decision Pipeline Trace')}</p>
                {(xai.decisionTrace || []).map((st, idx) => (
                  <div key={idx} className="flex items-start gap-2.5 rounded-lg border border-white/10 bg-black/30 p-2.5">
                    <span
                      className={`mt-0.5 h-2.5 w-2.5 shrink-0 rounded-full ${
                        st.status === 'alert'
                          ? 'bg-amber-500'
                          : st.status === 'warn'
                            ? 'bg-amber-400'
                            : 'bg-emerald-400'
                      }`}
                    />
                    <div>
                      <p className="font-bold text-white">{st.stage}</p>
                      <p className="text-[10px] text-white/65">{st.detail}</p>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}

          {xaiTab === 'alts' && (
            <div className="mt-3 grid gap-3 lg:grid-cols-2">
              <div className="space-y-2">
                <p className="text-[10px] font-bold tracking-wider text-white/50 uppercase">Runner-up Hypotheses</p>
                {(xai.alternatives || []).map((alt, i) => (
                  <div key={i} className="rounded-lg border border-white/10 bg-black/30 p-2.5">
                    <div className="flex justify-between font-bold text-white">
                      <span>{alt.label}</span>
                      <span className="font-mono text-violet-200">{Math.round(alt.probability * 100)}%</span>
                    </div>
                    <div className="mt-1 h-1.5 w-full rounded-full bg-white/10">
                      <div className="h-full rounded-full bg-violet-400" style={{ width: `${Math.min(100, Math.round(alt.probability * 100))}%` }} />
                    </div>
                    <p className="mt-1 text-[10px] text-white/60">{alt.whyNotChosen}</p>
                  </div>
                ))}
              </div>
              <div className="rounded-lg border border-white/10 bg-black/30 p-3">
                <p className="text-[10px] font-bold tracking-wider text-amber-300 uppercase">Uncertainty Drivers</p>
                {xai.uncertaintyReasons?.length ? (
                  <ul className="mt-2 space-y-1.5 text-[11px] text-white/75">
                    {xai.uncertaintyReasons.map((u, i) => (
                      <li key={i} className="flex items-start gap-1.5">
                        <HelpCircle className="mt-0.5 h-3.5 w-3.5 shrink-0 text-amber-400" />
                        <span>{u}</span>
                      </li>
                    ))}
                  </ul>
                ) : (
                  <p className="mt-2 text-[11px] text-emerald-300">No major ambiguity signals flagged.</p>
                )}
                {xai.requiresHumanReview && (
                  <p className="mt-3 rounded-lg border border-amber-400/35 bg-amber-500/10 p-2 text-[11px] font-semibold text-amber-200">
                    Human review required: {xai.reviewReason}
                  </p>
                )}
              </div>
            </div>
          )}

          {xaiTab === 'counter' && (
            <div className="mt-3 space-y-2">
              <p className="text-[10px] font-bold tracking-wider text-white/50 uppercase">
                Counterfactuals — What Would Change This Decision?
              </p>
              <div className="grid gap-2 md:grid-cols-2">
                {(xai.counterfactuals || []).map((c, i) => (
                  <div key={i} className="rounded-lg border border-white/10 bg-black/30 p-3">
                    <p className="font-bold text-white">If: {c.condition}</p>
                    <p className="mt-1 text-[11px] text-emerald-300">→ {c.newOutcome}</p>
                  </div>
                ))}
              </div>
            </div>
          )}

          <p className="mt-3 flex items-start gap-1.5 text-[10px] text-white/55">
            <ShieldCheck className="mt-0.5 h-3.5 w-3.5 shrink-0 text-emerald-400" />
            <span>{xai.humanNotice}</span>
          </p>
        </div>
      )}

      {/* Human-in-the-loop Feedback & Next Actions */}
      <div className="flex flex-wrap items-center justify-between gap-2 border-t border-white/10 pt-3">
        <div className="flex flex-wrap items-center gap-2">
          {feedback ? (
            <span className="inline-flex items-center gap-1.5 rounded-full bg-emerald-500/20 px-3 py-1 text-[11px] font-extrabold text-emerald-300">
              <CheckCircle2 className="h-3.5 w-3.5" />
              Feedback saved to PostgreSQL: {feedback.toUpperCase()}
              {feedback === 'overridden' ? ` → ${overrideLabel}` : ''}
            </span>
          ) : (
            <>
              <button
                type="button"
                disabled={savingFb}
                onClick={() => void submitFeedback('confirmed')}
                className="inline-flex items-center gap-1 rounded-lg border border-emerald-400/35 bg-emerald-500/15 px-3 py-1.5 font-bold text-emerald-200 hover:bg-emerald-500/25 cursor-pointer"
              >
                <ThumbsUp className="h-3 w-3" /> {t('Confirm AI')}
              </button>
              <button
                type="button"
                disabled={savingFb}
                onClick={() => setShowOverride((v) => !v)}
                className="inline-flex items-center gap-1 rounded-lg border border-amber-400/35 bg-amber-500/15 px-3 py-1.5 font-bold text-amber-200 hover:bg-amber-500/25 cursor-pointer"
              >
                <ThumbsDown className="h-3 w-3" /> {t('Override Label')}
              </button>
              <button
                type="button"
                disabled={savingFb}
                onClick={() => void submitFeedback('escalated')}
                className="inline-flex items-center gap-1 rounded-lg border border-amber-400/35 bg-amber-500/15 px-3 py-1.5 font-bold text-amber-200 hover:bg-amber-500/25 cursor-pointer"
              >
                <ShieldAlert className="h-3 w-3" /> {t('Escalate')}
              </button>
            </>
          )}
        </div>

        <div className="flex flex-wrap gap-2">
          {isSpecialist && onCreateReferral && (
            <button
              type="button"
              onClick={onCreateReferral}
              className="rounded-lg bg-amber-500/25 px-3 py-1.5 font-extrabold text-amber-100 hover:bg-amber-500/35 cursor-pointer"
            >
              {t('Route to Municipal Specialist')}
            </button>
          )}
          {!isSpecialist && onOpenListing && (
            <button
              type="button"
              onClick={onOpenListing}
              className="rounded-lg bg-[#1db947] px-3 py-1.5 font-extrabold text-white hover:brightness-110 cursor-pointer"
            >
              {t('Proceed to Marketplace')}
            </button>
          )}
        </div>
      </div>

      {showOverride && !feedback && (
        <div className="flex flex-wrap items-center gap-2 rounded-xl border border-amber-400/30 bg-amber-500/10 p-3">
          <select
            value={overrideLabel}
            onChange={(e) => setOverrideLabel(e.target.value)}
            className="rounded-lg border border-white/15 bg-[#0b1214] px-2.5 py-1.5 text-white"
          >
            {OVERRIDE_OPTIONS.map((o) => (
              <option key={o} value={o}>{o}</option>
            ))}
          </select>
          <input
            value={overrideNotes}
            onChange={(e) => setOverrideNotes(e.target.value)}
            placeholder="Reason for human override…"
            className="flex-1 rounded-lg border border-white/15 bg-black/40 px-2.5 py-1.5 text-white"
          />
          <button
            type="button"
            disabled={savingFb}
            onClick={() => void submitFeedback('overridden')}
            className="rounded-lg bg-amber-500 px-3 py-1.5 font-extrabold text-[#07110b] cursor-pointer"
          >
            Save Override
          </button>
        </div>
      )}
    </div>
  );
};
