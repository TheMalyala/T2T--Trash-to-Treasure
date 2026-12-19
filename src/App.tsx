import { useState } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import { AppShell } from './components/AppShell';
import { LandingHeader } from './components/LandingHeader';
import { LandingNetwork } from './components/LandingNetwork';
import { TraceabilityFlow } from './components/TraceabilityFlow';
import { WASTE_CATEGORY_META } from './data/reloopData';
import type { CreateListingPayload } from './services/api';
import type {
  AppTab,
  MarketplaceListing,
  PickupRequest,
  UserRole,
} from './types';

export function App() {
  const [mode, setMode] = useState<'landing' | 'app'>('landing');
  const [activeTab, setActiveTab] = useState<AppTab>('marketplace');
  const [userRole, setUserRole] = useState<UserRole>('Producer');
  const [listings, setListings] = useState<MarketplaceListing[]>([]);
  const [pickups, setPickups] = useState<PickupRequest[]>([]);

  const handleEnterApp = (tab: AppTab = 'marketplace') => {
    setActiveTab(tab);
    setMode('app');
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const handleExitToHome = () => {
    setMode('landing');
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const handleAddListing = (payload: CreateListingPayload) => {
    const listing: MarketplaceListing = {
      id: `lst-${Date.now()}`,
      title: payload.title,
      material: payload.material,
      seller: payload.seller ?? 'ReLoop User',
      sellerRole: payload.sellerRole ?? 'Producer',
      location: payload.location,
      quantityKg: payload.quantityKg,
      pricePerKg: payload.pricePerKg,
      grade: payload.grade ?? 'Sorted',
      verified: true,
      postedAgo: 'Just now',
      description: payload.description ?? '',
      type: payload.type,
      co2OffsetKg: Math.round(payload.quantityKg * WASTE_CATEGORY_META[payload.material].co2Factor),
    };
    setListings((prev) => [listing, ...prev]);
  };

  const scrollToSection = (id: string) => {
    document.getElementById(id)?.scrollIntoView({ behavior: 'smooth' });
  };

  return (
    <AnimatePresence mode="wait">
      {mode === 'landing' ? (
        <motion.div
          key="landing"
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          exit={{ opacity: 0 }}
          transition={{ duration: 0.35 }}
          className="min-h-screen bg-[#070b0d]"
        >
          <LandingHeader
            onEnter={() => handleEnterApp('marketplace')}
            onScrollTrace={() => scrollToSection('how-it-loops')}
            onScrollTop={() => scrollToSection('network-hero')}
          />

          {/* Centerpiece Aerial Animated Circular Economy Network */}
          <LandingNetwork onEnterApp={handleEnterApp} />

          {/* Second Reference Visual: 5-Step Traceability Loop */}
          <TraceabilityFlow onEnter={() => handleEnterApp('marketplace')} />

          {/* Minimal Clean Footer */}
          <footer className="border-t border-white/10 bg-[#070b0d] py-8 text-center text-xs font-semibold text-white/50">
            <p>
              T2T — No waste left behind. The Reason We Exist? We Love the Planet. ❤️
            </p>
          </footer>
        </motion.div>
      ) : (
        <motion.div
          key="app"
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          exit={{ opacity: 0 }}
          transition={{ duration: 0.28 }}
        >
          <AppShell
            activeTab={activeTab}
            onTabChange={setActiveTab}
            onExitToHome={handleExitToHome}
            userRole={userRole}
            onRoleChange={setUserRole}
            listings={listings}
            onAddListing={handleAddListing}
            pickups={pickups}
            onBookPickup={(pk) => setPickups((prev) => [pk, ...prev])}
          />
        </motion.div>
      )}
    </AnimatePresence>
  );
}

export default App;
