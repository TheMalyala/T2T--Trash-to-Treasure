import React, { useState } from 'react';
import { ArrowRight, Brain, Loader2, Send, Sparkles, X } from 'lucide-react';
import { reloopApi, type AiCopilotDto } from '../services/api';
import { useUiPreferences } from '../i18n';
import type { AccountRole, AppTab } from '../types';

interface AiCopilotWidgetProps {
  activeTab: AppTab;
  activeRole: AccountRole;
  onNavigate: (tab: AppTab) => void;
}

const QUICK_PROMPTS: Record<'en' | 'te' | 'hi', string[]> = {
  en: [
    'What should I prioritize right now?',
    'How do I segregate mixed plastic and food waste?',
    'Which streams are restricted from public trade?',
    'Summarize open holds & disputes in the DB',
  ],
  te: [
    'ఇప్పుడు నేను దేనికి ప్రాధాన్యం ఇవ్వాలి?',
    'ప్లాస్టిక్ మరియు ఆహార వ్యర్థాలను ఎలా వేరు చేయాలి?',
    'ప్రస్తుత నాణ్యత హోల్డ్‌లు & వివాదాలను సంగ్రహించండి',
  ],
  hi: [
    'मुझे अभी किस काम को प्राथमिकता देनी चाहिए?',
    'प्लास्टिक और गीले कचरे को अलग कैसे करें?',
    'डेटाबेस में खुले होल्ड और विवादों का सारांश दें',
  ],
};

