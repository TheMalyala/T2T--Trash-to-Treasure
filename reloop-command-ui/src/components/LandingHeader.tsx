import React from 'react';
import { ArrowRight } from 'lucide-react';
import { BrandLogo } from './BrandLogo';
import { LanguageSelector, ThemeToggleButton, useUiPreferences } from '../i18n';

interface LandingHeaderProps {
  activePage?: 'home' | 'how-it-loops' | 'features';
  onEnter: () => void;
  onScrollTrace: () => void;
  onScrollFeatures: () => void;
  onScrollTop: () => void;
}

export const LandingHeader: React.FC<LandingHeaderProps> = ({
  activePage = 'home',
  onEnter,
  onScrollTrace,
  onScrollFeatures,
  onScrollTop,
}) => {
  const { t, theme } = useUiPreferences();
  const linkCls = (active: boolean) =>
    `rounded-full px-3.5 py-1.5 text-sm font-semibold transition whitespace-nowrap cursor-pointer ${
      active
        ? 'bg-[#1db947] text-white shadow-[0_0_16px_rgba(29,185,71,0.35)]'
        : 'text-white/80 hover:bg-white/10 hover:text-white'
    }`;
  return (
    <header className="fixed inset-x-0 top-0 z-50 border-b border-white/[0.08] bg-[#070b0d]/55 backdrop-blur-xl">
      <div className="mx-auto grid h-16 max-w-7xl grid-cols-[auto_1fr_auto] items-center gap-4 px-4 sm:h-[72px] sm:px-6 lg:px-8">
        <div className="justify-self-start">
          <BrandLogo theme={theme} onClick={onScrollTop} />
        </div>

        <nav aria-label="Primary" className="hidden items-center justify-self-center gap-2 whitespace-nowrap md:flex">
          <button type="button" onClick={onScrollTop} className={linkCls(activePage === 'home')}>
            {t('Home')}
          </button>
          <button type="button" onClick={onScrollTrace} className={linkCls(activePage === 'how-it-loops')}>
            {t('How It Loops')}
          </button>
          <button type="button" onClick={onScrollFeatures} className={linkCls(activePage === 'features')}>
            {t('Features')}
          </button>
        </nav>

        <div className="flex flex-nowrap items-center justify-self-end gap-2 whitespace-nowrap">
          <button
            type="button"
            onClick={onEnter}
            className="group relative inline-flex items-center gap-2 overflow-hidden rounded-full bg-white px-5 py-2 text-sm font-extrabold tracking-[-0.01em] text-[#07110b] shadow-[0_0_24px_rgba(29,185,71,0.28)] transition-all duration-300 hover:scale-[1.03] hover:bg-[#1db947] hover:text-white hover:shadow-[0_0_32px_rgba(29,185,71,0.55)] focus:outline-none focus:ring-2 focus:ring-emerald-400/60 cursor-pointer"
          >
            <span>{t('Enter')}</span>
            <ArrowRight className="h-4 w-4 transition-transform duration-300 group-hover:translate-x-0.5" />
          </button>
          <LanguageSelector />
          <ThemeToggleButton />
        </div>
      </div>
    </header>
  );
};
