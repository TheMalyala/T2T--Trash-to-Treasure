import React, { useCallback, useEffect, useMemo, useState } from 'react';
import {
  Activity,
  AlertCircle,
  BarChart3,
  Building2,
  CheckCircle2,
  ClipboardList,
  Heart,
  History,
  Leaf,
  Loader2,
  Package,
  Pencil,
  SlidersHorizontal,
  Trash2,
  Truck,
  UserPlus,
} from 'lucide-react';
import { SECTION_META, WASTE_CATEGORY_META } from '../data/reloopData';
import { reloopApi, type AuthRoleAssignmentDto } from '../services/api';
import type {
  AccountRole,
  AuthUser,
  CollectorDashboardDto,
  ConsumerDashboardDto,
  MarketplaceListing,
  MaterialCategory,
  OfferRecord,
  OrderRecord,
  PickupRequest,
  ProducerDashboardDto,
  TransactionRecordDto,
  WasteSection,
} from '../types';
import { ListingFormModal } from './ListingFormModal';
import { RoleOnboarding } from './RoleOnboarding';

interface DashboardViewProps {
  user: AuthUser;
  activeRole: AccountRole;
  onSwitchRole: (role: AccountRole) => void | Promise<void>;
}

const ACCOUNT_ROLES: AccountRole[] = ['producer', 'consumer', 'collector', 'admin'];

const statusColor = (status: string) => {
  const s = status.toLowerCase();
  if (['accepted', 'completed', 'approved', 'active', 'delivered'].includes(s))
    return 'bg-emerald-500/15 text-emerald-300';
  if (['pending', 'confirmed', 'assigned', 'in_progress', 'in_transit', 'picked_up'].includes(s))
    return 'bg-amber-500/15 text-amber-300';
  if (['rejected', 'cancelled', 'suspended', 'archived', 'rejected_listing'].includes(s))
    return 'bg-amber-500/15 text-amber-300';
  return 'bg-white/10 text-white/70';
};

const catLabel = (slug: string) =>
  WASTE_CATEGORY_META[slug as MaterialCategory]?.label ?? slug;

// Admin is never self-applicable; it is provisioned on the server.
const APPLICABLE_ROLES: AccountRole[] = ['producer', 'consumer', 'collector'];

const fmtKg = (value?: number | null) => `${Math.round(value ?? 0).toLocaleString()} kg`;
const fmtMoney = (value?: number | null) => `₹${Math.round(value ?? 0).toLocaleString()}`;
const formatDateTime = (value?: string | null) => {
  if (!value) return '—';
  const d = new Date(value);
  return Number.isNaN(d.getTime()) ? value : d.toLocaleString();
};

const TransactionHistoryList: React.FC<{ transactions: TransactionRecordDto[] }> = ({
  transactions,
}) => {
  if (transactions.length === 0) {
    return <p className="mt-3 text-xs text-white/50">No transactions recorded yet.</p>;
  }
  return (
    <div className="mt-4 space-y-2.5">
      {transactions.map((t) => (
        <div
          key={t.id}
          className="flex flex-wrap items-center justify-between gap-3 rounded-xl border border-white/10 bg-black/30 p-4 text-xs"
        >
          <div>
            <p className="font-extrabold text-white">
              {t.transactionCode}
              {t.materialTitle ? ` · ${t.materialTitle}` : ''}
            </p>
            <p className="mt-1 text-white/55">
              {t.orderCode ? `Order ${t.orderCode} · ` : ''}
              Buyer: {t.buyerName ?? `#${t.buyerId}`} · Seller: {t.sellerName ?? `#${t.sellerId}`}
            </p>
            <span
              className={`mt-1.5 inline-block rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(t.status)}`}
            >
              {t.status}
            </span>
          </div>
          <div className="text-right">
            <p className="text-sm font-extrabold text-emerald-300">{fmtMoney(t.amount)}</p>
            <p className="mt-1 text-white/45">CO₂ saved {Math.round(t.co2SavedKg ?? 0)} kg</p>
            <p className="mt-1 text-white/45">{formatDateTime(t.createdAt)}</p>
          </div>
        </div>
      ))}
    </div>
  );
};