export const AiCopilotWidget: React.FC<AiCopilotWidgetProps> = ({
  activeTab,
  activeRole,
  onNavigate,
}) => {
  const { lang, t } = useUiPreferences();
  const [open, setOpen] = useState(false);
  const [question, setQuestion] = useState('');
  const [busy, setBusy] = useState(false);
  const [reply, setReply] = useState<AiCopilotDto | null>(null);
  const [err, setErr] = useState<string | null>(null);

  const ask = async (q?: string) => {
    const prompt = (q ?? question).trim();
    if (!prompt) return;
    setQuestion(prompt);
    setBusy(true);
    setErr(null);
    try {
      const res = await reloopApi.askAiCopilot({
        question: prompt,
        role: activeRole,
        activeTab,
        language: lang,
      });
      setReply(res);
    } catch (e) {
      setErr(e instanceof Error ? e.message : 'AI assistant unavailable');
    } finally {
      setBusy(false);
    }
  };

  return (
    <div className="fixed right-4 bottom-4 z-[70] flex flex-col items-end gap-2 sm:right-6 sm:bottom-6">
      {open && (
        <section className="w-[min(92vw,390px)] rounded-2xl border border-violet-400/35 bg-[#0d1417]/95 p-4 text-xs text-white shadow-2xl backdrop-blur-xl">
          <div className="flex items-start justify-between gap-2 border-b border-white/10 pb-2.5">
            <div>
              <p className="flex items-center gap-1.5 text-sm font-extrabold text-white">
                <Brain className="h-4 w-4 text-violet-300" /> {t('Ask T2T AI')}
              </p>
              <p className="text-[10px] text-white/55">
                Live DB analysis · {activeRole} · {lang === 'te' ? 'తెలుగు' : lang === 'hi' ? 'हिन्दी' : 'English'}
              </p>
            </div>
            <button
              type="button"
              onClick={() => setOpen(false)}
              aria-label="Close AI Copilot"
              className="rounded-lg p-1 text-white/60 hover:bg-white/10 hover:text-white cursor-pointer"
            >
              <X className="h-4 w-4" />
            </button>
          </div>

          <div className="mt-3 flex flex-wrap gap-1.5">
            {(QUICK_PROMPTS[lang] ?? QUICK_PROMPTS.en).map((qp) => (
              <button
                key={qp}
                type="button"
                disabled={busy}
                onClick={() => void ask(qp)}
                className="rounded-full border border-white/12 bg-white/5 px-2.5 py-1 text-[10px] font-semibold text-white/80 hover:border-violet-400/45 hover:bg-violet-500/15 hover:text-white cursor-pointer"
              >
                {qp}
              </button>
            ))}
          </div>

          <form
            onSubmit={(e) => {
              e.preventDefault();
              void ask();
            }}
            className="mt-3 flex gap-2"
          >
            <input
              value={question}
              onChange={(e) => setQuestion(e.target.value)}
              placeholder={
                lang === 'te'
                  ? 'వ్యర్థాలు, ధరలు లేదా చర్యలపై అడగండి…'
                  : lang === 'hi'
                    ? 'कचरे, कीमत या अगले कदम पर पूछें…'
                    : 'Ask about segregation, pricing, holds…'
              }
              className="flex-1 rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-xs text-white placeholder-white/40 outline-none focus:border-violet-400"
            />
            <button
              type="submit"
              disabled={busy || !question.trim()}
              className="inline-flex items-center justify-center rounded-xl bg-violet-500 px-3 py-2 text-white hover:brightness-110 disabled:opacity-50 cursor-pointer"
            >
              {busy ? <Loader2 className="h-4 w-4 animate-spin" /> : <Send className="h-4 w-4" />}
            </button>
          </form>

          {err && (
            <p className="mt-2 rounded-lg border border-amber-400/35 bg-amber-500/10 px-3 py-1.5 text-[11px] font-semibold text-amber-200">
              {err}
            </p>
          )}

          {reply && (
            <div className="mt-3 max-h-[45vh] space-y-2.5 overflow-y-auto pr-1">
              <div className="rounded-xl border border-violet-400/25 bg-violet-500/[0.08] p-3">
                <p className="mb-1 text-[9px] font-extrabold tracking-wider text-violet-300 uppercase">
                  {reply.provider}
                </p>
                <p className="leading-relaxed text-white/90">{reply.answer}</p>
              </div>

              {reply.suggestions.length > 0 && (
                <div className="space-y-1.5">
                  <p className="text-[10px] font-bold tracking-wider text-white/50 uppercase">
                    Suggested Actions
                  </p>
                  {reply.suggestions.map((s, i) => (
                    <div
                      key={i}
                      className="flex items-start justify-between gap-2 rounded-xl border border-white/10 bg-black/30 p-2.5"
                    >
                      <div className="min-w-0">
                        <p className="font-bold text-white">{s.title}</p>
                        <p className="text-[10px] text-white/60">{s.rationale}</p>
                      </div>
                      <button
                        type="button"
                        onClick={() => {
                          onNavigate(s.tab as AppTab);
                          setOpen(false);
                        }}
                        className="inline-flex shrink-0 items-center gap-1 rounded-lg bg-[#1db947] px-2.5 py-1 text-[10px] font-extrabold text-white hover:brightness-110 cursor-pointer"
                      >
                        {s.actionLabel} <ArrowRight className="h-3 w-3" />
                      </button>
                    </div>
                  ))}
                </div>
              )}

              {reply.followUps.length > 0 && (
                <div className="flex flex-wrap gap-1">
                  {reply.followUps.map((f) => (
                    <button
                      key={f}
                      type="button"
                      onClick={() => void ask(f)}
                      className="rounded-full border border-white/12 bg-white/5 px-2.5 py-1 text-[10px] text-white/75 hover:border-emerald-400/40 hover:text-white cursor-pointer"
                    >
                      {f}
                    </button>
                  ))}
                </div>
              )}
            </div>
          )}
        </section>
      )}

      <button
        type="button"
        onClick={() => setOpen((v) => !v)}
        className="inline-flex items-center gap-2 rounded-full border border-violet-300/40 bg-violet-600 px-4 py-2.5 text-xs font-extrabold text-white shadow-xl transition hover:brightness-110 cursor-pointer"
      >
        <Sparkles className="h-4 w-4" />
        <span>{t('Ask T2T AI')}</span>
      </button>
    </div>
  );
};
