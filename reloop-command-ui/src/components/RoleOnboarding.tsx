import React, { useEffect, useState } from 'react';
import { ArrowLeft, CheckCircle2, Loader2, Save } from 'lucide-react';
import { reloopApi } from '../services/api';
import type { AccountRole, AuthUser } from '../types';

interface RoleOnboardingProps {
  user: AuthUser;
  role: AccountRole;
  onCompleted: () => void | Promise<void>;
  onCancel?: () => void;
}

const inputCls =
  'w-full rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400';
const labelCls = 'text-[11px] font-bold tracking-wider text-white/55 uppercase';
const cardCls = 'rounded-2xl border border-white/10 bg-[#0d1417]/90 p-5';

const MATERIALS: Array<{ slug: string; label: string }> = [
  { slug: 'paper waste', label: 'Paper & Cardboard' },
  { slug: 'plastic waste', label: 'Plastic' },
  { slug: 'carton waste', label: 'Wood / Carton' },
  { slug: 'metal scrap', label: 'Metals' },
  { slug: 'glass waste', label: 'Glass' },
  { slug: 'e waste', label: 'Electronics (E-waste)' },
  { slug: 'organic waste', label: 'Organic Materials' },
  { slug: 'construction materials', label: 'Construction Materials' },
  { slug: 'residual waste', label: 'Residual Waste' },
  { slug: 'industrial surplus', label: 'Industrial Surplus' },
  { slug: 'furniture', label: 'Furniture' },
  { slug: 'textiles', label: 'Textiles' },
  { slug: 'other materials', label: 'Other' },
];

const VEHICLE_TYPES = [
  'two_wheeler',
  'three_wheeler',
  'cycle_cart',
  'e_rickshaw',
  'pickup',
  'pickup_truck',
  'mini_truck',
  'light_commercial_vehicle',
  'truck',
  'heavy_truck',
  'tempo',
  'specialised',
];

const splitList = (s: string) =>
  s
    .split(',')
    .map((x) => x.trim())
    .filter(Boolean);

const parseAreaLines = (s: string, fallbackCity: string) =>
  s
    .split('\n')
    .map((line) => line.trim())
    .filter(Boolean)
    .map((line) => {
      const parts = line.split(',');
      return { areaName: parts[0].trim(), city: (parts[1] ?? fallbackCity).trim() };
    });

const Field: React.FC<{ label: string; children: React.ReactNode; wide?: boolean }> = ({
  label,
  children,
  wide,
}) => (
  <label className={`block ${wide ? 'sm:col-span-2' : ''}`}>
    <span className={labelCls}>{label}</span>
    <div className="mt-1.5">{children}</div>
  </label>
);

const CategoryPicker: React.FC<{
  selected: string[];
  onChange: (next: string[]) => void;
}> = ({ selected, onChange }) => (
  <div className="flex flex-wrap gap-2">
    {MATERIALS.map((m) => {
      const active = selected.includes(m.slug);
      return (
        <button
          key={m.slug}
          type="button"
          onClick={() =>
            onChange(active ? selected.filter((s) => s !== m.slug) : [...selected, m.slug])
          }
          className={`rounded-full border px-3 py-1.5 text-[11px] font-bold transition cursor-pointer ${
            active
              ? 'border-emerald-400/60 bg-emerald-500/20 text-emerald-200'
              : 'border-white/12 bg-white/[0.03] text-white/65 hover:bg-white/10'
          }`}
        >
          {m.label}
        </button>
      );
    })}
  </div>
);

