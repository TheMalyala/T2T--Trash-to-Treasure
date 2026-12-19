import React, { useEffect, useMemo, useState } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import {
  AlertCircle,
  BadgeCheck,
  CheckCircle2,
  Leaf,
  Loader2,
  MapPin,
  Plus,
  Search,
  ShoppingBag,
  Tag,
  X,
} from 'lucide-react';
import { WASTE_CATEGORIES, WASTE_CATEGORY_META } from '../data/reloopData';
import { reloopApi, type CreateListingPayload } from '../services/api';
import type { MarketplaceListing, MaterialCategory, UserRole } from '../types';

interface MarketplaceViewProps {
  listings: MarketplaceListing[];
  onAddListing: (payload: CreateListingPayload) => void;
  userRole: UserRole;
  isLoading?: boolean;
  errorMessage?: string | null;
}

export const MarketplaceView: React.FC<MarketplaceViewProps> = ({
  listings,
  onAddListing,
  userRole,
  isLoading = false,
  errorMessage = null,
}) => {
  const [query, setQuery] = useState('');
  const [showPostModal, setShowPostModal] = useState(false);
  const [selectedListing, setSelectedListing] = useState<MarketplaceListing | null>(null);
  const [reservedIds, setReservedIds] = useState<string[]>([]);
  const [remoteResults, setRemoteResults] = useState<MarketplaceListing[] | null>(null);
  const [isSearching, setIsSearching] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [actionError, setActionError] = useState<string | null>(null);
  const [actionSuccess, setActionSuccess] = useState<string | null>(null);

  // Post listing form state
  const [newTitle, setNewTitle] = useState('');
  const [newMaterial, setNewMaterial] = useState<MaterialCategory>('carton waste');
  const [newQty, setNewQty] = useState('500');
  const [newPrice, setNewPrice] = useState('14');
  const [newType, setNewType] = useState<'sell' | 'buy'>(userRole === 'Consumer' ? 'buy' : 'sell');
  const [newLocation, setNewLocation] = useState('');

  // Query backend whenever the search text changes
  useEffect(() => {
    if (!query.trim()) {
      setRemoteResults(null);
      return;
    }
    let cancelled = false;
    setIsSearching(true);
    const timer = window.setTimeout(async () => {
      try {
        const res = await reloopApi.getListings({ q: query });
        if (!cancelled) setRemoteResults(res);
      } catch {
        // Fallback to filtering already-loaded listings if backend unreachable
        if (!cancelled) setRemoteResults(null);
      } finally {
        if (!cancelled) setIsSearching(false);
      }
    }, 220);
    return () => {
      cancelled = true;
      window.clearTimeout(timer);
    };
  }, [query]);

  const filtered = useMemo(() => {
    if (remoteResults !== null) return remoteResults;
    return listings.filter((item) => {
      if (query.trim()) {
        const q = query.toLowerCase();
        return (
          item.title.toLowerCase().includes(q) ||
          item.seller.toLowerCase().includes(q) ||
          item.material.toLowerCase().includes(q) ||
          item.location.toLowerCase().includes(q)
        );
      }
      return true;
    });
  }, [remoteResults, listings, query]);

  const handleCreateListing = async (e: React.FormEvent) => {
    e.preventDefault();
    const qty = Math.max(20, Number(newQty) || 250);
    const price = Math.max(1, Number(newPrice) || WASTE_CATEGORY_META[newMaterial].avgRatePerKg);
    setActionError(null);
    setIsSubmitting(true);
    try {
      await onAddListing({
        title:
          newTitle.trim() ||
          `${newType === 'buy' ? 'WANTED: ' : ''}${WASTE_CATEGORY_META[newMaterial].label} Lot (${qty} kg)`,
        material: newMaterial,
        seller: userRole === 'Consumer' ? 'Verified Mill Buyer' : `Your ${userRole} Account`,
        sellerRole:
          userRole === 'Collector' ? 'Collector' : userRole === 'Municipal' ? 'Municipal' : 'Producer',
        location: newLocation.trim(),
        quantityKg: qty,
        pricePerKg: price,
        grade: 'Sorted',
        description: 'Freshly listed through ReLoop Exchange with QR-ready traceability enabled.',
        type: newType,
      });
      setNewTitle('');
      setShowPostModal(false);
      setActionSuccess('Listing published to PostgreSQL exchange.');
      window.setTimeout(() => setActionSuccess(null), 4000);
    } catch (err) {
      setActionError(err instanceof Error ? err.message : 'Could not publish listing.');
    } finally {
      setIsSubmitting(false);
    }
  };

  const handleConfirmDeal = async (listing: MarketplaceListing) => {
    setActionError(null);
    setIsSubmitting(true);
    try {
      if (listing.numericId != null) {
        await reloopApi.makeOffer({
          materialId: listing.numericId,
          quantityKg: listing.quantityKg,
          offeredPricePerKg: listing.pricePerKg,
          message: `Submitted via ReLoop Marketplace as ${userRole}.`,
        });
      }
      setReservedIds((prev) => [...prev, listing.id]);
      setSelectedListing(null);
      setActionSuccess(`Offer recorded for "${listing.title}".`);
      window.setTimeout(() => setActionSuccess(null), 4000);
    } catch (err) {
      setActionError(err instanceof Error ? err.message : 'Failed to submit offer.');
    } finally {
      setIsSubmitting(false);
    }
  };

  return (
    <div className="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
      {/* Section Header */}
      <div className="flex flex-col justify-between gap-4 sm:flex-row sm:items-end">
        <div>
          <span className="inline-flex items-center gap-1.5 rounded-full bg-emerald-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-emerald-300 uppercase">
            <ShoppingBag className="h-3.5 w-3.5" />
            Circular Exchange
          </span>
          <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
            Buy / Sell Marketplace
          </h1>
          <p className="mt-1 max-w-2xl text-sm font-medium text-white/65">
            List what you don&apos;t need, find what you do. Fast, direct buying and selling without
            the hassle.
          </p>
        </div>

        <button
          type="button"
          onClick={() => {
            setNewType(userRole === 'Consumer' ? 'buy' : 'sell');
            setShowPostModal(true);
          }}
          className="inline-flex shrink-0 items-center justify-center gap-2 rounded-xl bg-gradient-to-r from-[#1db947] to-[#15983a] px-5 py-3 text-sm font-extrabold text-white shadow-lg shadow-emerald-950/50 transition hover:brightness-110 cursor-pointer"
        >
          <Plus className="h-4 w-4" />
          <span>{userRole === 'Consumer' ? 'Post Buy Demand' : 'List Material Lot'}</span>
        </button>
      </div>

      {/* Controls Bar */}
      <div className="mt-7 flex flex-col gap-3 rounded-2xl border border-white/10 bg-white/[0.04] p-3 backdrop-blur-xl md:flex-row md:items-center">
        <div className="relative flex-1">
          <Search className="pointer-events-none absolute top-1/2 left-3.5 h-4 w-4 -translate-y-1/2 text-white/45" />
          <input
            type="text"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Search carton, e-waste, supplier..."
            className="w-full rounded-xl border border-white/10 bg-black/40 py-2.5 pr-4 pl-10 text-sm font-medium text-white placeholder-white/40 outline-none focus:border-emerald-400/60"
          />
        </div>
      </div>

      {/* Status feedback banners */}
      {(errorMessage || actionError) && (
        <div className="mt-4 flex items-center gap-2 rounded-xl border border-red-400/30 bg-red-500/10 px-4 py-2.5 text-xs font-semibold text-red-200">
          <AlertCircle className="h-4 w-4 shrink-0 text-red-400" />
          <span>{actionError ?? errorMessage}</span>
        </div>
      )}
      {actionSuccess && (
        <div className="mt-4 flex items-center gap-2 rounded-xl border border-emerald-400/30 bg-emerald-500/12 px-4 py-2.5 text-xs font-semibold text-emerald-200">
          <CheckCircle2 className="h-4 w-4 shrink-0 text-[#1db947]" />
          <span>{actionSuccess}</span>
        </div>
      )}

      {/* Listings Grid */}
      {(isLoading || isSearching) && filtered.length === 0 ? (
        <div className="mt-10 flex items-center justify-center gap-2 py-16 text-sm font-semibold text-white/65">
          <Loader2 className="h-5 w-5 animate-spin text-[#1db947]" />
          <span>Loading live exchange listings from Serverpod...</span>
        </div>
      ) : (
      <div className="mt-7 grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
        {filtered.map((item) => {
          const meta = WASTE_CATEGORY_META[item.material];
          const reserved = reservedIds.includes(item.id);
          const totalValue = Math.round(item.quantityKg * item.pricePerKg);

          return (
            <motion.article
              key={item.id}
              layout
              initial={{ opacity: 0, y: 12 }}
              animate={{ opacity: 1, y: 0 }}
              className="group flex flex-col rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5 shadow-lg transition hover:border-emerald-400/35 hover:bg-[#10191d]"
            >
              <div className="flex items-start justify-between gap-2">
                <div className="flex flex-wrap items-center gap-1.5">
                  <span
                    className={`rounded-full px-2.5 py-0.5 text-[10px] font-extrabold tracking-wide uppercase ${
                      item.type === 'buy'
                        ? 'bg-amber-500/20 text-amber-300'
                        : 'bg-emerald-500/20 text-emerald-300'
                    }`}
                  >
                    {item.type === 'buy' ? 'Wanted' : 'For Sale'}
                  </span>
                  <span className="inline-flex items-center gap-1 rounded-full bg-white/[0.07] px-2.5 py-0.5 text-[10px] font-bold text-white/80">
                    <span
                      className="h-1.5 w-1.5 rounded-full"
                      style={{ backgroundColor: meta.color }}
                    />
                    {meta.shortLabel}
                  </span>
                  <span className="rounded-full bg-white/[0.05] px-2 py-0.5 text-[10px] font-bold text-white/60">
                    {item.grade}
                  </span>
                </div>
                <span className="shrink-0 text-[11px] font-medium text-white/45">
                  {item.postedAgo}
                </span>
              </div>

              <h3 className="mt-3 text-base leading-snug font-extrabold text-white">
                {item.title}
              </h3>
              <p className="mt-1.5 line-clamp-2 text-xs leading-relaxed text-white/60">
                {item.description}
              </p>

              <div className="mt-4 flex items-center gap-2 text-xs font-semibold text-white/80">
                <span>{item.seller}</span>
                {item.verified && <BadgeCheck className="h-4 w-4 text-[#1db947]" />}
              </div>
              <div className="mt-1 flex items-center gap-1.5 text-xs text-white/50">
                <MapPin className="h-3.5 w-3.5" />
                <span>{item.location}</span>
              </div>

              <div className="mt-4 grid grid-cols-2 gap-2 rounded-xl border border-white/[0.07] bg-black/30 p-3">
                <div>
                  <span className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                    Quantity
                  </span>
                  <p className="text-sm font-extrabold text-white">
                    {item.quantityKg.toLocaleString()} kg
                  </p>
                </div>
                <div className="text-right">
                  <span className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                    Rate
                  </span>
                  <p className="text-sm font-extrabold text-[#f7c552]">
                    ₹{item.pricePerKg} / kg
                  </p>
                </div>
              </div>

              <div className="mt-3 flex items-center justify-between text-[11px] font-semibold text-emerald-300/90">
                <span className="inline-flex items-center gap-1">
                  <Leaf className="h-3.5 w-3.5" />
                  {item.co2OffsetKg.toLocaleString()} kg CO₂ saved
                </span>
                <span className="text-white/55">Est. ₹{totalValue.toLocaleString()}</span>
              </div>

              <button
                type="button"
                disabled={reserved}
                onClick={() => setSelectedListing(item)}
                className={`mt-4 flex w-full items-center justify-center gap-2 rounded-xl px-4 py-2.5 text-xs font-extrabold transition cursor-pointer ${
                  reserved
                    ? 'bg-emerald-500/20 text-emerald-300 cursor-default'
                    : item.type === 'buy'
                      ? 'bg-[#f7c552] text-[#171204] hover:brightness-105'
                      : 'bg-white text-[#07110b] hover:bg-[#1db947] hover:text-white'
                }`}
              >
                {reserved ? (
                  <>
                    <CheckCircle2 className="h-4 w-4" />
                    <span>Request Submitted</span>
                  </>
                ) : (
                  <>
                    <Tag className="h-3.5 w-3.5" />
                    <span>{item.type === 'buy' ? 'Fulfill This Order' : 'Buy / Make Offer'}</span>
                  </>
                )}
              </button>
            </motion.article>
          );
        })}
      </div>
      )}

      {!isLoading && !isSearching && filtered.length === 0 && (
        <div className="mt-10 rounded-2xl border border-dashed border-white/15 py-16 text-center">
          <p className="text-sm font-bold text-white/70">No matching lots found for your filter.</p>
          <button
            type="button"
            onClick={() => setQuery('')}
            className="mt-3 rounded-full bg-white/10 px-4 py-2 text-xs font-bold text-white hover:bg-white/20 cursor-pointer"
          >
            Clear Search
          </button>
        </div>
      )}

      {/* Reserve / Make Offer Modal */}
      <AnimatePresence>
        {selectedListing && (
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            className="fixed inset-0 z-50 flex items-center justify-center bg-black/75 p-4 backdrop-blur-sm"
            onClick={() => setSelectedListing(null)}
          >
            <motion.div
              initial={{ scale: 0.94, opacity: 0, y: 12 }}
              animate={{ scale: 1, opacity: 1, y: 0 }}
              exit={{ scale: 0.95, opacity: 0 }}
              onClick={(e) => e.stopPropagation()}
              className="w-full max-w-md rounded-2xl border border-white/15 bg-[#0e1619] p-6 text-white shadow-2xl"
            >
              <div className="flex items-start justify-between gap-3">
                <div>
                  <span className="text-[11px] font-extrabold tracking-wider text-emerald-300 uppercase">
                    Confirm Exchange Interest
                  </span>
                  <h3 className="mt-1 text-lg font-extrabold text-white">
                    {selectedListing.title}
                  </h3>
                </div>
                <button
                  type="button"
                  onClick={() => setSelectedListing(null)}
                  className="rounded-full bg-white/10 p-1.5 text-white/70 hover:text-white cursor-pointer"
                >
                  <X className="h-4 w-4" />
                </button>
              </div>

              <div className="mt-4 space-y-2 rounded-xl border border-white/10 bg-black/30 p-4 text-xs">
                <div className="flex justify-between">
                  <span className="text-white/55">Counterparty</span>
                  <span className="font-bold">{selectedListing.seller}</span>
                </div>
                <div className="flex justify-between">
                  <span className="text-white/55">Volume</span>
                  <span className="font-bold">{selectedListing.quantityKg.toLocaleString()} kg</span>
                </div>
                <div className="flex justify-between">
                  <span className="text-white/55">Quoted Rate</span>
                  <span className="font-bold text-[#f7c552]">₹{selectedListing.pricePerKg} / kg</span>
                </div>
                <div className="flex justify-between border-t border-white/10 pt-2">
                  <span className="text-white/55">Estimated Lot Value</span>
                  <span className="text-sm font-extrabold text-emerald-300">
                    ₹{Math.round(selectedListing.quantityKg * selectedListing.pricePerKg).toLocaleString()}
                  </span>
                </div>
              </div>

              <p className="mt-3 text-xs leading-relaxed text-white/60">
                Submitting locks a 2-hour smart match window and connects an available ReLoop EV
                collector automatically.
              </p>

              <div className="mt-5 flex gap-2.5">
                <button
                  type="button"
                  onClick={() => setSelectedListing(null)}
                  className="flex-1 rounded-xl border border-white/15 py-2.5 text-xs font-bold text-white/80 hover:bg-white/10 cursor-pointer"
                >
                  Cancel
                </button>
                <button
                  type="button"
                  disabled={isSubmitting}
                  onClick={() => void handleConfirmDeal(selectedListing)}
                  className="inline-flex flex-1 items-center justify-center gap-2 rounded-xl bg-[#1db947] py-2.5 text-xs font-extrabold text-white hover:brightness-110 disabled:opacity-60 cursor-pointer"
                >
                  {isSubmitting && <Loader2 className="h-3.5 w-3.5 animate-spin" />}
                  <span>Confirm & Match</span>
                </button>
              </div>
            </motion.div>
          </motion.div>
        )}
      </AnimatePresence>

      {/* Post New Listing Modal */}
      <AnimatePresence>
        {showPostModal && (
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            className="fixed inset-0 z-50 flex items-center justify-center bg-black/75 p-4 backdrop-blur-sm"
            onClick={() => setShowPostModal(false)}
          >
            <motion.form
              initial={{ scale: 0.94, opacity: 0, y: 12 }}
              animate={{ scale: 1, opacity: 1, y: 0 }}
              exit={{ scale: 0.95, opacity: 0 }}
              onClick={(e) => e.stopPropagation()}
              onSubmit={handleCreateListing}
              className="w-full max-w-lg rounded-2xl border border-white/15 bg-[#0e1619] p-6 text-white shadow-2xl"
            >
              <div className="flex items-center justify-between">
                <h3 className="text-xl font-extrabold">Publish Marketplace Lot</h3>
                <button
                  type="button"
                  onClick={() => setShowPostModal(false)}
                  className="rounded-full bg-white/10 p-1.5 text-white/70 hover:text-white cursor-pointer"
                >
                  <X className="h-4 w-4" />
                </button>
              </div>

              <div className="mt-4 flex gap-2 rounded-xl bg-black/35 p-1">
                {(['sell', 'buy'] as const).map((tp) => (
                  <button
                    key={tp}
                    type="button"
                    onClick={() => setNewType(tp)}
                    className={`flex-1 rounded-lg py-2 text-xs font-extrabold transition cursor-pointer ${
                      newType === tp ? 'bg-white text-[#07110b]' : 'text-white/65'
                    }`}
                  >
                    {tp === 'sell' ? 'Sell Supply' : 'Post Buy Demand'}
                  </button>
                ))}
              </div>

              <div className="mt-4 space-y-3.5 text-xs">
                <div>
                  <label className="mb-1 block font-bold text-white/75">Listing Title</label>
                  <input
                    type="text"
                    value={newTitle}
                    onChange={(e) => setNewTitle(e.target.value)}
                    placeholder="e.g., Baled Office Paper & Cardboard"
                    className="w-full rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                  />
                </div>

                <div className="grid grid-cols-2 gap-3">
                  <div>
                    <label className="mb-1 block font-bold text-white/75">Material</label>
                    <select
                      value={newMaterial}
                      onChange={(e) => {
                        const m = e.target.value as MaterialCategory;
                        setNewMaterial(m);
                        setNewPrice(String(WASTE_CATEGORY_META[m].avgRatePerKg));
                      }}
                      className="w-full rounded-xl border border-white/15 bg-[#0b1214] px-3 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                    >
                      {WASTE_CATEGORIES.map((m) => (
                        <option key={m} value={m}>
                          {WASTE_CATEGORY_META[m].label}
                        </option>
                      ))}
                    </select>
                  </div>
                  <div>
                    <label className="mb-1 block font-bold text-white/75">Pickup Location</label>
                    <input
                      type="text"
                      value={newLocation}
                      onChange={(e) => setNewLocation(e.target.value)}
                      className="w-full rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                    />
                  </div>
                </div>

                <div className="grid grid-cols-2 gap-3">
                  <div>
                    <label className="mb-1 block font-bold text-white/75">Quantity (kg)</label>
                    <input
                      type="number"
                      min="20"
                      value={newQty}
                      onChange={(e) => setNewQty(e.target.value)}
                      className="w-full rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                    />
                  </div>
                  <div>
                    <label className="mb-1 block font-bold text-white/75">Price (₹ / kg)</label>
                    <input
                      type="number"
                      min="1"
                      step="0.5"
                      value={newPrice}
                      onChange={(e) => setNewPrice(e.target.value)}
                      className="w-full rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                    />
                  </div>
                </div>
              </div>

              <div className="mt-6 flex gap-2.5">
                <button
                  type="button"
                  onClick={() => setShowPostModal(false)}
                  className="flex-1 rounded-xl border border-white/15 py-2.5 text-xs font-bold text-white/80 hover:bg-white/10 cursor-pointer"
                >
                  Cancel
                </button>
                <button
                  type="submit"
                  disabled={isSubmitting}
                  className="inline-flex flex-1 items-center justify-center gap-2 rounded-xl bg-[#1db947] py-2.5 text-xs font-extrabold text-white hover:brightness-110 disabled:opacity-60 cursor-pointer"
                >
                  {isSubmitting && <Loader2 className="h-3.5 w-3.5 animate-spin" />}
                  <span>Publish Live</span>
                </button>
              </div>
            </motion.form>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
};
