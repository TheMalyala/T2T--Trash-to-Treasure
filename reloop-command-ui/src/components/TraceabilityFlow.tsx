import React, { useState } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import {
  ArrowRight,
  Factory,
  Home,
  RefreshCw,
  ScanLine,
  Truck,
} from 'lucide-react';
import { TRACEABILITY_STEPS } from '../data/reloopData';
import { useUiPreferences } from '../i18n';

function BottleIcon({ className = 'h-7 w-7' }: { className?: string }) {
  return (
    <svg
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="2"
      strokeLinecap="round"
      strokeLinejoin="round"
      className={className}
    >
      <path d="M10 2h4v3.2c0 .6.2 1.2.6 1.7l1.3 1.5c.7.8 1.1 1.9 1.1 3V19a3 3 0 0 1-3 3h-4a3 3 0 0 1-3-3v-7.6c0-1.1.4-2.2 1.1-3l1.3-1.5c.4-.5.6-1.1.6-1.7V2z" />
      <path d="M9 13h6" />
      <path d="M12 10.5v5" />
    </svg>
  );
}

function StepIcon({
  icon,
  className,
}: {
  icon: (typeof TRACEABILITY_STEPS)[number]['icon'];
  className?: string;
}) {
  switch (icon) {
    case 'home':
      return <Home className={className} strokeWidth={2.1} />;
    case 'truck':
      return <Truck className={className} strokeWidth={2.1} />;
    case 'factory':
      return <Factory className={className} strokeWidth={2.1} />;
    case 'recycle':
      return <RefreshCw className={className} strokeWidth={2.1} />;
    case 'bottle':
      return <BottleIcon className={className} />;
  }
}

interface TraceabilityFlowProps {
  /** Compact inline mode for inside App views (Collection / Traceability tracker) */
  compact?: boolean;
  /** Highlight up to this step (0-4). If omitted on landing, all steps glow harmoniously */
  activeStep?: number;
  /** Optional click callback to enter the app from the landing band */
  onEnter?: () => void;
}