export const RoleOnboarding: React.FC<RoleOnboardingProps> = ({
  user,
  role,
  onCompleted,
  onCancel,
}) => {
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);

  // Producer state
  const [pEntityType, setPEntityType] = useState('individual');
  const [pContactName, setPContactName] = useState(user.fullName);
  const [pOrgName, setPOrgName] = useState('');
  const [pRegNo, setPRegNo] = useState('');
  const [pEmail, setPEmail] = useState(user.email);
  const [pPhone, setPPhone] = useState('');
  const [pAddress, setPAddress] = useState('');
  const [pCity, setPCity] = useState('');
  const [pZone, setPZone] = useState('');
  const [pCategories, setPCategories] = useState<string[]>(['carton waste']);
  const [pQty, setPQty] = useState('100');
  const [pFrequency, setPFrequency] = useState('weekly');
  const [pPickupLoc, setPPickupLoc] = useState('');
  const [pAvailability, setPAvailability] = useState('');
  const [pLoadingHelp, setPLoadingHelp] = useState(false);
  const [pSubcategories, setPSubcategories] = useState('');
  const [pQtyUnit, setPQtyUnit] = useState('kg');
  const [pGenLoc, setPGenLoc] = useState('');
  const [pSchedule, setPSchedule] = useState('');
  const [pStorage, setPStorage] = useState('');
  const [pPhotos, setPPhotos] = useState('');
  const [pContactPrefs, setPContactPrefs] = useState('');

  // Consumer state
  const [cBuyerType, setCBuyerType] = useState('individual');
  const [cBusinessName, setCBusinessName] = useState('');
  const [cContactName, setCContactName] = useState(user.fullName);
  const [cEmail, setCEmail] = useState(user.email);
  const [cPhone, setCPhone] = useState('');
  const [cReceivingLoc, setCReceivingLoc] = useState('');
  const [cReceivingCity, setCReceivingCity] = useState('');
  const [cCategories, setCCategories] = useState<string[]>(['carton waste']);
  const [cAll, setCAll] = useState(false);
  const [cQty, setCQty] = useState('100');
  const [cUnit, setCUnit] = useState('kg');
  const [cQuality, setCQuality] = useState('');
  const [cGrade, setCGrade] = useState('Sorted');
  const [cBudget, setCBudget] = useState('');
  const [cPricePref, setCPricePref] = useState('negotiable');
  const [cDemandType, setCDemandType] = useState('one_time');
  const [cDelivery, setCDelivery] = useState('delivery');
  const [cDistance, setCDistance] = useState('25');
  const [cIndustryType, setCIndustryType] = useState('');
  const [cBusinessAddress, setCBusinessAddress] = useState('');
  const [cMinQty, setCMinQty] = useState('');
  const [cFrequency, setCFrequency] = useState('one_time');
  const [cDeliveryDate, setCDeliveryDate] = useState('');
  const [cProcessable, setCProcessable] = useState<string[]>([]);
  const [cStorageCap, setCStorageCap] = useState('');
  const [cReceivingCap, setCReceivingCap] = useState('');
  const [cSpecialQuality, setCSpecialQuality] = useState('');
  const [cDocs, setCDocs] = useState('');

  // Collector state
  const [kType, setKType] = useState('individual');
  const [kDisplayName, setKDisplayName] = useState(user.fullName);
  const [kCompanyName, setKCompanyName] = useState('');
  const [kEmail, setKEmail] = useState(user.email);
  const [kPhone, setKPhone] = useState('');
  const [kRegNo, setKRegNo] = useState('');
  const [kVerification, setKVerification] = useState('');
  const [kVehicleType, setKVehicleType] = useState('mini_truck');
  const [kVehicleReg, setKVehicleReg] = useState('');
  const [kVehicleCap, setKVehicleCap] = useState('500');
  const [kLoading, setKLoading] = useState('');
  const [kUnloading, setKUnloading] = useState('');
  const [kMaterials, setKMaterials] = useState<string[]>([]);
  const [kCapabilities, setKCapabilities] = useState('');
  const [kPrimaryLoc, setKPrimaryLoc] = useState('');
  const [kCity, setKCity] = useState('');
  const [kPin, setKPin] = useState('');
  const [kRadius, setKRadius] = useState('10');
  const [kAvailability, setKAvailability] = useState('flexible');
  const [kSchedule, setKSchedule] = useState('');
  const [kAreas, setKAreas] = useState('');
  const [kState, setKState] = useState('');
  const [kBizAddress, setKBizAddress] = useState('');
  const [kGst, setKGst] = useState('');
  const [kDocs, setKDocs] = useState('');
  const [kMaxQty, setKMaxQty] = useState('');
  const [kBulk, setKBulk] = useState(false);
  const [kConstr, setKConstr] = useState(false);
  const [kSupLoad, setKSupLoad] = useState(false);
  const [kSupUnload, setKSupUnload] = useState(false);
  const [kSupSort, setKSupSort] = useState(false);
  const [kZones, setKZones] = useState('');
  const [kLat, setKLat] = useState('');
  const [kLng, setKLng] = useState('');
  const [kVehicleUnit, setKVehicleUnit] = useState('kg');
  const [kVehicleDims, setKVehicleDims] = useState('');
  const [kVehicleCovered, setKVehicleCovered] = useState(false);
  const [kVehicleDocs, setKVehicleDocs] = useState('');
  // Organisation (third-party logistics)
  const [oName, setOName] = useState('');
  const [oRegNo, setORegNo] = useState('');
  const [oGst, setOGst] = useState('');
  const [oContactPerson, setOContactPerson] = useState(user.fullName);
  const [oLocations, setOLocations] = useState('');
  const [oServiceAreas, setOServiceAreas] = useState('');
  const [oCollectionCaps, setOCollectionCaps] = useState('');
  const [oDeliveryCaps, setODeliveryCaps] = useState('');
  const [oPricing, setOPricing] = useState('');
  const [oDocs, setODocs] = useState('');
  const [oBizAddress, setOBizAddress] = useState('');
  const [oServiceAvail, setOServiceAvail] = useState('');
  const [oLat, setOLat] = useState('');
  const [oLng, setOLng] = useState('');

  const isOrgType =
    kType === 'logistics_company' ||
    kType === 'third_party_collection_agency' ||
    kType === 'industrial_waste_collection_service' ||
    kType === 'municipal_authorised_provider';

  useEffect(() => {
    let cancelled = false;
    const load = async () => {
      setLoading(true);
      setError(null);
      try {
        if (role === 'producer') {
          const { profile } = await reloopApi.getProducerOnboarding();
          if (profile && !cancelled) {
            setPEntityType(profile.entityType ?? 'individual');
            setPContactName(profile.contactName ?? user.fullName);
            setPOrgName(profile.organisationName ?? '');
            setPRegNo(profile.registrationNumber ?? '');
            setPEmail(profile.contactEmail ?? user.email);
            setPPhone(profile.contactPhone ?? '');
            setPAddress(profile.address ?? '');
            setPCity(profile.city ?? '');
            setPZone(profile.zone ?? '');
            if (Array.isArray(profile.materialCategories) && profile.materialCategories.length) {
              setPCategories(profile.materialCategories);
            }
            setPFrequency(profile.generationFrequency ?? 'weekly');
            setPPickupLoc(Array.isArray(profile.pickupLocations) ? profile.pickupLocations.join(', ') : '');
            setPAvailability(profile.pickupAvailability ?? '');
            setPLoadingHelp(Boolean(profile.loadingAssistance));
            setPSubcategories(
              Array.isArray(profile.subcategories) ? profile.subcategories.join(', ') : '',
            );
            setPQty(String(profile.typicalQuantityKg || profile.categoryQuantities?.[0]?.quantityKg || '100'));
            setPQtyUnit(profile.quantityUnit ?? 'kg');
            setPGenLoc(profile.generationLocation ?? '');
            setPSchedule(profile.preferredPickupSchedule ?? '');
            setPStorage(profile.storageConditions ?? '');
            setPPhotos(
              Array.isArray(profile.materialPhotos) ? profile.materialPhotos.join(', ') : '',
            );
            setPContactPrefs(profile.contactPreferences ?? '');
          }
        } else if (role === 'consumer') {
          const { profile } = await reloopApi.getConsumerOnboarding();
          if (profile && !cancelled) {
            setCBuyerType(profile.buyerType ?? 'individual');
            setCBusinessName(profile.businessName ?? '');
            setCContactName(profile.contactName ?? user.fullName);
            setCEmail(profile.contactEmail ?? user.email);
            setCPhone(profile.contactPhone ?? '');
            setCReceivingLoc(profile.receivingLocation ?? '');
            setCReceivingCity(profile.receivingCity ?? '');
            if (Array.isArray(profile.preferredCategories) && profile.preferredCategories.length) {
              setCCategories(profile.preferredCategories);
            }
            setCAll(Boolean(profile.interestedInAll));
            setCQty(String(profile.requiredQuantityKg ?? '100'));
            setCUnit(profile.quantityUnit ?? 'kg');
            setCQuality(profile.preferredQuality ?? '');
            setCGrade(profile.preferredGrade ?? 'Sorted');
            setCBudget(profile.budget != null ? String(profile.budget) : '');
            setCPricePref(profile.pricePreference ?? 'negotiable');
            setCDemandType(profile.demandType ?? 'one_time');
            setCDelivery(profile.deliveryPreference ?? 'delivery');
            setCDistance(String(profile.maxSupplierDistanceKm ?? 25));
            setCIndustryType(profile.industryType ?? '');
            setCBusinessAddress(profile.businessAddress ?? '');
            setCMinQty(profile.minQuantityKg != null ? String(profile.minQuantityKg) : '');
            setCFrequency(profile.purchaseFrequency ?? 'one_time');
            setCDeliveryDate(profile.requiredDeliveryDate ?? '');
            setCProcessable(
              Array.isArray(profile.processableMaterials) ? profile.processableMaterials : [],
            );
            setCStorageCap(
              profile.storageCapacityKg != null ? String(profile.storageCapacityKg) : '',
            );
            setCReceivingCap(
              profile.receivingCapacityKg != null ? String(profile.receivingCapacityKg) : '',
            );
            setCSpecialQuality(profile.specialQualityRequirements ?? '');
            setCDocs(Array.isArray(profile.verificationDocs) ? profile.verificationDocs.join(', ') : '');
          }
        } else if (role === 'collector') {
          const ws = await reloopApi.getCollectorWorkspace();
          if (!cancelled && ws.profile) {
            const p = ws.profile;
            setKType(p.collectorType ?? 'individual');
            setKDisplayName(p.displayName ?? user.fullName);
            setKCompanyName(p.companyName ?? '');
            setKEmail(p.contactEmail ?? user.email);
            setKPhone(p.contactPhone ?? '');
            setKRegNo(p.companyRegistrationNumber ?? '');
            setKVerification(p.companyVerificationDetails ?? '');
            setKVehicleType(p.vehicleType ?? 'mini_truck');
            setKVehicleReg(p.vehicleRegistrationNumber ?? '');
            setKVehicleCap(String(p.vehicleCapacityKg ?? '500'));
            setKLoading(p.loadingFacilities ?? '');
            setKUnloading(p.unloadingFacilities ?? '');
            setKMaterials(Array.isArray(p.materialsHandled) ? p.materialsHandled : []);
            setKCapabilities(
              Array.isArray(p.collectionCapabilities) ? p.collectionCapabilities.join(', ') : '',
            );
            setKPrimaryLoc(p.primaryLocation ?? '');
            setKCity(p.city ?? '');
            setKPin(p.pinCode ?? '');
            setKRadius(String(p.serviceRadiusKm ?? '10'));
            setKAvailability(p.availability ?? 'flexible');
            setKSchedule(p.operatingSchedule ?? '');
            setKState(p.state ?? '');
            setKBizAddress(p.businessAddress ?? '');
            setKGst(p.gstNumber ?? '');
            setKDocs(Array.isArray(p.verificationDocs) ? p.verificationDocs.join(', ') : '');
            setKMaxQty(p.maxCollectionQuantityKg ? String(p.maxCollectionQuantityKg) : '');
            setKBulk(Boolean(p.bulkIndustrial));
            setKConstr(Boolean(p.constructionWaste));
            setKSupLoad(Boolean(p.supportsLoading));
            setKSupUnload(Boolean(p.supportsUnloading));
            setKSupSort(Boolean(p.supportsSortingWeighing));
            setKZones(
              Array.isArray(p.preferredCollectionZones)
                ? p.preferredCollectionZones.join(', ')
                : '',
            );
            setKLat(p.latitude != null ? String(p.latitude) : '');
            setKLng(p.longitude != null ? String(p.longitude) : '');
            if (ws.organisation) {
              const o = ws.organisation;
              setOName(o.name ?? '');
              setORegNo(o.registrationNumber ?? '');
              setOGst(o.gstNumber ?? '');
              setOContactPerson(o.contactPerson ?? user.fullName);
              setOLocations(Array.isArray(o.operatingLocations) ? o.operatingLocations.join(', ') : '');
              setOServiceAreas(Array.isArray(o.serviceAreas) ? o.serviceAreas.join(', ') : '');
              setOCollectionCaps(
                Array.isArray(o.collectionCapabilities) ? o.collectionCapabilities.join(', ') : '',
              );
              setODeliveryCaps(
                Array.isArray(o.deliveryCapabilities) ? o.deliveryCapabilities.join(', ') : '',
              );
              setOPricing(Array.isArray(o.pricing) ? o.pricing.join(', ') : '');
              setODocs(Array.isArray(o.verificationDocs) ? o.verificationDocs.join(', ') : '');
              setOBizAddress(o.businessAddress ?? '');
              setOServiceAvail(o.serviceAvailability ?? '');
              setOLat(o.latitude != null ? String(o.latitude) : '');
              setOLng(o.longitude != null ? String(o.longitude) : '');
            }
          }
        }
      } catch (err) {
        if (!cancelled) {
          setError(err instanceof Error ? err.message : 'Could not load onboarding data.');
        }
      } finally {
        if (!cancelled) setLoading(false);
      }
    };
    void load();
    return () => {
      cancelled = true;
    };
  }, [role, user.email, user.fullName]);

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    setSaving(true);
    setError(null);
    try {
      if (role === 'producer') {
        await reloopApi.saveProducerOnboarding({
          entityType: pEntityType,
          contactName: pContactName,
          organisationName: pOrgName,
          registrationNumber: pRegNo,
          contactEmail: pEmail,
          contactPhone: pPhone,
          address: pAddress,
          city: pCity,
          zone: pZone,
          materialCategories: pCategories,
          materialsGenerated: pCategories,
          categoryQuantities: pCategories.map((c) => ({
            category: c,
            quantityKg: Number(pQty) || 0,
          })),
          generationFrequency: pFrequency,
          pickupLocations: splitList(pPickupLoc),
          pickupAvailability: pAvailability,
          loadingAssistance: pLoadingHelp,
          subcategories: splitList(pSubcategories),
          typicalQuantityKg: Number(pQty) || 0,
          quantityUnit: pQtyUnit,
          generationLocation: pGenLoc,
          preferredPickupSchedule: pSchedule,
          storageConditions: pStorage,
          materialPhotos: splitList(pPhotos),
          contactPreferences: pContactPrefs,
        });
      } else if (role === 'consumer') {
        await reloopApi.saveConsumerOnboarding({
          buyerType: cBuyerType,
          businessName: cBusinessName,
          contactName: cContactName,
          contactEmail: cEmail,
          contactPhone: cPhone,
          receivingLocation: cReceivingLoc,
          receivingCity: cReceivingCity,
          preferredCategories: cCategories,
          interestedInAll: cAll,
          requiredQuantityKg: Number(cQty),
          quantityUnit: cUnit,
          preferredQuality: cQuality,
          preferredGrade: cGrade,
          budget: Number(cBudget) || 0,
          pricePreference: cPricePref,
          demandType: cDemandType,
          deliveryPreference: cDelivery,
          maxSupplierDistanceKm: Number(cDistance) || 25,
          industryType: cIndustryType,
          businessAddress: cBusinessAddress,
          minQuantityKg: Number(cMinQty) || 0,
          purchaseFrequency: cFrequency,
          requiredDeliveryDate: cDeliveryDate,
          processableMaterials: cProcessable,
          storageCapacityKg: Number(cStorageCap) || 0,
          receivingCapacityKg: Number(cReceivingCap) || 0,
          specialQualityRequirements: cSpecialQuality,
          verificationDocs: splitList(cDocs),
        });
      } else {
        const payload: Record<string, unknown> = {
          collectorType: kType,
          displayName: kDisplayName,
          companyName: kCompanyName,
          contactEmail: kEmail,
          contactPhone: kPhone,
          companyRegistrationNumber: kRegNo,
          companyVerificationDetails: kVerification,
          vehicleType: kVehicleType,
          vehicleRegistrationNumber: kVehicleReg,
          vehicleCapacityKg: Number(kVehicleCap) || 0,
          capacityUnit: kVehicleUnit,
          dimensions: kVehicleDims,
          isCovered: kVehicleCovered,
          vehicleDocs: splitList(kVehicleDocs),
          loadingFacilities: kLoading,
          unloadingFacilities: kUnloading,
          materialsHandled: kMaterials,
          collectionCapabilities: splitList(kCapabilities),
          primaryLocation: kPrimaryLoc,
          city: kCity,
          state: kState,
          businessAddress: kBizAddress,
          gstNumber: kGst,
          verificationDocs: splitList(kDocs),
          maxCollectionQuantityKg: Number(kMaxQty) || 0,
          bulkIndustrial: kBulk,
          constructionWaste: kConstr,
          supportsLoading: kSupLoad,
          supportsUnloading: kSupUnload,
          supportsSortingWeighing: kSupSort,
          preferredCollectionZones: splitList(kZones),
          latitude: kLat ? Number(kLat) : undefined,
          longitude: kLng ? Number(kLng) : undefined,
          pinCode: kPin,
          serviceRadiusKm: Number(kRadius) || 10,
          availability: kAvailability,
          operatingSchedule: kSchedule,
          serviceAreas: parseAreaLines(kAreas, kCity),
        };
        if (isOrgType) {
          payload.organisation = {
            name: oName || kCompanyName,
            contactPerson: oContactPerson,
            contactPhone: kPhone,
            contactEmail: kEmail,
            registrationNumber: oRegNo || kRegNo,
            gstNumber: oGst,
            operatingLocations: splitList(oLocations),
            serviceAreas: splitList(oServiceAreas),
            collectionCapabilities: splitList(oCollectionCaps),
            deliveryCapabilities: splitList(oDeliveryCaps),
            pricing: splitList(oPricing),
            verificationDocs: splitList(oDocs),
            businessAddress: oBizAddress,
            serviceAvailability: oServiceAvail,
            latitude: oLat ? Number(oLat) : undefined,
            longitude: oLng ? Number(oLng) : undefined,
          };
        }
        await reloopApi.saveCollectorOnboarding(payload);
      }
      await onCompleted();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not save onboarding data.');
    } finally {
      setSaving(false);
    }
  };

  if (loading) {
    return (
      <div className="mt-8 flex items-center justify-center gap-2 py-12 text-sm font-semibold text-white/65">
        <Loader2 className="h-5 w-5 animate-spin text-[#1db947]" /> Loading onboarding…
      </div>
    );
  }

  return (
    <form onSubmit={(e) => void submit(e)} className="mt-6 space-y-5">
      <div className={cardCls}>
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div>
            <h2 className="text-xl font-extrabold text-white capitalize">
              {role} onboarding
            </h2>
            <p className="mt-1 text-xs text-white/55">
              Complete your {role} profile to unlock the {role} dashboard.
            </p>
          </div>
          {onCancel && (
            <button
              type="button"
              onClick={onCancel}
              className="inline-flex items-center gap-1 rounded-lg border border-white/15 px-3 py-1.5 text-[11px] font-bold text-white/75 hover:bg-white/10 cursor-pointer"
            >
              <ArrowLeft className="h-3.5 w-3.5" /> Back to dashboard
            </button>
          )}
        </div>
        {error && (
          <p className="mt-3 rounded-xl border border-amber-400/30 bg-amber-500/10 px-3 py-2 text-xs font-semibold text-amber-200">
            {error}
          </p>
        )}
      </div>

      {role === 'producer' && (
        <div className={cardCls}>
          <div className="grid gap-4 sm:grid-cols-2">
            <Field label="Producer type">
              <select className={inputCls} value={pEntityType} onChange={(e) => setPEntityType(e.target.value)}>
                {['individual', 'household', 'business', 'industry', 'construction', 'other'].map((t) => (
                  <option key={t} value={t}>{t}</option>
                ))}
              </select>
            </Field>
            <Field label="Contact name">
              <input className={inputCls} value={pContactName} onChange={(e) => setPContactName(e.target.value)} />
            </Field>
            <Field label="Organisation name (optional)">
              <input className={inputCls} value={pOrgName} onChange={(e) => setPOrgName(e.target.value)} />
            </Field>
            <Field label="Registration number (optional)">
              <input className={inputCls} value={pRegNo} onChange={(e) => setPRegNo(e.target.value)} />
            </Field>
            <Field label="Contact email">
              <input className={inputCls} value={pEmail} onChange={(e) => setPEmail(e.target.value)} />
            </Field>
            <Field label="Contact phone">
              <input className={inputCls} value={pPhone} onChange={(e) => setPPhone(e.target.value)} placeholder="+91 98765 43210" />
            </Field>
            <Field label="Address">
              <input className={inputCls} value={pAddress} onChange={(e) => setPAddress(e.target.value)} />
            </Field>
            <Field label="City">
              <input className={inputCls} value={pCity} onChange={(e) => setPCity(e.target.value)} />
            </Field>
            <Field label="Zone (optional)">
              <input className={inputCls} value={pZone} onChange={(e) => setPZone(e.target.value)} />
            </Field>
            <Field label="Generation frequency">
              <select className={inputCls} value={pFrequency} onChange={(e) => setPFrequency(e.target.value)}>
                {['daily', 'weekly', 'monthly', 'quarterly', 'one_time'].map((t) => (
                  <option key={t} value={t}>{t.replace('_', ' ')}</option>
                ))}
              </select>
            </Field>
            <Field label="Approx typical quantity">
              <input type="number" min="0" className={inputCls} value={pQty} onChange={(e) => setPQty(e.target.value)} />
            </Field>
            <Field label="Quantity unit">
              <select className={inputCls} value={pQtyUnit} onChange={(e) => setPQtyUnit(e.target.value)}>
                {['kg', 'tonne', 'litre', 'units'].map((u) => (
                  <option key={u} value={u}>{u}</option>
                ))}
              </select>
            </Field>
            <Field label="Subcategories (comma separated)">
              <input className={inputCls} value={pSubcategories} onChange={(e) => setPSubcategories(e.target.value)} placeholder="Corrugated boxes, PET bottles" />
            </Field>
            <Field label="Generation location">
              <input className={inputCls} value={pGenLoc} onChange={(e) => setPGenLoc(e.target.value)} placeholder="Production line / site / office" />
            </Field>
            <Field label="Preferred pickup schedule">
              <input className={inputCls} value={pSchedule} onChange={(e) => setPSchedule(e.target.value)} placeholder="Tue & Fri mornings" />
            </Field>
            <Field label="Storage & segregation conditions">
              <input className={inputCls} value={pStorage} onChange={(e) => setPStorage(e.target.value)} placeholder="Covered shed, segregated by grade" />
            </Field>
            <Field label="Material photos (URLs, comma separated)">
              <input className={inputCls} value={pPhotos} onChange={(e) => setPPhotos(e.target.value)} placeholder="https://…/bales.jpg" />
            </Field>
            <Field label="Contact preferences">
              <input className={inputCls} value={pContactPrefs} onChange={(e) => setPContactPrefs(e.target.value)} placeholder="WhatsApp first, call after 10:00" />
            </Field>
            <Field label="Pickup availability">
              <input className={inputCls} value={pAvailability} onChange={(e) => setPAvailability(e.target.value)} placeholder="Mon–Sat, 10:00–18:00" />
            </Field>
            <Field label="Material categories generated" wide>
              <CategoryPicker selected={pCategories} onChange={setPCategories} />
            </Field>
            <Field label="Pickup locations (comma separated)" wide>
              <input className={inputCls} value={pPickupLoc} onChange={(e) => setPPickupLoc(e.target.value)} placeholder="Warehouse A, Dock 2" />
            </Field>
            <label className="flex items-center gap-2 text-xs font-semibold text-white/75 sm:col-span-2">
              <input type="checkbox" checked={pLoadingHelp} onChange={(e) => setPLoadingHelp(e.target.checked)} />
              Loading assistance available at pickup
            </label>
          </div>
        </div>
      )}

      {role === 'consumer' && (
        <div className={cardCls}>
          <div className="grid gap-4 sm:grid-cols-2">
            <Field label="Buyer type">
              <select className={inputCls} value={cBuyerType} onChange={(e) => setCBuyerType(e.target.value)}>
                <option value="individual">Individual buyer</option>
                <option value="business">Business buyer</option>
              </select>
            </Field>
            {cBuyerType === 'business' && (
              <>
                <Field label="Business name">
                  <input className={inputCls} value={cBusinessName} onChange={(e) => setCBusinessName(e.target.value)} />
                </Field>
                <Field label="Industry type">
                  <input className={inputCls} value={cIndustryType} onChange={(e) => setCIndustryType(e.target.value)} placeholder="Packaging, manufacturing, retail…" />
                </Field>
                <Field label="Business address">
                  <input className={inputCls} value={cBusinessAddress} onChange={(e) => setCBusinessAddress(e.target.value)} />
                </Field>
              </>
            )}
            <Field label="Contact name">
              <input className={inputCls} value={cContactName} onChange={(e) => setCContactName(e.target.value)} />
            </Field>
            <Field label="Contact email">
              <input className={inputCls} value={cEmail} onChange={(e) => setCEmail(e.target.value)} />
            </Field>
            <Field label="Contact phone">
              <input className={inputCls} value={cPhone} onChange={(e) => setCPhone(e.target.value)} placeholder="+91 98765 43210" />
            </Field>
            <Field label="Receiving location">
              <input className={inputCls} value={cReceivingLoc} onChange={(e) => setCReceivingLoc(e.target.value)} />
            </Field>
            <Field label="Receiving city">
              <input className={inputCls} value={cReceivingCity} onChange={(e) => setCReceivingCity(e.target.value)} />
            </Field>
            <div className="sm:col-span-2">
              <span className={labelCls}>Materials interested in purchasing</span>
              <label className="mt-2 flex items-center gap-2 text-xs font-semibold text-white/75">
                <input type="checkbox" checked={cAll} onChange={(e) => setCAll(e.target.checked)} />
                All categories
              </label>
              {!cAll && (
                <div className="mt-2">
                  <CategoryPicker selected={cCategories} onChange={setCCategories} />
                </div>
              )}
            </div>
            <Field label="Required quantity">
              <input type="number" min="1" className={inputCls} value={cQty} onChange={(e) => setCQty(e.target.value)} />
            </Field>
            <Field label="Minimum quantity">
              <input type="number" min="0" className={inputCls} value={cMinQty} onChange={(e) => setCMinQty(e.target.value)} placeholder="Optional" />
            </Field>
            <Field label="Unit">
              <select className={inputCls} value={cUnit} onChange={(e) => setCUnit(e.target.value)}>
                <option value="kg">kg</option>
                <option value="tonne">tonne</option>
              </select>
            </Field>
            <Field label="Preferred quality">
              <input className={inputCls} value={cQuality} onChange={(e) => setCQuality(e.target.value)} placeholder="Clean, dry, sorted" />
            </Field>
            <Field label="Preferred grade">
              <select className={inputCls} value={cGrade} onChange={(e) => setCGrade(e.target.value)}>
                {['Grade A', 'Grade B', 'Sorted', 'Baled', 'Any'].map((g) => (
                  <option key={g} value={g}>{g}</option>
                ))}
              </select>
            </Field>
            <Field label="Budget (₹)">
              <input type="number" min="0" className={inputCls} value={cBudget} onChange={(e) => setCBudget(e.target.value)} />
            </Field>
            <Field label="Price preference">
              <select className={inputCls} value={cPricePref} onChange={(e) => setCPricePref(e.target.value)}>
                {['negotiable', 'fixed', 'lowest_price'].map((t) => (
                  <option key={t} value={t}>{t.replace('_', ' ')}</option>
                ))}
              </select>
            </Field>
            <Field label="Purchase frequency">
              <select className={inputCls} value={cFrequency} onChange={(e) => setCFrequency(e.target.value)}>
                {['one_time', 'weekly', 'monthly', 'quarterly', 'ongoing'].map((t) => (
                  <option key={t} value={t}>{t.replace('_', ' ')}</option>
                ))}
              </select>
            </Field>
            <Field label="Required delivery date">
              <input type="date" className={inputCls} value={cDeliveryDate} onChange={(e) => setCDeliveryDate(e.target.value)} />
            </Field>
            <div className="sm:col-span-2">
              <span className={labelCls}>Materials buyer can process / reuse</span>
              <div className="mt-2">
                <CategoryPicker selected={cProcessable} onChange={setCProcessable} />
              </div>
            </div>
            <Field label="Storage capacity (kg)">
              <input type="number" min="0" className={inputCls} value={cStorageCap} onChange={(e) => setCStorageCap(e.target.value)} />
            </Field>
            <Field label="Receiving capacity (kg)">
              <input type="number" min="0" className={inputCls} value={cReceivingCap} onChange={(e) => setCReceivingCap(e.target.value)} />
            </Field>
            <Field label="Special quality requirements">
              <input className={inputCls} value={cSpecialQuality} onChange={(e) => setCSpecialQuality(e.target.value)} placeholder="Low moisture, no contamination" />
            </Field>
            <Field label="Business verification docs (names / URLs)">
              <input className={inputCls} value={cDocs} onChange={(e) => setCDocs(e.target.value)} placeholder="GST certificate, trade licence" />
            </Field>
            <Field label="Demand type">
              <select className={inputCls} value={cDemandType} onChange={(e) => setCDemandType(e.target.value)}>
                <option value="one_time">One-time</option>
                <option value="recurring">Recurring</option>
              </select>
            </Field>
            <Field label="Delivery preference">
              <select className={inputCls} value={cDelivery} onChange={(e) => setCDelivery(e.target.value)}>
                <option value="delivery">Delivery</option>
                <option value="self_pickup">Self-pickup</option>
              </select>
            </Field>
            <Field label="Preferred supplier distance (km)">
              <input type="number" min="1" className={inputCls} value={cDistance} onChange={(e) => setCDistance(e.target.value)} />
            </Field>
          </div>
        </div>
      )}

      {role === 'collector' && (
        <div className={cardCls}>
          <div className="grid gap-4 sm:grid-cols-2">
            <Field label="Collector type">
              <select className={inputCls} value={kType} onChange={(e) => setKType(e.target.value)}>
                <option value="individual">Individual</option>
                <option value="independent_delivery_partner">Independent delivery partner</option>
                <option value="logistics_company">Logistics company</option>
                <option value="third_party_collection_agency">Third-party collection agency</option>
                <option value="industrial_waste_collection_service">Industrial waste collection service</option>
                <option value="municipal_authorised_provider">Municipal / authorised waste collection provider</option>
              </select>
            </Field>
            <Field label="Display name">
              <input className={inputCls} value={kDisplayName} onChange={(e) => setKDisplayName(e.target.value)} />
            </Field>
            <Field label="Company name (if applicable)">
              <input className={inputCls} value={kCompanyName} onChange={(e) => setKCompanyName(e.target.value)} />
            </Field>
            <Field label="Contact email">
              <input className={inputCls} value={kEmail} onChange={(e) => setKEmail(e.target.value)} />
            </Field>
            <Field label="Contact phone">
              <input className={inputCls} value={kPhone} onChange={(e) => setKPhone(e.target.value)} placeholder="+91 98765 43210" />
            </Field>
            <Field label="Company registration no.">
              <input className={inputCls} value={kRegNo} onChange={(e) => setKRegNo(e.target.value)} />
            </Field>
            <Field label="Company verification details" wide>
              <input className={inputCls} value={kVerification} onChange={(e) => setKVerification(e.target.value)} placeholder="GST / licence / permit details" />
            </Field>
            <Field label="GST number">
              <input className={inputCls} value={kGst} onChange={(e) => setKGst(e.target.value)} placeholder="Optional" />
            </Field>
            <Field label="Business address">
              <input className={inputCls} value={kBizAddress} onChange={(e) => setKBizAddress(e.target.value)} />
            </Field>
            <Field label="Verification documents (names / URLs)" wide>
              <input className={inputCls} value={kDocs} onChange={(e) => setKDocs(e.target.value)} placeholder="GST certificate, trade licence, transport permit" />
            </Field>
            <Field label="Primary vehicle type">
              <select className={inputCls} value={kVehicleType} onChange={(e) => setKVehicleType(e.target.value)}>
                {VEHICLE_TYPES.map((t) => (
                  <option key={t} value={t}>{t.replace(/_/g, ' ')}</option>
                ))}
              </select>
            </Field>
            <Field label="Vehicle registration number">
              <input className={inputCls} value={kVehicleReg} onChange={(e) => setKVehicleReg(e.target.value)} placeholder="MH 01 AB 1234" />
            </Field>
            <Field label="Vehicle capacity">
              <input type="number" min="0" className={inputCls} value={kVehicleCap} onChange={(e) => setKVehicleCap(e.target.value)} />
            </Field>
            <Field label="Capacity unit">
              <select className={inputCls} value={kVehicleUnit} onChange={(e) => setKVehicleUnit(e.target.value)}>
                {['kg', 'tonne'].map((u) => (
                  <option key={u} value={u}>{u}</option>
                ))}
              </select>
            </Field>
            <Field label="Vehicle dimensions">
              <input className={inputCls} value={kVehicleDims} onChange={(e) => setKVehicleDims(e.target.value)} placeholder="6 ft x 4 ft x 3 ft" />
            </Field>
            <label className="flex items-center gap-2 text-xs font-semibold text-white/75">
              <input type="checkbox" checked={kVehicleCovered} onChange={(e) => setKVehicleCovered(e.target.checked)} />
              Covered vehicle
            </label>
            <Field label="Vehicle documents (names / URLs)">
              <input className={inputCls} value={kVehicleDocs} onChange={(e) => setKVehicleDocs(e.target.value)} placeholder="RC, insurance, fitness" />
            </Field>
            <Field label="Loading facility">
              <input className={inputCls} value={kLoading} onChange={(e) => setKLoading(e.target.value)} placeholder="Hydraulic lift, ramp" />
            </Field>
            <Field label="Unloading facility">
              <input className={inputCls} value={kUnloading} onChange={(e) => setKUnloading(e.target.value)} />
            </Field>
            <div className="sm:col-span-2">
              <span className={labelCls}>Materials handled</span>
              <div className="mt-2">
                <CategoryPicker selected={kMaterials} onChange={setKMaterials} />
              </div>
            </div>
            <Field label="Collection capabilities (comma separated)" wide>
              <input className={inputCls} value={kCapabilities} onChange={(e) => setKCapabilities(e.target.value)} placeholder="doorstep pickup, bulk loading, same-day" />
            </Field>
            <Field label="Max collection quantity (kg)">
              <input type="number" min="0" className={inputCls} value={kMaxQty} onChange={(e) => setKMaxQty(e.target.value)} placeholder="Maximum per pickup" />
            </Field>
            <Field label="Preferred collection zones (comma separated)">
              <input className={inputCls} value={kZones} onChange={(e) => setKZones(e.target.value)} placeholder="Zone 1, Industrial belt" />
            </Field>
            <div className="sm:col-span-2 flex flex-wrap gap-4">
              {[
                { label: 'Bulk industrial collection', checked: kBulk, set: setKBulk },
                { label: 'Construction waste', checked: kConstr, set: setKConstr },
                { label: 'Loading support', checked: kSupLoad, set: setKSupLoad },
                { label: 'Unloading support', checked: kSupUnload, set: setKSupUnload },
                { label: 'Sorting & weighing support', checked: kSupSort, set: setKSupSort },
              ].map((c) => (
                <label key={c.label} className="flex items-center gap-2 text-xs font-semibold text-white/75">
                  <input type="checkbox" checked={c.checked} onChange={(e) => c.set(e.target.checked)} />
                  {c.label}
                </label>
              ))}
            </div>
            <Field label="Primary operating location">
              <input className={inputCls} value={kPrimaryLoc} onChange={(e) => setKPrimaryLoc(e.target.value)} />
            </Field>
            <Field label="City">
              <input className={inputCls} value={kCity} onChange={(e) => setKCity(e.target.value)} />
            </Field>
            <Field label="State">
              <input className={inputCls} value={kState} onChange={(e) => setKState(e.target.value)} />
            </Field>
            <Field label="Latitude">
              <input type="number" step="any" className={inputCls} value={kLat} onChange={(e) => setKLat(e.target.value)} placeholder="19.0760" />
            </Field>
            <Field label="Longitude">
              <input type="number" step="any" className={inputCls} value={kLng} onChange={(e) => setKLng(e.target.value)} placeholder="72.8777" />
            </Field>
            <Field label="PIN code">
              <input className={inputCls} value={kPin} onChange={(e) => setKPin(e.target.value)} />
            </Field>
            <Field label="Service radius (km)">
              <input type="number" min="1" className={inputCls} value={kRadius} onChange={(e) => setKRadius(e.target.value)} />
            </Field>
            <Field label="Availability">
              <select className={inputCls} value={kAvailability} onChange={(e) => setKAvailability(e.target.value)}>
                {['flexible', 'weekdays', 'weekends', '24x7'].map((t) => (
                  <option key={t} value={t}>{t}</option>
                ))}
              </select>
            </Field>
            <Field label="Operating schedule">
              <input className={inputCls} value={kSchedule} onChange={(e) => setKSchedule(e.target.value)} placeholder="09:00–19:00" />
            </Field>
            <Field label="Additional service areas (one per line: Area, City)" wide>
              <textarea rows={2} className={inputCls} value={kAreas} onChange={(e) => setKAreas(e.target.value)} placeholder="Andheri West, Mumbai" />
            </Field>
          </div>
          {isOrgType && (
            <div className="mt-6 border-t border-white/10 pt-5">
              <h3 className="text-sm font-extrabold text-white">Logistics organisation details</h3>
              <div className="mt-3 grid gap-4 sm:grid-cols-2">
                <Field label="Organisation name">
                  <input className={inputCls} value={oName} onChange={(e) => setOName(e.target.value)} placeholder="Your logistics company" />
                </Field>
                <Field label="Organisation registration number">
                  <input className={inputCls} value={oRegNo} onChange={(e) => setORegNo(e.target.value)} />
                </Field>
                <Field label="GST number">
                  <input className={inputCls} value={oGst} onChange={(e) => setOGst(e.target.value)} />
                </Field>
                <Field label="Contact person">
                  <input className={inputCls} value={oContactPerson} onChange={(e) => setOContactPerson(e.target.value)} />
                </Field>
                <Field label="Operating locations (comma separated)">
                  <input className={inputCls} value={oLocations} onChange={(e) => setOLocations(e.target.value)} />
                </Field>
                <Field label="Service areas (comma separated)">
                  <input className={inputCls} value={oServiceAreas} onChange={(e) => setOServiceAreas(e.target.value)} />
                </Field>
                <Field label="Collection capabilities (comma separated)">
                  <input className={inputCls} value={oCollectionCaps} onChange={(e) => setOCollectionCaps(e.target.value)} />
                </Field>
                <Field label="Delivery capabilities (comma separated)">
                  <input className={inputCls} value={oDeliveryCaps} onChange={(e) => setODeliveryCaps(e.target.value)} />
                </Field>
                <Field label="Pricing / service charges (comma separated)">
                  <input className={inputCls} value={oPricing} onChange={(e) => setOPricing(e.target.value)} placeholder="Base fee ₹300, ₹12/km" />
                </Field>
                <Field label="Verification documents (names / URLs)">
                  <input className={inputCls} value={oDocs} onChange={(e) => setODocs(e.target.value)} placeholder="GST certificate, fleet RC, licence" />
                </Field>
                <Field label="Organisation business address">
                  <input className={inputCls} value={oBizAddress} onChange={(e) => setOBizAddress(e.target.value)} />
                </Field>
                <Field label="Service availability">
                  <input className={inputCls} value={oServiceAvail} onChange={(e) => setOServiceAvail(e.target.value)} placeholder="24x7, weekdays 08:00–20:00" />
                </Field>
                <Field label="Organisation latitude">
                  <input type="number" step="any" className={inputCls} value={oLat} onChange={(e) => setOLat(e.target.value)} />
                </Field>
                <Field label="Organisation longitude">
                  <input type="number" step="any" className={inputCls} value={oLng} onChange={(e) => setOLng(e.target.value)} />
                </Field>
              </div>
            </div>
          )}
        </div>
      )}

      <div className="flex items-center gap-3">
        <button
          type="submit"
          disabled={saving}
          className="inline-flex items-center gap-2 rounded-xl bg-gradient-to-r from-[#1db947] to-[#15983a] px-5 py-3 text-sm font-extrabold text-white shadow-lg shadow-emerald-950/50 hover:brightness-110 disabled:opacity-50 cursor-pointer"
        >
          {saving ? <Loader2 className="h-4 w-4 animate-spin" /> : <Save className="h-4 w-4" />}
          {saving ? 'Saving…' : `Save ${role} profile`}
        </button>
        <span className="inline-flex items-center gap-1 text-[11px] font-semibold text-white/50">
          <CheckCircle2 className="h-3.5 w-3.5 text-emerald-400" /> Saved to PostgreSQL via Serverpod
        </span>
      </div>
    </form>
  );
};
