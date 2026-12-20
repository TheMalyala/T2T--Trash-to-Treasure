import React, { useCallback, useEffect, useMemo, useState } from 'react';
import {
  Activity,
  AlertCircle,
  BadgeCheck,
  BarChart3,
  Brain,
  Building2,
  CheckCircle2,
  ClipboardList,
  Factory,
  History,
  LayoutDashboard,
  Loader2,
  Package,
  RefreshCw,
  Shield,
  ShoppingBag,
  Trash2,
  Truck,
  UserCheck,
  UserPlus,
  Users,
  XCircle,
} from 'lucide-react';
import { WASTE_CATEGORY_META } from '../data/reloopData';
import { reloopApi, type AiOpsBriefingDto, type AuthRoleAssignmentDto } from '../services/api';
import { useUiPreferences } from '../i18n';
import type {
  AccountRole,
  AdminInviteResult,
  AdminLogisticsOrganisationDetail,
  AdminOverviewDto,
  AdminRoleApplicationDetail,
  AuthUser,
  MarketplaceListing,
  MaterialCategory,
  PickupRequest,
  TransactionRecordDto,
} from '../types';

interface AdminDashboardProps {
  user: AuthUser;
  activeRole: AccountRole;
  onSwitchRole: (role: AccountRole) => void | Promise<void>;
}

type AdminUserRow = AuthUser & { phone?: string; status?: string; createdAt?: string };

type AdminTab =
  | 'overview'
  | 'approvals'
  | 'users'
  | 'producers'
  | 'consumers'
  | 'collectors'
  | 'logistics'
  | 'listings'
  | 'transactions'
  | 'collections';

const ACCOUNT_ROLES: AccountRole[] = ['producer', 'consumer', 'collector', 'admin'];

const ADMIN_NAV: {
  id: AdminTab;
  label: string;
  icon: React.ComponentType<{ className?: string }>;
}[] = [
  { id: 'overview', label: 'Overview', icon: LayoutDashboard },
  { id: 'approvals', label: 'Pending approvals', icon: ClipboardList },
  { id: 'users', label: 'Users', icon: Users },
  { id: 'producers', label: 'Producers', icon: Factory },
  { id: 'consumers', label: 'Consumers', icon: ShoppingBag },
  { id: 'collectors', label: 'Collectors', icon: Truck },
  { id: 'logistics', label: 'Logistics organisations', icon: Building2 },
  { id: 'listings', label: 'Material listings', icon: Package },
  { id: 'transactions', label: 'Transactions', icon: History },
  { id: 'collections', label: 'Collection requests', icon: Activity },
];

const CARD = 'rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5';
const INNER = 'rounded-xl border border-white/10 bg-black/30 p-4 text-xs';
const INPUT =
  'w-full rounded-xl border border-white/10 bg-black/40 px-3 py-2 text-sm text-white placeholder:text-white/35 focus:border-violet-400/50 focus:outline-none';

const statusColor = (status: string) => {
  const s = status.toLowerCase();
  if (['accepted', 'completed', 'approved', 'active', 'delivered', 'verified'].includes(s))
    return 'bg-emerald-500/15 text-emerald-300';
  if (
    ['pending', 'confirmed', 'assigned', 'in_progress', 'in_transit', 'picked_up', 'under_review'].includes(
      s,
    )
  )
    return 'bg-amber-500/15 text-amber-300';
  if (['rejected', 'cancelled', 'suspended', 'archived', 'failed'].includes(s))
    return 'bg-amber-500/15 text-amber-300';
  return 'bg-white/10 text-white/70';
};

const catLabel = (slug: string) =>
  WASTE_CATEGORY_META[slug as MaterialCategory]?.label ?? slug;

const text = (value: unknown): string =>
  value === null || value === undefined ? '' : String(value);
const str = (value: unknown): string => {
  const s = text(value);
  return s === '' ? '—' : s;
};
const strList = (value: unknown): string[] => {
  if (Array.isArray(value)) return value.map((v) => String(v)).filter(Boolean);
  if (typeof value === 'string' && value.trim()) return [value];
  return [];
};
const fmtKg = (value?: number | null) => `${Math.round(value ?? 0).toLocaleString()} kg`;
const fmtMoney = (value?: number | null) => `₹${Math.round(value ?? 0).toLocaleString()}`;
const formatDateTime = (value?: string | null) => {
  if (!value) return '—';
  const d = new Date(value);
  return Number.isNaN(d.getTime()) ? value : d.toLocaleString();
};

const areaText = (a: Record<string, any>): string => {
  const name = text(a.areaName ?? a.name ?? a.city);
  const bits = [
    name,
    text(a.city) !== name ? text(a.city) : '',
    text(a.state),
    a.radiusKm != null ? `${a.radiusKm} km` : '',
  ].filter(Boolean);
  return bits.join(', ') || '—';
};

const StatCard: React.FC<{
  label: string;
  value: React.ReactNode;
  hint?: string;
  icon?: React.ComponentType<{ className?: string }>;
  accent?: string;
}> = ({ label, value, hint, icon: Icon, accent = 'text-violet-300' }) => (
  <div className={INNER}>
    <div className="flex items-center justify-between gap-2">
      <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">{label}</p>
      {Icon && <Icon className={`h-4 w-4 ${accent}`} />}
    </div>
    <p className="mt-1.5 text-xl font-extrabold text-white">{value}</p>
    {hint && <p className="mt-0.5 text-[11px] text-white/45">{hint}</p>}
  </div>
);

const InfoGrid: React.FC<{ items: Array<[string, React.ReactNode]> }> = ({ items }) => (
  <div className="grid gap-2.5 sm:grid-cols-2 lg:grid-cols-3">
    {items.map(([label, value]) => (
      <div key={label} className="rounded-xl border border-white/10 bg-black/30 px-3 py-2">
        <p className="text-[10px] font-bold tracking-wider text-white/40 uppercase">{label}</p>
        <p className="mt-0.5 text-xs font-bold break-words text-white/85">{value}</p>
      </div>
    ))}
  </div>
);

const Section: React.FC<{ title: string; children: React.ReactNode }> = ({
  title,
  children,
}) => (
  <div className="mt-3">
    <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">{title}</p>
    <div className="mt-2 space-y-2">{children}</div>
  </div>
);

const FilterPills: React.FC<{
  value: string;
  options: string[];
  onChange: (v: string) => void;
}> = ({ value, options, onChange }) => (
  <div className="mt-3 flex flex-wrap gap-2">
    {options.map((o) => (
      <button
        key={o}
        type="button"
        onClick={() => onChange(o)}
        className={`rounded-full border px-3 py-1 text-[11px] font-extrabold capitalize cursor-pointer ${
          value === o
            ? 'border-violet-400/50 bg-violet-500/20 text-violet-100'
            : 'border-white/10 bg-white/5 text-white/60 hover:bg-white/10'
        }`}
      >
        {o}
      </button>
    ))}
  </div>
);

const DocLink: React.FC<{ url: string; label?: string }> = ({ url, label }) => {
  const isLink = /^(https?:\/\/|\/|data:)/i.test(url);
  if (!isLink) return <span className="break-all text-white/60">{url}</span>;
  return (
    <a
      href={url}
      target="_blank"
      rel="noreferrer"
      className="font-bold text-violet-300 underline-offset-2 hover:underline"
    >
      {label ?? 'View document'}
    </a>
  );
};

const ProfileGrid: React.FC<{ title: string; profile?: Record<string, any> | null }> = ({
  title,
  profile,
}) => {
  if (!profile) return null;
  const entries = Object.entries(profile)
    .filter(
      ([k, v]) =>
        !/json$/i.test(k) && v !== null && v !== undefined && typeof v !== 'object',
    )
    .slice(0, 18);
  if (entries.length === 0) return null;
  return (
    <Section title={title}>
      <div className="grid gap-2.5 sm:grid-cols-2 lg:grid-cols-3">
        {entries.map(([k, v]) => (
          <div key={k} className={INNER}>
            <p className="text-[10px] font-bold tracking-wider text-white/40 uppercase">{k}</p>
            <p className="mt-0.5 text-xs font-bold break-words text-white/85">{String(v)}</p>
          </div>
        ))}
      </div>
    </Section>
  );
};