export const DashboardView: React.FC<DashboardViewProps> = ({ user, activeRole, onSwitchRole }) => {
  const [roles, setRoles] = useState<AuthRoleAssignmentDto[]>([]);
  const [producerDash, setProducerDash] = useState<ProducerDashboardDto | null>(null);
  const [consumerDash, setConsumerDash] = useState<ConsumerDashboardDto | null>(null);
  const [collectorDash, setCollectorDash] = useState<CollectorDashboardDto | null>(null);
  const [myListings, setMyListings] = useState<MarketplaceListing[]>([]);
  const [offers, setOffers] = useState<OfferRecord[]>([]);
  const [orders, setOrders] = useState<OrderRecord[]>([]);
  const [favourites, setFavourites] = useState<MarketplaceListing[]>([]);
  const [pickups, setPickups] = useState<PickupRequest[]>([]);
  const [loading, setLoading] = useState(true);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [success, setSuccess] = useState<string | null>(null);
  const [formOpen, setFormOpen] = useState(false);
  const [editing, setEditing] = useState<MarketplaceListing | null>(null);
  const [onboardingOpen, setOnboardingOpen] = useState(false);

  // Collector filters
  const [pickupMaterialFilter, setPickupMaterialFilter] = useState('all');
  const [pickupLocationFilter, setPickupLocationFilter] = useState('');

  // Producer business profile
  const [bizName, setBizName] = useState('');
  const [bizType, setBizType] = useState('business');
  const [bizAddress, setBizAddress] = useState('');
  const [bizZone, setBizZone] = useState('');

  const notify = (msg: string) => {
    setSuccess(msg);
    window.setTimeout(() => setSuccess(null), 5000);
  };

  const loadAll = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      setRoles(await reloopApi.getRoles());
      if (activeRole === 'producer') {
        const [dash, l, o, ord, pk] = await Promise.all([
          reloopApi.getProducerDashboard(),
          reloopApi.getMyListings(),
          reloopApi.getOffers(),
          reloopApi.getOrders(),
          reloopApi.getPickups(),
        ]);
        setProducerDash(dash);
        setMyListings(l);
        setOffers(o);
        setOrders(ord);
        setPickups(pk);
      } else if (activeRole === 'consumer') {
        const [dash, o, ord, fav] = await Promise.all([
          reloopApi.getConsumerDashboard(),
          reloopApi.getOffers(),
          reloopApi.getOrders(),
          reloopApi.getFavourites(),
        ]);
        setConsumerDash(dash);
        setOffers(o);
        setOrders(ord);
        setFavourites(fav);
      } else if (activeRole === 'collector') {
        const [dash, pk] = await Promise.all([
          reloopApi.getCollectorDashboard(),
          reloopApi.getPickups(),
        ]);
        setCollectorDash(dash);
        setPickups(pk);
      }
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not load dashboard data.');
    } finally {
      setLoading(false);
    }
  }, [activeRole]);

  useEffect(() => {
    void loadAll();
  }, [loadAll, user.id]);

  const runAction = async (fn: () => Promise<unknown>, msg: string) => {
    setBusy(true);
    setError(null);
    try {
      await fn();
      notify(msg);
      await loadAll();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Action failed.');
    } finally {
      setBusy(false);
    }
  };

  const myRoles = roles.filter((r) => r.status === 'approved').map((r) => r.role);
  const pendingRoles = roles.filter((r) => r.status === 'pending').map((r) => r.role);
  const missingRoles = APPLICABLE_ROLES.filter(
    (r) => !myRoles.includes(r) && !pendingRoles.includes(r),
  );
  const sellerId = user.id;
  const sellerOffers = useMemo(() => offers.filter((o) => o.sellerId === sellerId), [offers, sellerId]);
  const buyerOffers = useMemo(() => offers.filter((o) => o.buyerId === sellerId), [offers, sellerId]);
  const sellerOrders = useMemo(() => orders.filter((o) => o.sellerId === sellerId), [orders, sellerId]);
  const buyerOrders = useMemo(() => orders.filter((o) => o.buyerId === sellerId), [orders, sellerId]);

  const filteredPickups = useMemo(() => {
    let rows = pickups;
    if (pickupMaterialFilter !== 'all') {
      rows = rows.filter((p) =>
        p.materials.some((m) => m.toLowerCase().includes(pickupMaterialFilter.toLowerCase())),
      );
    }
    if (pickupLocationFilter.trim()) {
      const q = pickupLocationFilter.toLowerCase();
      rows = rows.filter((p) => p.address.toLowerCase().includes(q));
    }
    return rows;
  }, [pickups, pickupMaterialFilter, pickupLocationFilter]);

  return (
    <div className="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
      <div className="flex flex-col justify-between gap-4 sm:flex-row sm:items-end">
        <div>
          <span className="inline-flex items-center gap-1.5 rounded-full bg-emerald-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-emerald-300 uppercase">
            <ClipboardList className="h-3.5 w-3.5" />
            {activeRole} Dashboard
          </span>
          <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
            Welcome, {user.fullName}
          </h1>
          <p className="mt-1 text-sm font-medium text-white/60">
            {user.email} · {user.isVerified ? 'Verified account' : 'Unverified account'}
          </p>
        </div>
        <div className="flex flex-wrap items-center gap-2">
          {activeRole !== 'admin' && (
            <button
              type="button"
              onClick={() => setOnboardingOpen(true)}
              className="inline-flex shrink-0 items-center justify-center gap-2 rounded-xl border border-white/15 bg-white/5 px-4 py-3 text-sm font-extrabold text-white/85 hover:bg-white/10 cursor-pointer"
            >
              <SlidersHorizontal className="h-4 w-4" />
              {activeRole} Profile
            </button>
          )}
          {activeRole === 'producer' && (
            <button
              type="button"
              onClick={() => {
                setEditing(null);
                setFormOpen(true);
              }}
              className="inline-flex shrink-0 items-center justify-center gap-2 rounded-xl bg-gradient-to-r from-[#1db947] to-[#15983a] px-5 py-3 text-sm font-extrabold text-white shadow-lg shadow-emerald-950/50 hover:brightness-110 cursor-pointer"
            >
              + Add Listing
            </button>
          )}
        </div>
      </div>

      {/* Role switcher within dashboard */}
      <div className="mt-5 flex flex-wrap items-center gap-2">
        <span className="text-[11px] font-bold tracking-wider text-white/45 uppercase">
          My dashboards:
        </span>
        {ACCOUNT_ROLES.filter((r) => myRoles.includes(r)).map((r) => (
          <button
            key={r}
            type="button"
            onClick={() => void onSwitchRole(r)}
            className={`rounded-full px-3.5 py-1.5 text-[11px] font-extrabold capitalize transition cursor-pointer ${
              activeRole === r
                ? 'bg-white text-[#07110b]'
                : 'border border-white/12 bg-white/[0.04] text-white/75 hover:bg-white/10'
            }`}
          >
            {r}
          </button>
        ))}
      </div>

      {/* Roles & applications */}
      <div className="mt-5 rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
        <p className="flex items-center gap-1.5 text-sm font-extrabold text-white">
          <UserPlus className="h-4 w-4 text-emerald-300" /> Roles on this Account
        </p>
        <div className="mt-3 flex flex-wrap gap-2">
          {roles.map((r) => (
            <span
              key={r.id}
              className={`inline-flex items-center gap-1.5 rounded-full px-3 py-1 text-[11px] font-bold capitalize ${
                r.status === 'approved'
                  ? 'bg-emerald-500/15 text-emerald-300'
                  : r.status === 'pending'
                    ? 'bg-amber-500/15 text-amber-300'
                    : 'bg-amber-500/15 text-amber-300'
              }`}
            >
              {r.role}
              <span className="opacity-70">· {r.status}</span>
            </span>
          ))}
        </div>
        {missingRoles.length > 0 && (
          <div className="mt-3 flex flex-wrap items-center gap-2">
            <span className="text-xs text-white/55">Apply for additional roles:</span>
            {missingRoles.map((r) => (
              <button
                key={r}
                type="button"
                disabled={busy}
                onClick={() =>
                  void runAction(
                    async () => {
                      const applied = await reloopApi.applyForRole(r);
                      if (applied.status === 'approved') {
                        await onSwitchRole(r);
                      }
                    },
                    r === 'collector'
                      ? 'Collector application submitted for admin approval.'
                      : `Role "${r}" activated.`,
                  )
                }
                className="rounded-full border border-white/15 bg-white/5 px-3 py-1 text-[11px] font-bold text-white/85 capitalize hover:bg-white/15 disabled:opacity-50 cursor-pointer"
              >
                + {r} {r === 'collector' ? '(needs admin approval)' : ''}
              </button>
            ))}
          </div>
        )}
        <p className="mt-3 text-[11px] text-white/45">
          Administrator access is provisioned securely on the server and cannot be requested from
          this screen.
        </p>
      </div>

      {error && (
        <div className="mt-4 flex items-center gap-2 rounded-xl border border-amber-400/30 bg-amber-500/10 px-4 py-2.5 text-xs font-semibold text-amber-200">
          <AlertCircle className="h-4 w-4 shrink-0" /> {error}
        </div>
      )}
      {success && (
        <div className="mt-4 flex items-center gap-2 rounded-xl border border-emerald-400/30 bg-emerald-500/12 px-4 py-2.5 text-xs font-semibold text-emerald-200">
          <CheckCircle2 className="h-4 w-4 shrink-0 text-[#1db947]" /> {success}
        </div>
      )}

      {loading ? (
        <div className="mt-10 flex items-center justify-center gap-2 py-16 text-sm font-semibold text-white/65">
          <Loader2 className="h-5 w-5 animate-spin text-[#1db947]" /> Loading dashboard…
        </div>
      ) : (
        <>
          {/* ================= PRODUCER ================= */}
          {activeRole === 'producer' && (
            <div className="mt-6 space-y-6">
              {producerDash && (
                <div className="grid grid-cols-2 gap-3 sm:grid-cols-4">
                  {[
                    ['Active Listings', producerDash.stats.activeListings],
                    ['Total Listings', producerDash.stats.totalListings],
                    ['Total Materials Produced', producerDash.stats.totalMaterialsProduced],
                    ['Completed Transactions', producerDash.stats.completedTransactions],
                    ['Revenue (₹)', Math.round(producerDash.stats.totalRevenue).toLocaleString()],
                    ['Total Transactions', producerDash.stats.totalTransactions],
                    ['Total Volume (kg)', Math.round(producerDash.stats.totalQuantityListedKg)],
                    ['Available Volume (kg)', Math.round(producerDash.stats.availableQuantityKg)],
                    ['Sold Volume (kg)', Math.round(producerDash.stats.soldQuantityKg)],
                    ['Pending Buyer Requests', producerDash.stats.pendingBuyerRequests],
                    ['CO₂ Offset (kg)', Math.round(producerDash.stats.totalCo2OffsetKg)],
                    ['Pending Collections', producerDash.stats.pendingCollectionRequests],
                  ].map(([label, value]) => (
                    <div
                      key={String(label)}
                      className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-4"
                    >
                      <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                        {label}
                      </p>
                      <p className="mt-1 text-xl font-extrabold text-white">{value}</p>
                    </div>
                  ))}
                </div>
              )}

              {producerDash && producerDash.materialBreakdown.length > 0 && (
                <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
                  <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                    <BarChart3 className="h-4 w-4 text-emerald-300" /> Material Statistics
                  </h2>
                  <div className="mt-4 space-y-3">
                    {producerDash.materialBreakdown.map((m) => {
                      const pct =
                        m.quantityKg > 0 ? Math.round((m.soldQuantityKg / m.quantityKg) * 100) : 0;
                      return (
                        <div
                          key={m.categoryId}
                          className="rounded-xl border border-white/10 bg-black/30 p-4 text-xs"
                        >
                          <div className="flex flex-wrap items-center justify-between gap-2">
                            <p className="font-extrabold text-white">{m.label}</p>
                            <p className="text-white/55">
                              {m.listings} listing{m.listings === 1 ? '' : 's'} · {fmtKg(m.quantityKg)} listed ·{' '}
                              {fmtKg(m.availableQuantityKg)} available · {fmtKg(m.soldQuantityKg)} sold
                            </p>
                          </div>
                          <div className="mt-2 h-2 overflow-hidden rounded-full bg-white/10">
                            <div
                              className="h-full rounded-full bg-[#1db947]"
                              style={{ width: `${Math.min(100, Math.max(0, pct))}%` }}
                            />
                          </div>
                          <p className="mt-1 text-[10px] font-bold text-white/45 uppercase">
                            {pct}% sold
                          </p>
                        </div>
                      );
                    })}
                  </div>
                </div>
              )}

              {/* Incoming purchase requests */}
              <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <Package className="h-4 w-4 text-[#f7c552]" /> Incoming Purchase Requests
                </h2>
                {sellerOffers.length === 0 ? (
                  <p className="mt-3 text-xs text-white/50">No purchase requests yet.</p>
                ) : (
                  <div className="mt-4 space-y-3">
                    {sellerOffers.map((o) => {
                      const listing = myListings.find((l) => l.numericId === o.materialId);
                      const actionable = o.status === 'pending' || o.status === 'countered';
                      return (
                        <div
                          key={o.id}
                          className="flex flex-wrap items-center justify-between gap-3 rounded-xl border border-white/10 bg-black/30 p-4"
                        >
                          <div className="text-xs">
                            <p className="font-extrabold text-white">
                              {listing?.title ?? `Listing #${o.materialId}`}
                            </p>
                            <p className="mt-1 text-white/60">
                              Buyer #{o.buyerId} · {o.quantityKg} kg · ₹{o.offeredPricePerKg}/kg ·{' '}
                              <span className="font-bold text-emerald-300">
                                ₹{Math.round(o.totalAmount).toLocaleString()}
                              </span>
                            </p>
                            {o.message && (
                              <p className="mt-1 text-white/45">“{o.message}”</p>
                            )}
                            <span
                              className={`mt-1.5 inline-block rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(o.status)}`}
                            >
                              {o.status}
                            </span>
                          </div>
                          {actionable && (
                            <div className="flex gap-2">
                              <button
                                type="button"
                                disabled={busy}
                                onClick={() =>
                                  void runAction(
                                    () => reloopApi.acceptOffer(o.id),
                                    'Offer accepted. Order created and stock updated.',
                                  )
                                }
                                className="rounded-lg bg-[#1db947] px-3.5 py-2 text-[11px] font-extrabold text-white hover:brightness-110 disabled:opacity-50 cursor-pointer"
                              >
                                Accept
                              </button>
                              <button
                                type="button"
                                disabled={busy}
                                onClick={() =>
                                  void runAction(
                                    () => reloopApi.rejectOffer(o.id),
                                    'Offer rejected.',
                                  )
                                }
                                className="rounded-lg border border-amber-400/40 bg-amber-500/10 px-3.5 py-2 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/20 disabled:opacity-50 cursor-pointer"
                              >
                                Reject
                              </button>
                            </div>
                          )}
                        </div>
                      );
                    })}
                  </div>
                )}
              </div>

              {/* My listings */}
              <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <Leaf className="h-4 w-4 text-emerald-300" /> My Listings
                </h2>
                {myListings.length === 0 ? (
                  <p className="mt-3 text-xs text-white/50">
                    You have not listed anything yet. Click “Add Listing” to publish to any of the
                    four sections.
                  </p>
                ) : (
                  <div className="mt-4 grid gap-3 md:grid-cols-2">
                    {myListings.map((l) => (
                      <div
                        key={l.id}
                        className="flex gap-3 rounded-xl border border-white/10 bg-black/30 p-4"
                      >
                        {l.imageUrls?.[0] && (
                          <img
                            src={l.imageUrls[0]}
                            alt={l.title}
                            className="h-20 w-20 shrink-0 rounded-lg border border-white/10 object-cover"
                          />
                        )}
                        <div className="min-w-0 flex-1 text-xs">
                          <div className="flex flex-wrap items-center gap-1.5">
                            <span className="font-extrabold text-white">{l.title}</span>
                            <span className="rounded-full bg-white/10 px-2 py-0.5 text-[10px] font-bold capitalize">
                              {SECTION_META[(l.section ?? 'buy_sell') as WasteSection]?.shortLabel}
                            </span>
                            <span
                              className={`rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(l.status ?? 'active')}`}
                            >
                              {l.status ?? 'active'}
                            </span>
                          </div>
                          <p className="mt-1 text-white/55">
                            {catLabel(l.material)} · {l.availableQuantityKg ?? l.quantityKg}{' '}
                            {l.unit ?? 'kg'} ·{' '}
                            {l.priceType === 'free' || l.pricePerKg === 0
                              ? 'Free'
                              : `₹${l.pricePerKg}/${l.unit ?? 'kg'}`}
                          </p>
                          <div className="mt-2 flex flex-wrap gap-1.5">
                            <button
                              type="button"
                              onClick={() => {
                                setEditing(l);
                                setFormOpen(true);
                              }}
                              className="inline-flex items-center gap-1 rounded-md bg-white/10 px-2 py-1 text-[10px] font-bold text-white hover:bg-white/20 cursor-pointer"
                            >
                              <Pencil className="h-3 w-3" /> Edit
                            </button>
                            <button
                              type="button"
                              disabled={busy}
                              onClick={() =>
                                void runAction(
                                  () =>
                                    reloopApi.updateListing(l.numericId!, {
                                      status: l.status === 'active' ? 'paused' : 'active',
                                    }),
                                  l.status === 'active'
                                    ? 'Listing deactivated.'
                                    : 'Listing reactivated.',
                                )
                              }
                              className="rounded-md bg-white/10 px-2 py-1 text-[10px] font-bold text-white hover:bg-white/20 disabled:opacity-50 cursor-pointer"
                            >
                              {l.status === 'active' ? 'Deactivate' : 'Activate'}
                            </button>
                            <button
                              type="button"
                              disabled={busy}
                              onClick={() =>
                                void runAction(
                                  () => reloopApi.deleteListing(l.numericId!),
                                  'Listing deleted.',
                                )
                              }
                              className="inline-flex items-center gap-1 rounded-md bg-amber-500/15 px-2 py-1 text-[10px] font-bold text-amber-200 hover:bg-amber-500/25 disabled:opacity-50 cursor-pointer"
                            >
                              <Trash2 className="h-3 w-3" /> Delete
                            </button>
                          </div>
                        </div>
                      </div>
                    ))}
                  </div>
                )}
              </div>

              {/* Seller orders */}
              <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <ClipboardList className="h-4 w-4 text-sky-300" /> Completed & Active Orders
                </h2>
                {sellerOrders.length === 0 ? (
                  <p className="mt-3 text-xs text-white/50">No orders yet.</p>
                ) : (
                  <div className="mt-4 space-y-3">
                    {sellerOrders.map((o) => (
                      <div
                        key={o.id}
                        className="flex flex-wrap items-center justify-between gap-3 rounded-xl border border-white/10 bg-black/30 p-4 text-xs"
                      >
                        <div>
                          <p className="font-extrabold text-white">
                            {o.orderCode} · {o.quantityKg} kg · ₹
                            {Math.round(o.totalAmount).toLocaleString()}
                          </p>
                          <span
                            className={`mt-1 inline-block rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(o.status)}`}
                          >
                            {o.status}
                          </span>
                        </div>
                        <div className="flex gap-2">
                          {o.status === 'confirmed' && (
                            <button
                              type="button"
                              disabled={busy}
                              onClick={() =>
                                void runAction(
                                  () => reloopApi.updateOrderStatus(o.id, 'in_progress'),
                                  'Order marked in progress.',
                                )
                              }
                              className="rounded-lg bg-amber-500/20 px-3 py-1.5 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/30 disabled:opacity-50 cursor-pointer"
                            >
                              Mark In Progress
                            </button>
                          )}
                          {(o.status === 'confirmed' || o.status === 'in_progress') && (
                            <>
                              <button
                                type="button"
                                disabled={busy}
                                onClick={() =>
                                  void runAction(
                                    () => reloopApi.updateOrderStatus(o.id, 'completed'),
                                    'Order completed.',
                                  )
                                }
                                className="rounded-lg bg-[#1db947] px-3 py-1.5 text-[11px] font-extrabold text-white hover:brightness-110 disabled:opacity-50 cursor-pointer"
                              >
                                Mark Completed
                              </button>
                              <button
                                type="button"
                                disabled={busy}
                                onClick={() =>
                                  void runAction(
                                    () => reloopApi.updateOrderStatus(o.id, 'cancelled'),
                                    'Order cancelled.',
                                  )
                                }
                                className="rounded-lg border border-amber-400/40 px-3 py-1.5 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/15 disabled:opacity-50 cursor-pointer"
                              >
                                Cancel
                              </button>
                            </>
                          )}
                        </div>
                      </div>
                    ))}
                  </div>
                )}
              </div>

              {/* Producer transaction history */}
              <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <History className="h-4 w-4 text-sky-300" /> Transaction History
                </h2>
                <TransactionHistoryList transactions={producerDash?.transactionHistory ?? []} />
              </div>

              {/* Producer collection & delivery status */}
              <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <Activity className="h-4 w-4 text-orange-300" /> Collection & Delivery Status
                </h2>
                {producerDash && (
                  <div className="mt-3 flex flex-wrap gap-2 text-[11px] font-bold">
                    <span className="rounded-full bg-amber-500/15 px-3 py-1 text-amber-300">
                      Pending: {producerDash.collectionStatus.pending}
                    </span>
                    <span className="rounded-full bg-sky-500/15 px-3 py-1 text-sky-300">
                      Active: {producerDash.collectionStatus.active}
                    </span>
                    <span className="rounded-full bg-emerald-500/15 px-3 py-1 text-emerald-300">
                      Completed: {producerDash.collectionStatus.completed}
                    </span>
                    <span className="rounded-full bg-white/10 px-3 py-1 text-white/70">
                      Total: {producerDash.collectionStatus.total}
                    </span>
                  </div>
                )}
                {(producerDash?.collections ?? []).length === 0 ? (
                  <p className="mt-3 text-xs text-white/50">No collection requests yet.</p>
                ) : (
                  <div className="mt-4 space-y-2.5">
                    {(producerDash?.collections ?? []).map((c, idx) => (
                      <div
                        key={String(c.id ?? idx)}
                        className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-white/10 bg-black/30 p-4 text-xs"
                      >
                        <div>
                          <p className="font-mono text-[11px] font-extrabold text-[#f7c552]">
                            {String(c.trackingId ?? `#${c.id ?? idx}`)}
                          </p>
                          <p className="mt-0.5 font-bold text-white">{String(c.address ?? '—')}</p>
                          <p className="text-white/55">
                            {Array.isArray(c.materials)
                              ? c.materials.map((m: string) => catLabel(m)).join(', ')
                              : '—'}{' '}
                            · {fmtKg(Number(c.estimatedKg ?? 0))} · Collector:{' '}
                            {String(c.collectorName ?? 'Unassigned')}
                          </p>
                        </div>
                        <span
                          className={`rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(String(c.status ?? 'pending'))}`}
                        >
                          {String(c.status ?? 'pending').replace(/_/g, ' ')}
                        </span>
                      </div>
                    ))}
                  </div>
                )}
              </div>

              {/* Producer business profile */}
              <form
                onSubmit={(e) => {
                  e.preventDefault();
                  if (!bizName.trim() || !bizAddress.trim()) {
                    setError('Business name and address are required.');
                    return;
                  }
                  void runAction(
                    () =>
                      reloopApi.upsertBusinessProfile({
                        businessName: bizName.trim(),
                        businessType: bizType,
                        address: bizAddress.trim(),
                        zone: bizZone.trim() || undefined,
                      }),
                    'Producer business profile saved.',
                  );
                }}
                className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5"
              >
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <Building2 className="h-4 w-4 text-emerald-300" /> Producer Profile
                </h2>
                <div className="mt-4 grid gap-3 sm:grid-cols-2">
                  <input
                    value={bizName}
                    onChange={(e) => setBizName(e.target.value)}
                    placeholder="Business / producer name"
                    className="rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                  />
                  <select
                    value={bizType}
                    onChange={(e) => setBizType(e.target.value)}
                    className="rounded-xl border border-white/15 bg-[#0b1214] px-3 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                  >
                    {['business', 'office', 'factory', 'household', 'institution', 'repair_shop'].map(
                      (t) => (
                        <option key={t} value={t}>
                          {t}
                        </option>
                      ),
                    )}
                  </select>
                  <input
                    value={bizAddress}
                    onChange={(e) => setBizAddress(e.target.value)}
                    placeholder="Address / location"
                    className="rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                  />
                  <input
                    value={bizZone}
                    onChange={(e) => setBizZone(e.target.value)}
                    placeholder="Zone / city area"
                    className="rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                  />
                </div>
                <button
                  type="submit"
                  disabled={busy}
                  className="mt-4 rounded-xl bg-white px-4 py-2.5 text-xs font-extrabold text-[#07110b] hover:bg-[#1db947] hover:text-white disabled:opacity-50 cursor-pointer"
                >
                  Save Producer Profile
                </button>
              </form>
            </div>
          )}

          {/* ================= CONSUMER ================= */}
          {activeRole === 'consumer' && (
            <div className="mt-6 space-y-6">
              {consumerDash && (
                <div className="grid grid-cols-2 gap-3 sm:grid-cols-4">
                  {[
                    ['Total Purchases', consumerDash.stats.totalPurchases],
                    ['Total Requested Materials', consumerDash.stats.totalRequestedMaterials],
                    ['Active Orders', consumerDash.stats.activeOrders],
                    ['Completed Transactions', consumerDash.stats.completedTransactions],
                    ['Total Transactions', consumerDash.stats.totalTransactions],
                    ['Active Requests', consumerDash.stats.activeRequests],
                    ['Total Spent (₹)', Math.round(consumerDash.stats.totalSpent).toLocaleString()],
                    ['Favourite Listings', consumerDash.stats.favouritesCount],
                  ].map(([label, value]) => (
                    <div
                      key={String(label)}
                      className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-4"
                    >
                      <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                        {label}
                      </p>
                      <p className="mt-1 text-xl font-extrabold text-white">{value}</p>
                    </div>
                  ))}
                </div>
              )}

              <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <ClipboardList className="h-4 w-4 text-sky-300" /> My Purchase Requests
                </h2>
                {buyerOffers.length === 0 ? (
                  <p className="mt-3 text-xs text-white/50">
                    No purchase requests yet. Browse any section and submit a request on a listing.
                  </p>
                ) : (
                  <div className="mt-4 space-y-2.5">
                    {buyerOffers.map((o) => (
                      <div
                        key={o.id}
                        className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-white/10 bg-black/30 p-4 text-xs"
                      >
                        <div>
                          <p className="font-extrabold text-white">
                            Listing #{o.materialId} · {o.quantityKg} kg @ ₹{o.offeredPricePerKg}/kg
                          </p>
                          <p className="mt-1 text-white/55">
                            Total ₹{Math.round(o.totalAmount).toLocaleString()}
                            {o.message ? ` · “${o.message}”` : ''}
                          </p>
                        </div>
                        <span
                          className={`rounded-full px-2.5 py-1 text-[10px] font-bold capitalize ${statusColor(o.status)}`}
                        >
                          {o.status}
                        </span>
                      </div>
                    ))}
                  </div>
                )}
              </div>

              <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <CheckCircle2 className="h-4 w-4 text-emerald-300" /> My Orders
                </h2>
                {buyerOrders.length === 0 ? (
                  <p className="mt-3 text-xs text-white/50">
                    No confirmed orders yet. When a producer accepts your request, it appears here.
                  </p>
                ) : (
                  <div className="mt-4 space-y-2.5">
                    {buyerOrders.map((o) => (
                      <div
                        key={o.id}
                        className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-white/10 bg-black/30 p-4 text-xs"
                      >
                        <div>
                          <p className="font-extrabold text-white">
                            {o.orderCode} · {o.quantityKg} kg · ₹
                            {Math.round(o.totalAmount).toLocaleString()}
                          </p>
                          <span
                            className={`mt-1 inline-block rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(o.status)}`}
                          >
                            {o.status}
                          </span>
                        </div>
                        {o.status === 'confirmed' && (
                          <button
                            type="button"
                            disabled={busy}
                            onClick={() =>
                              void runAction(
                                () => reloopApi.updateOrderStatus(o.id, 'cancelled'),
                                'Order cancelled.',
                              )
                            }
                            className="rounded-lg border border-amber-400/40 px-3 py-1.5 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/15 disabled:opacity-50 cursor-pointer"
                          >
                            Cancel Order
                          </button>
                        )}
                      </div>
                    ))}
                  </div>
                )}
              </div>

              <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <Heart className="h-4 w-4 text-amber-400" /> Favourites
                </h2>
                {favourites.length === 0 ? (
                  <p className="mt-3 text-xs text-white/50">No favourite listings yet.</p>
                ) : (
                  <div className="mt-4 grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
                    {favourites.map((l) => (
                      <div
                        key={l.id}
                        className="rounded-xl border border-white/10 bg-black/30 p-4 text-xs"
                      >
                        <p className="font-extrabold text-white">{l.title}</p>
                        <p className="mt-1 text-white/55">
                          {catLabel(l.material)} · {l.location}
                        </p>
                        <p className="mt-1 font-bold text-[#f7c552]">
                          {l.priceType === 'free' || l.pricePerKg === 0
                            ? 'Free'
                            : `₹${l.pricePerKg}/${l.unit ?? 'kg'}`}
                        </p>
                        <button
                          type="button"
                          disabled={busy || l.numericId == null}
                          onClick={() =>
                            void runAction(
                              () => reloopApi.removeFavourite(l.numericId!),
                              'Removed from favourites.',
                            )
                          }
                          className="mt-2 rounded-md bg-amber-500/15 px-2.5 py-1 text-[10px] font-bold text-amber-200 hover:bg-amber-500/25 disabled:opacity-50 cursor-pointer"
                        >
                          Remove
                        </button>
                      </div>
                    ))}
                  </div>
                )}
              </div>

              <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <History className="h-4 w-4 text-sky-300" /> Transaction History
                </h2>
                <TransactionHistoryList transactions={consumerDash?.transactionHistory ?? []} />
              </div>
            </div>
          )}

          {/* ================= COLLECTOR ================= */}
          {activeRole === 'collector' && (
            <div className="mt-6 space-y-6">
              {collectorDash && !collectorDash.canAccessCollectionFeatures && (
                <div className="rounded-2xl border border-amber-400/30 bg-amber-500/10 p-5 text-xs text-amber-100">
                  <p className="flex flex-wrap items-center gap-2 text-sm font-extrabold text-amber-200">
                    <AlertCircle className="h-4 w-4" /> Collector application status:{' '}
                    <span className="capitalize">
                      {collectorDash.application.status || collectorDash.roleStatus}
                    </span>
                  </p>
                  <p className="mt-1.5 text-amber-100/85">
                    {collectorDash.application.status === 'pending'
                      ? 'Your application is awaiting administrator approval. You can complete or update your collector profile using “Collector Profile”; collection operations unlock once approved.'
                      : collectorDash.application.status === 'rejected'
                        ? 'Your application was rejected. You may update your details and resubmit for review from the roles card above.'
                        : collectorDash.application.status === 'suspended'
                          ? 'Your collector role is suspended. Collection operations are disabled.'
                          : 'Collection features are unavailable for this account.'}
                  </p>
                  {collectorDash.application.reviewNotes && (
                    <p className="mt-1.5 text-amber-100/75">
                      Reviewer notes: {collectorDash.application.reviewNotes}
                      {collectorDash.application.reviewedByName
                        ? ` — ${collectorDash.application.reviewedByName}`
                        : ''}
                      {collectorDash.application.reviewedAt
                        ? ` (${formatDateTime(collectorDash.application.reviewedAt)})`
                        : ''}
                    </p>
                  )}
                </div>
              )}

              {collectorDash && (
                <div className="grid grid-cols-2 gap-3 sm:grid-cols-4">
                  {[
                    ['Assigned Collections', collectorDash.stats.assignedCollections],
                    ['Pending Pickups', collectorDash.stats.pendingPickups],
                    ['Completed Pickups', collectorDash.stats.completedPickups],
                    ['Deliveries Completed', collectorDash.stats.deliveriesCompleted],
                    ['Total Jobs', collectorDash.stats.totalJobs],
                    ['Collected (kg)', Math.round(collectorDash.stats.totalCollectedKg)],
                    ['Earnings (₹)', Math.round(collectorDash.stats.totalEarnings).toLocaleString()],
                    ['Open Requests', collectorDash.stats.openRequestsAvailable],
                  ].map(([label, value]) => (
                    <div
                      key={String(label)}
                      className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-4"
                    >
                      <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                        {label}
                      </p>
                      <p className="mt-1 text-xl font-extrabold text-white">{value}</p>
                    </div>
                  ))}
                </div>
              )}

              {collectorDash && (
                <div className="grid gap-6 lg:grid-cols-2">
                  <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
                    <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                      <Truck className="h-4 w-4 text-orange-300" /> Vehicles (
                      {collectorDash.vehicles.length})
                    </h2>
                    {collectorDash.vehicles.length === 0 ? (
                      <p className="mt-3 text-xs text-white/50">
                        No vehicles added yet. Use “Collector Profile” to add vehicle details.
                      </p>
                    ) : (
                      <div className="mt-4 space-y-2.5">
                        {collectorDash.vehicles.map((v, idx) => (
                          <div
                            key={String(v.id ?? idx)}
                            className="rounded-xl border border-white/10 bg-black/30 p-4 text-xs"
                          >
                            <p className="font-extrabold text-white">
                              {String(v.registrationNumber ?? '—')} ·{' '}
                              {String(v.vehicleType ?? 'vehicle').replace(/_/g, ' ')}
                            </p>
                            <p className="mt-1 text-white/55">
                              Capacity {fmtKg(Number(v.capacityKg ?? 0))}
                              {v.isCovered ? ' · Covered' : ''}
                              {v.driverName ? ` · Driver: ${String(v.driverName)}` : ''}
                            </p>
                          </div>
                        ))}
                      </div>
                    )}
                  </div>
                  <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
                    <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                      <Package className="h-4 w-4 text-emerald-300" /> Service Areas & Profile
                    </h2>
                    {collectorDash.profile && (
                      <div className="mt-3 flex flex-wrap gap-2 text-[11px] font-bold">
                        <span className="rounded-full bg-white/10 px-3 py-1 text-white/75">
                          {String(collectorDash.profile.collectorType ?? 'individual').replace(
                            /_/g,
                            ' ',
                          )}
                        </span>
                        {collectorDash.profile.availability && (
                          <span className="rounded-full bg-white/10 px-3 py-1 text-white/75">
                            Availability: {String(collectorDash.profile.availability)}
                          </span>
                        )}
                        {collectorDash.profile.primaryLocation && (
                          <span className="rounded-full bg-white/10 px-3 py-1 text-white/75">
                            {String(collectorDash.profile.primaryLocation)}
                            {collectorDash.profile.city
                              ? `, ${String(collectorDash.profile.city)}`
                              : ''}
                          </span>
                        )}
                        <span className="rounded-full bg-white/10 px-3 py-1 text-white/75">
                          Service radius: {Number(collectorDash.profile.serviceRadiusKm ?? 0)} km
                        </span>
                        {collectorDash.organisation && (
                          <span
                            className={`rounded-full px-3 py-1 ${statusColor(
                              String(collectorDash.organisation.verificationStatus ?? 'pending'),
                            )}`}
                          >
                            Org: {String(collectorDash.organisation.name ?? 'Logistics organisation')} ·{' '}
                            {String(collectorDash.organisation.verificationStatus ?? 'pending')}
                          </span>
                        )}
                      </div>
                    )}
                    {collectorDash.serviceAreas.length === 0 ? (
                      <p className="mt-3 text-xs text-white/50">No service areas yet.</p>
                    ) : (
                      <div className="mt-3 flex flex-wrap gap-2">
                        {collectorDash.serviceAreas.map((a, idx) => (
                          <span
                            key={String(a.id ?? idx)}
                            className="rounded-full border border-white/12 bg-black/30 px-3 py-1 text-[11px] font-bold text-white/75"
                          >
                            {String(a.areaName ?? 'Area')}
                            {a.city ? `, ${String(a.city)}` : ''}
                          </span>
                        ))}
                      </div>
                    )}
                    {collectorDash.profile &&
                      Array.isArray(collectorDash.profile.materialsHandled) &&
                      collectorDash.profile.materialsHandled.length > 0 && (
                        <p className="mt-3 text-xs text-white/55">
                          Materials handled:{' '}
                          {collectorDash.profile.materialsHandled
                            .map((m: string) => catLabel(m))
                            .join(', ')}
                        </p>
                      )}
                  </div>
                </div>
              )}

              <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
                <div className="flex flex-wrap items-center justify-between gap-3">
                  <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                    <Truck className="h-4 w-4 text-orange-300" /> Collection Requests
                  </h2>
                  <div className="flex flex-wrap gap-2">
                    <select
                      value={pickupMaterialFilter}
                      onChange={(e) => setPickupMaterialFilter(e.target.value)}
                      className="rounded-xl border border-white/10 bg-[#0b1214] px-3 py-2 text-xs font-bold text-white outline-none"
                    >
                      <option value="all">All material types</option>
                      {[
                        'organic waste',
                        'residual waste',
                        'e-waste',
                        'metal scrap',
                        'glass waste',
                        'plastic waste',
                        'paper waste',
                        'carton waste',
                      ].map((m) => (
                        <option key={m} value={m}>
                          {catLabel(m)}
                        </option>
                      ))}
                    </select>
                    <input
                      value={pickupLocationFilter}
                      onChange={(e) => setPickupLocationFilter(e.target.value)}
                      placeholder="Filter by location"
                      className="rounded-xl border border-white/10 bg-black/40 px-3 py-2 text-xs font-medium text-white placeholder-white/40 outline-none"
                    />
                  </div>
                </div>
                {filteredPickups.length === 0 ? (
                  <p className="mt-4 text-xs text-white/50">
                    No collection requests match your filters.
                  </p>
                ) : (
                  <div className="mt-4 space-y-3">
                    {filteredPickups.map((pk) => {
                      const id = pk.numericId;
                      const st = (pk.status ?? 'pending').toLowerCase();
                      const mine = pk.collectorName === user.fullName;
                      const canOperate = collectorDash?.canAccessCollectionFeatures ?? false;
                      const canClaim = canOperate && (st === 'pending' || st === 'assigned');
                      return (
                        <div
                          key={pk.id}
                          className="rounded-xl border border-white/10 bg-black/30 p-4 text-xs"
                        >
                          <div className="flex flex-wrap items-start justify-between gap-3">
                            <div>
                              <p className="font-mono text-[11px] font-extrabold text-[#f7c552]">
                                {pk.trackingId}
                              </p>
                              <p className="mt-1 font-extrabold text-white">{pk.address}</p>
                              <p className="mt-1 text-white/60">
                                {pk.materials.map(catLabel).join(', ')} · {pk.estimatedKg} kg · Est.
                                payout ₹{Math.round(pk.estimatedPayout).toLocaleString()}
                              </p>
                              <p className="mt-1 text-white/45">
                                Slot: {pk.slot} · Collector: {pk.collectorName || 'Unassigned'}
                              </p>
                              <span
                                className={`mt-1.5 inline-block rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(st)}`}
                              >
                                {st.replace(/_/g, ' ')}
                              </span>
                            </div>
                            {id != null && (
                              <div className="flex flex-wrap gap-2">
                                {canClaim && (
                                  <button
                                    type="button"
                                    disabled={busy}
                                    onClick={() =>
                                      void runAction(
                                        () => reloopApi.claimPickup(id),
                                        'Pickup accepted and assigned to you.',
                                      )
                                    }
                                    className="rounded-lg bg-[#1db947] px-3 py-1.5 text-[11px] font-extrabold text-white hover:brightness-110 disabled:opacity-50 cursor-pointer"
                                  >
                                    {mine ? 'Re-confirm' : 'Accept Pickup'}
                                  </button>
                                )}
                                {canOperate && mine && st === 'accepted' && (
                                  <>
                                    <button
                                      type="button"
                                      disabled={busy}
                                      onClick={() =>
                                        void runAction(
                                          () => reloopApi.updatePickupStatus(id, 'in_progress'),
                                          'Pickup marked in progress.',
                                        )
                                      }
                                      className="rounded-lg bg-amber-500/20 px-3 py-1.5 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/30 disabled:opacity-50 cursor-pointer"
                                    >
                                      Start Pickup
                                    </button>
                                    <button
                                      type="button"
                                      disabled={busy}
                                      onClick={() =>
                                        void runAction(
                                          () => reloopApi.updatePickupStatus(id, 'cancelled'),
                                          'Pickup cancelled.',
                                        )
                                      }
                                      className="rounded-lg border border-amber-400/40 px-3 py-1.5 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/15 disabled:opacity-50 cursor-pointer"
                                    >
                                      Cancel
                                    </button>
                                  </>
                                )}
                                {canOperate && mine && st === 'in_transit' && (
                                  <>
                                    <button
                                      type="button"
                                      disabled={busy}
                                      onClick={() =>
                                        void runAction(
                                          () => reloopApi.updatePickupStatus(id, 'collected'),
                                          'Pickup marked collected.',
                                        )
                                      }
                                      className="rounded-lg bg-[#1db947] px-3 py-1.5 text-[11px] font-extrabold text-white hover:brightness-110 disabled:opacity-50 cursor-pointer"
                                    >
                                      Mark Collected
                                    </button>
                                    <button
                                      type="button"
                                      disabled={busy}
                                      onClick={() =>
                                        void runAction(
                                          () => reloopApi.updatePickupStatus(id, 'cancelled'),
                                          'Pickup cancelled.',
                                        )
                                      }
                                      className="rounded-lg border border-amber-400/40 px-3 py-1.5 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/15 disabled:opacity-50 cursor-pointer"
                                    >
                                      Cancel
                                    </button>
                                  </>
                                )}
                                {canOperate && mine && (st === 'picked_up' || st === 'partial_collected') && (
                                  <>
                                    <button
                                      type="button"
                                      disabled={busy}
                                      onClick={() =>
                                        void runAction(
                                          () => reloopApi.updatePickupStatus(id, 'delivered'),
                                          'Pickup marked delivered.',
                                        )
                                      }
                                      className="rounded-lg bg-[#1db947] px-3 py-1.5 text-[11px] font-extrabold text-white hover:brightness-110 disabled:opacity-50 cursor-pointer"
                                    >
                                      Mark Delivered
                                    </button>
                                    <button
                                      type="button"
                                      disabled={busy}
                                      onClick={() =>
                                        void runAction(
                                          () => reloopApi.updatePickupStatus(id, 'cancelled'),
                                          'Pickup cancelled.',
                                        )
                                      }
                                      className="rounded-lg border border-amber-400/40 px-3 py-1.5 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/15 disabled:opacity-50 cursor-pointer"
                                    >
                                      Cancel
                                    </button>
                                  </>
                                )}
                              </div>
                            )}
                          </div>
                        </div>
                      );
                    })}
                  </div>
                )}
              </div>

              <div className="rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5">
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <History className="h-4 w-4 text-sky-300" /> Collection History
                </h2>
                {(collectorDash?.collectionHistory ?? []).length === 0 ? (
                  <p className="mt-3 text-xs text-white/50">No completed collections yet.</p>
                ) : (
                  <div className="mt-4 space-y-2.5">
                    {(collectorDash?.collectionHistory ?? []).map((c, idx) => (
                      <div
                        key={String(c.id ?? idx)}
                        className="flex flex-wrap items-center justify-between gap-3 rounded-xl border border-white/10 bg-black/30 p-4 text-xs"
                      >
                        <div>
                          <p className="font-mono text-[11px] font-extrabold text-[#f7c552]">
                            {String(c.trackingId ?? `#${c.id ?? idx}`)}
                          </p>
                          <p className="mt-0.5 font-bold text-white">{String(c.address ?? '—')}</p>
                          <p className="text-white/55">
                            {Array.isArray(c.materials)
                              ? c.materials.map((m: string) => catLabel(m)).join(', ')
                              : '—'}{' '}
                            · {fmtKg(Number(c.estimatedKg ?? 0))}
                            {c.collectedWeightKg != null
                              ? ` · Collected ${fmtKg(Number(c.collectedWeightKg))}`
                              : ''}
                            {c.payoutAmount != null
                              ? ` · Payout ${fmtMoney(Number(c.payoutAmount))}`
                              : ''}
                          </p>
                        </div>
                        <span
                          className={`rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(String(c.status ?? 'completed'))}`}
                        >
                          {String(c.status ?? 'completed').replace(/_/g, ' ')}
                        </span>
                      </div>
                    ))}
                  </div>
                )}
              </div>
            </div>
          )}
        </>
      )}

      {onboardingOpen && activeRole !== 'admin' && (
        <div className="fixed inset-0 z-[70] overflow-y-auto bg-black/70 px-4 py-8 backdrop-blur-sm">
          <div className="mx-auto w-full max-w-4xl rounded-2xl border border-white/12 bg-[#070b0d] p-2 shadow-2xl">
            <RoleOnboarding
              user={user}
              role={activeRole}
              onCancel={() => setOnboardingOpen(false)}
              onCompleted={() => {
                setOnboardingOpen(false);
                notify(`${activeRole} profile saved.`);
                void loadAll();
              }}
            />
          </div>
        </div>
      )}

      <ListingFormModal
        open={formOpen}
        onClose={() => {
          setFormOpen(false);
          setEditing(null);
        }}
        editListing={editing}
        isAuthenticated
        onRequireAuth={() => undefined}
        onSaved={() => {
          notify(editing ? 'Listing updated.' : 'Listing published.');
          void loadAll();
        }}
      />
    </div>
  );
};
