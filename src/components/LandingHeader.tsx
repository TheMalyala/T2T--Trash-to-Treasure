import React from 'react';
import { ArrowRight } from 'lucide-react';
import { BrandLogo } from './BrandLogo';

interface LandingHeaderProps {
  onEnter: () => void;
  onScrollTrace: () => void;
  onScrollTop: () => void;
}

export const LandingHeader: React.FC<LandingHeaderProps> = ({
  onEnter,
  onScrollTrace,
  onScrollTop,
}) => {
  return (
    <header className="fixed inset-x-0 top-0 z-50 border-b border-white/[0.08] bg-[#070b0d]/55 backdrop-blur-xl">
      <div className="mx-auto flex h-16 max-w-7xl items-center justify-between px-4 sm:h-[72px] sm:px-6 lg:px-8">
        <BrandLogo theme="dark" onClick={onScrollTop} />

        <nav className="hidden items-center gap-8 md:flex">
          <button
            type="button"
            onClick={onScrollTop}
            className="text-sm font-semibold text-white/80 transition hover:text-white cursor-pointer"
          >
            Live Network
          </button>
          <button
            type="button"
            onClick={onScrollTrace}
            className="text-sm font-semibold text-white/80 transition hover:text-white cursor-pointer"
          >
            How It Loops
          </button>
        </nav>

        <div className="flex items-center gap-3">
          <button
            type="button"
            onClick={onEnter}
            className="group relative inline-flex items-center gap-2 overflow-hidden rounded-full bg-white px-5 py-2.5 text-sm font-extrabold tracking-[-0.01em] text-[#07110b] shadow-[0_0_24px_rgba(29,185,71,0.28)] transition-all duration-300 hover:scale-[1.03] hover:bg-[#1db947] hover:text-white hover:shadow-[0_0_32px_rgba(29,185,71,0.55)] focus:outline-none focus:ring-2 focus:ring-emerald-400/60 cursor-pointer"
          >
            <span>Enter</span>
            <ArrowRight className="h-4 w-4 transition-transform duration-300 group-hover:translate-x-0.5" />
          </button>
        </div>
      </div>
    </header>
  );
};
