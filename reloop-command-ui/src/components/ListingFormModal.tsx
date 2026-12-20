import React, { useEffect, useMemo, useState } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import {
  AlertCircle,
  CheckCircle2,
  ImagePlus,
  Loader2,
  Sparkles,
  Trash2,
  Upload,
  X,
} from 'lucide-react';
import { SECTION_META, WASTE_CATEGORIES, WASTE_CATEGORY_META } from '../data/reloopData';
import { reloopApi, type AiRecommendationDto } from '../services/api';
import { useUiPreferences } from '../i18n';
import type { MarketplaceListing, MaterialCategory, WasteSection } from '../types';
import { LocationPicker, type SelectedLocation } from './LocationPicker';

interface ListingFormModalProps {
  open: boolean;
  onClose: () => void;
  defaultSection?: WasteSection;
  editListing?: MarketplaceListing | null;
  isAuthenticated: boolean;
  onRequireAuth: () => void;
  onSaved: (listing: MarketplaceListing) => void;
}

const SECTIONS: WasteSection[] = ['buy_sell', 'repair_recycle', 'bio_waste', 'scrap_waste'];

const MATERIALS_BY_SECTION: Record<WasteSection, MaterialCategory[]> = {
  buy_sell: WASTE_CATEGORIES,
  repair_recycle: WASTE_CATEGORIES,
  bio_waste: ['organic waste'],
  scrap_waste: ['residual waste', 'e-waste', 'metal scrap', 'glass waste', 'plastic waste'],
};

const SUBTYPES: Record<WasteSection, string[]> = {
  buy_sell: [],
  repair_recycle: ['repair', 'recycle'],
  bio_waste: ['compost', 'biogas', 'animal feed', 'farm manure'],
  scrap_waste: ['residual', 'hazardous', 'bulk scrap'],
};

const emptyImageRequirement = (section: WasteSection) =>
  section === 'buy_sell' || section === 'repair_recycle';

