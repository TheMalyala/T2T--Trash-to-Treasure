import React, { useState } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import { CheckCircle2, Loader2, Shield, ShoppingBag, Truck, Factory, X } from 'lucide-react';
import { reloopApi, type AuthResponseDto } from '../services/api';
import type { AccountRole } from '../types';

interface AuthModalProps {
  open: boolean;
  initialMode?: 'login' | 'register';
  onClose: () => void;
  onAuthenticated: (res: AuthResponseDto) => void;
}

const ROLE_CARDS: {
  id: AccountRole;
  title: string;
  desc: string;
  icon: React.ComponentType<{ className?: string }>;
  accent: string;
}[] = [
  {
    id: 'producer',
    title: 'Producer',
    desc: 'List materials, manage lots, accept offers & track CO₂.',
    icon: Factory,
    accent: 'text-[#f7c552]',
  },
  {
    id: 'consumer',
    title: 'Consumer / Buyer',
    desc: 'Post requirements, match pools, order & verify deliveries.',
    icon: ShoppingBag,
    accent: 'text-amber-400',
  },
  {
    id: 'collector',
    title: 'Collector / Fleet',
    desc: 'Claim pickups, assign vehicles, scan QR & verify weights.',
    icon: Truck,
    accent: 'text-[#ff6a1a]',
  },
  {
    id: 'admin',
    title: 'Admin / Reviewer',
    desc: 'Approve organisations, decide quality holds & audit ledger.',
    icon: Shield,
    accent: 'text-violet-300',
  },
];

/** One-click role selector (no email, Gmail verification, or password required). */
export const AuthModal: React.FC<AuthModalProps> = ({ open, onClose, onAuthenticated }) => {
  const [busyRole, setBusyRole] = useState<AccountRole | null>(null);

  const chooseRole = async (role: AccountRole) => {
    setBusyRole(role);
    try {
      const res = await reloopApi.switchRole(role);
      onAuthenticated(res);
      onClose();
    } finally {
      setBusyRole(null);
    }
  };

  return (
    <AnimatePresence>
      {open && (
        <motion.div
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          exit={{ opacity: 0 }}
          className="fixed inset-0 z-[70] flex items-center justify-center bg-black/80 p-4 backdrop-blur-sm"
          onClick={onClose}
        >
          <motion.div
            initial={{ scale: 0.95, opacity: 0, y: 12 }}
            animate={{ scale: 1, opacity: 1, y: 0 }}
            exit={{ scale: 0.95, opacity: 0 }}
            onClick={(e) => e.stopPropagation()}
            className="w-full max-w-md rounded-2xl border border-white/15 bg-[#0e1619] p-6 text-white shadow-2xl"
          >
            <div className="flex items-center justify-between">
              <div>
                <span className="text-[11px] font-extrabold tracking-wider text-emerald-300 uppercase">
                  T2T Local Workspace
                </span>
                <h3 className="text-xl font-extrabold">Choose Active Role</h3>
              </div>
              <button
                type="button"
                onClick={onClose}
                aria-label="Close role selector"
                className="rounded-full bg-white/10 p-1.5 text-white/70 hover:text-white cursor-pointer"
              >
                <X className="h-4 w-4" />
              </button>
            </div>

            <p className="mt-2 text-xs text-white/60">
              No email, Gmail verification, or password required. Pick a workspace role to continue immediately.
            </p>

            <div className="mt-4 grid gap-2.5">
              {ROLE_CARDS.map((card) => {
                const Icon = card.icon;
                const busy = busyRole === card.id;
                return (
                  <button
                    key={card.id}
                    type="button"
                    disabled={busyRole != null}
                    onClick={() => void chooseRole(card.id)}
                    className="flex items-center justify-between gap-3 rounded-xl border border-white/12 bg-black/35 px-4 py-3 text-left transition hover:border-emerald-400/60 hover:bg-emerald-500/10 disabled:opacity-60 cursor-pointer"
                  >
                    <div className="flex items-center gap-3">
                      <span className={`flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-white/[0.06] ${card.accent}`}>
                        <Icon className="h-4 w-4" />
                      </span>
                      <div>
                        <p className="text-sm font-extrabold text-white">{card.title}</p>
                        <p className="text-[11px] text-white/55">{card.desc}</p>
                      </div>
                    </div>
                    {busy ? (
                      <Loader2 className="h-4 w-4 shrink-0 animate-spin text-emerald-300" />
                    ) : (
                      <CheckCircle2 className="h-4 w-4 shrink-0 text-white/25" />
                    )}
                  </button>
                );
              })}
            </div>
          </motion.div>
        </motion.div>
      )}
    </AnimatePresence>
  );
};
