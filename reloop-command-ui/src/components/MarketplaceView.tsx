import React from 'react';
import { SectionView } from './SectionView';

interface MarketplaceViewProps {
  isAuthenticated: boolean;
  currentUserId?: number;
  onRequireAuth: () => void;
}

/** Buy / Sell marketplace section wired to the backend (section = buy_sell). */
export const MarketplaceView: React.FC<MarketplaceViewProps> = ({
  isAuthenticated,
  currentUserId,
  onRequireAuth,
}) => (
  <SectionView
    section="buy_sell"
    isAuthenticated={isAuthenticated}
    currentUserId={currentUserId}
    onRequireAuth={onRequireAuth}
  />
);