const HistoryTrail: React.FC<{ history?: Array<Record<string, any>> }> = ({ history }) => {
  if (!history || history.length === 0) return null;
  return (
    <Section title="Application history">
      {history.map((h, i) => (
        <p key={i} className="text-[11px] text-white/55">
          <span className="font-extrabold text-white/80 capitalize">
            {text(h.action) || 'event'}
          </span>
          {h.status ? ` → ${String(h.status)}` : ''}
          {h.actorName || h.actorRole
            ? ` · ${text(h.actorName) || text(h.actorRole)}`
            : ''}
          {h.createdAt ? ` · ${formatDateTime(String(h.createdAt))}` : ''}
          {h.notes ? ` · ${String(h.notes)}` : ''}
        </p>
      ))}
    </Section>
  );
};

const RoleApplicationDetailPanel: React.FC<{
  app: AdminRoleApplicationDetail;
  busy: boolean;
  onDecide: (roleId: number, status: string, reason?: string) => void | Promise<void>;
}> = ({ app, busy, onDecide }) => {
  const [reason, setReason] = useState('');
  const [localError, setLocalError] = useState<string | null>(null);

  useEffect(() => {
    setReason('');
    setLocalError(null);
  }, [app.roleId]);

  const trigger = (status: string) => {
    const needsReason = status === 'rejected' || status === 'suspended';
    if (needsReason && !reason.trim()) {
      setLocalError(
        `Please provide a ${status === 'rejected' ? 'rejection' : 'suspension'} reason.`,
      );
      return;
    }
    setLocalError(null);
    void onDecide(app.roleId, status, reason.trim() || undefined);
  };

  const p = app.collectorProfile ?? {};
  const rawDocs: unknown = app.collectorProfile?.verificationDocs;
  const docs: Array<Record<string, any>> = [];
  for (const d of app.verificationDocuments ?? []) {
    if (d && typeof d === 'object') docs.push(d);
  }
  for (const d of Array.isArray(rawDocs) ? rawDocs : []) {
    if (typeof d === 'string') docs.push({ documentType: 'Verification document', documentUrl: d });
    else if (d && typeof d === 'object') docs.push(d as Record<string, any>);
  }
  const areas = app.serviceAreas ?? [];
  const vehicles = app.vehicles ?? [];
  const orgSummary = app.organisation;

  const headerItems: Array<[string, React.ReactNode]> = [
    ['Applicant', str(app.fullName ?? app.displayName ?? app.userName)],
    ['Email', app.userEmail],
    ['Phone', str(app.userPhone)],
    ['Account status', `${str(app.accountStatus)} · ${app.userVerified ? 'Verified' : 'Unverified'}`],
    ['Current application status', app.status],
    ['Submission date', formatDateTime(app.applicationSubmittedAt ?? app.submittedAt)],
    ['Reviewing admin', str(app.reviewedByName ?? app.assignedByName)],
    ['Decision timestamp', formatDateTime(app.reviewedAt)],
    ['Review notes', str(app.reviewNotes)],
    ['Role active', app.isActive ? 'Yes' : 'No'],
  ];

  const collectorItems: Array<[string, React.ReactNode]> = [
    ['Collector type', str(app.collectorType)],
    ['Full name', str(app.fullName ?? app.displayName ?? p.fullName)],
    [
      'Organisation name',
      str(app.organisationName ?? app.companyName ?? p.organisationName ?? p.companyName),
    ],
    ['Contact email', str(app.contactEmail ?? app.userEmail)],
    ['Contact phone', str(app.contactPhone ?? app.userPhone)],
    ['Company registration', str(app.companyRegistrationNumber ?? p.companyRegistrationNumber)],
    ['Vehicle type', str(app.vehicleType ?? p.vehicleType)],
    [
      'Vehicle registration no.',
      str(app.vehicleRegistrationNumber ?? p.vehicleRegistrationNumber),
    ],
    [
      'Vehicle capacity',
      app.vehicleCapacityKg != null
        ? fmtKg(Number(app.vehicleCapacityKg))
        : p.vehicleCapacityKg != null
          ? fmtKg(Number(p.vehicleCapacityKg))
          : '—',
    ],
    [
      'Materials handled',
      strList(app.materialsHandled ?? p.materialsHandled).map(catLabel).join(', ') || '—',
    ],
    [
      'Collection capabilities',
      strList(app.collectionCapabilities ?? p.collectionCapabilities).join(', ') || '—',
    ],
    ['Operating location', str(app.operatingLocation ?? p.operatingLocation ?? app.city ?? p.city)],
    [
      'City / State / PIN',
      [app.city ?? p.city, app.state ?? p.state, app.pinCode ?? p.pinCode]
        .filter(Boolean)
        .join(', ') || '—',
    ],
    ['Business address', str(app.businessAddress ?? p.businessAddress)],
    [
      'Service radius',
      app.serviceRadiusKm != null
        ? `${app.serviceRadiusKm} km`
        : p.serviceRadiusKm != null
          ? `${p.serviceRadiusKm} km`
          : '—',
    ],
    ['Availability', str(app.availability ?? p.availability)],
    ['Operating schedule', str(app.operatingSchedule ?? p.operatingSchedule)],
    [
      'Preferred zones',
      strList(app.preferredCollectionZones ?? p.preferredCollectionZones).join(', ') || '—',
    ],
    ['Profile complete', (app.profileComplete ?? p.profileComplete) ? 'Yes' : 'No'],
    ['Verification status', str(app.verificationStatus ?? p.verificationStatus)],
    ['Verification notes', str(app.verificationNotes ?? p.verificationNotes)],
  ];

  return (
    <div>
      <div className="flex flex-wrap items-center gap-2 text-[11px] text-white/55">
        <span
          className={`rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(app.status)}`}
        >
          {app.status}
        </span>
        <span>
          Role: <span className="font-extrabold text-white/80 capitalize">{app.role}</span>
        </span>
        <span>· Submitted {formatDateTime(app.submittedAt)}</span>
        {app.reviewedByName && <span>· Reviewed by {app.reviewedByName}</span>}
        {app.reviewedAt && <span>on {formatDateTime(app.reviewedAt)}</span>}
      </div>
      {app.reviewNotes && (
        <p className="mt-2 rounded-xl border border-white/10 bg-black/30 px-3 py-2 text-xs text-white/70">
          Review notes: {app.reviewNotes}
        </p>
      )}
      <div className="mt-3">
        <InfoGrid items={headerItems} />
      </div>

      {app.role === 'collector' && (
        <>
          <Section title="Collector application details">
            <InfoGrid items={collectorItems} />
          </Section>

          {areas.length > 0 && (
            <Section title="Service areas">
              <div className="flex flex-wrap gap-1.5">
                {areas.map((a, i) => (
                  <span
                    key={i}
                    className="rounded-full border border-white/10 bg-white/5 px-2.5 py-1 text-[10px] font-bold text-white/75"
                  >
                    {areaText(a)}
                  </span>
                ))}
              </div>
            </Section>
          )}

          {vehicles.length > 0 && (
            <Section title="Vehicles">
              {vehicles.map((v, i) => {
                const vDocs = [...strList(v.vehicleDocs), ...strList(v.documents)];
                return (
                  <div key={i} className={INNER}>
                    <p className="font-extrabold text-white">
                      {str(v.registrationNumber ?? v.vehicleNumber ?? v.registrationNo)} ·{' '}
                      {str(v.vehicleType ?? v.type)}
                    </p>
                    <p className="mt-1 text-white/55">
                      {[
                        v.capacityKg != null ? `Capacity ${fmtKg(Number(v.capacityKg))}` : '',
                        text(v.make) ? `Make ${text(v.make)}` : '',
                        text(v.model) ? `Model ${text(v.model)}` : '',
                        text(v.status) ? `Status ${text(v.status)}` : '',
                        v.isPrimary === true ? 'Primary vehicle' : '',
                      ]
                        .filter(Boolean)
                        .join(' · ') || 'No extra vehicle details'}
                    </p>
                    {vDocs.length > 0 && (
                      <div className="mt-1.5 flex flex-wrap gap-1.5">
                        {vDocs.map((u, j) => (
                          <span
                            key={j}
                            className="rounded-lg border border-white/10 bg-white/5 px-2 py-1 text-[10px]"
                          >
                            <DocLink url={u} label={`Vehicle doc ${j + 1}`} />
                          </span>
                        ))}
                      </div>
                    )}
                  </div>
                );
              })}
            </Section>
          )}

          {docs.length > 0 && (
            <Section title="Uploaded verification documents">
              <div className="grid gap-2 sm:grid-cols-2">
                {docs.map((d, i) => {
                  const url = text(d.documentUrl ?? d.fileUrl ?? d.url ?? d.path);
                  return (
                    <div key={i} className={INNER}>
                      <p className="font-extrabold text-white">
                        {str(d.documentType ?? d.type ?? d.title ?? 'Document')}
                      </p>
                      {d.documentNumber ? (
                        <p className="mt-0.5 text-white/55">No. {str(d.documentNumber)}</p>
                      ) : null}
                      <p className="mt-1 flex flex-wrap items-center gap-2 text-white/60">
                        {url ? <DocLink url={url} label="Open uploaded document" /> : <span>No file URL</span>}
                        {d.status ? (
                          <span
                            className={`rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(String(d.status))}`}
                          >
                            {String(d.status)}
                          </span>
                        ) : null}
                      </p>
                    </div>
                  );
                })}
              </div>
            </Section>
          )}

          {orgSummary && (
            <Section title="Logistics organisation">
              <div className={INNER}>
                <p className="font-extrabold text-white">
                  {str(orgSummary.name ?? orgSummary.organisationName)}
                </p>
                <p className="mt-0.5 text-white/55">
                  Status: {str(orgSummary.verificationStatus ?? orgSummary.status)}
                  {orgSummary.registrationNumber
                    ? ` · Reg ${str(orgSummary.registrationNumber)}`
                    : ''}
                </p>
              </div>
            </Section>
          )}
        </>
      )}

      {app.role !== 'collector' && (
        <ProfileGrid
          title={`${app.role} profile`}
          profile={app.producerProfile ?? app.consumerProfile ?? null}
        />
      )}

      <HistoryTrail history={app.history} />

      {app.role !== 'admin' && (
        <div className="mt-4 rounded-xl border border-white/10 bg-white/[0.03] p-3">
          <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
            Admin decision
          </p>
          <textarea
            value={reason}
            onChange={(e) => setReason(e.target.value)}
            rows={2}
            placeholder="Reason (required to reject or suspend)…"
            className={`mt-2 ${INPUT}`}
          />
          {localError && <p className="mt-1 text-[11px] font-bold text-amber-300">{localError}</p>}
          <div className="mt-2 flex flex-wrap gap-2">
            <button
              type="button"
              disabled={busy || app.status === 'approved'}
              onClick={() => trigger('approved')}
              className="inline-flex items-center gap-1.5 rounded-lg bg-gradient-to-r from-[#1db947] to-[#15983a] px-3 py-1.5 text-[11px] font-extrabold text-white hover:brightness-110 disabled:opacity-40 cursor-pointer"
            >
              {busy ? (
                <Loader2 className="h-3.5 w-3.5 animate-spin" />
              ) : (
                <UserCheck className="h-3.5 w-3.5" />
              )}
              Approve
            </button>
            <button
              type="button"
              disabled={busy || app.status === 'rejected'}
              onClick={() => trigger('rejected')}
              className="inline-flex items-center gap-1.5 rounded-lg border border-amber-400/40 px-3 py-1.5 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/15 disabled:opacity-40 cursor-pointer"
            >
              <XCircle className="h-3.5 w-3.5" /> Reject
            </button>
            <button
              type="button"
              disabled={busy || app.status !== 'approved'}
              onClick={() => trigger('suspended')}
              className="inline-flex items-center gap-1.5 rounded-lg border border-amber-400/40 px-3 py-1.5 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/15 disabled:opacity-40 cursor-pointer"
            >
              <AlertCircle className="h-3.5 w-3.5" /> Suspend
            </button>
            {(app.status === 'rejected' || app.status === 'suspended') && (
              <button
                type="button"
                disabled={busy}
                onClick={() => trigger('pending')}
                className="inline-flex items-center gap-1.5 rounded-lg border border-white/20 px-3 py-1.5 text-[11px] font-extrabold text-white/80 hover:bg-white/10 disabled:opacity-40 cursor-pointer"
              >
                <RefreshCw className="h-3.5 w-3.5" /> Reopen for resubmission
              </button>
            )}
          </div>
        </div>
      )}
    </div>
  );
};

