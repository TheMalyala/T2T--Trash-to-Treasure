import React from 'react';
import { SectionView } from './SectionView';

interface BiowasteViewProps {
  isAuthenticated: boolean;
  currentUserId?: number;
  onRequireAuth: () => void;
}

/** Bio Waste section wired to the backend (section = bio_waste). */
export const BiowasteView: React.FC<BiowasteViewProps> = ({
  isAuthenticated,
  currentUserId,
  onRequireAuth,
}) => (
  <SectionView
    section="bio_waste"
    isAuthenticated={isAuthenticated}
    currentUserId={currentUserId}
    onRequireAuth={onRequireAuth}
  />
);
