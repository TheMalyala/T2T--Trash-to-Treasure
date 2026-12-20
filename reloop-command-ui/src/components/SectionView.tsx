import React, { useCallback, useEffect, useMemo, useState } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import {
  AlertCircle,
  BadgeCheck,
  CheckCircle2,
  Heart,
  Leaf,
  Loader2,
  MapPin,
  Plus,
  Search,
  Sparkles,
  Star,
  Truck,
  User,
  Wrench,
  X,
} from 'lucide-react';
import { SECTION_META, WASTE_CATEGORIES, WASTE_CATEGORY_META } from '../data/reloopData';
import { reloopApi, type AiRecommendationDto } from '../services/api';
import { ExplainableAiPanel } from './ExplainableAiPanel';
import { useUiPreferences } from '../i18n';
import type {
  MarketplaceListing,
  MaterialCategory,
  PublicProfile,
  WasteSection,
} from '../types';
import { ListingFormModal } from './ListingFormModal';

interface SectionViewProps {
  section: WasteSection;
  isAuthenticated: boolean;
  currentUserId?: number;
  onRequireAuth: () => void;
  compact?: boolean;
}

const SECTION_MATERIALS: Record<WasteSection, MaterialCategory[]> = {
  buy_sell: WASTE_CATEGORIES,
  repair_recycle: WASTE_CATEGORIES,
  bio_waste: ['organic waste'],
  scrap_waste: ['residual waste', 'e-waste', 'metal scrap', 'glass waste', 'plastic waste'],
};

const CREATE_LABEL: Record<WasteSection, string> = {
  buy_sell: 'List an Item',
  repair_recycle: 'List for Repair / Recycle',
  bio_waste: 'List Organic Waste',
  scrap_waste: 'Report Residual Waste',
};

const REQUEST_LABEL: Record<WasteSection, string> = {
  buy_sell: 'Submit Purchase Request',
  repair_recycle: 'Submit Repair / Recycle Request',
  bio_waste: 'Request Collection',
  scrap_waste: 'Request Collection',
};

const catMeta = (slug: string) =>
  WASTE_CATEGORY_META[slug as MaterialCategory] ?? {
    label: slug,
    shortLabel: slug,
    color: '#94a3b8',
    avgRatePerKg: 0,
    co2Factor: 1,
  };