export const TraceabilityFlow: React.FC<TraceabilityFlowProps> = ({
  compact = false,
  activeStep,
  onEnter,
}) => {
  const { t } = useUiPreferences();
  const [selectedStep, setSelectedStep] = useState<number>(activeStep ?? 0);
  const effectiveStep = activeStep !== undefined ? activeStep : selectedStep;

  if (compact) {
    return (
      <div className="w-full rounded-2xl bg-[#f7fbf7] px-4 py-6 sm:px-6">
        <div className="relative mx-auto flex max-w-4xl items-start justify-between gap-2">
          {/* Connecting green track line */}
          <div className="absolute top-6 right-[10%] left-[10%] h-[3px] bg-emerald-200/80 sm:top-7">
            <div
              className="h-full rounded-full bg-[#1db947] transition-all duration-700"
              style={{ width: `${(effectiveStep / (TRACEABILITY_STEPS.length - 1)) * 100}%` }}
            />
            <span className="trace-travel-dot absolute top-1/2 h-3 w-3 -translate-x-1/2 -translate-y-1/2 rounded-full border-2 border-[#1db947] bg-white shadow-[0_0_8px_rgba(29,185,71,0.5)]" />
          </div>

          {TRACEABILITY_STEPS.map((step, idx) => {
            const isLast = idx === TRACEABILITY_STEPS.length - 1;
            const isReached = idx <= effectiveStep;
            return (
              <div key={step.key} className="relative z-10 flex flex-1 flex-col items-center text-center">
                <div
                  className={`flex h-12 w-12 items-center justify-center rounded-full shadow-[0_0_0_6px_#ffffff,0_8px_20px_rgba(11,59,30,0.12)] transition-all duration-300 sm:h-14 sm:w-14 ${
                    isReached
                      ? isLast
                        ? 'bg-[#0b3b1e] text-white'
                        : 'bg-[#1db947] text-white'
                      : 'bg-emerald-100 text-emerald-700/60'
                  }`}
                >
                  <StepIcon icon={step.icon} className="h-5 w-5 sm:h-6 sm:w-6" />
                </div>
                <span
                  className={`mt-2.5 text-[11px] font-bold sm:text-xs ${
                    isReached ? 'text-[#0b2b18]' : 'text-[#0b2b18]/45'
                  }`}
                >
                  {step.title}
                </span>
              </div>
            );
          })}
        </div>

        <div className="mt-5 flex justify-center">
          <div className="inline-flex items-center gap-2 rounded-full bg-[#e9f5eb] px-4 py-2 text-xs font-bold text-[#0f3d21]">
            <ScanLine className="h-3.5 w-3.5 text-[#1db947]" />
            <span>{t('Every kilogram traceable, from your door to the factory')}</span>
          </div>
        </div>
      </div>
    );
  }

  return (
    <section
      id="how-it-loops"
      className="relative overflow-hidden bg-gradient-to-b from-white via-[#f8fcf8] to-[#f1f8f2] py-20 text-[#0b2b18] sm:py-24"
    >
      <div className="mx-auto max-w-6xl px-4 text-center sm:px-6 lg:px-8">
        <p className="mx-auto max-w-3xl text-lg font-medium tracking-[-0.01em] text-[#455a4c] sm:text-2xl">
          Turning discarded material back into use, through{' '}
          <span className="font-extrabold text-[#0b3b1e]">10,000+ digitised kabadiwalas,</span> and
          growing.
        </p>

        {/* 5-step connected traceability diagram inspired by the second uploaded image */}
        <div className="relative mx-auto mt-14 max-w-5xl">
          {/* Connecting green line with traveling glowing ring */}
          <div className="pointer-events-none absolute top-[40px] right-[10%] left-[10%] hidden h-[3px] rounded-full bg-[#1db947] sm:block md:top-[44px]">
            <span className="trace-travel-dot absolute top-1/2 h-4 w-4 -translate-x-1/2 -translate-y-1/2 rounded-full border-[3px] border-[#1db947] bg-white shadow-[0_0_12px_rgba(29,185,71,0.75)]" />
          </div>

          <div className="grid grid-cols-2 gap-y-8 sm:grid-cols-5 sm:gap-2">
            {TRACEABILITY_STEPS.map((step, idx) => {
              const isLast = idx === TRACEABILITY_STEPS.length - 1;
              const isSelected = selectedStep === idx;

              return (
                <button
                  key={step.key}
                  type="button"
                  onClick={() => setSelectedStep(idx)}
                  onMouseEnter={() => setSelectedStep(idx)}
                  className="group relative z-10 flex flex-col items-center text-center focus:outline-none cursor-pointer"
                >
                  <motion.div
                    whileHover={{ scale: 1.07, y: -3 }}
                    transition={{ type: 'spring', stiffness: 360, damping: 22 }}
                    className={`relative flex h-20 w-20 items-center justify-center rounded-full shadow-[0_0_0_10px_#ffffff,0_12px_32px_rgba(11,59,30,0.14)] transition-colors duration-300 md:h-[88px] md:w-[88px] ${
                      isLast
                        ? 'bg-[#0b3b1e] text-white'
                        : 'bg-[#1db947] text-white'
                    } ${isSelected ? 'ring-4 ring-emerald-300/70' : ''}`}
                  >
                    <StepIcon icon={step.icon} className="h-8 w-8 md:h-9 md:w-9" />
                  </motion.div>

                  <span
                    className={`mt-5 text-base font-extrabold tracking-[-0.02em] transition-colors sm:text-lg ${
                      isSelected ? 'text-[#0b3b18]' : 'text-[#0f341e]'
                    }`}
                  >
                    {t(step.title)}
                  </span>
                </button>
              );
            })}
          </div>
        </div>

        {/* Soft mint traceability pill badge directly matching the uploaded reference */}
        <div className="mt-12 flex justify-center">
          <div className="inline-flex items-center gap-3 rounded-full border border-[#d6ecd9] bg-[#ebf6ec] px-6 py-3.5 text-sm font-bold text-[#0e381e] shadow-sm sm:text-base">
            <ScanLine className="h-5 w-5 shrink-0 text-[#1db947]" strokeWidth={2.2} />
            <span>{t('Every kilogram traceable, from your door to the factory')}</span>
          </div>
        </div>

        {/* Smooth contextual step description */}
        <AnimatePresence mode="wait">
          <motion.div
            key={TRACEABILITY_STEPS[selectedStep].key}
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -8 }}
            transition={{ duration: 0.22 }}
            className="mx-auto mt-6 max-w-xl rounded-2xl border border-[#dceee0] bg-white/90 px-6 py-4 shadow-sm"
          >
            <div className="flex items-center justify-center gap-2 text-xs font-extrabold tracking-wider text-[#1db947] uppercase">
              <span>Stage {selectedStep + 1} of 5</span>
              <span className="text-emerald-300">•</span>
              <span>{TRACEABILITY_STEPS[selectedStep].metric}</span>
            </div>
            <p className="mt-1.5 text-sm font-medium text-[#3b5243]">
              {TRACEABILITY_STEPS[selectedStep].description}
            </p>
          </motion.div>
        </AnimatePresence>

        {/* Bottom CTA to enter the T2T platform */}
        {onEnter && (
          <div className="mt-12">
            <button
              type="button"
              onClick={onEnter}
              className="group inline-flex items-center gap-2.5 rounded-full bg-[#0b3b1e] px-8 py-4 text-sm font-extrabold text-white shadow-xl shadow-emerald-950/20 transition-all hover:scale-[1.03] hover:bg-[#1db947] cursor-pointer sm:text-base"
            >
              <span>{t('Open T2T Workspace')}</span>
              <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-1" />
            </button>
            <p className="mt-3 text-xs font-semibold text-[#546e5c]">
              Buy / Sell recyclable materials · QR &amp; AI scan · Quality assessment · Policy library
            </p>
          </div>
        )}
      </div>
    </section>
  );
};
