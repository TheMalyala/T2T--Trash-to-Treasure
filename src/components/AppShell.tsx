import React, { useState } from 'react';
import {
  Leaf,
  LogOut,
  Menu,
  ShoppingBag,
  Truck,
  Wrench,
  X,
} from 'lucide-react';
import type {
  AppTab,
  MarketplaceListing,
  PickupRequest,
  UserRole,
} from '../types';
import type { CreateListingPayload } from '../services/api';
import { BiowasteView } from './BiowasteView';
import { BrandLogo } from './BrandLogo';
import { MarketplaceView } from './MarketplaceView';
import { RepairRecycleView } from './RepairRecycleView';
import { ScrapCollectionView } from './ScrapCollectionView';
import { TraceabilityView } from './TraceabilityView';

interface AppShellProps {
  activeTab: AppTab;
  onTabChange: (tab: AppTab) => void;
  onExitToHome: () => void;
  userRole: UserRole;
  onRoleChange: (role: UserRole) => void;
  listings: MarketplaceListing[];
  onAddListing: (payload: CreateListingPayload) => void;
  pickups: PickupRequest[];
  onBookPickup: (pickup: PickupRequest) => void;
}

const NAV_ITEMS: { id: AppTab; label: string; icon: React.ComponentType<{ className?: string }> }[] = [
  { id: 'marketplace', label: 'Marketplace Buy/Sell', icon: ShoppingBag },
  { id: 'repair', label: 'Repair/Recycle', icon: Wrench },
  { id: 'biowaste', label: 'Biowaste', icon: Leaf },
  { id: 'scrap', label: 'Scrap waste', icon: Truck },
];

const BASE_ROLES: UserRole[] = ['Producer', 'Consumer', 'Collector'];
const SCRAP_ROLES: UserRole[] = ['Producer', 'Municipal'];

const ROLE_DOT_COLORS: Record<UserRole, string> = {
  Producer: '#f7c552',
  Collector: '#ff6a1a',
  Consumer: '#f2352c',
  Municipal: '#38bdf8',
};

const rolesForTab = (tab: AppTab): UserRole[] => (tab === 'scrap' ? SCRAP_ROLES : BASE_ROLES);

