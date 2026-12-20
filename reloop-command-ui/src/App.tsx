import { useEffect, useState } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import { AppShell } from './components/AppShell';
import { AuthModal } from './components/AuthModal';
import { LandingHeader } from './components/LandingHeader';
import { LandingNetwork } from './components/LandingNetwork';
import { PlatformFeatures } from './components/PlatformFeatures';
import { TraceabilityFlow } from './components/TraceabilityFlow';
import { reloopApi, type AnalyticsSummaryDto, type AuthResponseDto } from './services/api';
import type { AccountRole, AppTab, AuthUser } from './types';

type PageRoute =
  | { page: 'home' }
  | { page: 'how-it-loops' }
  | { page: 'features' }
  | { page: 'app'; tab: AppTab };

const VALID_TABS: AppTab[] = [
  'marketplace', 'repair', 'biowaste', 'scrap', 'explore', 'qr_ai', 'ai_lab',
  'requests', 'plans', 'traceability', 'construction', 'orders',
  'quality', 'console', 'ledger', 'analytics', 'cases', 'legal', 'dashboard',
];

function parseRoute(pathname: string): PageRoute {
  if (pathname === '/how-it-loops') return { page: 'how-it-loops' };
  if (pathname === '/features') return { page: 'features' };
  if (pathname.startsWith('/app/')) {
    const tab = pathname.slice(5).split('/')[0] as AppTab;
    return { page: 'app', tab: VALID_TABS.includes(tab) ? tab : 'marketplace' };
  }
  return { page: 'home' };
}

function routePath(r: PageRoute): string {
  if (r.page === 'home') return '/';
  if (r.page === 'how-it-loops') return '/how-it-loops';
  if (r.page === 'features') return '/features';
  return `/app/${r.tab}`;
}

const ACCOUNT_ROLES: AccountRole[] = ['producer', 'consumer', 'collector', 'admin'];
function resolveRole(user: AuthUser): AccountRole {
  const primary = user.primaryRole?.toLowerCase() as AccountRole;
  if (user.roles?.includes(primary)) return primary;
  const first = user.roles?.find((r) => ACCOUNT_ROLES.includes(r as AccountRole));
  return (first as AccountRole | undefined) ?? 'producer';
}