const OrganisationDetailPanel: React.FC<{
  org: AdminLogisticsOrganisationDetail;
  busy: boolean;
  onDecide: (organisationId: number, status: string, reason?: string) => void | Promise<void>;
}> = ({ org, busy, onDecide }) => {
  const [reason, setReason] = useState('');
  const [localError, setLocalError] = useState<string | null>(null);

  useEffect(() => {
    setReason('');
    setLocalError(null);
  }, [org.id]);

  const trigger = (status: string) => {
    const needsReason = status === 'rejected' || status === 'suspended';
    if (needsReason && !reason.trim()) {
      setLocalError(
        `Please provide a ${status === 'rejected' ? 'rejection' : 'suspension'} reason.`,
      );
      return;
    }
    setLocalError(null);
    void onDecide(org.id, status, reason.trim() || undefined);
  };

  const docs = strList(org.verificationDocs);
  const vehicles = org.vehicles ?? [];
  const drivers = org.drivers ?? [];
  const members = org.members ?? [];

  const items: Array<[string, React.ReactNode]> = [
    ['Organisation', org.name],
    ['Verification status', org.verificationStatus],
    ['Owner', str(org.ownerName ?? org.ownerEmail)],
    ['Owner contact', [org.ownerEmail, org.ownerPhone].filter(Boolean).join(' · ') || '—'],
    ['Contact person', str(org.contactPerson)],
    ['Contact email / phone', [org.contactEmail, org.contactPhone].filter(Boolean).join(' · ') || '—'],
    ['Registration number', str(org.registrationNumber)],
    ['GST number', str(org.gstNumber)],
    ['Business address', str(org.businessAddress)],
    ['Service availability', str(org.serviceAvailability)],
    ['Operating locations', strList(org.operatingLocations).join(', ') || '—'],
    ['Service areas', strList(org.serviceAreas).join(', ') || '—'],
    ['Collection capabilities', strList(org.collectionCapabilities).join(', ') || '—'],
    ['Delivery capabilities', strList(org.deliveryCapabilities).join(', ') || '—'],
    ['Pricing', strList(org.pricing).join(', ') || '—'],
    ['Submitted', formatDateTime(org.createdAt)],
    ['Reviewed by', str(org.reviewedByName)],
    ['Reviewed at', formatDateTime(org.reviewedAt)],
    ['Verification notes', str(org.verificationNotes)],
  ];

  return (
    <div>
      <InfoGrid items={items} />

      {docs.length > 0 && (
        <Section title="Verification documents">
          <div className="flex flex-wrap gap-2">
            {docs.map((d, i) => (
              <span
                key={i}
                className="rounded-lg border border-white/10 bg-white/5 px-2.5 py-1 text-[10px]"
              >
                <DocLink url={d} label={`Document ${i + 1}`} />
              </span>
            ))}
          </div>
        </Section>
      )}

      {vehicles.length > 0 && (
        <Section title="Vehicles">
          {vehicles.map((v, i) => (
            <div key={i} className={INNER}>
              <p className="font-extrabold text-white">
                {str(v.registrationNumber ?? v.vehicleNumber ?? v.registrationNo)}
              </p>
              <p className="mt-0.5 text-white/55">
                {[
                  text(v.vehicleType ?? v.type),
                  v.capacityKg != null ? fmtKg(Number(v.capacityKg)) : '',
                  text(v.make),
                  text(v.model),
                  text(v.status),
                ]
                  .filter(Boolean)
                  .join(' · ') || '—'}
              </p>
            </div>
          ))}
        </Section>
      )}

      {drivers.length > 0 && (
        <Section title="Drivers">
          {drivers.map((d, i) => (
            <div key={i} className={INNER}>
              <p className="font-extrabold text-white">{str(d.name)}</p>
              <p className="mt-0.5 text-white/55">
                {[
                  text(d.phone),
                  d.licenseNumber ? `License ${text(d.licenseNumber)}` : '',
                  text(d.status),
                ]
                  .filter(Boolean)
                  .join(' · ') || '—'}
              </p>
            </div>
          ))}
        </Section>
      )}

      {members.length > 0 && (
        <Section title="Authorised staff">
          {members.map((m, i) => (
            <div key={i} className={INNER}>
              <p className="font-extrabold text-white">
                {str(m.name)}{' '}
                <span className="ml-1 text-[10px] font-bold text-white/50">{text(m.role)}</span>
              </p>
              <p className="mt-0.5 text-white/55">
                {[
                  text(m.phone),
                  text(m.email),
                  m.isAuthorised === false
                    ? 'Not authorised'
                    : m.isAuthorised
                      ? 'Authorised'
                      : '',
                  text(m.status),
                ]
                  .filter(Boolean)
                  .join(' · ') || '—'}
              </p>
            </div>
          ))}
        </Section>
      )}

      <HistoryTrail history={org.history} />

      <div className="mt-4 rounded-xl border border-white/10 bg-white/[0.03] p-3">
        <p className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
          Admin decision
        </p>
        <textarea
          value={reason}
          onChange={(e) => setReason(e.target.value)}
          rows={2}
          placeholder="Reason (required to reject or suspend)…"
          className={`mt-2 ${INPUT}`}
        />
        {localError && <p className="mt-1 text-[11px] font-bold text-amber-300">{localError}</p>}
        <div className="mt-2 flex flex-wrap gap-2">
          <button
            type="button"
            disabled={busy || org.verificationStatus === 'approved'}
            onClick={() => trigger('approved')}
            className="inline-flex items-center gap-1.5 rounded-lg bg-gradient-to-r from-[#1db947] to-[#15983a] px-3 py-1.5 text-[11px] font-extrabold text-white hover:brightness-110 disabled:opacity-40 cursor-pointer"
          >
            <UserCheck className="h-3.5 w-3.5" /> Approve
          </button>
          <button
            type="button"
            disabled={busy || org.verificationStatus === 'rejected'}
            onClick={() => trigger('rejected')}
            className="inline-flex items-center gap-1.5 rounded-lg border border-amber-400/40 px-3 py-1.5 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/15 disabled:opacity-40 cursor-pointer"
          >
            <XCircle className="h-3.5 w-3.5" /> Reject
          </button>
          <button
            type="button"
            disabled={busy || org.verificationStatus !== 'approved'}
            onClick={() => trigger('suspended')}
            className="inline-flex items-center gap-1.5 rounded-lg border border-amber-400/40 px-3 py-1.5 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/15 disabled:opacity-40 cursor-pointer"
          >
            <AlertCircle className="h-3.5 w-3.5" /> Suspend
          </button>
          {(org.verificationStatus === 'rejected' || org.verificationStatus === 'suspended') && (
            <button
              type="button"
              disabled={busy}
              onClick={() => trigger('pending')}
              className="inline-flex items-center gap-1.5 rounded-lg border border-white/20 px-3 py-1.5 text-[11px] font-extrabold text-white/80 hover:bg-white/10 disabled:opacity-40 cursor-pointer"
            >
              <RefreshCw className="h-3.5 w-3.5" /> Reopen for review
            </button>
          )}
        </div>
      </div>
    </div>
  );
};