export const ListingFormModal: React.FC<ListingFormModalProps> = ({
  open,
  onClose,
  defaultSection = 'buy_sell',
  editListing = null,
  isAuthenticated,
  onRequireAuth,
  onSaved,
}) => {
  const { lang } = useUiPreferences();
  const [title, setTitle] = useState('');
  const [description, setDescription] = useState('');
  const [section, setSection] = useState<WasteSection>(defaultSection);
  const [material, setMaterial] = useState<MaterialCategory>('carton waste');
  const [subcategory, setSubcategory] = useState('');
  const [condition, setCondition] = useState('Good');
  const [qty, setQty] = useState('50');
  const [unit, setUnit] = useState('kg');
  const [price, setPrice] = useState('12');
  const [priceType, setPriceType] = useState<'fixed' | 'negotiable' | 'free'>('fixed');
  const [locationTag, setLocationTag] = useState('');
  const [locationText, setLocationText] = useState('');
  const [selectedLocation, setSelectedLocation] = useState<SelectedLocation | null>(null);
  const [fulfillment, setFulfillment] = useState<'pickup' | 'delivery' | 'both'>('pickup');
  const [availability, setAvailability] = useState('');
  const [imageFiles, setImageFiles] = useState<File[]>([]);
  const [imagePreviews, setImagePreviews] = useState<string[]>([]);
  const [existingImages, setExistingImages] = useState<string[]>([]);
  const [imageError, setImageError] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [submitting, setSubmitting] = useState(false);
  const [classifying, setClassifying] = useState(false);
  const [aiResult, setAiResult] = useState<AiRecommendationDto | null>(null);
  const [aiError, setAiError] = useState<string | null>(null);
  const [appliedAi, setAppliedAi] = useState(false);

  const materialOptions = useMemo(() => MATERIALS_BY_SECTION[section], [section]);

  useEffect(() => {
    if (!open) return;
    setError(null);
    setImageError(null);
    setAiResult(null);
    setAiError(null);
    setAppliedAi(false);
    if (editListing) {
      setTitle(editListing.title);
      setDescription(editListing.description ?? '');
      setSection(editListing.section ?? defaultSection);
      setMaterial(editListing.material);
      setSubcategory(editListing.subcategory ?? '');
      setCondition(editListing.condition ?? 'Good');
      setQty(String(editListing.quantityKg));
      setUnit(editListing.unit ?? 'kg');
      setPrice(String(editListing.pricePerKg));
      setPriceType(editListing.priceType ?? 'fixed');
      setLocationTag(editListing.locationTag ?? '');
      setLocationText(editListing.location ?? '');
      setFulfillment(editListing.fulfillment ?? 'pickup');
      setAvailability(editListing.availability ?? '');
      setExistingImages(editListing.imageUrls ?? []);
      setSelectedLocation(null);
    } else {
      setTitle('');
      setDescription('');
      setSection(defaultSection);
      const mats = MATERIALS_BY_SECTION[defaultSection];
      setMaterial(mats[0]);
      setSubcategory('');
      setCondition('Good');
      setQty('50');
      setUnit('kg');
      setPrice(String(WASTE_CATEGORY_META[mats[0]].avgRatePerKg || 1));
      setPriceType(defaultSection === 'bio_waste' ? 'free' : 'fixed');
      setLocationTag('');
      setLocationText('');
      setSelectedLocation(null);
      setFulfillment('pickup');
      setAvailability('');
      setExistingImages([]);
    }
    setImageFiles([]);
    setImagePreviews([]);
  }, [open, editListing, defaultSection]);

  const handleSectionChange = (next: WasteSection) => {
    setSection(next);
    const mats = MATERIALS_BY_SECTION[next];
    if (!mats.includes(material)) {
      setMaterial(mats[0]);
      setPrice(String(WASTE_CATEGORY_META[mats[0]].avgRatePerKg || 1));
    }
    if (!SUBTYPES[next].includes(subcategory)) setSubcategory(SUBTYPES[next][0] ?? '');
  };

  const handleImagesSelect = (files: FileList | null) => {
    setImageError(null);
    if (!files || files.length === 0) return;
    const accepted: File[] = [];
    const previews: string[] = [];
    for (const file of Array.from(files).slice(0, 3 - imageFiles.length)) {
      if (!file.type.startsWith('image/')) {
        setImageError('Only image files (JPG, PNG, WebP) are allowed.');
        continue;
      }
      if (file.size > 8 * 1024 * 1024) {
        setImageError('Each image must be under 8 MB.');
        continue;
      }
      accepted.push(file);
      previews.push(URL.createObjectURL(file));
    }
    if (accepted.length) {
      setImageFiles((prev) => [...prev, ...accepted]);
      setImagePreviews((prev) => [...prev, ...previews]);
    }
  };

  const removeStagedImage = (idx: number) => {
    setImageFiles((prev) => prev.filter((_, i) => i !== idx));
    setImagePreviews((prev) => {
      const target = prev[idx];
      if (target) URL.revokeObjectURL(target);
      return prev.filter((_, i) => i !== idx);
    });
  };

  const handleClassify = async () => {
    if (!title.trim() && !description.trim()) {
      setAiError('Add an item name or description first so it can be classified.');
      return;
    }
    setAiError(null);
    setClassifying(true);
    try {
      const res = await reloopApi.classifyMaterial({
        title: title.trim() || WASTE_CATEGORY_META[material].label,
        description: description.trim(),
        categoryHint: material,
        condition: condition.trim() || 'sorted',
        quantityKg: Number(qty) || 100,
        domain: 'listing',
        language: lang,
      });
      setAiResult(res);
      setAppliedAi(false);
    } catch (err) {
      setAiError(err instanceof Error ? err.message : 'Classification service unavailable.');
    } finally {
      setClassifying(false);
    }
  };

  const applyAiPrice = async () => {
    const est = await reloopApi.estimatePrice({
      categorySlug: aiResult?.categorySlug || material,
      quantityKg: Number(qty) || 100,
      grade: 'Sorted',
    });
    if (priceType === 'free') setPriceType('fixed');
    setPrice(String(est.recommendedPricePerKg));
  };

  const applyAiSuggestion = () => {
    if (!aiResult) return;
    const suggestedSection = aiResult.recommendedSection as WasteSection | undefined;
    if (suggestedSection && SECTIONS.includes(suggestedSection)) {
      setSection(suggestedSection);
      const mats = MATERIALS_BY_SECTION[suggestedSection];
      const cat = aiResult.categorySlug as MaterialCategory;
      setMaterial(mats.includes(cat) ? cat : mats[0]);
      setSubcategory(SUBTYPES[suggestedSection][0] ?? '');
    }
    if (!title.trim() && aiResult.suggestedName) setTitle(aiResult.suggestedName);
    setAppliedAi(true);
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    if (!isAuthenticated) {
      onRequireAuth();
      return;
    }
    if (!title.trim()) {
      setError('Please enter an item / listing name.');
      return;
    }
    if (!description.trim()) {
      setError('Please add a short description.');
      return;
    }
    if (emptyImageRequirement(section) && existingImages.length === 0 && imageFiles.length === 0) {
      setImageError('Please upload at least one image.');
      return;
    }
    const quantityKg = Number(qty);
    if (!Number.isFinite(quantityKg) || quantityKg <= 0) {
      setError('Quantity must be greater than zero.');
      return;
    }
    const effectivePrice = priceType === 'free' ? 0 : Number(price);
    if (priceType !== 'free' && (!Number.isFinite(effectivePrice) || effectivePrice <= 0)) {
      setError('Price per unit must be greater than zero (or choose Free).');
      return;
    }
    if (!locationText.trim() && !selectedLocation?.address && !selectedLocation?.placeName) {
      setError('Please provide a pickup location or area.');
      return;
    }
    setSubmitting(true);
    try {
      const payload = {
        title: title.trim(),
        material,
        quantityKg,
        pricePerKg: effectivePrice,
        location:
          locationText.trim() ||
          selectedLocation?.address ||
          selectedLocation?.placeName ||
          'Local area',
        locationTag: locationTag.trim() || undefined,
        latitude: selectedLocation?.latitude,
        longitude: selectedLocation?.longitude,
        type: 'sell' as const,
        grade: 'Sorted' as const,
        description: description.trim(),
        section,
        subcategory: subcategory || undefined,
        unit,
        condition,
        priceType,
        fulfillment,
        availability: availability.trim() || undefined,
      };
      let saved: MarketplaceListing;
      if (editListing?.numericId != null) {
        saved = await reloopApi.updateListing(editListing.numericId, payload);
      } else {
        saved = await reloopApi.createListing(payload);
      }
      if (saved.numericId != null && imageFiles.length > 0) {
        const uploaded: string[] = [];
        for (const file of imageFiles) {
          try {
            const img = await reloopApi.uploadListingImage(saved.numericId, file);
            uploaded.push(img.imageUrl);
          } catch {
            // listing is live; continue with remaining images
          }
        }
        if (uploaded.length) {
          saved = { ...saved, imageUrls: [...(saved.imageUrls ?? []), ...uploaded] };
        }
      }
      onSaved(saved);
      onClose();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not save listing.');
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <AnimatePresence>
      {open && (
        <motion.div
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          exit={{ opacity: 0 }}
          className="fixed inset-0 z-[60] flex items-center justify-center bg-black/80 p-4 backdrop-blur-sm"
          onClick={onClose}
        >
          <motion.form
            initial={{ scale: 0.95, opacity: 0, y: 12 }}
            animate={{ scale: 1, opacity: 1, y: 0 }}
            exit={{ scale: 0.95, opacity: 0 }}
            onClick={(e) => e.stopPropagation()}
            onSubmit={handleSubmit}
            className="max-h-[92vh] w-full max-w-2xl overflow-y-auto rounded-2xl border border-white/15 bg-[#0e1619] p-6 text-white shadow-2xl"
          >
            <div className="flex items-center justify-between">
              <div>
                <span className="text-[11px] font-extrabold tracking-wider text-emerald-300 uppercase">
                  {editListing ? 'Edit Listing' : 'New Listing'}
                </span>
                <h3 className="text-xl font-extrabold">
                  {editListing ? editListing.title : 'List an Item or Waste Stream'}
                </h3>
              </div>
              <button
                type="button"
                onClick={onClose}
                className="rounded-full bg-white/10 p-1.5 text-white/70 hover:text-white cursor-pointer"
              >
                <X className="h-4 w-4" />
              </button>
            </div>

            {error && (
              <div className="mt-3 flex items-start gap-2 rounded-xl border border-amber-400/30 bg-amber-500/10 px-3 py-2 text-xs font-semibold text-amber-200">
                <AlertCircle className="mt-0.5 h-3.5 w-3.5 shrink-0" />
                <span>{error}</span>
              </div>
            )}

            <div className="mt-4 space-y-3.5 text-xs">
              {/* Section selector */}
              <div>
                <label className="mb-1.5 block font-bold text-white/75">
                  Main Category (Homepage Section)
                </label>
                <div className="grid grid-cols-2 gap-2 sm:grid-cols-4">
                  {SECTIONS.map((s) => (
                    <button
                      key={s}
                      type="button"
                      onClick={() => handleSectionChange(s)}
                      className={`rounded-xl border px-2.5 py-2 text-[11px] font-extrabold transition cursor-pointer ${
                        section === s
                          ? 'border-emerald-400 bg-emerald-500/15 text-white'
                          : 'border-white/12 bg-black/30 text-white/65 hover:border-white/25'
                      }`}
                    >
                      {SECTION_META[s].shortLabel}
                    </button>
                  ))}
                </div>
              </div>

              {/* AI classify */}
              <div className="rounded-xl border border-violet-400/25 bg-violet-500/[0.07] p-3.5">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <div>
                    <p className="flex items-center gap-1.5 text-xs font-extrabold text-violet-200">
                      <Sparkles className="h-3.5 w-3.5" />
                      AI-Assisted Classification
                    </p>
                    <p className="mt-0.5 text-[10px] text-white/50">
                      Suggests material, category, section & recovery options. You confirm before
                      publishing. Not a purity or safety verification.
                    </p>
                  </div>
                  <button
                    type="button"
                    onClick={() => void handleClassify()}
                    disabled={classifying}
                    className="inline-flex items-center gap-1.5 rounded-lg border border-violet-400/40 bg-violet-500/20 px-3 py-1.5 text-[11px] font-extrabold text-violet-100 hover:bg-violet-500/30 disabled:opacity-60 cursor-pointer"
                  >
                    {classifying ? (
                      <Loader2 className="h-3.5 w-3.5 animate-spin" />
                    ) : (
                      <Sparkles className="h-3.5 w-3.5" />
                    )}
                    Analyse
                  </button>
                </div>
                {aiError && <p className="mt-2 text-[11px] text-amber-300">{aiError}</p>}
                {aiResult && (
                  <div className="mt-3 rounded-lg border border-white/10 bg-black/30 p-3 text-[11px]">
                    <div className="flex flex-wrap items-center gap-2">
                      <span className="rounded-full bg-violet-500/20 px-2 py-0.5 font-bold text-violet-200">
                        {(aiResult.provider ?? '').includes('fallback')
                          ? 'Rule-based fallback (no external AI configured)'
                          : `Provider: ${aiResult.provider}`}
                      </span>
                      <span className="rounded-full bg-white/10 px-2 py-0.5 font-bold text-white/80">
                        {Math.round((aiResult.confidence ?? 0) * 100)}% confidence
                      </span>
                    </div>
                    <div className="mt-2 grid gap-1.5 sm:grid-cols-2">
                      <p>
                        <span className="text-white/50">Suggested name: </span>
                        <span className="font-bold text-white">
                          {aiResult.suggestedName || title || '—'}
                        </span>
                      </p>
                      <p>
                        <span className="text-white/50">Material: </span>
                        <span className="font-bold text-white">
                          {WASTE_CATEGORY_META[aiResult.categorySlug as MaterialCategory]?.label ??
                            aiResult.categorySlug}
                        </span>
                      </p>
                      <p>
                        <span className="text-white/50">Recommended section: </span>
                        <span className="font-bold text-emerald-300">
                          {SECTION_META[aiResult.recommendedSection as WasteSection]?.shortLabel ??
                            aiResult.recommendedSection ??
                            '—'}
                        </span>
                      </p>
                      <p>
                        <span className="text-white/50">Primary path: </span>
                        <span className="font-bold text-white">{aiResult.primaryPath}</span>
                      </p>
                    </div>
                    {aiResult.recoveryOptions && aiResult.recoveryOptions.length > 0 && (
                      <p className="mt-1.5">
                        <span className="text-white/50">Recovery options: </span>
                        <span className="text-white/85">{aiResult.recoveryOptions.join(', ')}</span>
                      </p>
                    )}
                    <p className="mt-1.5 text-white/60">{aiResult.rationale}</p>
                    {aiResult.segregation && (
                      <div className="mt-2 flex flex-wrap gap-1.5 text-[10px]">
                        <span className="rounded-full bg-sky-500/20 px-2 py-0.5 font-bold text-sky-200">
                          {aiResult.segregation.binColor} Bin · {aiResult.segregation.resinOrCode}
                        </span>
                        {aiResult.priceEstimate && (
                          <span className="rounded-full bg-amber-500/20 px-2 py-0.5 font-bold text-amber-200">
                            Fair rate: ₹{aiResult.priceEstimate.recommendedPricePerKg}/kg (₹{aiResult.priceEstimate.minPricePerKg}–₹{aiResult.priceEstimate.maxPricePerKg})
                          </span>
                        )}
                      </div>
                    )}
                    <div className="mt-2.5 flex flex-wrap gap-2">
                      <button
                        type="button"
                        onClick={applyAiSuggestion}
                        className="inline-flex items-center gap-1.5 rounded-lg bg-violet-500 px-3 py-1.5 text-[11px] font-extrabold text-white hover:brightness-110 cursor-pointer"
                      >
                        <CheckCircle2 className="h-3.5 w-3.5" />
                        {appliedAi ? 'Suggestion Applied' : 'Apply Suggestion'}
                      </button>
                      <button
                        type="button"
                        onClick={() => void applyAiPrice()}
                        className="inline-flex items-center gap-1.5 rounded-lg border border-amber-400/40 bg-amber-500/15 px-3 py-1.5 text-[11px] font-extrabold text-amber-200 hover:bg-amber-500/25 cursor-pointer"
                      >
                        AI Suggest Fair Price
                      </button>
                    </div>
                  </div>
                )}
              </div>

              <div>
                <label className="mb-1 block font-bold text-white/75">Item / Material Name</label>
                <input
                  value={title}
                  onChange={(e) => setTitle(e.target.value)}
                  placeholder="e.g., Working office chairs, Baled cardboard, Kitchen compost"
                  className="w-full rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                />
              </div>

              <div>
                <label className="mb-1 block font-bold text-white/75">Description</label>
                <textarea
                  value={description}
                  onChange={(e) => setDescription(e.target.value)}
                  rows={3}
                  placeholder="Condition, quantity notes, age, defects, pickup instructions…"
                  className="w-full resize-none rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                />
              </div>

              {/* Images */}
              <div>
                <label className="mb-1 flex items-center gap-1.5 font-bold text-white/75">
                  <ImagePlus className="h-3.5 w-3.5 text-emerald-400" />
                  Images {emptyImageRequirement(section) ? '(at least one required)' : '(optional)'}
                </label>
                <div className="flex flex-wrap gap-2">
                  {existingImages.map((url) => (
                    <img
                      key={url}
                      src={url}
                      alt="listing"
                      className="h-20 w-28 rounded-lg border border-white/15 object-cover"
                    />
                  ))}
                  {imagePreviews.map((src, idx) => (
                    <div key={src} className="relative">
                      <img
                        src={src}
                        alt="preview"
                        className="h-20 w-28 rounded-lg border border-white/15 object-cover"
                      />
                      <button
                        type="button"
                        onClick={() => removeStagedImage(idx)}
                        className="absolute -top-1.5 -right-1.5 rounded-full bg-black/80 p-1 text-white hover:text-amber-300 cursor-pointer"
                      >
                        <Trash2 className="h-3 w-3" />
                      </button>
                    </div>
                  ))}
                  {existingImages.length + imageFiles.length < 3 && (
                    <label className="flex h-20 w-28 cursor-pointer flex-col items-center justify-center gap-1 rounded-lg border-2 border-dashed border-white/20 bg-black/30 text-center text-[10px] font-bold text-white/60 hover:border-emerald-400/50">
                      <Upload className="h-4 w-4 text-emerald-400" />
                      Add image
                      <input
                        type="file"
                        accept="image/*"
                        multiple
                        className="hidden"
                        onChange={(e) => handleImagesSelect(e.target.files)}
                      />
                    </label>
                  )}
                </div>
                {imageError && (
                  <p className="mt-1.5 flex items-center gap-1 text-[11px] font-semibold text-amber-300">
                    <AlertCircle className="h-3.5 w-3.5 shrink-0" />
                    {imageError}
                  </p>
                )}
              </div>

              <div className="grid grid-cols-1 gap-3 sm:grid-cols-3">
                <div>
                  <label className="mb-1 block font-bold text-white/75">Material Type</label>
                  <select
                    value={material}
                    onChange={(e) => {
                      const m = e.target.value as MaterialCategory;
                      setMaterial(m);
                      if (priceType !== 'free') setPrice(String(WASTE_CATEGORY_META[m].avgRatePerKg || 1));
                    }}
                    className="w-full rounded-xl border border-white/15 bg-[#0b1214] px-3 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                  >
                    {materialOptions.map((m) => (
                      <option key={m} value={m}>
                        {WASTE_CATEGORY_META[m].label}
                      </option>
                    ))}
                  </select>
                </div>
                <div>
                  <label className="mb-1 block font-bold text-white/75">Subcategory</label>
                  {SUBTYPES[section].length > 0 ? (
                    <select
                      value={subcategory}
                      onChange={(e) => setSubcategory(e.target.value)}
                      className="w-full rounded-xl border border-white/15 bg-[#0b1214] px-3 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                    >
                      <option value="">Select…</option>
                      {SUBTYPES[section].map((s) => (
                        <option key={s} value={s}>
                          {s.charAt(0).toUpperCase() + s.slice(1)}
                        </option>
                      ))}
                    </select>
                  ) : (
                    <input
                      value={subcategory}
                      onChange={(e) => setSubcategory(e.target.value)}
                      placeholder="e.g., furniture, electronics"
                      className="w-full rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                    />
                  )}
                </div>
                <div>
                  <label className="mb-1 block font-bold text-white/75">Condition</label>
                  <select
                    value={condition}
                    onChange={(e) => setCondition(e.target.value)}
                    className="w-full rounded-xl border border-white/15 bg-[#0b1214] px-3 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                  >
                    {['New', 'Like New', 'Good', 'Fair', 'Needs Repair', 'Scrap'].map((c) => (
                      <option key={c} value={c}>
                        {c}
                      </option>
                    ))}
                  </select>
                </div>
              </div>

              <div className="grid grid-cols-2 gap-3 sm:grid-cols-4">
                <div>
                  <label className="mb-1 block font-bold text-white/75">Quantity</label>
                  <input
                    type="number"
                    min="1"
                    step="any"
                    value={qty}
                    onChange={(e) => setQty(e.target.value)}
                    className="w-full rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                  />
                </div>
                <div>
                  <label className="mb-1 block font-bold text-white/75">Unit</label>
                  <select
                    value={unit}
                    onChange={(e) => setUnit(e.target.value)}
                    className="w-full rounded-xl border border-white/15 bg-[#0b1214] px-3 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                  >
                    {['kg', 'piece', 'litre', 'ton'].map((u) => (
                      <option key={u} value={u}>
                        {u}
                      </option>
                    ))}
                  </select>
                </div>
                <div>
                  <label className="mb-1 block font-bold text-white/75">Price Type</label>
                  <select
                    value={priceType}
                    onChange={(e) =>
                      setPriceType(e.target.value as 'fixed' | 'negotiable' | 'free')
                    }
                    className="w-full rounded-xl border border-white/15 bg-[#0b1214] px-3 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                  >
                    <option value="fixed">Fixed</option>
                    <option value="negotiable">Negotiable</option>
                    <option value="free">Free</option>
                  </select>
                </div>
                <div>
                  <label className="mb-1 block font-bold text-white/75">
                    Price (₹ / {unit})
                  </label>
                  <input
                    type="number"
                    min="0"
                    step="0.5"
                    disabled={priceType === 'free'}
                    value={priceType === 'free' ? '0' : price}
                    onChange={(e) => setPrice(e.target.value)}
                    className="w-full rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400 disabled:opacity-50"
                  />
                </div>
              </div>

              <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
                <div>
                  <label className="mb-1 block font-bold text-white/75">Location / Area</label>
                  <input
                    value={locationText}
                    onChange={(e) => setLocationText(e.target.value)}
                    placeholder="e.g., Andheri West, Mumbai"
                    className="w-full rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                  />
                </div>
                <div>
                  <label className="mb-1 block font-bold text-white/75">Short Location Tag</label>
                  <input
                    value={locationTag}
                    onChange={(e) => setLocationTag(e.target.value)}
                    placeholder="e.g., Andheri West"
                    className="w-full rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                  />
                </div>
              </div>

              <div>
                <label className="mb-1 block font-bold text-white/75">
                  Pin on Map (OpenStreetMap, optional)
                </label>
                <LocationPicker value={selectedLocation} onChange={setSelectedLocation} />
              </div>

              <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
                <div>
                  <label className="mb-1 block font-bold text-white/75">
                    Pickup / Delivery
                  </label>
                  <select
                    value={fulfillment}
                    onChange={(e) =>
                      setFulfillment(e.target.value as 'pickup' | 'delivery' | 'both')
                    }
                    className="w-full rounded-xl border border-white/15 bg-[#0b1214] px-3 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                  >
                    <option value="pickup">Pickup only</option>
                    <option value="delivery">Delivery only</option>
                    <option value="both">Pickup & Delivery</option>
                  </select>
                </div>
                <div>
                  <label className="mb-1 block font-bold text-white/75">
                    Availability / Collection Frequency
                  </label>
                  <input
                    value={availability}
                    onChange={(e) => setAvailability(e.target.value)}
                    placeholder="e.g., Daily, Weekly, Available now"
                    className="w-full rounded-xl border border-white/15 bg-black/40 px-3.5 py-2.5 text-sm text-white outline-none focus:border-emerald-400"
                  />
                </div>
              </div>
            </div>

            <div className="mt-6 flex gap-2.5">
              <button
                type="button"
                onClick={onClose}
                className="flex-1 rounded-xl border border-white/15 py-2.5 text-xs font-bold text-white/80 hover:bg-white/10 cursor-pointer"
              >
                Cancel
              </button>
              <button
                type="submit"
                disabled={submitting}
                className="inline-flex flex-1 items-center justify-center gap-2 rounded-xl bg-[#1db947] py-2.5 text-xs font-extrabold text-white hover:brightness-110 disabled:opacity-60 cursor-pointer"
              >
                {submitting && <Loader2 className="h-3.5 w-3.5 animate-spin" />}
                <span>{editListing ? 'Save Changes' : 'Publish Listing'}</span>
              </button>
            </div>
          </motion.form>
        </motion.div>
      )}
    </AnimatePresence>
  );
};