export function App() {
  const [route, setRoute] = useState<PageRoute>(() => parseRoute(window.location.pathname));
  const [user, setUser] = useState<AuthUser | null>(null);
  const [activeRole, setActiveRole] = useState<AccountRole>('producer');
  const [authOpen, setAuthOpen] = useState(false);
  const [authMode, setAuthMode] = useState<'login' | 'register'>('login');
  const [summary, setSummary] = useState<AnalyticsSummaryDto | null>(null);

  const navigate = (next: PageRoute) => {
    const path = routePath(next);
    if (window.location.pathname !== path) {
      window.history.pushState({}, '', path);
    }
    setRoute(next);
    window.scrollTo({ top: 0, behavior: 'instant' });
  };

  useEffect(() => {
    const onPop = () => setRoute(parseRoute(window.location.pathname));
    window.addEventListener('popstate', onPop);
    return () => window.removeEventListener('popstate', onPop);
  }, []);

  // Load real user profile & live DB summary from PostgreSQL API
  useEffect(() => {
    reloopApi
      .me()
      .then((me) => {
        setUser(me);
        setActiveRole(resolveRole(me));
      })
      .catch(() => undefined);
    reloopApi.getAnalyticsSummary().then(setSummary).catch(() => undefined);
  }, [route.page]);

  const handleEnterApp = (tab: AppTab = 'marketplace') => navigate({ page: 'app', tab });
  const handleExitToHome = (sectionId?: string) => {
    if (sectionId === 'how-it-loops') navigate({ page: 'how-it-loops' });
    else if (sectionId === 'platform-features') navigate({ page: 'features' });
    else navigate({ page: 'home' });
  };

  const handleSwitchRole = async (role: AccountRole) => {
    setActiveRole(role);
    try {
      const res = await reloopApi.switchRole(role);
      setUser(res.user);
      setActiveRole(resolveRole(res.user));
    } catch { /* ignore */ }
  };

  const handleAuthenticated = (res: AuthResponseDto) => {
    setUser(res.user);
    setActiveRole(resolveRole(res.user));
    navigate({ page: 'app', tab: 'marketplace' });
  };

  const handleLogout = async () => {
    await reloopApi.logout();
    setUser(null);
    setActiveRole('producer');
  };

  return (
    <>
      <AnimatePresence mode="wait">
        {route.page === 'home' && (
          <motion.div
            key="home"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            transition={{ duration: 0.25 }}
            className="min-h-screen bg-[#070b0d]"
          >
            <LandingHeader
              activePage="home"
              onEnter={() => handleEnterApp('marketplace')}
              onScrollTrace={() => navigate({ page: 'how-it-loops' })}
              onScrollFeatures={() => navigate({ page: 'features' })}
              onScrollTop={() => navigate({ page: 'home' })}
            />
            <LandingNetwork onEnterApp={handleEnterApp} />
            <footer className="border-t border-white/10 bg-[#070b0d] py-8 text-center text-xs font-semibold text-white/55">
              <p>
                T2T — Trash to Treasure · Live PostgreSQL backend ·{' '}
                {summary ? `${summary.events} logged events · ${summary.listings.cnt} active listings` : 'Connecting to database…'}
              </p>
            </footer>
          </motion.div>
        )}

        {route.page === 'how-it-loops' && (
          <motion.div
            key="how-it-loops"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            transition={{ duration: 0.22 }}
            className="min-h-screen bg-[#070b0d] pt-[72px]"
          >
            <LandingHeader
              activePage="how-it-loops"
              onEnter={() => handleEnterApp('marketplace')}
              onScrollTrace={() => navigate({ page: 'how-it-loops' })}
              onScrollFeatures={() => navigate({ page: 'features' })}
              onScrollTop={() => navigate({ page: 'home' })}
            />
            <TraceabilityFlow onEnter={() => handleEnterApp('traceability')} />
            {summary && (
              <section className="mx-auto max-w-6xl px-4 py-12 sm:px-6 lg:px-8">
                <h2 className="text-center text-sm font-extrabold tracking-widest text-emerald-300 uppercase">
                  Live PostgreSQL Snapshot
                </h2>
                <div className="mt-5 grid gap-4 sm:grid-cols-4">
                  {[
                    ['Active Listings', summary.listings.cnt, `${Math.round(summary.listings.kg)} kg listed`],
                    ['Logged Events', summary.events, 'Append-only audit log'],
                    ['Inspections', summary.inspections.cnt, `${summary.inspections.pass} pass · ${summary.inspections.hold} hold`],
                    ['Referrals', summary.referrals, 'Specialist / GHMC tickets'],
                  ].map(([lbl, val, hint]) => (
                    <div key={String(lbl)} className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-5 text-center">
                      <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">{lbl}</p>
                      <p className="mt-1 text-3xl font-extrabold text-white">{val}</p>
                      <p className="mt-1 text-xs text-white/55">{hint}</p>
                    </div>
                  ))}
                </div>
              </section>
            )}
          </motion.div>
        )}

        {route.page === 'features' && (
          <motion.div
            key="features"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            transition={{ duration: 0.22 }}
            className="min-h-screen bg-[#070b0d] pt-[72px]"
          >
            <LandingHeader
              activePage="features"
              onEnter={() => handleEnterApp('marketplace')}
              onScrollTrace={() => navigate({ page: 'how-it-loops' })}
              onScrollFeatures={() => navigate({ page: 'features' })}
              onScrollTop={() => navigate({ page: 'home' })}
            />
            <PlatformFeatures onOpenFeature={handleEnterApp} />
          </motion.div>
        )}

        {route.page === 'app' && (
          <motion.div
            key="app"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            transition={{ duration: 0.2 }}
          >
            <AppShell
              activeTab={route.tab}
              onTabChange={(tab) => navigate({ page: 'app', tab })}
              onExitToHome={handleExitToHome}
              user={user}
              activeRole={activeRole}
              onRoleChange={handleSwitchRole}
              onRequireAuth={(m = 'login') => { setAuthMode(m); setAuthOpen(true); }}
              onLogout={() => void handleLogout()}
            />
          </motion.div>
        )}
      </AnimatePresence>

      <AuthModal
        open={authOpen}
        initialMode={authMode}
        onClose={() => setAuthOpen(false)}
        onAuthenticated={handleAuthenticated}
      />
    </>
  );
}

export default App;
