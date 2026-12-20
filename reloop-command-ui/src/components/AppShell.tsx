import React, { useEffect, useState } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import {
  AlertCircle,
  BookOpen,
  Brain,
  Building2,
  ChartNoAxesCombined,
  ChevronDown,
  ClipboardCheck,
  ClipboardList,
  FileText,
  Handshake,
  Home as HomeIcon,
  Layers,
  Leaf,
  LogIn,
  LogOut,
  Map,
  Menu,
  PanelLeftClose,
  PanelLeftOpen,
  RotateCcw,
  Route,
  ScanLine,
  ShieldCheck,
  ShoppingBag,
  Sparkles,
  TriangleAlert,
  Truck,
  User as UserIcon,
  Wrench,
  X,
} from 'lucide-react';
import { reloopApi, resetLocalBackend } from '../services/api';
import { LanguageSelector, ThemeToggleButton, useUiPreferences } from '../i18n';
import type { AccountRole, AppTab, AuthUser, PickupRequest } from '../types';
import { AdminDashboard } from './AdminDashboard';
import { BiowasteView } from './BiowasteView';
import { BrandLogo } from './BrandLogo';
import { DashboardView } from './DashboardView';
import { MarketplaceView } from './MarketplaceView';
import { RepairRecycleView } from './RepairRecycleView';
import { ScrapCollectionView } from './ScrapCollectionView';
import { TraceabilityView } from './TraceabilityView';
import { QrAiView } from './QrAiView';
import { AiWasteLabView } from './AiWasteLabView';
import { AiCopilotWidget } from './AiCopilotWidget';
import {
  ConstructionView,
  ExploreHeatmapView,
  OrdersView,
  PlansView,
  RequestsView,
} from './OperationsViews';
import {
  AnalyticsView,
  CasesAndPolicyView,
  EvidenceLedgerView,
  PolicyLibraryView,
  QualityAssessmentView,
  SecurityConsoleView,
} from './OversightViews';

interface AppShellProps {
  activeTab: AppTab;
  onTabChange: (tab: AppTab) => void;
  onExitToHome: (sectionId?: string) => void;
  user: AuthUser | null;
  activeRole: AccountRole;
  onRoleChange: (role: AccountRole) => void | Promise<void>;
  onRequireAuth: (mode?: 'login' | 'register') => void;
  onLogout: () => void;
}

const SIDEBAR_GROUPS: Array<{
  title: string;
  items: Array<{ id: AppTab; label: string; icon: React.ComponentType<{ className?: string }> }>;
}> = [
  {
    title: 'Exchange',
    items: [
      { id: 'marketplace', label: 'Buy / Sell', icon: ShoppingBag },
      { id: 'explore', label: 'Explore Heatmap', icon: Map },
      { id: 'requests', label: 'Reverse Request', icon: Layers },
      { id: 'plans', label: 'Bargaining & Plans', icon: Handshake },
      { id: 'repair', label: 'Rental & Repair', icon: Wrench },
    ],
  },
  {
    title: 'Operations',
    items: [
      { id: 'ai_lab', label: 'AI Waste Lab & XAI', icon: Brain },
      { id: 'qr_ai', label: 'QR & AI Scan', icon: ScanLine },
      { id: 'traceability', label: 'Live Tracking', icon: Route },
      { id: 'scrap', label: 'Scrap Collection', icon: Truck },
      { id: 'biowaste', label: 'Bio Waste', icon: Leaf },
      { id: 'construction', label: 'Construction & Bulk', icon: Building2 },
      { id: 'orders', label: 'Orders & Pools', icon: ClipboardList },
    ],
  },
  {
    title: 'Oversight',
    items: [
      { id: 'quality', label: 'Quality Assessment', icon: ClipboardCheck },
      { id: 'console', label: 'Quality & Security', icon: ShieldCheck },
      { id: 'ledger', label: 'Evidence Ledger', icon: FileText },
      { id: 'analytics', label: 'Stats & Ratings', icon: ChartNoAxesCombined },
      { id: 'cases', label: 'Issues & Municipal', icon: TriangleAlert },
      { id: 'legal', label: 'Policy Library', icon: BookOpen },
    ],
  },
];