export const AppShell: React.FC<AppShellProps> = ({
  activeTab,
  onTabChange,
  onExitToHome,
  userRole,
  onRoleChange,
  listings,
  onAddListing,
  pickups,
  onBookPickup,
}) => {
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [traceFocusId, setTraceFocusId] = useState<string | null>(null);

  const visibleRoles = rolesForTab(activeTab);

  const handleTabChange = (tab: AppTab) => {
    if (!rolesForTab(tab).includes(userRole)) {
      onRoleChange('Producer');
    }
    onTabChange(tab);
  };

  const handleInspectTrace = (trackingId: string) => {
    setTraceFocusId(trackingId);
    handleTabChange('traceability');
  };

  return (
    <div className="min-h-screen bg-[#070b0d] text-white">
      {/* Persistent Application Header */}
      <header className="sticky top-0 z-50 border-b border-white/10 bg-[#070b0d]/85 backdrop-blur-xl">
        <div className="mx-auto flex h-16 max-w-7xl items-center justify-between gap-4 px-4 sm:h-[72px] sm:px-6 lg:px-8">
          <div className="flex items-center gap-6">
            <BrandLogo theme="dark" onClick={onExitToHome} />

            {/* Desktop Primary Options */}
            <nav className="hidden items-center gap-1 lg:flex">
              {NAV_ITEMS.map((item) => {
                const Icon = item.icon;
                const active = activeTab === item.id;
                return (
                  <button
                    key={item.id}
                    type="button"
                    onClick={() => handleTabChange(item.id)}
                    className={`inline-flex items-center gap-2 rounded-full px-4 py-2 text-xs font-extrabold transition cursor-pointer ${
                      active
                        ? 'bg-[#1db947] text-white shadow-[0_0_20px_rgba(29,185,71,0.35)]'
                        : 'text-white/75 hover:bg-white/10 hover:text-white'
                    }`}
                  >
                    <Icon className="h-3.5 w-3.5" />
                    <span>{item.label}</span>
                  </button>
                );
              })}
            </nav>
          </div>

          {/* Right Controls: Role Switcher + Home */}
          <div className="hidden items-center gap-3 md:flex">
            <div className="flex items-center gap-1 rounded-full border border-white/12 bg-white/[0.04] p-1">
              {visibleRoles.map((role) => {
                const active = userRole === role;
                return (
                  <button
                    key={role}
                    type="button"
                    onClick={() => onRoleChange(role)}
                    className={`inline-flex items-center gap-1.5 rounded-full px-3 py-1 text-[11px] font-bold transition cursor-pointer ${
                      active ? 'bg-white text-[#07110b]' : 'text-white/65 hover:text-white'
                    }`}
                  >
                    <span
                      className="h-1.5 w-1.5 rounded-full"
                      style={{ backgroundColor: ROLE_DOT_COLORS[role] }}
                    />
                    {role}
                  </button>
                );
              })}
            </div>

            <button
              type="button"
              onClick={onExitToHome}
              className="inline-flex items-center gap-1.5 rounded-full border border-white/12 bg-white/5 px-3.5 py-2 text-xs font-bold text-white/80 transition hover:bg-white/15 hover:text-white cursor-pointer"
              title="Back to Home"
            >
              <LogOut className="h-3.5 w-3.5" />
              <span>Home</span>
            </button>
          </div>

          {/* Mobile Drawer Trigger */}
          <button
            type="button"
            onClick={() => setMobileMenuOpen((v) => !v)}
            className="flex h-10 w-10 items-center justify-center rounded-xl border border-white/12 bg-white/5 text-white lg:hidden cursor-pointer"
            aria-label="Toggle Menu"
          >
            {mobileMenuOpen ? <X className="h-5 w-5" /> : <Menu className="h-5 w-5" />}
          </button>
        </div>

        {/* Mobile Nav Menu */}
        {mobileMenuOpen && (
          <div className="border-t border-white/10 bg-[#080d10] px-4 py-4 lg:hidden">
            <div className="grid grid-cols-2 gap-2">
              {NAV_ITEMS.map((item) => {
                const Icon = item.icon;
                const active = activeTab === item.id;
                return (
                  <button
                    key={item.id}
                    type="button"
                    onClick={() => {
                      handleTabChange(item.id);
                      setMobileMenuOpen(false);
                    }}
                    className={`flex items-center gap-2 rounded-xl px-3.5 py-3 text-xs font-extrabold cursor-pointer ${
                      active ? 'bg-[#1db947] text-white' : 'bg-white/[0.05] text-white/80'
                    }`}
                  >
                    <Icon className="h-4 w-4" />
                    <span>{item.label}</span>
                  </button>
                );
              })}
            </div>

            <div className="mt-3 flex flex-wrap items-center justify-between gap-2 border-t border-white/10 pt-3">
              <div className="flex items-center gap-1 rounded-full bg-white/[0.06] p-1">
                {visibleRoles.map((role) => (
                  <button
                    key={role}
                    type="button"
                    onClick={() => onRoleChange(role)}
                    className={`rounded-full px-3 py-1 text-[11px] font-bold cursor-pointer ${
                      userRole === role ? 'bg-white text-[#07110b]' : 'text-white/65'
                    }`}
                  >
                    {role}
                  </button>
                ))}
              </div>
              <button
                type="button"
                onClick={onExitToHome}
                className="text-xs font-bold text-white/65 hover:text-white cursor-pointer"
              >
                ← Back Home
              </button>
            </div>
          </div>
        )}
      </header>

      {/* Main Active Application View */}
      <main>
        {activeTab === 'marketplace' && (
          <MarketplaceView
            listings={listings}
            onAddListing={onAddListing}
            userRole={userRole}
          />
        )}
        {activeTab === 'scrap' && (
          <ScrapCollectionView
            pickups={pickups}
            onBookPickup={onBookPickup}
            onInspectTrace={handleInspectTrace}
          />
        )}
        {activeTab === 'repair' && <RepairRecycleView />}
        {activeTab === 'biowaste' && <BiowasteView />}
        {activeTab === 'traceability' && (
          <TraceabilityView pickups={pickups} initialTrackingId={traceFocusId} />
        )}
      </main>
    </div>
  );
};