export const SectionView: React.FC<SectionViewProps> = ({
  section,
  isAuthenticated,
  currentUserId,
  onRequireAuth,
  compact = false,
}) => {
  const meta = SECTION_META[section];
  const { lang, t } = useUiPreferences();
  const [listings, setListings] = useState<MarketplaceListing[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [query, setQuery] = useState('');
  const [category, setCategory] = useState<string>('all');
  const [condition, setCondition] = useState('all');
  const [locationFilter, setLocationFilter] = useState('');
  const [sortBy, setSortBy] = useState<'newest' | 'price_asc' | 'price_desc'>('newest');
  const [repairMode, setRepairMode] = useState<'all' | 'repair' | 'recycle'>('all');
  const [favouriteIds, setFavouriteIds] = useState<number[]>([]);
  const [showForm, setShowForm] = useState(false);
  const [success, setSuccess] = useState<string | null>(null);
  const [actionError, setActionError] = useState<string | null>(null);

  const [selected, setSelected] = useState<MarketplaceListing | null>(null);
  const [profile, setProfile] = useState<PublicProfile | null>(null);
  const [profileLoading, setProfileLoading] = useState(false);
  const [requestQty, setRequestQty] = useState('');
  const [requestMessage, setRequestMessage] = useState('');
  const [requesting, setRequesting] = useState(false);
  const [listingAi, setListingAi] = useState<AiRecommendationDto | null>(null);
  const [listingAiBusy, setListingAiBusy] = useState(false);

  const loadListings = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      const res = await reloopApi.getListings({
        section,
        q: query.trim() || undefined,
        category: category === 'all' ? undefined : (category as MaterialCategory),
      });
      setListings(res);
    } catch (err) {
      setListings([]);
      setError(err instanceof Error ? err.message : 'Could not load listings from the backend.');
    } finally {
      setLoading(false);
    }
  }, [section, query, category]);

  useEffect(() => {
    const timer = window.setTimeout(() => void loadListings(), 250);
    return () => window.clearTimeout(timer);
  }, [loadListings]);

  useEffect(() => {
    if (!isAuthenticated) {
      setFavouriteIds([]);
      return;
    }
    reloopApi
      .getFavourites()
      .then((favs) =>
        setFavouriteIds(favs.map((f) => f.numericId).filter((n): n is number => n != null)),
      )
      .catch(() => undefined);
  }, [isAuthenticated]);

  useEffect(() => {
    if (!selected) {
      setProfile(null);
      return;
    }
    setRequestQty(String(selected.availableQuantityKg ?? selected.quantityKg));
    setRequestMessage('');
    setActionError(null);
    setListingAi(null);
    if (selected.ownerId != null) {
      setProfileLoading(true);
      reloopApi
        .getPublicProfile(selected.ownerId)
        .then(setProfile)
        .catch(() => setProfile(null))
        .finally(() => setProfileLoading(false));
    }
  }, [selected]);

  const filtered = useMemo(() => {
    let rows = listings;
    if (section === 'repair_recycle' && repairMode !== 'all') {
      rows = rows.filter((l) => (l.subcategory ?? '').toLowerCase() === repairMode);
    }
    if (condition !== 'all') {
      rows = rows.filter((l) => (l.condition ?? '').toLowerCase() === condition.toLowerCase());
    }
    if (locationFilter.trim()) {
      const q = locationFilter.toLowerCase();
      rows = rows.filter(
        (l) =>
          l.location.toLowerCase().includes(q) ||
          (l.locationTag ?? '').toLowerCase().includes(q),
      );
    }
    if (sortBy === 'price_asc') rows = [...rows].sort((a, b) => a.pricePerKg - b.pricePerKg);
    if (sortBy === 'price_desc') rows = [...rows].sort((a, b) => b.pricePerKg - a.pricePerKg);
    return rows;
  }, [listings, section, repairMode, condition, locationFilter, sortBy]);

  const handleFavourite = async (listing: MarketplaceListing) => {
    if (!isAuthenticated) {
      onRequireAuth();
      return;
    }
    if (listing.numericId == null) return;
    const id = listing.numericId;
    const isFav = favouriteIds.includes(id);
    try {
      if (isFav) {
        await reloopApi.removeFavourite(id);
        setFavouriteIds((prev) => prev.filter((x) => x !== id));
      } else {
        await reloopApi.addFavourite(id);
        setFavouriteIds((prev) => [...prev, id]);
      }
    } catch (err) {
      setActionError(err instanceof Error ? err.message : 'Could not update favourite.');
    }
  };

  const handleSubmitRequest = async () => {
    if (!selected || selected.numericId == null) return;
    if (!isAuthenticated) {
      onRequireAuth();
      return;
    }
    const qty = Number(requestQty);
    const maxQty = selected.availableQuantityKg ?? selected.quantityKg;
    if (!Number.isFinite(qty) || qty <= 0) {
      setActionError('Enter a valid quantity.');
      return;
    }
    if (qty > maxQty) {
      setActionError(`Only ${maxQty} ${selected.unit ?? 'kg'} is available.`);
      return;
    }
    setRequesting(true);
    setActionError(null);
    try {
      if (section === 'bio_waste' || section === 'scrap_waste') {
        const pickup = await reloopApi.bookPickup({
          address: selected.location,
          materials: [selected.material],
          estimatedKg: qty,
          slot: 'Tomorrow, 08:00 – 10:30',
          notes: `${meta.shortLabel} collection for "${selected.title}"${requestMessage.trim() ? ` — ${requestMessage.trim()}` : ''}`,
        });
        setSuccess(
          `Collection request submitted (Tracking ID: ${pickup.trackingId}). Track it in Scrap/Collector views.`,
        );
      } else {
        await reloopApi.makeOffer({
          materialId: selected.numericId,
          quantityKg: qty,
          offeredPricePerKg: selected.pricePerKg,
          message:
            requestMessage.trim() ||
            `${section === 'repair_recycle' ? 'Repair/Recycle' : 'Purchase'} request via T2T.`,
        });
        setSuccess(
          `Request submitted for "${selected.title}". Track status in your Dashboard.`,
        );
      }
      setSelected(null);
      window.setTimeout(() => setSuccess(null), 6000);
      void loadListings();
    } catch (err) {
      setActionError(err instanceof Error ? err.message : 'Could not submit request.');
    } finally {
      setRequesting(false);
    }
  };

  return (
    <div className={compact ? '' : 'mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8'}>
      {!compact && (
        <div className="flex flex-col justify-between gap-4 sm:flex-row sm:items-end">
          <div>
            <span
              className={`inline-flex items-center gap-1.5 rounded-full px-3 py-1 text-xs font-extrabold tracking-wide uppercase ${meta.accent}`}
            >
              {section === 'repair_recycle' ? (
                <Wrench className="h-3.5 w-3.5" />
              ) : section === 'bio_waste' ? (
                <Leaf className="h-3.5 w-3.5" />
              ) : section === 'scrap_waste' ? (
                <Truck className="h-3.5 w-3.5" />
              ) : (
                <Heart className="h-3.5 w-3.5" />
              )}
              {meta.badge}
            </span>
            <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
              {meta.label}
            </h1>
            <p className="mt-1 max-w-2xl text-sm font-medium text-white/65">{meta.description}</p>
          </div>
          <button
            type="button"
            onClick={() => (isAuthenticated ? setShowForm(true) : onRequireAuth())}
            className="inline-flex shrink-0 items-center justify-center gap-2 rounded-xl bg-gradient-to-r from-[#1db947] to-[#15983a] px-5 py-3 text-sm font-extrabold text-white shadow-lg shadow-emerald-950/50 transition hover:brightness-110 cursor-pointer"
          >
            <Plus className="h-4 w-4" />
            <span>{t(CREATE_LABEL[section])}</span>
          </button>
        </div>
      )}

      {/* Filters */}
      <div className="mt-6 flex flex-col gap-3 rounded-2xl border border-white/10 bg-white/[0.04] p-3 backdrop-blur-xl">
        <div className="flex flex-col gap-2.5 md:flex-row md:items-center">
          <div className="relative flex-1">
            <Search className="pointer-events-none absolute top-1/2 left-3.5 h-4 w-4 -translate-y-1/2 text-white/45" />
            <input
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder={`Search ${meta.shortLabel.toLowerCase()} listings…`}
              className="w-full rounded-xl border border-white/10 bg-black/40 py-2.5 pr-4 pl-10 text-sm font-medium text-white placeholder-white/40 outline-none focus:border-emerald-400/60"
            />
          </div>
          <select
            value={category}
            onChange={(e) => setCategory(e.target.value)}
            className="rounded-xl border border-white/10 bg-[#0b1214] px-3 py-2.5 text-xs font-bold text-white outline-none focus:border-emerald-400/60"
          >
            <option value="all">All materials</option>
            {SECTION_MATERIALS[section].map((m) => (
              <option key={m} value={m}>
                {catMeta(m).label}
              </option>
            ))}
          </select>
          <input
            value={locationFilter}
            onChange={(e) => setLocationFilter(e.target.value)}
            placeholder="Filter by location"
            className="rounded-xl border border-white/10 bg-black/40 px-3 py-2.5 text-xs font-medium text-white placeholder-white/40 outline-none focus:border-emerald-400/60 md:w-40"
          />
        </div>
        <div className="flex flex-wrap items-center gap-2">
          {section === 'repair_recycle' && (
            <div className="flex items-center gap-1 rounded-full bg-black/35 p-1">
              {(['all', 'repair', 'recycle'] as const).map((m) => (
                <button
                  key={m}
                  type="button"
                  onClick={() => setRepairMode(m)}
                  className={`rounded-full px-3 py-1 text-[11px] font-extrabold capitalize cursor-pointer ${
                    repairMode === m ? 'bg-white text-[#07110b]' : 'text-white/65'
                  }`}
                >
                  {m === 'all' ? 'All' : m}
                </button>
              ))}
            </div>
          )}
          <select
            value={condition}
            onChange={(e) => setCondition(e.target.value)}
            className="rounded-full border border-white/10 bg-black/35 px-3 py-1.5 text-[11px] font-bold text-white/80 outline-none"
          >
            <option value="all">Any condition</option>
            {['New', 'Like New', 'Good', 'Fair', 'Needs Repair', 'Scrap'].map((c) => (
              <option key={c} value={c}>
                {c}
              </option>
            ))}
          </select>
          <select
            value={sortBy}
            onChange={(e) => setSortBy(e.target.value as typeof sortBy)}
            className="rounded-full border border-white/10 bg-black/35 px-3 py-1.5 text-[11px] font-bold text-white/80 outline-none"
          >
            <option value="newest">Newest first</option>
            <option value="price_asc">Price: low to high</option>
            <option value="price_desc">Price: high to low</option>
          </select>
          {isAuthenticated && (
            <button
              type="button"
              onClick={() => setShowForm(true)}
              className="ml-auto inline-flex items-center gap-1.5 rounded-full bg-[#1db947] px-3.5 py-1.5 text-[11px] font-extrabold text-white hover:brightness-110 cursor-pointer"
            >
              <Plus className="h-3.5 w-3.5" /> {t(CREATE_LABEL[section])}
            </button>
          )}
        </div>
      </div>

      {(error || actionError) && (
        <div className="mt-4 flex items-center gap-2 rounded-xl border border-amber-400/30 bg-amber-500/10 px-4 py-2.5 text-xs font-semibold text-amber-200">
          <AlertCircle className="h-4 w-4 shrink-0 text-amber-400" />
          <span>{actionError ?? error}</span>
        </div>
      )}
      {success && (
        <div className="mt-4 flex items-center gap-2 rounded-xl border border-emerald-400/30 bg-emerald-500/12 px-4 py-2.5 text-xs font-semibold text-emerald-200">
          <CheckCircle2 className="h-4 w-4 shrink-0 text-[#1db947]" />
          <span>{success}</span>
        </div>
      )}
      {section === 'scrap_waste' && (
        <p className="mt-3 text-[11px] font-semibold text-orange-200/80">
          Note: Hazardous / e-waste can only be handed to authorised handlers and requires a
          verified account to list.
        </p>
      )}

      {loading ? (
        <div className="mt-10 flex items-center justify-center gap-2 py-16 text-sm font-semibold text-white/65">
          <Loader2 className="h-5 w-5 animate-spin text-[#1db947]" />
          <span>Loading listings…</span>
        </div>
      ) : filtered.length === 0 ? (
        <div className="mt-8 rounded-2xl border border-dashed border-white/15 py-16 text-center">
          <p className="text-sm font-bold text-white/70">No listings in this section yet.</p>
          <p className="mt-1 text-xs font-medium text-white/45">
            {error ? 'Check that the backend is running.' : 'Be the first to post one.'}
          </p>
        </div>
      ) : (
        <div className="mt-7 grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
          {filtered.map((item) => {
            const cm = catMeta(item.material);
            const isFav = item.numericId != null && favouriteIds.includes(item.numericId);
            const available = item.availableQuantityKg ?? item.quantityKg;
            const isFree = item.priceType === 'free' || item.pricePerKg === 0;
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
                    <span className="inline-flex items-center gap-1 rounded-full bg-white/[0.07] px-2.5 py-0.5 text-[10px] font-bold text-white/80">
                      <span
                        className="h-1.5 w-1.5 rounded-full"
                        style={{ backgroundColor: cm.color }}
                      />
                      {cm.shortLabel}
                    </span>
                    {item.subcategory && (
                      <span className="rounded-full bg-sky-500/15 px-2 py-0.5 text-[10px] font-bold text-sky-300 capitalize">
                        {item.subcategory}
                      </span>
                    )}
                    {item.condition && (
                      <span className="rounded-full bg-white/[0.05] px-2 py-0.5 text-[10px] font-bold text-white/60">
                        {item.condition}
                      </span>
                    )}
                  </div>
                  <button
                    type="button"
                    onClick={() => void handleFavourite(item)}
                    className="rounded-full p-1.5 text-white/50 transition hover:bg-white/10 hover:text-amber-300 cursor-pointer"
                    title={isFav ? 'Remove from favourites' : 'Add to favourites'}
                  >
                    <Heart className={`h-4 w-4 ${isFav ? 'fill-amber-400 text-amber-400' : ''}`} />
                  </button>
                </div>

                {item.imageUrls?.[0] && (
                  <img
                    src={item.imageUrls[0]}
                    alt={item.title}
                    loading="lazy"
                    className="mt-3 h-36 w-full rounded-xl border border-white/10 object-cover"
                  />
                )}

                <h3 className="mt-3 text-base leading-snug font-extrabold text-white">
                  {item.title}
                </h3>
                <p className="mt-1.5 line-clamp-2 text-xs leading-relaxed text-white/60">
                  {item.description}
                </p>

                <div className="mt-3 flex items-center gap-2 text-xs font-semibold text-white/80">
                  <span>{item.seller}</span>
                  {item.verified && <BadgeCheck className="h-4 w-4 text-[#1db947]" />}
                </div>
                <div className="mt-1 flex flex-wrap items-center gap-1.5 text-xs text-white/50">
                  <MapPin className="h-3.5 w-3.5 shrink-0" />
                  <span>{item.location}</span>
                  {item.locationTag && (
                    <span className="rounded-full bg-emerald-500/15 px-2 py-0.5 text-[10px] font-bold text-emerald-300">
                      {item.locationTag}
                    </span>
                  )}
                </div>

                <div className="mt-4 grid grid-cols-2 gap-2 rounded-xl border border-white/[0.07] bg-black/30 p-3">
                  <div>
                    <span className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                      Available
                    </span>
                    <p className="text-sm font-extrabold text-white">
                      {available.toLocaleString()} {item.unit ?? 'kg'}
                    </p>
                  </div>
                  <div className="text-right">
                    <span className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                      Price
                    </span>
                    <p className="text-sm font-extrabold text-[#f7c552]">
                      {isFree ? 'Free' : `₹${item.pricePerKg} / ${item.unit ?? 'kg'}`}
                    </p>
                  </div>
                </div>

                {item.availability && (
                  <p className="mt-2 text-[11px] font-semibold text-white/55">
                    Availability: {item.availability}
                  </p>
                )}

                <div className="mt-3 flex items-center justify-between text-[11px] font-semibold text-emerald-300/90">
                  <span className="inline-flex items-center gap-1">
                    <Leaf className="h-3.5 w-3.5" />
                    {item.co2OffsetKg.toLocaleString()} kg CO₂ saved
                  </span>
                  <span className="text-white/45">{item.postedAgo}</span>
                </div>

                <button
                  type="button"
                  onClick={() => setSelected(item)}
                  className="mt-4 flex w-full items-center justify-center gap-2 rounded-xl bg-white px-4 py-2.5 text-xs font-extrabold text-[#07110b] transition hover:bg-[#1db947] hover:text-white cursor-pointer"
                >
                  View Details &amp; {section === 'buy_sell' ? 'Buy' : 'Request'}
                </button>
              </motion.article>
            );
          })}
        </div>
      )}

      {/* Detail + Request Modal */}
      <AnimatePresence>
        {selected && (
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            className="fixed inset-0 z-50 flex items-center justify-center bg-black/80 p-4 backdrop-blur-sm"
            onClick={() => setSelected(null)}
          >
            <motion.div
              initial={{ scale: 0.95, opacity: 0, y: 12 }}
              animate={{ scale: 1, opacity: 1, y: 0 }}
              exit={{ scale: 0.95, opacity: 0 }}
              onClick={(e) => e.stopPropagation()}
              className="max-h-[92vh] w-full max-w-2xl overflow-y-auto rounded-2xl border border-white/15 bg-[#0e1619] p-6 text-white shadow-2xl"
            >
              <div className="flex items-start justify-between gap-3">
                <div>
                  <span className="text-[11px] font-extrabold tracking-wider text-emerald-300 uppercase">
                    {meta.shortLabel} · {catMeta(selected.material).label}
                  </span>
                  <h3 className="mt-1 text-xl font-extrabold">{selected.title}</h3>
                </div>
                <button
                  type="button"
                  onClick={() => setSelected(null)}
                  className="rounded-full bg-white/10 p-1.5 text-white/70 hover:text-white cursor-pointer"
                >
                  <X className="h-4 w-4" />
                </button>
              </div>

              {selected.imageUrls && selected.imageUrls.length > 0 && (
                <div className="mt-4 flex gap-2 overflow-x-auto">
                  {selected.imageUrls.map((url) => (
                    <img
                      key={url}
                      src={url}
                      alt={selected.title}
                      className="h-44 w-full max-w-md rounded-xl border border-white/10 object-cover"
                    />
                  ))}
                </div>
              )}

              <p className="mt-4 text-sm leading-relaxed text-white/75">{selected.description}</p>

              {/* AI Segregation, Price & XAI Analysis for any listing */}
              <div className="mt-4 space-y-2.5">
                <button
                  type="button"
                  disabled={listingAiBusy}
                  onClick={async () => {
                    setListingAiBusy(true);
                    try {
                      const res = await reloopApi.classifyMaterial({
                        title: selected.title,
                        description: selected.description,
                        categoryHint: selected.material,
                        condition: selected.condition || 'Sorted',
                        quantityKg: selected.availableQuantityKg ?? selected.quantityKg,
                        grade: selected.grade || 'Sorted',
                        domain: 'listing',
                        referenceId: selected.id,
                        language: lang,
                      });
                      setListingAi(res);
                    } finally {
                      setListingAiBusy(false);
                    }
                  }}
                  className="inline-flex items-center gap-1.5 rounded-xl border border-violet-400/40 bg-violet-500/15 px-3.5 py-2 text-xs font-extrabold text-violet-200 hover:bg-violet-500/25 disabled:opacity-50 cursor-pointer"
                >
                  {listingAiBusy ? <Loader2 className="h-3.5 w-3.5 animate-spin" /> : <Sparkles className="h-3.5 w-3.5" />}
                  {listingAiBusy ? 'Running AI Analysis…' : 'AI Segregation & Explainable Check'}
                </button>
                {listingAi && (
                  <ExplainableAiPanel
                    result={listingAi}
                    qtyKg={selected.availableQuantityKg ?? selected.quantityKg}
                    compact
                  />
                )}
              </div>

              <div className="mt-4 grid grid-cols-2 gap-2 rounded-xl border border-white/10 bg-black/30 p-4 text-xs sm:grid-cols-3">
                <div>
                  <span className="text-white/45">Available</span>
                  <p className="font-extrabold">
                    {selected.availableQuantityKg ?? selected.quantityKg} {selected.unit ?? 'kg'}
                  </p>
                </div>
                <div>
                  <span className="text-white/45">Price</span>
                  <p className="font-extrabold text-[#f7c552]">
                    {selected.priceType === 'free' || selected.pricePerKg === 0
                      ? 'Free'
                      : `₹${selected.pricePerKg}/${selected.unit ?? 'kg'} (${selected.priceType ?? 'fixed'})`}
                  </p>
                </div>
                <div>
                  <span className="text-white/45">Condition</span>
                  <p className="font-extrabold">{selected.condition ?? '—'}</p>
                </div>
                <div>
                  <span className="text-white/45">Location</span>
                  <p className="font-extrabold">{selected.location}</p>
                </div>
                <div>
                  <span className="text-white/45">Pickup / Delivery</span>
                  <p className="font-extrabold capitalize">{selected.fulfillment ?? 'pickup'}</p>
                </div>
                <div>
                  <span className="text-white/45">Availability</span>
                  <p className="font-extrabold">{selected.availability ?? '—'}</p>
                </div>
              </div>

              {/* Seller profile */}
              <div className="mt-4 rounded-xl border border-white/10 bg-black/25 p-4">
                <p className="flex items-center gap-1.5 text-xs font-extrabold text-white/80">
                  <User className="h-3.5 w-3.5" /> Seller Profile
                </p>
                {profileLoading ? (
                  <p className="mt-2 text-xs text-white/50">Loading profile…</p>
                ) : profile ? (
                  <div className="mt-2 text-xs text-white/70">
                    <div className="flex flex-wrap items-center gap-2">
                      <span className="font-extrabold text-white">{profile.fullName}</span>
                      {profile.isVerified && (
                        <BadgeCheck className="h-4 w-4 text-[#1db947]" />
                      )}
                      <span className="rounded-full bg-white/10 px-2 py-0.5 text-[10px] font-bold capitalize">
                        {profile.primaryRole}
                      </span>
                      <span className="inline-flex items-center gap-1 rounded-full bg-amber-500/15 px-2 py-0.5 text-[10px] font-bold text-amber-300">
                        <Star className="h-3 w-3 fill-amber-300" /> {profile.ratingAvg} (
                        {profile.ratingCount})
                      </span>
                    </div>
                    {profile.businessName && (
                      <p className="mt-1">
                        {profile.businessName} · {profile.businessType}
                      </p>
                    )}
                    <p className="mt-1 text-white/50">
                      {profile.listingCount} active listings
                      {profile.zone ? ` · ${profile.zone}` : ''}
                    </p>
                    {profile.reviews.length > 0 && (
                      <div className="mt-2 space-y-1.5 border-t border-white/10 pt-2">
                        {profile.reviews.slice(0, 3).map((rv) => (
                          <p key={rv.reviewId} className="text-[11px] text-white/65">
                            <span className="font-bold text-amber-300">{rv.score}★</span>{' '}
                            {rv.comment} — <span className="text-white/45">{rv.authorName}</span>
                          </p>
                        ))}
                      </div>
                    )}
                  </div>
                ) : (
                  <p className="mt-2 text-xs text-white/55">
                    {selected.seller} · {selected.sellerRole}
                  </p>
                )}
              </div>

              {/* Request form */}
              {currentUserId != null && selected.ownerId === currentUserId ? (
                <p className="mt-4 rounded-xl border border-white/10 bg-white/[0.04] px-4 py-3 text-xs font-semibold text-white/65">
                  This is your own listing. Manage it from your Dashboard.
                </p>
              ) : (
                <div className="mt-4 space-y-3">
                  <div className="grid grid-cols-2 gap-3">
                    <div>
                      <label className="mb-1 block text-xs font-bold text-white/75">
                        Quantity ({selected.unit ?? 'kg'})
                      </label>
                      <input
                        type="number"
                        min="0.1"
                        step="any"
                        max={selected.availableQuantityKg ?? selected.quantityKg}
                        value={requestQty}
                        onChange={(e) => setRequestQty(e.target.value)}
                        className="w-full rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                      />
                    </div>
                    <div>
                      <label className="mb-1 block text-xs font-bold text-white/75">
                        Estimated Total
                      </label>
                      <div className="rounded-xl border border-white/10 bg-black/30 px-3.5 py-2.5 text-sm font-extrabold text-emerald-300">
                        ₹
                        {Math.round(
                          (Number(requestQty) || 0) * (selected.pricePerKg || 0),
                        ).toLocaleString()}
                      </div>
                    </div>
                  </div>
                  <div>
                    <label className="mb-1 block text-xs font-bold text-white/75">
                      Message (optional)
                    </label>
                    <textarea
                      value={requestMessage}
                      onChange={(e) => setRequestMessage(e.target.value)}
                      rows={2}
                      placeholder="Pickup instructions, repair issue, preferred slot…"
                      className="w-full resize-none rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                    />
                  </div>
                  {actionError && (
                    <p className="flex items-center gap-1.5 text-xs font-semibold text-amber-300">
                      <AlertCircle className="h-3.5 w-3.5" /> {actionError}
                    </p>
                  )}
                  <button
                    type="button"
                    disabled={requesting}
                    onClick={() => void handleSubmitRequest()}
                    className="inline-flex w-full items-center justify-center gap-2 rounded-xl bg-[#1db947] py-2.5 text-sm font-extrabold text-white hover:brightness-110 disabled:opacity-60 cursor-pointer"
                  >
                    {requesting && <Loader2 className="h-4 w-4 animate-spin" />}
                    <span>{REQUEST_LABEL[section]}</span>
                  </button>
                  {!isAuthenticated && (
                    <p className="text-center text-[11px] text-white/45">
                      You will be asked to sign in first.
                    </p>
                  )}
                </div>
              )}
            </motion.div>
          </motion.div>
        )}
      </AnimatePresence>

      <ListingFormModal
        open={showForm}
        onClose={() => setShowForm(false)}
        defaultSection={section}
        isAuthenticated={isAuthenticated}
        onRequireAuth={onRequireAuth}
        onSaved={() => {
          setSuccess('Listing published and saved to PostgreSQL.');
          window.setTimeout(() => setSuccess(null), 5000);
          void loadListings();
        }}
      />
    </div>
  );
};