const ALL_ROLES: AccountRole[] = ['producer', 'consumer', 'collector', 'admin'];

const ROLE_DOT_COLORS: Record<string, string> = {
  producer: '#f7c552',
  consumer: '#ff8c3a',
  collector: '#ff6a1a',
  admin: '#a78bfa',
};

const ROLE_LABELS: Record<AccountRole, string> = {
  producer: 'Producer',
  consumer: 'Consumer',
  collector: 'Collector',
  admin: 'Admin',
};

export const AppShell: React.FC<AppShellProps> = ({
  activeTab,
  onTabChange,
  onExitToHome,
  user,
  activeRole,
  onRoleChange,
  onRequireAuth,
  onLogout,
}) => {
  const { t, theme } = useUiPreferences();
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [sidebarCompact, setSidebarCompact] = useState(false);
  const [userMenuOpen, setUserMenuOpen] = useState(false);
  const [resetToast, setResetToast] = useState(false);
  const userMenuRef = React.useRef<HTMLDivElement | null>(null);
  const [traceFocusId, setTraceFocusId] = useState<string | null>(null);
  const [pickups, setPickups] = useState<PickupRequest[]>([]);
  const [openGroups, setOpenGroups] = useState<Record<string, boolean>>(() => {
    try {
      const saved = JSON.parse(localStorage.getItem('t2t_sidebar_groups') || 'null') as Record<string, boolean> | null;
      if (saved && typeof saved === 'object') return saved;
    } catch {
      // ignore storage errors
    }
    return { Exchange: true, Operations: true, Oversight: true };
  });

  // Auto-expand the group containing the active tab so it stays visible.
  useEffect(() => {
    const owner = SIDEBAR_GROUPS.find((g) => g.items.some((i) => i.id === activeTab));
    if (!owner) return;
    setOpenGroups((prev) => {
      if (prev[owner.title]) return prev;
      const next = { ...prev, [owner.title]: true };
      try {
        localStorage.setItem('t2t_sidebar_groups', JSON.stringify(next));
      } catch {
        // ignore storage errors
      }
      return next;
    });
  }, [activeTab]);

  const toggleGroup = (title: string) => {
    setOpenGroups((prev) => {
      const next = { ...prev, [title]: !(prev[title] ?? true) };
      try {
        localStorage.setItem('t2t_sidebar_groups', JSON.stringify(next));
      } catch {
        // ignore storage errors
      }
      return next;
    });
  };

  const isAuthenticated = user != null;
  const currentUserId = user?.id;
  const initials = user
    ? user.fullName
        .trim()
        .split(/\s+/)
        .slice(0, 2)
        .map((part) => part[0]?.toUpperCase() ?? '')
        .join('') || 'U'
    : '';

  const handleTabChange = (tab: AppTab) => {
    onTabChange(tab);
    setMobileMenuOpen(false);
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  useEffect(() => {
    if (!userMenuOpen) return;
    const onPointerDown = (event: MouseEvent) => {
      if (userMenuRef.current && !userMenuRef.current.contains(event.target as Node)) {
        setUserMenuOpen(false);
      }
    };
    document.addEventListener('mousedown', onPointerDown);
    return () => document.removeEventListener('mousedown', onPointerDown);
  }, [userMenuOpen]);

  useEffect(() => {
    reloopApi
      .getPickups()
      .then(setPickups)
      .catch(() => setPickups([]));
  }, [activeTab]);

  const handleInspectTrace = (trackingId: string) => {
    setTraceFocusId(trackingId);
    handleTabChange('traceability');
  };

  const handleResetDemo = () => {
    resetLocalBackend();
    setResetToast(true);
    window.setTimeout(() => {
      setResetToast(false);
      window.location.reload();
    }, 600);
  };

  const renderRoleSelect = () => (
    <div className="inline-flex h-9 shrink-0 items-center gap-1.5 rounded-full border border-white/15 bg-white/[0.06] px-2.5 text-xs font-bold text-white/85 whitespace-nowrap">
      <span
        className="h-2 w-2 shrink-0 rounded-full"
        style={{ backgroundColor: ROLE_DOT_COLORS[activeRole] ?? '#1db947' }}
      />
      <select
        aria-label="Active role"
        value={activeRole}
        onChange={(e) => void onRoleChange(e.target.value as AccountRole)}
        className="bg-transparent pr-1 text-[11px] font-extrabold text-inherit outline-none cursor-pointer"
      >
        {ALL_ROLES.map((role) => (
          <option key={role} value={role} className="bg-[#0d1417] text-white">
            {t(ROLE_LABELS[role])}
          </option>
        ))}
      </select>
    </div>
  );

  const renderRoleSwitcher = () => (
    <div className="flex flex-wrap items-center gap-1 rounded-full border border-white/12 bg-white/[0.04] p-1">
      {ALL_ROLES.map((role) => {
        const active = activeRole === role;
        return (
          <button
            key={role}
            type="button"
            onClick={() => void onRoleChange(role)}
            className={`inline-flex items-center gap-1.5 rounded-full px-2.5 py-1 text-[11px] font-bold transition whitespace-nowrap cursor-pointer ${
              active ? 'bg-white text-[#07110b]' : 'text-white/65 hover:text-white'
            }`}
          >
            <span
              className="h-1.5 w-1.5 rounded-full"
              style={{ backgroundColor: ROLE_DOT_COLORS[role] }}
            />
            {t(ROLE_LABELS[role])}
          </button>
        );
      })}
    </div>
  );

  const renderSidebarNav = (compact: boolean) => (
    <nav aria-label="Workspace sidebar" className="space-y-4 p-3">
      {SIDEBAR_GROUPS.map((group) => {
        const isOpen = openGroups[group.title] ?? true;
        const hasActive = group.items.some((item) => item.id === activeTab);
        return (
          <div key={group.title} className="space-y-1">
            {!compact && (
              <button
                type="button"
                aria-expanded={isOpen}
                aria-controls={`sidebar-group-${group.title}`}
                onClick={() => toggleGroup(group.title)}
                className={`flex w-full items-center justify-between gap-2 rounded-lg px-2.5 py-1.5 text-[11px] font-extrabold tracking-[0.12em] uppercase transition cursor-pointer ${
                  hasActive
                    ? 'text-emerald-300'
                    : 'text-white/50 hover:text-white'
                }`}
              >
                <span className="truncate">{t(group.title)}</span>
                <ChevronDown
                  className={`h-3.5 w-3.5 shrink-0 transition-transform duration-200 ${
                    isOpen ? 'rotate-0' : '-rotate-90'
                  }`}
                />
              </button>
            )}
            <AnimatePresence initial={false}>
              {(compact || isOpen) && (
                <motion.div
                  id={`sidebar-group-${group.title}`}
                  key={group.title}
                  initial={compact ? false : { height: 0, opacity: 0 }}
                  animate={{ height: 'auto', opacity: 1 }}
                  exit={{ height: 0, opacity: 0 }}
                  transition={{ duration: 0.2, ease: [0.22, 1, 0.36, 1] }}
                  className="overflow-hidden"
                >
                  <div className={compact ? 'space-y-1' : 'ml-2.5 space-y-0.5 border-l border-white/10 pl-2'}>
                    {group.items.map((item) => {
                      const Icon = item.icon;
                      const active = activeTab === item.id;
                      return (
                        <button
                          key={item.id}
                          type="button"
                          title={t(item.label)}
                          aria-label={t(item.label)}
                          onClick={() => handleTabChange(item.id)}
                          className={`flex w-full items-center gap-2.5 rounded-lg px-2.5 py-2 text-xs font-semibold transition cursor-pointer ${
                            compact ? 'justify-center' : ''
                          } ${
                            active
                              ? 'bg-[#1db947] font-bold text-white shadow-[0_0_16px_rgba(29,185,71,0.3)]'
                              : 'text-white/70 hover:bg-white/[0.06] hover:text-white'
                          }`}
                        >
                          <Icon className="h-4 w-4 shrink-0" />
                          {!compact && <span className="truncate">{t(item.label)}</span>}
                        </button>
                      );
                    })}
                  </div>
                </motion.div>
              )}
            </AnimatePresence>
          </div>
        );
      })}

      <div className="border-t border-white/10 pt-3 space-y-1">
        <button
          type="button"
          title={activeRole === 'admin' ? t('Admin Console') : t('My Dashboard')}
          aria-label={activeRole === 'admin' ? t('Admin Console') : t('My Dashboard')}
          onClick={() => handleTabChange('dashboard')}
          className={`flex w-full items-center gap-2.5 rounded-xl px-2.5 py-2 text-xs font-bold transition cursor-pointer ${
            compact ? 'justify-center' : ''
          } ${
            activeTab === 'dashboard'
              ? 'bg-violet-500/25 text-violet-100 border border-violet-400/40'
              : 'text-white/70 hover:bg-white/[0.07] hover:text-white'
          }`}
        >
          <ClipboardList className="h-4 w-4 shrink-0" />
          {!compact && (
            <span className="truncate">
              {activeRole === 'admin' ? t('Admin Console') : t('My Dashboard')}
            </span>
          )}
        </button>
        <button
          type="button"
          title={t('Reset Demo Data')}
          aria-label={t('Reset Demo Data')}
          onClick={handleResetDemo}
          className={`flex w-full items-center gap-2.5 rounded-xl px-2.5 py-2 text-xs font-bold text-white/55 transition hover:bg-white/[0.07] hover:text-amber-200 cursor-pointer ${
            compact ? 'justify-center' : ''
          }`}
        >
          <RotateCcw className="h-4 w-4 shrink-0" />
          {!compact && <span className="truncate">{t('Reset Demo Data')}</span>}
        </button>
      </div>
    </nav>
  );

  return (
    <div className="min-h-screen bg-[#070b0d] text-white">
      {/* Persistent Top Bar: Left (Brand) · Center (Global Navigation) · Right (Role, Language, Theme, Account) */}
      <header className="sticky top-0 z-50 border-b border-white/10 bg-[#070b0d]/90 backdrop-blur-xl">
        <div className="grid h-16 grid-cols-[auto_1fr_auto] items-center gap-4 px-4 sm:h-[68px] sm:px-6">
          {/* Left: Menu trigger + Brand */}
          <div className="flex items-center gap-3">
            <button
              type="button"
              onClick={() => setMobileMenuOpen((v) => !v)}
              className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl border border-white/12 bg-white/5 text-white lg:hidden cursor-pointer"
              aria-label="Toggle Menu"
            >
              {mobileMenuOpen ? <X className="h-5 w-5" /> : <Menu className="h-5 w-5" />}
            </button>
            <button
              type="button"
              onClick={() => setSidebarCompact((v) => !v)}
              className="hidden h-9 w-9 shrink-0 items-center justify-center rounded-xl border border-white/12 bg-white/5 text-white/75 hover:text-white lg:flex cursor-pointer"
              aria-label={sidebarCompact ? 'Expand sidebar' : 'Collapse sidebar'}
            >
              {sidebarCompact ? <PanelLeftOpen className="h-4 w-4" /> : <PanelLeftClose className="h-4 w-4" />}
            </button>
            <BrandLogo theme={theme} onClick={() => onExitToHome()} />
          </div>

          {/* Center: Non-overlapping Global Navigation */}
          <nav aria-label="Top navigation" className="hidden items-center justify-self-center gap-1 whitespace-nowrap md:flex">
            <button
              type="button"
              onClick={() => onExitToHome()}
              className="inline-flex items-center gap-1.5 rounded-full px-3.5 py-2 text-xs font-extrabold text-white/80 transition hover:bg-white/10 hover:text-white whitespace-nowrap cursor-pointer"
            >
              <HomeIcon className="h-3.5 w-3.5 text-emerald-400" />
              <span>{t('Home')}</span>
            </button>
            <button
              type="button"
              onClick={() => onExitToHome('how-it-loops')}
              className="inline-flex items-center gap-1.5 rounded-full px-3.5 py-2 text-xs font-extrabold text-white/80 transition hover:bg-white/10 hover:text-white whitespace-nowrap cursor-pointer"
            >
              <Route className="h-3.5 w-3.5" />
              <span>{t('How It Loops')}</span>
            </button>
            <button
              type="button"
              onClick={() => onExitToHome('platform-features')}
              className="inline-flex items-center gap-1.5 rounded-full px-3.5 py-2 text-xs font-extrabold text-white/80 transition hover:bg-white/10 hover:text-white whitespace-nowrap cursor-pointer"
            >
              <Sparkles className="h-3.5 w-3.5" />
              <span>{t('Features')}</span>
            </button>
            <button
              type="button"
              onClick={() => handleTabChange('dashboard')}
              className={`inline-flex items-center gap-1.5 rounded-full px-3.5 py-2 text-xs font-extrabold transition whitespace-nowrap cursor-pointer ${
                activeTab === 'dashboard'
                  ? 'bg-[#1db947] text-white shadow-[0_0_16px_rgba(29,185,71,0.3)]'
                  : 'text-white/80 hover:bg-white/10 hover:text-white'
              }`}
            >
              <ClipboardList className="h-3.5 w-3.5" />
              <span>{t('Dashboard')}</span>
            </button>
          </nav>

          {/* Right-most Controls: Active Role + Account + Language + Dark/Light Mode */}
          <div className="flex flex-nowrap items-center gap-2 justify-self-end whitespace-nowrap">
            <div className="hidden sm:block">{renderRoleSelect()}</div>
            <div className="relative" ref={userMenuRef}>
              {isAuthenticated && user ? (
                <button
                  type="button"
                  onClick={() => setUserMenuOpen((v) => !v)}
                  aria-label="Account menu"
                  aria-expanded={userMenuOpen}
                  title={user.fullName}
                  className="relative flex h-9 w-9 shrink-0 items-center justify-center rounded-full border border-emerald-400/50 bg-emerald-500/15 text-xs font-extrabold text-emerald-200 transition hover:bg-emerald-500/25 cursor-pointer"
                >
                  {initials}
                  <span
                    className="absolute -right-0.5 -bottom-0.5 h-3 w-3 rounded-full border-2 border-[#070b0d]"
                    style={{ backgroundColor: ROLE_DOT_COLORS[activeRole] ?? '#1db947' }}
                  />
                </button>
              ) : (
                <button
                  type="button"
                  onClick={() => onRequireAuth('login')}
                  aria-label="Choose role"
                  className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full border border-white/15 bg-white/[0.06] text-white/85 transition hover:border-emerald-400/50 cursor-pointer"
                >
                  <UserIcon className="h-4 w-4" />
                </button>
              )}

              {userMenuOpen && (
                <div className="absolute top-11 right-0 z-50 w-64 rounded-2xl border border-white/12 bg-[#0d1417] p-3 shadow-2xl">
                  {isAuthenticated && user ? (
                    <>
                      <div className="flex items-center gap-2.5 rounded-xl bg-white/[0.04] p-2.5">
                        <span className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full bg-emerald-500/20 text-xs font-extrabold text-emerald-200">
                          {initials}
                        </span>
                        <div className="min-w-0">
                          <p className="truncate text-xs font-extrabold text-white">{user.fullName}</p>
                          <p className="truncate text-[10px] text-white/55">{t('Demo Mode')}</p>
                          <span className="mt-1 inline-block rounded-full bg-emerald-500/20 px-1.5 py-0.5 text-[9px] font-extrabold text-emerald-300 uppercase">
                            {t(ROLE_LABELS[activeRole] ?? activeRole)}
                          </span>
                        </div>
                      </div>
                      <button
                        type="button"
                        onClick={() => {
                          setUserMenuOpen(false);
                          handleTabChange('dashboard');
                        }}
                        className="mt-2 flex w-full items-center gap-2 rounded-xl px-3 py-2 text-xs font-bold text-white/85 transition hover:bg-white/10 cursor-pointer"
                      >
                        <ClipboardList className="h-4 w-4 text-emerald-300" />
                        {t('Dashboard')}
                      </button>
                      <button
                        type="button"
                        onClick={() => {
                          setUserMenuOpen(false);
                          onRequireAuth('login');
                        }}
                        className="mt-1 flex w-full items-center gap-2 rounded-xl px-3 py-2 text-xs font-bold text-white/85 transition hover:bg-white/10 cursor-pointer"
                      >
                        <LogIn className="h-4 w-4 text-amber-300" />
                        {t('Switch Role')}
                      </button>
                      <button
                        type="button"
                        onClick={() => {
                          setUserMenuOpen(false);
                          onLogout();
                        }}
                        className="mt-1 flex w-full items-center gap-2 rounded-xl px-3 py-2 text-xs font-bold text-amber-300 transition hover:bg-amber-500/10 cursor-pointer"
                      >
                        <LogOut className="h-4 w-4" />
                        {t('Sign Out')}
                      </button>
                    </>
                  ) : null}
                </div>
              )}
            </div>

            <LanguageSelector />
            <ThemeToggleButton />
          </div>
        </div>
      </header>

      {resetToast && (
        <div className="fixed right-4 bottom-4 z-[80] flex items-center gap-2 rounded-xl border border-emerald-400/40 bg-[#0d1417] px-4 py-3 text-xs font-bold text-emerald-200 shadow-2xl">
          <AlertCircle className="h-4 w-4" /> Demo data reset — reloading…
        </div>
      )}

      {/* Body layout: Persistent Left Sidebar + Main View */}
      <div className="flex min-h-[calc(100vh-68px)]">
        {/* Desktop Left Sidebar */}
        <aside
          className={`hidden shrink-0 border-r border-white/10 bg-[#090f12] transition-all duration-200 lg:block ${
            sidebarCompact ? 'w-[68px]' : 'w-60'
          }`}
        >
          <div className="sticky top-[68px] max-h-[calc(100vh-68px)] overflow-y-auto">
            {renderSidebarNav(sidebarCompact)}
          </div>
        </aside>

        {/* Mobile Slide-Over Drawer */}
        {mobileMenuOpen && (
          <div className="fixed inset-0 z-50 flex lg:hidden">
            <div className="w-72 max-w-[85vw] overflow-y-auto border-r border-white/12 bg-[#090f12] shadow-2xl">
              <div className="flex items-center justify-between border-b border-white/10 px-4 py-3">
                <span className="text-xs font-extrabold tracking-wider text-emerald-300 uppercase">
                  T2T Menu
                </span>
                <button
                  type="button"
                  onClick={() => setMobileMenuOpen(false)}
                  aria-label="Close navigation"
                  className="rounded-lg p-1 text-white/70 hover:text-white cursor-pointer"
                >
                  <X className="h-5 w-5" />
                </button>
              </div>
              <div className="flex flex-wrap gap-1 border-b border-white/10 p-3">
                <button
                  type="button"
                  onClick={() => {
                    setMobileMenuOpen(false);
                    onExitToHome();
                  }}
                  className="inline-flex items-center gap-1 rounded-full bg-white/[0.06] px-3 py-1.5 text-xs font-bold text-white/85"
                >
                  <HomeIcon className="h-3.5 w-3.5" /> {t('Home')}
                </button>
                <button
                  type="button"
                  onClick={() => {
                    setMobileMenuOpen(false);
                    onExitToHome('platform-features');
                  }}
                  className="inline-flex items-center gap-1 rounded-full bg-white/[0.06] px-3 py-1.5 text-xs font-bold text-white/85"
                >
                  <Sparkles className="h-3.5 w-3.5" /> {t('Features')}
                </button>
              </div>
              <div className="border-b border-white/10 p-3">{renderRoleSwitcher()}</div>
              {renderSidebarNav(false)}
            </div>
            <div
              className="flex-1 bg-black/60 backdrop-blur-sm"
              onClick={() => setMobileMenuOpen(false)}
            />
          </div>
        )}

        {/* Active Route Content */}
        <main className="min-w-0 flex-1 overflow-x-hidden pb-12">
          {activeTab === 'marketplace' && (
            <MarketplaceView
              isAuthenticated={isAuthenticated}
              currentUserId={currentUserId}
              onRequireAuth={() => onRequireAuth('login')}
            />
          )}
          {activeTab === 'repair' && (
            <RepairRecycleView
              isAuthenticated={isAuthenticated}
              currentUserId={currentUserId}
              onRequireAuth={() => onRequireAuth('login')}
            />
          )}
          {activeTab === 'biowaste' && (
            <BiowasteView
              isAuthenticated={isAuthenticated}
              currentUserId={currentUserId}
              onRequireAuth={() => onRequireAuth('login')}
            />
          )}
          {activeTab === 'scrap' && (
            <ScrapCollectionView
              isAuthenticated={isAuthenticated}
              currentUserId={currentUserId}
              onRequireAuth={() => onRequireAuth('login')}
              onInspectTrace={handleInspectTrace}
            />
          )}
          {activeTab === 'explore' && <ExploreHeatmapView />}
          {activeTab === 'ai_lab' && <AiWasteLabView onNavigate={handleTabChange} />}
          {activeTab === 'qr_ai' && <QrAiView onNavigate={handleTabChange} />}
          {activeTab === 'requests' && <RequestsView />}
          {activeTab === 'plans' && <PlansView />}
          {activeTab === 'construction' && <ConstructionView />}
          {activeTab === 'orders' && <OrdersView />}
          {activeTab === 'quality' && <QualityAssessmentView />}
          {activeTab === 'console' && <SecurityConsoleView />}
          {activeTab === 'ledger' && <EvidenceLedgerView />}
          {activeTab === 'analytics' && <AnalyticsView />}
          {activeTab === 'cases' && <CasesAndPolicyView />}
          {activeTab === 'legal' && <PolicyLibraryView />}
          {activeTab === 'traceability' && (
            <TraceabilityView pickups={pickups} initialTrackingId={traceFocusId} />
          )}
          {activeTab === 'dashboard' &&
            (isAuthenticated && user ? (
              activeRole === 'admin' ? (
                <AdminDashboard user={user} activeRole={activeRole} onSwitchRole={onRoleChange} />
              ) : (
                <DashboardView user={user} activeRole={activeRole} onSwitchRole={onRoleChange} />
              )
            ) : (
              <div className="mx-auto max-w-2xl px-4 py-24 text-center">
                <h1 className="text-2xl font-extrabold text-white">Choose a workspace role</h1>
                <p className="mt-2 text-sm text-white/60">
                  No email or password required — select a role to open its personalised dashboard.
                </p>
                <div className="mt-5 flex justify-center">
                  <button
                    type="button"
                    onClick={() => onRequireAuth('login')}
                    className="rounded-xl bg-[#1db947] px-5 py-2.5 text-sm font-extrabold text-white hover:brightness-110 cursor-pointer"
                  >
                    {t('Switch Role')}
                  </button>
                </div>
              </div>
            ))}
        </main>
      </div>
      <AiCopilotWidget
        activeTab={activeTab}
        activeRole={activeRole}
        onNavigate={handleTabChange}
      />
    </div>
  );
};