const ApplicationRow: React.FC<{
  app: AdminRoleApplicationDetail;
  selected: boolean;
  busy: boolean;
  onInspect: () => void;
  onDecide: (roleId: number, status: string, reason?: string) => void | Promise<void>;
}> = ({ app, selected, busy, onInspect, onDecide }) => (
  <div className={INNER}>
    <div className="flex flex-wrap items-start justify-between gap-3">
      <div>
        <p className="text-sm font-extrabold text-white">
          {str(app.fullName ?? app.displayName ?? app.userName)}
          <span className="ml-2 rounded-full bg-white/10 px-2 py-0.5 text-[10px] font-bold text-white/70 capitalize">
            {app.role}
          </span>
        </p>
        <p className="mt-1 text-white/55">
          {app.userEmail}
          {app.userPhone ? ` · ${app.userPhone}` : ''} · Submitted{' '}
          {formatDateTime(app.submittedAt)}
        </p>
        {app.role === 'collector' && (
          <p className="mt-1 text-white/45">
            {[
              text(app.collectorType),
              text(app.organisationName ?? app.companyName),
              text(app.vehicleType),
              text(app.vehicleRegistrationNumber),
            ]
              .filter(Boolean)
              .join(' · ') || 'Collector application'}
          </p>
        )}
      </div>
      <div className="flex flex-wrap items-center gap-2">
        <span
          className={`rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(app.status)}`}
        >
          {app.status}
        </span>
        <button
          type="button"
          onClick={onInspect}
          className="rounded-lg border border-violet-400/40 px-3 py-1.5 text-[11px] font-extrabold text-violet-200 hover:bg-violet-500/15 cursor-pointer"
        >
          {selected ? 'Hide details' : 'Inspect'}
        </button>
      </div>
    </div>
    {selected && (
      <div className="mt-3 border-t border-white/10 pt-3">
        <RoleApplicationDetailPanel app={app} busy={busy} onDecide={onDecide} />
      </div>
    )}
  </div>
);

const OrganisationRow: React.FC<{
  org: AdminLogisticsOrganisationDetail;
  selected: boolean;
  busy: boolean;
  onInspect: () => void;
  onDecide: (organisationId: number, status: string, reason?: string) => void | Promise<void>;
}> = ({ org, selected, busy, onInspect, onDecide }) => (
  <div className={INNER}>
    <div className="flex flex-wrap items-start justify-between gap-3">
      <div>
        <p className="text-sm font-extrabold text-white">{org.name}</p>
        <p className="mt-1 text-white/55">
          {str(org.ownerName)} · {str(org.ownerEmail)}
          {org.contactPhone ? ` · ${org.contactPhone}` : ''}
        </p>
        <p className="mt-1 text-white/45">
          {[
            org.registrationNumber ? `Reg ${org.registrationNumber}` : '',
            org.contactPerson ? `Contact ${org.contactPerson}` : '',
            textListSummary(org.serviceAreas),
            `${(org.vehicles ?? []).length} vehicle(s)`,
            `${(org.drivers ?? []).length} driver(s)`,
            `${(org.members ?? []).length} member(s)`,
          ]
            .filter(Boolean)
            .join(' · ')}
        </p>
      </div>
      <div className="flex flex-wrap items-center gap-2">
        <span
          className={`rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(org.verificationStatus)}`}
        >
          {org.verificationStatus}
        </span>
        <button
          type="button"
          onClick={onInspect}
          className="rounded-lg border border-violet-400/40 px-3 py-1.5 text-[11px] font-extrabold text-violet-200 hover:bg-violet-500/15 cursor-pointer"
        >
          {selected ? 'Hide details' : 'Inspect'}
        </button>
      </div>
    </div>
    {selected && (
      <div className="mt-3 border-t border-white/10 pt-3">
        <OrganisationDetailPanel org={org} busy={busy} onDecide={onDecide} />
      </div>
    )}
  </div>
);

const textListSummary = (value: unknown): string => strList(value).slice(0, 3).join(', ');

export const AdminDashboard: React.FC<AdminDashboardProps> = ({ user, onSwitchRole }) => {
  const [roles, setRoles] = useState<AuthRoleAssignmentDto[]>([]);
  const { lang } = useUiPreferences();
  const [overview, setOverview] = useState<AdminOverviewDto | null>(null);
  const [aiBriefing, setAiBriefing] = useState<AiOpsBriefingDto | null>(null);
  const [aiBriefBusy, setAiBriefBusy] = useState(false);
  const [applications, setApplications] = useState<AdminRoleApplicationDetail[]>([]);
  const [organisations, setOrganisations] = useState<AdminLogisticsOrganisationDetail[]>([]);
  const [users, setUsers] = useState<AdminUserRow[]>([]);
  const [listings, setListings] = useState<MarketplaceListing[]>([]);
  const [transactions, setTransactions] = useState<TransactionRecordDto[]>([]);
  const [pickups, setPickups] = useState<PickupRequest[]>([]);
  const [loading, setLoading] = useState(true);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [success, setSuccess] = useState<string | null>(null);
  const [tab, setTab] = useState<AdminTab>('overview');
  const [selectedRoleId, setSelectedRoleId] = useState<number | null>(null);
  const [selectedOrgId, setSelectedOrgId] = useState<number | null>(null);
  const [collectorFilter, setCollectorFilter] = useState('all');
  const [orgFilter, setOrgFilter] = useState('all');
  const [txFilter, setTxFilter] = useState('all');
  const [inviteEmail, setInviteEmail] = useState('');
  const [inviteName, setInviteName] = useState('');
  const [invitePassword, setInvitePassword] = useState('');
  const [inviteResult, setInviteResult] = useState<AdminInviteResult | null>(null);

  const notify = (msg: string) => {
    setSuccess(msg);
    window.setTimeout(() => setSuccess(null), 5000);
  };

  const loadAll = useCallback(async (showSpinner = true) => {
    if (showSpinner) setLoading(true);
    setError(null);
    try {
      const [rolesRes, overviewRes, appsRes, orgsRes, usersRes, listingsRes, txRes, pickupsRes] =
        await Promise.all([
          reloopApi.getRoles(),
          reloopApi.getAdminOverview(),
          reloopApi.getAdminRoleApplications(),
          reloopApi.getAdminLogisticsOrganisations(),
          reloopApi.getAdminUsers(),
          reloopApi.getAdminListings(),
          reloopApi.getAdminTransactions({ limit: 200 }),
          reloopApi.getPickups(),
        ]);
      setRoles(rolesRes);
      setOverview(overviewRes);
      setApplications(appsRes);
      setOrganisations(orgsRes);
      setUsers(usersRes);
      setListings(listingsRes);
      setTransactions(txRes);
      setPickups(pickupsRes);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not load admin data.');
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    void loadAll();
  }, [loadAll, user.id]);

  const runAction = async (fn: () => Promise<unknown>, msg: string) => {
    setBusy(true);
    setError(null);
    try {
      await fn();
      notify(msg);
      await loadAll(false);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Action failed.');
    } finally {
      setBusy(false);
    }
  };

  const decideRole = (roleId: number, status: string, reason?: string) =>
    runAction(async () => {
      await reloopApi.decideRoleApplication(roleId, status, reason);
      setSelectedRoleId(roleId);
    }, `Role application ${status}.`);

  const decideOrg = (organisationId: number, status: string, reason?: string) =>
    runAction(async () => {
      await reloopApi.decideLogisticsOrganisation(organisationId, status, reason);
      setSelectedOrgId(organisationId);
    }, `Logistics organisation ${status}.`);

  const submitInvite = (e: React.FormEvent) => {
    e.preventDefault();
    const email = inviteEmail.trim();
    if (!email) {
      setError('Enter the email address of the new administrator.');
      return;
    }
    void runAction(async () => {
      const res = await reloopApi.inviteAdmin({
        email,
        fullName: inviteName.trim() || undefined,
        password: invitePassword || undefined,
        promoteExisting: true,
      });
      setInviteResult(res);
      setInviteEmail('');
      setInviteName('');
      setInvitePassword('');
    }, 'Administrator account provisioned.');
  };

  const myRoles = roles.filter((r) => r.status === 'approved').map((r) => r.role);
  const producerApps = useMemo(
    () => applications.filter((a) => a.role === 'producer'),
    [applications],
  );
  const consumerApps = useMemo(
    () => applications.filter((a) => a.role === 'consumer'),
    [applications],
  );
  const collectorApps = useMemo(
    () => applications.filter((a) => a.role === 'collector'),
    [applications],
  );
  const filteredCollectors = useMemo(
    () =>
      collectorFilter === 'all'
        ? collectorApps
        : collectorApps.filter((a) => a.status === collectorFilter),
    [collectorApps, collectorFilter],
  );
  const filteredOrgs = useMemo(
    () =>
      orgFilter === 'all'
        ? organisations
        : organisations.filter((o) => o.verificationStatus === orgFilter),
    [organisations, orgFilter],
  );
  const txStatuses = useMemo(
    () => Array.from(new Set(transactions.map((t) => t.status))),
    [transactions],
  );
  const filteredTx = useMemo(
    () => (txFilter === 'all' ? transactions : transactions.filter((t) => t.status === txFilter)),
    [transactions, txFilter],
  );
  const pendingApprovalApps = useMemo(
    () =>
      applications
        .filter((a) => a.status === 'pending')
        .sort((a, b) => Number(b.role === 'collector') - Number(a.role === 'collector')),
    [applications],
  );
  const pendingOrgs = useMemo(
    () => organisations.filter((o) => o.verificationStatus === 'pending'),
    [organisations],
  );
  const approvalsCount = pendingApprovalApps.length + pendingOrgs.length;

  return (
    <div className="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
      <div className="flex flex-col justify-between gap-4 sm:flex-row sm:items-end">
        <div>
          <span className="inline-flex items-center gap-1.5 rounded-full bg-violet-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-violet-300 uppercase">
            <Shield className="h-3.5 w-3.5" /> Admin Dashboard
          </span>
          <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
            Welcome, {user.fullName}
          </h1>
          <p className="mt-1 text-sm font-medium text-white/60">
            {user.email} · Administrator (server-provisioned)
          </p>
        </div>
        <button
          type="button"
          onClick={() => void loadAll()}
          disabled={loading}
          className="inline-flex shrink-0 items-center justify-center gap-2 rounded-xl border border-white/15 bg-white/5 px-4 py-3 text-sm font-extrabold text-white/85 hover:bg-white/10 disabled:opacity-50 cursor-pointer"
        >
          <RefreshCw className={`h-4 w-4 ${loading ? 'animate-spin' : ''}`} /> Refresh
        </button>
      </div>

      <div className="mt-5 flex flex-wrap items-center gap-2">
        <span className="text-[11px] font-bold tracking-wider text-white/45 uppercase">
          My dashboards:
        </span>
        {ACCOUNT_ROLES.filter((r) => myRoles.includes(r)).map((r) => (
          <button
            key={r}
            type="button"
            onClick={() => void onSwitchRole(r)}
            className={`rounded-full border px-3 py-1 text-[11px] font-extrabold capitalize cursor-pointer ${
              r === 'admin'
                ? 'border-violet-400/50 bg-violet-500/15 text-violet-200'
                : 'border-emerald-400/40 bg-emerald-500/10 text-emerald-200 hover:bg-emerald-500/20'
            }`}
          >
            {r} Dashboard
          </button>
        ))}
      </div>

      <div className="mt-5 flex flex-wrap gap-2">
        {ADMIN_NAV.map((item) => {
          const Icon = item.icon;
          const active = tab === item.id;
          return (
            <button
              key={item.id}
              type="button"
              onClick={() => setTab(item.id)}
              className={`inline-flex items-center gap-2 rounded-xl border px-3.5 py-2 text-xs font-extrabold transition cursor-pointer ${
                active
                  ? 'border-violet-400/50 bg-violet-500/20 text-violet-100'
                  : 'border-white/10 bg-white/5 text-white/70 hover:bg-white/10'
              }`}
            >
              <Icon className="h-3.5 w-3.5" />
              {item.label}
              {item.id === 'approvals' && approvalsCount > 0 && (
                <span className="rounded-full bg-amber-500/20 px-1.5 py-0.5 text-[10px] font-extrabold text-amber-300">
                  {approvalsCount}
                </span>
              )}
            </button>
          );
        })}
      </div>

      {error && (
        <div className="mt-4 flex items-start gap-2 rounded-xl border border-amber-400/30 bg-amber-500/10 px-4 py-3 text-sm font-bold text-amber-200">
          <AlertCircle className="mt-0.5 h-4 w-4 shrink-0" /> {error}
        </div>
      )}
      {success && (
        <div className="mt-4 flex items-start gap-2 rounded-xl border border-emerald-400/30 bg-emerald-500/10 px-4 py-3 text-sm font-bold text-emerald-200">
          <CheckCircle2 className="mt-0.5 h-4 w-4 shrink-0" /> {success}
        </div>
      )}

      {loading && !overview ? (
        <div className="mt-10 flex items-center justify-center gap-2 text-sm text-white/60">
          <Loader2 className="h-5 w-5 animate-spin" /> Loading admin data…
        </div>
      ) : (
        <div className="mt-6 space-y-5">
          {tab === 'overview' && (
            <>
              <div className="rounded-2xl border border-violet-400/30 bg-violet-500/[0.08] p-5 text-xs">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <div>
                    <p className="flex items-center gap-1.5 text-sm font-extrabold text-white">
                      <Brain className="h-4 w-4 text-violet-300" /> AI Operations &amp; Anomaly Briefing
                    </p>
                    <p className="mt-0.5 text-white/60">
                      Grounded strictly in live PostgreSQL counts — flags disputes, duplicate photo hashes, quality holds &amp; AI overrides.
                    </p>
                  </div>
                  <button
                    type="button"
                    disabled={aiBriefBusy}
                    onClick={async () => {
                      setAiBriefBusy(true);
                      try {
                        setAiBriefing(await reloopApi.getAiOpsBriefing(lang));
                      } finally {
                        setAiBriefBusy(false);
                      }
                    }}
                    className="inline-flex items-center gap-1.5 rounded-xl bg-violet-500 px-3.5 py-2 text-xs font-extrabold text-white hover:brightness-110 disabled:opacity-50 cursor-pointer"
                  >
                    {aiBriefBusy ? <Loader2 className="h-3.5 w-3.5 animate-spin" /> : <Brain className="h-3.5 w-3.5" />}
                    {aiBriefBusy ? 'Analyzing DB…' : 'Generate Briefing'}
                  </button>
                </div>
                {aiBriefing && (
                  <div className="mt-3 space-y-2 border-t border-white/10 pt-3">
                    <p className="font-bold text-white">
                      <span className="mr-2 rounded-full bg-violet-500/25 px-2 py-0.5 text-[10px] uppercase text-violet-200">
                        Risk {aiBriefing.riskScore}/100 · {aiBriefing.riskLevel}
                      </span>
                      {aiBriefing.headline}
                    </p>
                    <div className="grid gap-2 md:grid-cols-3">
                      {aiBriefing.findings.map((f, i) => (
                        <div key={i} className="rounded-xl border border-white/10 bg-black/30 p-3">
                          <p className="font-extrabold text-white">{f.title}</p>
                          <p className="mt-0.5 text-white/65">{f.evidence}</p>
                          <p className="mt-1 text-emerald-300">→ {f.recommendation}</p>
                        </div>
                      ))}
                    </div>
                  </div>
                )}
              </div>

              <div className={CARD}>
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <BarChart3 className="h-4 w-4 text-violet-300" /> Platform Overview
                </h2>
                <p className="mt-0.5 text-xs text-white/50">
                  Live PostgreSQL figures
                  {overview ? ` · updated ${formatDateTime(overview.generatedAt)}` : ''}
                </p>
                {overview && (
                  <div className="mt-4 grid gap-3 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-5">
                    <StatCard
                      label="Total registered users"
                      value={overview.totalUsers}
                      icon={Users}
                    />
                    <StatCard
                      label="Total producers"
                      value={overview.totalProducers}
                      icon={Factory}
                      accent="text-[#f7c552]"
                    />
                    <StatCard
                      label="Total consumers"
                      value={overview.totalConsumers}
                      icon={ShoppingBag}
                      accent="text-[#ff8c3a]"
                    />
                    <StatCard
                      label="Total collectors"
                      value={overview.totalCollectors}
                      icon={Truck}
                      accent="text-[#ff6a1a]"
                    />
                    <StatCard
                      label="Pending collector applications"
                      value={overview.pendingCollectorApplications}
                      icon={ClipboardList}
                      accent="text-amber-300"
                    />
                    <StatCard
                      label="Approved collectors"
                      value={overview.approvedCollectors}
                      icon={BadgeCheck}
                      accent="text-emerald-300"
                    />
                    <StatCard
                      label="Rejected applications"
                      value={overview.rejectedApplications}
                      icon={XCircle}
                      accent="text-amber-300"
                    />
                    <StatCard
                      label="Pending logistics organisations"
                      value={overview.pendingLogisticsOrganisations}
                      icon={Building2}
                      accent="text-amber-300"
                    />
                    <StatCard
                      label="Total active listings"
                      value={overview.totalActiveListings}
                      icon={Package}
                      accent="text-emerald-300"
                    />
                    <StatCard
                      label="Total transactions"
                      value={overview.totalTransactions}
                      icon={History}
                      accent="text-sky-300"
                    />
                  </div>
                )}
              </div>
              {overview && (
                <div className={CARD}>
                  <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                    <Activity className="h-4 w-4 text-sky-300" /> Operational Snapshot
                  </h2>
                  <div className="mt-4 grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
                    <StatCard
                      label="Suspended collectors"
                      value={overview.suspendedCollectors}
                      icon={AlertCircle}
                      accent="text-amber-300"
                    />
                    <StatCard
                      label="Approved logistics organisations"
                      value={overview.approvedLogisticsOrganisations}
                      icon={Building2}
                      accent="text-emerald-300"
                    />
                    <StatCard
                      label="Total logistics organisations"
                      value={overview.totalLogisticsOrganisations}
                      icon={Building2}
                    />
                    <StatCard label="Total listings" value={overview.totalListings} icon={Package} />
                    <StatCard
                      label="Completed transactions"
                      value={overview.completedTransactions}
                      icon={CheckCircle2}
                      accent="text-emerald-300"
                    />
                    <StatCard
                      label="Total collection requests"
                      value={overview.totalCollectionRequests}
                      icon={Truck}
                    />
                    <StatCard
                      label="Pending collection requests"
                      value={overview.pendingCollectionRequests}
                      icon={ClipboardList}
                      accent="text-amber-300"
                    />
                    <StatCard
                      label="Pending role applications"
                      value={overview.pendingRoleApplications}
                      icon={UserPlus}
                      accent="text-amber-300"
                    />
                  </div>
                </div>
              )}
            </>
          )}

          {tab === 'approvals' && (
            <>
              <div className={CARD}>
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <ClipboardList className="h-4 w-4 text-amber-300" /> Pending Role Applications (
                  {pendingApprovalApps.length})
                </h2>
                {pendingApprovalApps.length === 0 ? (
                  <p className="mt-3 text-xs text-white/50">No pending role applications.</p>
                ) : (
                  <div className="mt-4 space-y-2.5">
                    {pendingApprovalApps.map((app) => (
                      <ApplicationRow
                        key={app.roleId}
                        app={app}
                        selected={selectedRoleId === app.roleId}
                        busy={busy}
                        onInspect={() =>
                          setSelectedRoleId(selectedRoleId === app.roleId ? null : app.roleId)
                        }
                        onDecide={decideRole}
                      />
                    ))}
                  </div>
                )}
              </div>
              <div className={CARD}>
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <Building2 className="h-4 w-4 text-amber-300" /> Pending Logistics Organisations (
                  {pendingOrgs.length})
                </h2>
                {pendingOrgs.length === 0 ? (
                  <p className="mt-3 text-xs text-white/50">
                    No pending logistics organisation applications.
                  </p>
                ) : (
                  <div className="mt-4 space-y-2.5">
                    {pendingOrgs.map((org) => (
                      <OrganisationRow
                        key={org.id}
                        org={org}
                        selected={selectedOrgId === org.id}
                        busy={busy}
                        onInspect={() =>
                          setSelectedOrgId(selectedOrgId === org.id ? null : org.id)
                        }
                        onDecide={decideOrg}
                      />
                    ))}
                  </div>
                )}
              </div>
            </>
          )}

          {tab === 'users' && (
            <>
              <div className={CARD}>
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <UserPlus className="h-4 w-4 text-violet-300" /> Provision / Invite Administrator
                </h2>
                <p className="mt-1 text-xs text-white/50">
                  Admin accounts can only be created or promoted here by an existing administrator.
                  The new admin is notified on the platform.
                </p>
                <form onSubmit={submitInvite} className="mt-4 grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
                  <div>
                    <label className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                      Email
                    </label>
                    <input
                      type="email"
                      value={inviteEmail}
                      onChange={(e) => setInviteEmail(e.target.value)}
                      placeholder="admin@reloop.in"
                      className={`mt-1 ${INPUT}`}
                    />
                  </div>
                  <div>
                    <label className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                      Full name
                    </label>
                    <input
                      type="text"
                      value={inviteName}
                      onChange={(e) => setInviteName(e.target.value)}
                      placeholder="Operations Admin"
                      className={`mt-1 ${INPUT}`}
                    />
                  </div>
                  <div>
                    <label className="text-[10px] font-bold tracking-wider text-white/45 uppercase">
                      Temporary password (optional)
                    </label>
                    <input
                      type="text"
                      value={invitePassword}
                      onChange={(e) => setInvitePassword(e.target.value)}
                      placeholder="Auto-generated if blank"
                      className={`mt-1 ${INPUT}`}
                    />
                  </div>
                  <div className="flex items-end">
                    <button
                      type="submit"
                      disabled={busy}
                      className="inline-flex w-full items-center justify-center gap-2 rounded-xl bg-gradient-to-r from-violet-500 to-violet-700 px-4 py-2.5 text-sm font-extrabold text-white hover:brightness-110 disabled:opacity-50 cursor-pointer"
                    >
                      {busy ? (
                        <Loader2 className="h-4 w-4 animate-spin" />
                      ) : (
                        <UserPlus className="h-4 w-4" />
                      )}{' '}
                      Invite Admin
                    </button>
                  </div>
                </form>
                {inviteResult && (
                  <div className="mt-3 rounded-xl border border-violet-400/30 bg-violet-500/10 p-4 text-xs text-violet-100">
                    <p className="font-extrabold">
                      {inviteResult.created
                        ? 'Administrator account created'
                        : inviteResult.promoted
                          ? 'Existing user promoted to administrator'
                          : inviteResult.alreadyAdmin
                            ? 'User is already an administrator'
                            : 'Administrator ready'}
                    </p>
                    <p className="mt-1">
                      {inviteResult.email} · ID #{inviteResult.userId} · Roles:{' '}
                      {inviteResult.roles.join(', ')}
                    </p>
                    {inviteResult.temporaryPassword && (
                      <p className="mt-1">
                        Temporary password (shown once):{' '}
                        <span className="font-mono font-extrabold text-white">
                          {inviteResult.temporaryPassword}
                        </span>
                      </p>
                    )}
                  </div>
                )}
              </div>
              <div className={CARD}>
                <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                  <Users className="h-4 w-4 text-sky-300" /> Registered Users ({users.length})
                </h2>
                <div className="mt-4 space-y-2.5">
                  {users.map((u) => (
                    <div
                      key={u.id}
                      className={`${INNER} flex flex-wrap items-center justify-between gap-3`}
                    >
                      <div>
                        <p className="text-sm font-extrabold text-white">
                          {u.fullName}
                          <span className="ml-1 text-[10px] font-bold text-white/40">
                            #{u.id}
                          </span>
                        </p>
                        <p className="mt-0.5 text-white/55">
                          {u.email}
                          {u.phone ? ` · ${u.phone}` : ''} · Primary role:{' '}
                          <span className="capitalize">{u.primaryRole}</span>
                        </p>
                        <div className="mt-1.5 flex flex-wrap gap-1.5">
                          {(u.roles.length > 0 ? u.roles : [u.primaryRole]).map((r) => (
                            <span
                              key={r}
                              className={`rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${
                                r === 'admin'
                                  ? 'bg-violet-500/15 text-violet-300'
                                  : 'bg-white/10 text-white/70'
                              }`}
                            >
                              {r}
                            </span>
                          ))}
                        </div>
                      </div>
                      <div className="text-right text-white/50">
                        <p>
                          {u.isVerified ? 'Verified' : 'Unverified'}
                          {u.status ? ` · ${u.status}` : ''}
                        </p>
                        <p className="mt-0.5">{formatDateTime(u.createdAt)}</p>
                      </div>
                    </div>
                  ))}
                  {users.length === 0 && <p className="text-xs text-white/50">No users found.</p>}
                </div>
              </div>
            </>
          )}

          {tab === 'producers' && (
            <div className={CARD}>
              <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                <Factory className="h-4 w-4 text-[#f7c552]" /> Producers ({producerApps.length})
              </h2>
              {producerApps.length === 0 ? (
                <p className="mt-3 text-xs text-white/50">No producer accounts found.</p>
              ) : (
                <div className="mt-4 space-y-2.5">
                  {producerApps.map((app) => (
                    <ApplicationRow
                      key={app.roleId}
                      app={app}
                      selected={selectedRoleId === app.roleId}
                      busy={busy}
                      onInspect={() =>
                        setSelectedRoleId(selectedRoleId === app.roleId ? null : app.roleId)
                      }
                      onDecide={decideRole}
                    />
                  ))}
                </div>
              )}
            </div>
          )}

          {tab === 'consumers' && (
            <div className={CARD}>
              <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                <ShoppingBag className="h-4 w-4 text-[#ff8c3a]" /> Consumers ({consumerApps.length})
              </h2>
              {consumerApps.length === 0 ? (
                <p className="mt-3 text-xs text-white/50">No consumer accounts found.</p>
              ) : (
                <div className="mt-4 space-y-2.5">
                  {consumerApps.map((app) => (
                    <ApplicationRow
                      key={app.roleId}
                      app={app}
                      selected={selectedRoleId === app.roleId}
                      busy={busy}
                      onInspect={() =>
                        setSelectedRoleId(selectedRoleId === app.roleId ? null : app.roleId)
                      }
                      onDecide={decideRole}
                    />
                  ))}
                </div>
              )}
            </div>
          )}

          {tab === 'collectors' && (
            <div className={CARD}>
              <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                <Truck className="h-4 w-4 text-[#ff6a1a]" /> Collectors ({filteredCollectors.length})
              </h2>
              <FilterPills
                value={collectorFilter}
                options={['all', 'pending', 'approved', 'rejected', 'suspended']}
                onChange={setCollectorFilter}
              />
              {filteredCollectors.length === 0 ? (
                <p className="mt-3 text-xs text-white/50">No collector applications match this filter.</p>
              ) : (
                <div className="mt-4 space-y-2.5">
                  {filteredCollectors.map((app) => (
                    <ApplicationRow
                      key={app.roleId}
                      app={app}
                      selected={selectedRoleId === app.roleId}
                      busy={busy}
                      onInspect={() =>
                        setSelectedRoleId(selectedRoleId === app.roleId ? null : app.roleId)
                      }
                      onDecide={decideRole}
                    />
                  ))}
                </div>
              )}
            </div>
          )}

          {tab === 'logistics' && (
            <div className={CARD}>
              <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                <Building2 className="h-4 w-4 text-sky-300" /> Logistics Organisations (
                {filteredOrgs.length})
              </h2>
              <FilterPills
                value={orgFilter}
                options={['all', 'pending', 'approved', 'rejected', 'suspended']}
                onChange={setOrgFilter}
              />
              {filteredOrgs.length === 0 ? (
                <p className="mt-3 text-xs text-white/50">
                  No logistics organisations match this filter.
                </p>
              ) : (
                <div className="mt-4 space-y-2.5">
                  {filteredOrgs.map((org) => (
                    <OrganisationRow
                      key={org.id}
                      org={org}
                      selected={selectedOrgId === org.id}
                      busy={busy}
                      onInspect={() => setSelectedOrgId(selectedOrgId === org.id ? null : org.id)}
                      onDecide={decideOrg}
                    />
                  ))}
                </div>
              )}
            </div>
          )}

          {tab === 'listings' && (
            <div className={CARD}>
              <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                <Package className="h-4 w-4 text-emerald-300" /> Material Listings ({listings.length})
              </h2>
              {listings.length === 0 ? (
                <p className="mt-3 text-xs text-white/50">No material listings found.</p>
              ) : (
                <div className="mt-4 space-y-2.5">
                  {listings.map((l) => {
                    const archived = l.status === 'archived' || l.status === 'rejected';
                    return (
                      <div
                        key={l.id}
                        className={`${INNER} flex flex-wrap items-center justify-between gap-3`}
                      >
                        <div>
                          <p className="text-sm font-extrabold text-white">{l.title}</p>
                          <p className="mt-0.5 text-white/55">
                            {catLabel(l.material)} · Seller {l.seller} · {l.location} ·{' '}
                            {fmtKg(l.availableQuantityKg ?? l.quantityKg)} available ·{' '}
                            {fmtMoney(l.pricePerKg)}/kg
                          </p>
                          <span
                            className={`mt-1.5 inline-block rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(l.status ?? 'active')}`}
                          >
                            {l.status ?? 'active'}
                          </span>
                        </div>
                        {l.numericId != null && (
                          <button
                            type="button"
                            disabled={busy}
                            onClick={() =>
                              void runAction(
                                () =>
                                  reloopApi.moderateListing(
                                    l.numericId!,
                                    archived ? 'active' : 'archived',
                                    archived ? 'Restored by admin' : 'Archived by admin',
                                  ),
                                archived ? 'Listing restored.' : 'Listing archived.',
                              )
                            }
                            className={`inline-flex items-center gap-1.5 rounded-lg border px-3 py-1.5 text-[11px] font-extrabold disabled:opacity-50 cursor-pointer ${
                              archived
                                ? 'border-emerald-400/40 text-emerald-200 hover:bg-emerald-500/15'
                                : 'border-amber-400/40 text-amber-200 hover:bg-amber-500/15'
                            }`}
                          >
                            {archived ? (
                              <CheckCircle2 className="h-3.5 w-3.5" />
                            ) : (
                              <Trash2 className="h-3.5 w-3.5" />
                            )}
                            {archived ? 'Restore' : 'Archive'}
                          </button>
                        )}
                      </div>
                    );
                  })}
                </div>
              )}
            </div>
          )}

          {tab === 'transactions' && (
            <div className={CARD}>
              <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                <History className="h-4 w-4 text-sky-300" /> Transactions ({filteredTx.length})
              </h2>
              <FilterPills
                value={txFilter}
                options={['all', ...txStatuses]}
                onChange={setTxFilter}
              />
              {filteredTx.length === 0 ? (
                <p className="mt-3 text-xs text-white/50">No transactions recorded yet.</p>
              ) : (
                <div className="mt-4 space-y-2.5">
                  {filteredTx.map((t) => (
                    <div
                      key={t.id}
                      className={`${INNER} flex flex-wrap items-center justify-between gap-3`}
                    >
                      <div>
                        <p className="text-sm font-extrabold text-white">
                          {t.transactionCode}
                          {t.materialTitle ? ` · ${t.materialTitle}` : ''}
                        </p>
                        <p className="mt-1 text-white/55">
                          {t.orderCode ? `Order ${t.orderCode} · ` : ''}Buyer:{' '}
                          {t.buyerName ?? `#${t.buyerId}`}
                          {t.buyerEmail ? ` (${t.buyerEmail})` : ''} · Seller:{' '}
                          {t.sellerName ?? `#${t.sellerId}`}
                          {t.sellerEmail ? ` (${t.sellerEmail})` : ''}
                        </p>
                        <span
                          className={`mt-1.5 inline-block rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(t.status)}`}
                        >
                          {t.status}
                        </span>
                      </div>
                      <div className="text-right">
                        <p className="text-sm font-extrabold text-emerald-300">
                          {fmtMoney(t.amount)}
                        </p>
                        <p className="mt-1 text-white/45">
                          Platform fee {fmtMoney(t.platformFee)} · CO₂ saved{' '}
                          {Math.round(t.co2SavedKg ?? 0)} kg
                        </p>
                        <p className="mt-1 text-white/45">{formatDateTime(t.createdAt)}</p>
                      </div>
                    </div>
                  ))}
                </div>
              )}
            </div>
          )}

          {tab === 'collections' && (
            <div className={CARD}>
              <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                <Activity className="h-4 w-4 text-[#ff6a1a]" /> Collection Requests ({pickups.length})
              </h2>
              {pickups.length === 0 ? (
                <p className="mt-3 text-xs text-white/50">No collection requests yet.</p>
              ) : (
                <div className="mt-4 space-y-2.5">
                  {pickups.map((p) => (
                    <div
                      key={p.id}
                      className={`${INNER} flex flex-wrap items-center justify-between gap-3`}
                    >
                      <div>
                        <p className="font-mono text-[11px] font-extrabold text-[#f7c552]">
                          {p.trackingId}
                        </p>
                        <p className="mt-0.5 text-sm font-bold text-white">{p.address}</p>
                        <p className="mt-0.5 text-white/55">
                          {p.materials.map((m) => catLabel(m)).join(', ') || '—'} ·{' '}
                          {fmtKg(p.estimatedKg)} · {p.slot}
                          {p.vehicleRegistration ? ` · Vehicle ${p.vehicleRegistration}` : ''}
                          {p.collectorName && p.collectorName !== 'Unassigned'
                            ? ` · Collector ${p.collectorName}`
                            : ''}
                        </p>
                      </div>
                      <div className="text-right">
                        <span
                          className={`inline-block rounded-full px-2 py-0.5 text-[10px] font-bold capitalize ${statusColor(p.status ?? 'pending')}`}
                        >
                          {String(p.status ?? 'pending').replace(/_/g, ' ')}
                        </span>
                        <p className="mt-1 text-white/45">{formatDateTime(p.createdAt)}</p>
                      </div>
                    </div>
                  ))}
                </div>
              )}
            </div>
          )}
        </div>
      )}
    </div>
  );
};
