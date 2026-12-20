import { getGeminiKey } from './db.js';

export const WASTE_META = {
  'paper waste': {
    label: 'Paper Waste',
    avgRatePerKg: 14,
    co2Factor: 1.4,
    binColor: 'Blue',
    binName: 'Dry Recyclable (Paper Stream)',
    resinOrCode: 'PAP 22 / 21',
    recyclable: true,
    prepSteps: [
      'Keep dry and free from food grease or oil stains.',
      'Remove spiral bindings, plastic covers, and metal staples if present.',
      'Bundle or tie flat for moisture-safe weighing.',
    ],
    contaminationRisks: ['Wet/greasy paper lowers grade to residual.', 'Wax-coated or thermal receipts contaminate pulp.'],
    safetyWarnings: ['Store away from ignition sources.'],
  },
  'carton waste': {
    label: 'Carton Waste',
    avgRatePerKg: 12,
    co2Factor: 1.2,
    binColor: 'Blue',
    binName: 'Dry Recyclable (Corrugated / Timber)',
    resinOrCode: 'PAP 20',
    recyclable: true,
    prepSteps: [
      'Flatten cartons and remove tape, foam inserts, and shrink wrap.',
      'Stack pallets or timber boards dry off the ground.',
      'Verify moisture below 10% prior to pickup scale check.',
    ],
    contaminationRisks: ['Rain-soaked cardboard loses fiber strength.', 'Food-soiled pizza boxes must be diverted to organics/residual.'],
    safetyWarnings: ['Check wooden boards for exposed nails; wear cut-resistant gloves.'],
  },
  'plastic waste': {
    label: 'Plastic Waste',
    avgRatePerKg: 24,
    co2Factor: 1.9,
    binColor: 'Blue',
    binName: 'Dry Recyclable (Rigid Polymer)',
    resinOrCode: 'HDPE #2 / PET #1',
    recyclable: true,
    prepSteps: [
      'Rinse residue and drain dry before bagging.',
      'Sort by resin code (#1 PET, #2 HDPE, #5 PP) to unlock higher buyer rates.',
      'Remove sleeves, metal caps, and PVC shrink bands.',
    ],
    contaminationRisks: ['Mixed PVC or multi-layer pouches trigger hold (>5% impurity gate).', 'Oil or chemical drums require specialist verification.'],
    safetyWarnings: ['Never mix empty pesticide/solvent containers with food-grade plastics.'],
  },
  'metal scrap': {
    label: 'Metal Scrap',
    avgRatePerKg: 48,
    co2Factor: 4.1,
    binColor: 'Blue',
    binName: 'Dry Recyclable (Ferrous / Non-Ferrous)',
    resinOrCode: 'ALU 41 / FE 40',
    recyclable: true,
    prepSteps: [
      'Separate aluminium/copper (non-ferrous) from steel/iron (ferrous) with a magnet.',
      'Drain fluids from cans or machinery offcuts.',
      'Weigh dry on a calibrated platform scale with tare deducted.',
    ],
    contaminationRisks: ['Painted or PVC-coated wire requires processing deductions.', 'Sealed aerosol or pressurized cylinders are hazardous.'],
    safetyWarnings: ['Sharp sheet-metal edges require heavy PPE gloves during loading.'],
  },
  'glass waste': {
    label: 'Glass Waste',
    avgRatePerKg: 8,
    co2Factor: 0.7,
    binColor: 'Blue',
    binName: 'Dry Recyclable (Glass Cullet / Reuse)',
    resinOrCode: 'GL 70 (Clear) / 71 (Green)',
    recyclable: true,
    prepSteps: [
      'Keep intact jars/bottles separated from broken cullet.',
      'Separate clear flint glass from amber and green.',
      'Remove metal lids and ceramic stoppers.',
    ],
    contaminationRisks: ['Borosilicate labware, mirrors, and ceramics melt at different temperatures and ruin cullet.', 'Broken mixed glass reduces safety and grade.'],
    safetyWarnings: ['Handle shards in rigid puncture-proof crates with gloves and eye protection.'],
  },
  'organic waste': {
    label: 'Organic Waste',
    avgRatePerKg: 3,
    co2Factor: 0.5,
    binColor: 'Green',
    binName: 'Wet / Biodegradable (Compost / Biogas)',
    resinOrCode: 'BIO / SWM-Wet',
    recyclable: true,
    prepSteps: [
      'Separate uncooked vegetable peels, coffee grounds, and garden trimmings from packaging.',
      'Drain excess liquid to prevent odor and leachate during transit.',
      'Route within 12–24 hours to biogas or windrow composting.',
    ],
    contaminationRisks: ['Even 2–3% plastic film or foil spoils compost quality.', 'Cooked oily waste suits biogas over open vermicompost.'],
    safetyWarnings: ['Use covered ventilated bins to prevent vector attraction and anaerobic methane buildup.'],
  },
  'e-waste': {
    label: 'E-Waste',
    avgRatePerKg: 68,
    co2Factor: 3.8,
    binColor: 'Red',
    binName: 'Hazardous / Authorised Specialist Only',
    resinOrCode: 'E-WASTE / Form 1',
    recyclable: 'specialist',
    prepSteps: [
      'DO NOT crush, dismantle, or open batteries or CRT/LCD panels.',
      'Tape battery terminals with insulating tape and place in a rigid non-conductive box.',
      'Route strictly via GHMC / authorised recycler referral with Form 1 manifest.',
    ],
    contaminationRisks: ['Heavy metals (Pb, Cd, Hg) and lithium electrolyte leak if damaged.', 'Blocked from public marketplace trading.'],
    safetyWarnings: ['Thermal runaway risk on swollen lithium packs — isolate in sand/fire-safe containment.'],
  },
  'residual waste': {
    label: 'Residual Waste',
    avgRatePerKg: 1,
    co2Factor: 0.2,
    binColor: 'Black',
    binName: 'Residual / Non-Recyclable / Review',
    resinOrCode: 'RES / C&D',
    recyclable: false,
    prepSteps: [
      'Hold mixed piles for secondary dry/wet hand sorting.',
      'Remove any hidden batteries, glass shards, or e-waste immediately.',
      'Document mass and source before dispatch to authorised facility.',
    ],
    contaminationRisks: ['Unsegregated residual loads trigger landfill diversion penalties.', 'Hazardous items inside residual loads void intake clearance.'],
    safetyWarnings: ['Inspect visually with PPE before compacting or shoveling.'],
  },
};

export const GUIDE_RULES = [
  ['Dry cartons & cardboard', 'Eligible to list', 'carton waste', 'Paper & cardboard', /carton|cardboard|corrugat|box(?:es)?\b|pallet|timber|plank|board(?!ed)/i],
  ['Office & printed paper', 'Eligible to list', 'paper waste', 'Paper stream', /\bpaper\b|books?|newspaper|magazine|a4|kraft|archive|shredded/i],
  ['HDPE #2 rigid plastic', 'Eligible to list', 'plastic waste', 'HDPE · resin 2', /hdpe|resin\s*2|#2\b|milk\s*jug|shampoo|detergent\s*bottle/i],
  ['PET / general plastics', 'Eligible to list', 'plastic waste', 'Other plastics', /plastic|\bpet\b|#1\b|#5\b|\bpp\b|polyprop|polymer|polythene|wrapper/i],
  ['Metals & alloys', 'Eligible to list', 'metal scrap', 'Metals', /metal|alumin|copper|steel|iron|brass|tin\s*can|foil|scrap\s*bar|offcut/i],
  ['Glass bottles & jars', 'Eligible to list', 'glass waste', 'Glass', /\bglass\b|jar\b|cullet|flint|bottle/i],
  ['Organic / wet feedstock', 'Eligible to list', 'organic waste', 'Organics & garden waste', /food|fruit|peel|organic|vegetable|garden|coffee|kitchen|compost|biogas|leaves/i],
  ['Biomedical / clinical waste', 'Route to specialist', 'e-waste', 'Biomedical (restricted)', /medical|syringe|needle|clinical|blood|bandage|pharma|vial/i],
  ['Hazardous / chemical waste', 'Route to specialist', 'e-waste', 'Hazardous & controlled', /hazard|solvent|chemical|paint|asbestos|acid|pesticide|oil\s*drum|mercury|cfl|tube\s*light/i],
  ['Lithium / lead battery', 'Route to specialist', 'e-waste', 'Batteries (restricted)', /batter|lithium|li.?ion|swollen\s*cell|ups\s*cell/i],
  ['Electronics / e-waste', 'Route to specialist', 'e-waste', 'Electronics (restricted)', /phone|laptop|computer|electronic|e.?waste|monitor|charger|pcb|circuit|motherboard|cable/i],
];

const GEMINI_MODELS = ['gemini-3.5-flash-lite', 'gemini-3.1-flash-lite', 'gemini-3-flash-preview'];

function langInstruction(language = 'en') {
  if (language === 'te') {
    return '\nLanguage rule: Write ALL human-readable prose values (names, rationale, binName, labels, visualCue, preparationSteps, contaminationRisks, safetyWarnings, feature, explanation, whyNotChosen, condition, newOutcome, uncertaintyReasons, summary, poolingAdvice, headline, findings, priorities, answer, suggestions[].title/rationale/actionLabel, followUps) in natural Telugu (తెలుగు script). Keep JSON property names and enum tokens (categorySlug, policyStatus, binColor, kind, direction, action, severity, riskLevel, tab) strictly in English.';
  }
  if (language === 'hi') {
    return '\nLanguage rule: Write ALL human-readable prose values (names, rationale, binName, labels, visualCue, preparationSteps, contaminationRisks, safetyWarnings, feature, explanation, whyNotChosen, condition, newOutcome, uncertaintyReasons, summary, poolingAdvice, headline, findings, priorities, answer, suggestions[].title/rationale/actionLabel, followUps) in natural Hindi (हिन्दी Devanagari script). Keep JSON property names and enum tokens (categorySlug, policyStatus, binColor, kind, direction, action, severity, riskLevel, tab) strictly in English.';
  }
  return '\nLanguage rule: Respond in concise, practical English.';
}

export function slugFor(material) {
  const m = String(material || '').toLowerCase();
  if (m.includes('hdpe') || m.includes('pet') || m.includes('plastic') || m.includes('rubber') || m.includes('polymer')) return 'plastic waste';
  if (m.includes('carton') || m.includes('corrugat') || m.includes('board') || m.includes('timber') || m.includes('pallet')) return 'carton waste';
  if (m.includes('paper') || m.includes('book') || m.includes('newspaper')) return 'paper waste';
  if (m.includes('metal') || m.includes('alumin') || m.includes('copper') || m.includes('steel') || m.includes('iron')) return 'metal scrap';
  if (m.includes('glass') || m.includes('jar') || m.includes('cullet')) return 'glass waste';
  if (m.includes('e-waste') || m.includes('electronic') || m.includes('battery') || m.includes('lithium') || m.includes('bio') || m.includes('medical') || m.includes('hazard') || m.includes('chemical')) return 'e-waste';
  if (m.includes('organic') || m.includes('food') || m.includes('vegetable') || m.includes('coffee') || m.includes('compost')) return 'organic waste';
  return 'residual waste';
}

export function classifyLocal(text) {
  const normalized = String(text || '').trim();
  const hits = [];
  for (const rule of GUIDE_RULES) {
    const [label, policy, slug, family, re] = rule;
    const match = normalized.match(re);
    if (match) {
      if (label === 'PET / general plastics' && hits.some((h) => h.label === 'HDPE #2 rigid plastic')) continue;
      if (label === 'Office & printed paper' && hits.some((h) => h.label === 'Dry cartons & cardboard') && !/a4|newspaper|book|office/i.test(normalized)) continue;
      hits.push({ label, policy, slug, family, keyword: match[0] });
    }
  }
  const specialistHits = hits.filter((h) => h.policy === 'Route to specialist');
  if (specialistHits.length > 0) {
    return {
      picked: specialistHits[0],
      allHits: hits,
      policy: 'Route to specialist',
      safetyOverride: true,
      mixed: hits.length > 1,
      reason: `Matched restricted stream "${specialistHits[0].family}" via token "${specialistHits[0].keyword}". Deterministic safety gate blocks public trading.`,
    };
  }
  if (hits.length === 1) {
    return {
      picked: hits[0],
      allHits: hits,
      policy: 'Eligible to list',
      safetyOverride: false,
      mixed: false,
      reason: `Single clean stream "${hits[0].family}" detected via "${hits[0].keyword}".`,
    };
  }
  if (hits.length > 1) {
    return {
      picked: hits[0],
      allHits: hits,
      policy: 'Hold',
      safetyOverride: false,
      mixed: true,
      reason: `Multiple streams detected (${hits.map((h) => h.family).join(', ')}). Hold for manual segregation before listing.`,
    };
  }
  return {
    picked: { label: 'Unclassified / Mixed pile', policy: 'Hold', slug: 'residual waste', family: 'Unknown', keyword: '' },
    allHits: [],
    policy: 'Hold',
    safetyOverride: false,
    mixed: false,
    reason: 'No unambiguous material keywords matched. Hold for photo upload or inspector classification.',
  };
}

function parseDataUrl(dataUrl) {
  if (!dataUrl || typeof dataUrl !== 'string') return null;
  const m = dataUrl.match(/^data:(image\/(?:jpeg|jpg|png|webp));base64,(.+)$/i);
  if (!m) return null;
  return { mimeType: m[1].toLowerCase() === 'image/jpg' ? 'image/jpeg' : m[1].toLowerCase(), data: m[2] };
}

function extractJson(raw) {
  const txt = String(raw || '').trim();
  const fenced = txt.match(/```(?:json)?\s*([\s\S]*?)```/i);
  const body = fenced ? fenced[1].trim() : txt;
  return JSON.parse(body);
}

export async function callGeminiJson(promptText, imageDataUrl = null, timeoutMs = 15000) {
  const key = getGeminiKey();
  if (!key) return null;
  const img = parseDataUrl(imageDataUrl);
  const parts = [{ text: promptText }];
  if (img) {
    parts.push({ inline_data: { mime_type: img.mimeType, data: img.data } });
  }

  for (const model of GEMINI_MODELS) {
    try {
      const resp = await fetch(`https://generativelanguage.googleapis.com/v1beta/models/${model}:generateContent`, {
        method: 'POST',
        headers: { 'x-goog-api-key': key, 'Content-Type': 'application/json' },
        signal: AbortSignal.timeout(timeoutMs),
        body: JSON.stringify({
          contents: [{ role: 'user', parts }],
          generationConfig: {
            responseMimeType: 'application/json',
            temperature: 0.2,
          },
        }),
      });
      if (!resp.ok) continue;
      const payload = await resp.json();
      const textOut = payload?.candidates?.[0]?.content?.parts?.map((p) => p.text || '').join('') || '';
      if (!textOut) continue;
      return { data: extractJson(textOut), model };
    } catch {
      // try fallback model
    }
  }
  return null;
}

export function confidenceBand(c) {
  if (c >= 0.82) return 'high';
  if (c >= 0.6) return 'medium';
  return 'low';
}

export function estimatePrice(categorySlug, quantityKg = 100, grade = 'Sorted') {
  const slug = slugFor(categorySlug);
  const qty = Math.max(0, Number(quantityKg || 0));
  const base = WASTE_META[slug]?.avgRatePerKg ?? 12;
  const mult = grade === 'Grade A' ? 1.15 : grade === 'Baled' ? 1.05 : grade === 'Grade B' ? 0.9 : 1;
  const rec = Math.round(base * mult * 10) / 10;
  return {
    categorySlug: slug,
    grade,
    quantityKg: qty,
    recommendedPricePerKg: rec,
    minPricePerKg: Math.round(rec * 0.85 * 10) / 10,
    maxPricePerKg: Math.round(rec * 1.18 * 10) / 10,
    estimatedTotalValue: Math.round(rec * qty),
    basis: 'Hyderabad pilot corridor reference rates',
  };
}

function clamp(n, min, max) {
  return Math.max(min, Math.min(max, n));
}

export async function analyzeWaste({ text = '', photo = null, quantityKg = 100, grade = 'Sorted', condition = 'Sorted', language = 'en' }) {
  const cleanText = String(text || '').trim();
  const local = classifyLocal(cleanText);
  const hasImage = Boolean(parseDataUrl(photo));

  const prompt = `You are T2T's Explainable AI waste recognition, segregation, and policy screening assistant for a circular economy platform in Hyderabad, India.
Analyze the provided ${hasImage ? 'image AND ' : ''}description: "${cleanText || '(image only — describe what you visually detect)'}".
Quantity: ${quantityKg} kg. Grade: ${grade}. Condition: ${condition}.

Return ONLY valid JSON matching this exact schema:
{
  "materialName": "concise specific item name",
  "categorySlug": one of ["paper waste","e-waste","plastic waste","carton waste","metal scrap","glass waste","organic waste","residual waste"],
  "policyStatus": one of ["Eligible to list","Hold","Route to specialist"],
  "confidence": number between 0.0 and 1.0,
  "rationale": "2 crisp sentences explaining recognition & segregation reasoning",
  "binColor": one of ["Blue","Green","Red","Black"],
  "binName": "short bin label",
  "resinOrCode": "e.g. HDPE #2, PAP 20, ALU 41, GL 70, BIO, Li-Ion Form 1",
  "detectedItems": [
    { "label": "item name", "categorySlug": "one of the 8 slugs", "sharePct": integer summing to 100, "binColor": "Blue|Green|Red|Black", "recyclable": true|false|"specialist", "action": "recycle|reuse|compost|repair|specialist|dispose", "visualCue": "what visual or textual cue identified it" }
  ],
  "preparationSteps": ["3 concise steps"],
  "contaminationRisks": ["2 concise risks"],
  "safetyWarnings": ["1-2 concise PPE/hazard notes"],
  "featureAttributions": [
    { "feature": "short phrase or visual cue", "kind": "visual|keyword|policy|metric|uncertainty", "impact": integer -100 to 100, "direction": "supports|opposes|override", "explanation": "why this influenced the classification" }
  ],
  "alternatives": [
    { "label": "runner-up category", "categorySlug": "slug", "probability": number 0 to 1, "whyNotChosen": "concise reason" }
  ],
  "counterfactuals": [
    { "condition": "what change in material/contamination/condition would alter result", "newOutcome": "resulting policy or bin" }
  ],
  "uncertaintyReasons": ["any reasons for uncertainty, or empty array if clear"]
}
Hard safety rule: batteries, lithium packs, electronics, e-waste, biomedical waste, solvents, paints, asbestos, or hazardous chemicals MUST always have policyStatus="Route to specialist", binColor="Red".${langInstruction(language)}`;

  const gem = await callGeminiJson(prompt, photo);
  const g = gem?.data;

  // Merge Gemini output with hard deterministic safety guardrail!
  const gSlug = g?.categorySlug && WASTE_META[g.categorySlug] ? g.categorySlug : local.picked.slug;
  const localRestricted = local.safetyOverride;
  const gemRestricted = g?.policyStatus === 'Route to specialist';
  const finalRestricted = localRestricted || gemRestricted;

  const finalSlug = localRestricted ? local.picked.slug : gSlug;
  const meta = WASTE_META[finalSlug] || WASTE_META['residual waste'];

  const finalPolicy = finalRestricted
    ? 'Route to specialist'
    : g?.policyStatus === 'Hold' || local.policy === 'Hold'
      ? 'Hold'
      : 'Eligible to list';

  const finalName = localRestricted
    ? local.picked.label
    : String(g?.materialName || local.picked.label || meta.label);

  let conf = typeof g?.confidence === 'number'
    ? clamp(g.confidence, 0.25, 0.98)
    : localRestricted
      ? 0.94
      : local.mixed
        ? 0.56
        : local.allHits.length === 1
          ? 0.86
          : 0.41;
  if (localRestricted && gem?.data && !gemRestricted) conf = 0.92;

  const detectedItems = Array.isArray(g?.detectedItems) && g.detectedItems.length > 0
    ? g.detectedItems.slice(0, 6).map((it) => ({
        label: String(it.label || finalName),
        categorySlug: WASTE_META[it.categorySlug] ? it.categorySlug : finalSlug,
        sharePct: clamp(Math.round(Number(it.sharePct || 100)), 1, 100),
        binColor: it.binColor || (WASTE_META[it.categorySlug]?.binColor ?? meta.binColor),
        recyclable: it.recyclable ?? meta.recyclable,
        action: String(it.action || (finalRestricted ? 'specialist' : 'recycle')),
        visualCue: String(it.visualCue || 'Detected by multimodal screening'),
      }))
    : (local.allHits.length > 0
        ? local.allHits.map((h) => ({
            label: h.label,
            categorySlug: h.slug,
            sharePct: Math.round(100 / local.allHits.length),
            binColor: WASTE_META[h.slug]?.binColor ?? 'Black',
            recyclable: WASTE_META[h.slug]?.recyclable ?? false,
            action: h.policy === 'Route to specialist' ? 'specialist' : h.slug === 'organic waste' ? 'compost' : 'recycle',
            visualCue: `Keyword match: "${h.keyword}"`,
          }))
        : [{
            label: finalName,
            categorySlug: finalSlug,
            sharePct: 100,
            binColor: meta.binColor,
            recyclable: meta.recyclable,
            action: finalRestricted ? 'specialist' : 'review',
            visualCue: hasImage ? 'Image submitted (local fallback active — visual detail unavailable)' : 'Insufficient text tokens',
          }]);

  const featureAttributions = [];
  if (localRestricted) {
    featureAttributions.push({
      feature: `Restricted stream rule (${local.picked.keyword || 'hazard'})`,
      kind: 'policy',
      impact: 100,
      direction: 'override',
      explanation: 'Deterministic safety gate overrides model preference to prevent hazardous items from entering public trade.',
    });
  }
  if (Array.isArray(g?.featureAttributions) && g.featureAttributions.length > 0) {
    for (const f of g.featureAttributions.slice(0, 6)) {
      featureAttributions.push({
        feature: String(f.feature || 'Signal'),
        kind: ['visual', 'keyword', 'policy', 'metric', 'uncertainty'].includes(f.kind) ? f.kind : (hasImage ? 'visual' : 'keyword'),
        impact: clamp(Math.round(Number(f.impact ?? 50)), -100, 100),
        direction: ['supports', 'opposes', 'override'].includes(f.direction) ? f.direction : 'supports',
        explanation: String(f.explanation || ''),
      });
    }
  } else {
    for (const h of local.allHits) {
      featureAttributions.push({
        feature: `Token "${h.keyword}" → ${h.family}`,
        kind: 'keyword',
        impact: h.policy === 'Route to specialist' ? 95 : local.mixed ? 45 : 80,
        direction: h.policy === 'Route to specialist' ? 'override' : local.mixed ? 'opposes' : 'supports',
        explanation: h.policy === 'Route to specialist'
          ? 'Triggers mandatory specialist routing.'
          : local.mixed
            ? 'Conflicts with another detected stream — requires separation.'
            : `Aligns cleanly with ${h.family} recovery rules.`,
      });
    }
    if (!hasImage) {
      featureAttributions.push({
        feature: 'No photo supplied',
        kind: 'uncertainty',
        impact: -25,
        direction: 'opposes',
        explanation: 'Visual contamination, moisture, and resin stamp checks could not be run.',
      });
    }
  }

  const alternatives = Array.isArray(g?.alternatives) && g.alternatives.length > 0
    ? g.alternatives.slice(0, 3).map((a) => ({
        label: String(a.label || 'Residual Waste'),
        categorySlug: WASTE_META[a.categorySlug] ? a.categorySlug : 'residual waste',
        probability: clamp(Number(a.probability ?? 0.1), 0.01, 0.9),
        whyNotChosen: String(a.whyNotChosen || 'Lower cue strength than primary class.'),
      }))
    : Object.keys(WASTE_META)
        .filter((k) => k !== finalSlug)
        .slice(0, 3)
        .map((k, idx) => ({
          label: WASTE_META[k].label,
          categorySlug: k,
          probability: Number(Math.max(0.03, ((1 - conf) / (idx + 1.8))).toFixed(2)),
          whyNotChosen: `Lower cue alignment than ${meta.label}.`,
        }));

  const counterfactuals = Array.isArray(g?.counterfactuals) && g.counterfactuals.length > 0
    ? g.counterfactuals.slice(0, 3).map((c) => ({
        condition: String(c.condition || ''),
        newOutcome: String(c.newOutcome || ''),
      }))
    : finalRestricted
      ? [
          { condition: 'Verified non-hazardous outer cardboard separated from battery/electronics', newOutcome: 'Outer packaging becomes Eligible to list (Blue Bin); hazard stays Red Bin.' },
          { condition: 'Authorised Form 1 handler accepts transfer', newOutcome: 'Closure logged with specialist chain-of-custody.' },
        ]
      : [
          { condition: 'Impurity exceeds 5% (500 bp) or moisture > 10%', newOutcome: 'Hold for sorting and grade downgrade.' },
          { condition: 'Battery, chemical residue, or e-waste mixed into load', newOutcome: 'Safety override → Route to specialist (Red Bin).' },
        ];

  const uncertaintyReasons = Array.isArray(g?.uncertaintyReasons) && g.uncertaintyReasons.length > 0
    ? g.uncertaintyReasons.map(String)
    : [
        ...(!hasImage ? ['Text-only screening: visual contamination and resin marks not inspected.'] : []),
        ...(local.mixed ? ['Multiple streams detected in the same batch — purity unknown until separated.'] : []),
        ...(conf < 0.7 ? ['Low confidence (<70%): inspector verification strongly advised.'] : []),
      ];

  const requiresHumanReview = finalRestricted || finalPolicy === 'Hold' || conf < 0.72 || local.mixed;
  const reviewReason = finalRestricted
    ? 'Hazardous/specialist material requires authorised handler clearance.'
    : local.mixed
      ? 'Mixed waste pile requires manual physical segregation before trading.'
      : conf < 0.72
        ? 'Confidence below 72% abstention threshold — confirm label manually.'
        : 'Standard human confirmation before final weight/grade settlement.';

  const provider = gem
    ? localRestricted && !gemRestricted
      ? `Gemini Vision (${gem.model}) + Policy Safety Override`
      : hasImage
        ? `Gemini Vision (${gem.model})`
        : `Gemini Reasoning (${gem.model})`
    : 'Local deterministic policy engine';

  const decisionTrace = [
    {
      stage: '1. Input & Privacy Prep',
      status: hasImage ? 'done' : 'warn',
      detail: hasImage
        ? `Multimodal image (${parseDataUrl(photo).mimeType}) + text received; client EXIF stripped prior to upload.`
        : 'Text-only input evaluated (upload a photo to enable Gemini visual recognition).',
    },
    {
      stage: '2. Stream & Item Recognition',
      status: detectedItems.length > 1 ? 'warn' : 'done',
      detail: `${detectedItems.length} item stream(s) identified via ${provider}. Primary: ${finalName} (${meta.resinOrCode}).`,
    },
    {
      stage: '3. Deterministic Safety Gate',
      status: finalRestricted ? 'alert' : 'done',
      detail: finalRestricted
        ? 'BLOCKED from public marketplace — routed strictly to authorised specialist (Red Bin).'
        : 'No restricted battery, biomedical, solvent, or e-waste triggers found.',
    },
    {
      stage: '4. Policy & Segregation Mapping',
      status: finalPolicy === 'Hold' ? 'warn' : finalRestricted ? 'alert' : 'done',
      detail: `Assigned ${finalRestricted ? 'Red' : g?.binColor || meta.binColor} Bin (${finalRestricted ? 'Hazardous / Specialist' : g?.binName || meta.binName}) · Status: ${finalPolicy}.`,
    },
    {
      stage: '5. Confidence & Human Gate',
      status: requiresHumanReview ? 'warn' : 'done',
      detail: `${Math.round(conf * 100)}% (${confidenceBand(conf)} band). ${requiresHumanReview ? `Human review flagged: ${reviewReason}` : 'Ready for user confirmation.'}`,
    },
  ];

  const price = estimatePrice(finalSlug, quantityKg, grade);
  const rationale = finalRestricted && localRestricted
    ? `${local.reason}${g?.rationale ? ` Visual note: ${g.rationale}` : ''}`
    : String(g?.rationale || local.reason);

  return {
    categorySlug: finalSlug,
    confidence: Number(conf.toFixed(2)),
    confidenceBand: confidenceBand(conf),
    primaryPath: finalPolicy,
    rationale,
    suggestedApplications: finalRestricted
      ? ['Authorised hazardous handler pickup', 'Form 1 manifest tracking']
      : ['Industrial recycling feedstock', 'Reuse & corridor pooling'],
    crossIndustryOpportunities: finalRestricted
      ? ['GHMC Authorised E-Waste Desk']
      : ['Packaging mills', 'Composite molding', 'Regional MRFs'],
    alternativeDestinations: finalRestricted
      ? ['Civic Zone 4 Specialist Drop Point']
      : ['Begumpet Reclaimers (D1)', 'Secunderabad Polymer Mill (D2)'],
    estimatedCo2SavedPerKg: meta.co2Factor,
    recommendedSection: finalRestricted ? 'scrap_waste' : finalSlug === 'organic waste' ? 'bio_waste' : 'buy_sell',
    suggestedName: finalName,
    recoveryOptions: finalRestricted ? ['Specialist Referral Only'] : ['Direct Reuse', 'Mechanical Recycling', ...(finalSlug === 'organic waste' ? ['Biogas / Compost'] : [])],
    provider,
    model: gem?.model || 'policy-v2',
    safetyOverride: localRestricted && !gemRestricted,
    hasImage,
    segregation: {
      binColor: finalRestricted ? 'Red' : (g?.binColor || meta.binColor),
      binName: finalRestricted ? 'Hazardous / Authorised Specialist Only' : (g?.binName || meta.binName),
      resinOrCode: g?.resinOrCode || meta.resinOrCode,
      recyclable: finalRestricted ? 'specialist' : meta.recyclable,
      detectedItems,
      preparationSteps: Array.isArray(g?.preparationSteps) && g.preparationSteps.length ? g.preparationSteps.slice(0, 4).map(String) : meta.prepSteps,
      contaminationRisks: Array.isArray(g?.contaminationRisks) && g.contaminationRisks.length ? g.contaminationRisks.slice(0, 3).map(String) : meta.contaminationRisks,
      safetyWarnings: Array.isArray(g?.safetyWarnings) && g.safetyWarnings.length ? g.safetyWarnings.slice(0, 3).map(String) : meta.safetyWarnings,
    },
    xai: {
      summary: rationale,
      decisionTrace,
      featureAttributions,
      alternatives,
      counterfactuals,
      uncertaintyReasons,
      requiresHumanReview,
      reviewReason,
      humanNotice: 'AI provides explainable sorting & policy guidance only. Final acceptance, weighing, pricing, and hazardous routing require human inspector or authorised handler sign-off.',
    },
    priceEstimate: price,
  };
}

export async function assessQuality({
  materialSlug = 'plastic waste',
  grossKg = 0,
  tareKg = 0,
  impurityBp = 0,
  uncertaintyBp = 0,
  moisturePct = 0,
  notes = '',
  photo = null,
  language = 'en',
}) {
  const netKg = Math.max(0, Number(grossKg) - Number(tareKg));
  const limitBp = 500;
  const low = impurityBp - uncertaintyBp;
  const high = impurityBp + uncertaintyBp;
  const deterministicGate = high <= limitBp ? 'Pass' : low > limitBp ? 'Fail' : 'Hold';
  const hasImage = Boolean(parseDataUrl(photo));
  const slug = slugFor(materialSlug);
  const meta = WASTE_META[slug] || WASTE_META['residual waste'];

  const prompt = `You are T2T's Explainable AI quality inspection & contamination assessor.
Material: ${materialSlug}. Net mass: ${netKg} kg (Gross ${grossKg} kg, Tare ${tareKg} kg).
Measured impurity: ${impurityBp} bp ± ${uncertaintyBp} bp (${(impurityBp / 100).toFixed(2)}% ± ${(uncertaintyBp / 100).toFixed(2)}%) vs policy gate 500 bp (5.0%).
Moisture: ${moisturePct}%. Inspector notes: "${notes || 'none'}".
Deterministic interval gate result: ${deterministicGate.toUpperCase()}.
${hasImage ? 'Inspect the attached sample photo for visible contamination, discoloration, moisture, labels, mixed materials, or hazards.' : 'No photo provided; reason from metrics and notes.'}
Return ONLY valid JSON:
{
  "summary": "2 concise sentences explaining quality & contamination verdict",
  "contaminationSignals": ["2-3 concrete observations"],
  "featureAttributions": [
    { "feature": "metric or visual signal", "kind": "metric|visual|policy|uncertainty", "impact": integer -100 to 100, "direction": "supports|opposes|override", "explanation": "how it affects the verdict" }
  ],
  "recommendedActions": ["2-3 concrete inspector actions"],
  "counterfactuals": [
    { "condition": "what change moves gate status", "newOutcome": "Pass|Hold|Fail" }
  ],
  "confidence": number 0.4 to 0.96
}${langInstruction(language)}`;

  const gem = await callGeminiJson(prompt, photo);
  const g = gem?.data;

  const isHazard = /battery|lithium|e.?waste|medical|bio|hazard|solvent/i.test(`${materialSlug} ${notes}`);
  const finalPolicy = isHazard
    ? 'Route to specialist'
    : deterministicGate === 'Pass'
      ? 'Eligible to list'
      : deterministicGate === 'Fail'
        ? 'Hold'
        : 'Hold';

  const conf = typeof g?.confidence === 'number'
    ? clamp(g.confidence, 0.4, 0.96)
    : deterministicGate === 'Hold'
      ? 0.68
      : 0.9;

  const attrs = Array.isArray(g?.featureAttributions) && g.featureAttributions.length > 0
    ? g.featureAttributions.slice(0, 6)
    : [
        {
          feature: `Impurity band ${(low / 100).toFixed(2)}%–${(high / 100).toFixed(2)}% vs 5.00%`,
          kind: 'metric',
          impact: deterministicGate === 'Pass' ? 88 : deterministicGate === 'Fail' ? -92 : -45,
          direction: deterministicGate === 'Pass' ? 'supports' : 'opposes',
          explanation: deterministicGate === 'Pass'
            ? 'Entire uncertainty interval sits safely below 500 bp.'
            : deterministicGate === 'Fail'
              ? 'Entire uncertainty interval exceeds 500 bp limit.'
              : 'Uncertainty band straddles the 500 bp policy gate — independent review required.',
        },
        ...(moisturePct > 0 ? [{
          feature: `Moisture ${moisturePct}%`,
          kind: 'metric',
          impact: moisturePct > 8 ? -40 : 30,
          direction: moisturePct > 8 ? 'opposes' : 'supports',
          explanation: moisturePct > 8 ? 'High moisture risks weight inflation and pulp/fiber degradation.' : 'Within acceptable dry-storage tolerance.',
        }] : []),
        ...(!hasImage ? [{
          feature: 'No sample photo attached',
          kind: 'uncertainty',
          impact: -20,
          direction: 'opposes',
          explanation: 'Cannot visually corroborate foreign-object contamination.',
        }] : []),
      ];

  const summary = String(
    g?.summary ||
    `Interval ${(low / 100).toFixed(2)}%–${(high / 100).toFixed(2)}% against 5.00% gate evaluates to ${deterministicGate.toUpperCase()} for ${netKg} kg net ${meta.label}.`,
  );

  return {
    categorySlug: slug,
    primaryLabel: `${meta.label} Quality · ${deterministicGate.toUpperCase()}`,
    confidence: Number(conf.toFixed(2)),
    confidenceBand: confidenceBand(conf),
    policyStatus: finalPolicy,
    safetyOverride: isHazard,
    provider: gem ? `Gemini Quality (${gem.model}) + Uncertainty Gate` : 'Deterministic Interval Gate Engine',
    model: gem?.model || 'interval-gate-v1',
    hasImage,
    gateDecision: deterministicGate,
    netKg,
    segregation: {
      binColor: isHazard ? 'Red' : deterministicGate === 'Fail' ? 'Black' : meta.binColor,
      binName: deterministicGate === 'Pass' ? meta.binName : deterministicGate === 'Fail' ? 'Reject / Re-sort Stream' : 'Quarantine Hold Bay',
      resinOrCode: meta.resinOrCode,
      recyclable: isHazard ? 'specialist' : deterministicGate === 'Fail' ? false : true,
      detectedItems: [{ label: meta.label, categorySlug: slug, sharePct: Math.max(0, Math.round(100 - impurityBp / 100)), binColor: meta.binColor, recyclable: !isHazard, action: deterministicGate === 'Pass' ? 'accept' : 'hold', visualCue: `Net mass ${netKg} kg` }],
      preparationSteps: Array.isArray(g?.recommendedActions) && g.recommendedActions.length ? g.recommendedActions.map(String) : ['Re-check tare calibration on SC-07.', 'Log timestamped photo evidence.', deterministicGate === 'Hold' ? 'Route disputed share to independent inspector.' : 'Proceed to verified release.'],
      contaminationRisks: Array.isArray(g?.contaminationSignals) && g.contaminationSignals.length ? g.contaminationSignals.map(String) : meta.contaminationRisks,
      safetyWarnings: meta.safetyWarnings,
    },
    xai: {
      summary,
      decisionTrace: [
        { stage: '1. Scale Reconciliation', status: netKg > 0 ? 'done' : 'alert', detail: `Gross ${grossKg} kg − Tare ${tareKg} kg = Net ${netKg} kg.` },
        { stage: '2. Uncertainty Interval Gate', status: deterministicGate === 'Pass' ? 'done' : deterministicGate === 'Hold' ? 'warn' : 'alert', detail: `${impurityBp} ± ${uncertaintyBp} bp → [${low}, ${high}] bp vs limit 500 bp ⇒ ${deterministicGate.toUpperCase()}.` },
        { stage: '3. Visual & Note Check', status: hasImage ? 'done' : 'warn', detail: hasImage ? 'Gemini Vision checked uploaded sample photo.' : 'Metrics-only check (no photo attached).' },
        { stage: '4. Human Authority Gate', status: deterministicGate === 'Pass' ? 'done' : 'warn', detail: deterministicGate === 'Pass' ? 'Cleared for release pending inspector sign-off.' : 'Cannot auto-release; independent reviewer decision required.' },
      ],
      featureAttributions: attrs,
      alternatives: [
        { label: deterministicGate === 'Pass' ? 'Hold for re-test' : 'Pass (release)', categorySlug: slug, probability: Number((1 - conf).toFixed(2)), whyNotChosen: `Violates [${low}, ${high}] bp interval bound vs 500 bp.` },
      ],
      counterfactuals: Array.isArray(g?.counterfactuals) && g.counterfactuals.length
        ? g.counterfactuals
        : [
            { condition: 'Reduce sampling uncertainty below ±40 bp at 450 bp mean', newOutcome: 'Interval clears 500 bp gate → PASS.' },
            { condition: 'Impurity drops after manual re-sorting', newOutcome: 'Re-inspected net mass moves from Hold to Accepted.' },
          ],
      uncertaintyReasons: [
        ...(deterministicGate === 'Hold' ? [`Measurement band [${low}, ${high}] bp straddles the 500 bp gate.`] : []),
        ...(!hasImage ? ['No visual photo attached to corroborate sample notes.'] : []),
      ],
      requiresHumanReview: deterministicGate !== 'Pass' || isHazard,
      reviewReason: deterministicGate === 'Hold' ? 'Overlapping uncertainty band requires independent inspector sign-off.' : isHazard ? 'Restricted material detected.' : 'Ready for sign-off.',
      humanNotice: 'AI supports contamination screening only; legal pass/hold/reject status uses the deterministic uncertainty interval gate and human inspector authority.',
    },
  };
}

export async function explainMatches(requirement, listings, collectors, language = 'en') {
  const reqCat = slugFor(requirement.category_slug);
  const maxDist = Number(requirement.max_supplier_distance_km || 10);
  const maxPrice = Number(requirement.max_price_per_kg || 999);
  const refLat = 17.444;
  const refLon = 78.466;

  const haversineKm = (lat, lon) => {
    if (lat == null || lon == null) return 6.5;
    const toRad = (d) => (d * Math.PI) / 180;
    const dLat = toRad(lat - refLat);
    const dLon = toRad(lon - refLon);
    const a = Math.sin(dLat / 2) ** 2 + Math.cos(toRad(refLat)) * Math.cos(toRad(lat)) * Math.sin(dLon / 2) ** 2;
    return Number((6371 * 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a))).toFixed(1));
  };

  const scored = listings.map((l) => {
    const distKm = haversineKm(l.latitude, l.longitude);
    const sameCat = slugFor(l.material) === reqCat;
    const price = Number(l.price_per_kg || 0);
    const avail = Number(l.available_quantity_kg || l.quantity_kg || 0);
    const restricted = l.material === 'e-waste';
    const reasons = [];
    const exclusions = [];
    let score = 0;

    if (restricted) { exclusions.push('RESTRICTED_POLICY'); score -= 100; }
    if (sameCat) { score += 45; reasons.push(`Matches ${reqCat}`); }
    else { exclusions.push('CATEGORY_MISMATCH'); }
    if (distKm <= maxDist) { score += Math.round(25 * (1 - distKm / Math.max(maxDist * 1.2, 1))); reasons.push(`${distKm} km ≤ ${maxDist} km radius`); }
    else { exclusions.push('EXCEEDS_RADIUS'); score -= 20; }
    if (price <= maxPrice) { score += Math.round(20 * (1 - price / Math.max(maxPrice * 1.4, 1))); reasons.push(`₹${price}/kg ≤ ₹${maxPrice} cap`); }
    else { exclusions.push('PRICE_ABOVE_MAX'); score -= 15; }
    if (avail > 0) { score += Math.min(10, Math.round((avail / Math.max(Number(requirement.quantity_kg || 100), 1)) * 10)); reasons.push(`${avail} kg ready`); }

    return {
      listingId: l.id,
      title: l.title,
      material: l.material,
      seller: l.seller,
      distanceKm: distKm,
      pricePerKg: price,
      availableKg: avail,
      score: Math.max(0, Math.min(100, score)),
      eligible: exclusions.length === 0,
      reasons,
      exclusions,
    };
  }).sort((a, b) => b.score - a.score);

  const eligible = scored.filter((s) => s.eligible);
  const topCollect = collectors.find((c) => (c.accepts || []).includes(reqCat)) || collectors[0];

  const prompt = `Explain concisely in JSON why these supplier listings matched or were excluded for buyer requirement "${requirement.title}" (${requirement.quantity_kg} kg ${reqCat}, max ₹${maxPrice}/kg, radius ${maxDist} km):
Matches: ${JSON.stringify(scored.slice(0, 5))}.
Return JSON: { "summary": "2-sentence plain English pooling & route recommendation", "poolingAdvice": "1 crisp sentence" }${langInstruction(language)}`;

  const gem = await callGeminiJson(prompt, null, 10000);
  const totalEligibleKg = eligible.reduce((a, x) => a + x.availableKg, 0);

  return {
    requirementId: requirement.id,
    requirementTitle: requirement.title,
    categorySlug: reqCat,
    targetKg: Number(requirement.quantity_kg || 0),
    matchedKg: totalEligibleKg,
    fillPct: Math.min(100, Math.round((totalEligibleKg / Math.max(Number(requirement.quantity_kg || 1), 1)) * 100)),
    provider: gem ? `Gemini Match Explainer (${gem.model})` : 'Deterministic Policy Matcher',
    summary: gem?.data?.summary || `${eligible.length} eligible supplier(s) supply ${totalEligibleKg} kg against ${requirement.quantity_kg} kg target within ${maxDist} km.`,
    poolingAdvice: gem?.data?.poolingAdvice || (totalEligibleKg >= Number(requirement.quantity_kg || 0) ? 'Sufficient supply exists to lock an atomic corridor pool.' : 'Shortfall detected — widen radius or open a reverse pool.'),
    recommendedCollector: topCollect ? { name: topCollect.name, vehicle: topCollect.vehicle, etaMin: topCollect.eta_min } : null,
    candidates: scored.slice(0, 6),
  };
}

export async function generateOpsBriefing(snapshot, language = 'en') {
  const prompt = `You are T2T's AI Operations & Risk Analyst. Produce an executive briefing strictly grounded in this LIVE PostgreSQL snapshot (do NOT invent numbers or IDs not in the JSON):
${JSON.stringify(snapshot)}
Return ONLY valid JSON:
{
  "riskLevel": "low|moderate|high",
  "riskScore": integer 0 to 100,
  "headline": "concise 1-sentence executive summary citing real counts",
  "findings": [
    { "severity": "info|warn|critical", "title": "short title", "evidence": "exact DB metric/count", "recommendation": "concrete next step" }
  ],
  "priorities": ["3 concise action items"]
}${langInstruction(language)}`;
  const gem = await callGeminiJson(prompt, null, 12000);
  if (gem?.data?.headline) {
    return {
      ...gem.data,
      provider: `Gemini Ops Analyst (${gem.model})`,
      generatedAt: new Date().toISOString(),
      snapshot,
    };
  }
  const findings = [];
  if (snapshot.heldInspections > 0) findings.push({ severity: 'warn', title: 'Quality holds pending review', evidence: `${snapshot.heldInspections} inspection(s) in HOLD`, recommendation: 'Assign independent reviewer in Quality Assessment.' });
  if (snapshot.duplicatePhotos > 0) findings.push({ severity: 'critical', title: 'Duplicate photo SHA-256 detected', evidence: `${snapshot.duplicatePhotos} duplicate digest(s)`, recommendation: 'Audit photo provenance in Quality & Security console.' });
  if (snapshot.referrals > 0) findings.push({ severity: 'info', title: 'Restricted referrals active', evidence: `${snapshot.referrals} specialist ticket(s)`, recommendation: 'Confirm Form 1 closure within 90-day SLA.' });
  if (snapshot.openDisputes > 0) findings.push({ severity: 'warn', title: 'Open quality disputes', evidence: `${snapshot.openDisputes} open dispute(s)`, recommendation: 'Resolve disputed weight before releasing escrow.' });
  if (snapshot.pendingRoleApps > 0) findings.push({ severity: 'info', title: 'Pending role approvals', evidence: `${snapshot.pendingRoleApps} role application(s)`, recommendation: 'Review collector onboarding credentials.' });
  if (findings.length === 0) findings.push({ severity: 'info', title: 'Pilot operating nominally', evidence: `${snapshot.activeListings} listings, ${snapshot.events} audit events`, recommendation: 'Maintain regular scale calibration.' });

  const riskScore = clamp(snapshot.duplicatePhotos * 25 + snapshot.openDisputes * 15 + snapshot.heldInspections * 15 + snapshot.qrAnomalies * 10, 8, 95);
  return {
    riskLevel: riskScore >= 60 ? 'high' : riskScore >= 30 ? 'moderate' : 'low',
    riskScore,
    headline: `${snapshot.activeListings} active listings (${Math.round(snapshot.listedKg)} kg), ${snapshot.heldInspections} hold(s), ${snapshot.referrals} specialist referral(s), and ${snapshot.aiAnalyses} logged AI analyses.`,
    findings,
    priorities: [
      snapshot.heldInspections > 0 ? 'Close pending quality holds via independent reviewer.' : 'Verify next inbound batch on SC-07.',
      snapshot.aiOverrides > 0 ? `Inspect ${snapshot.aiOverrides} human AI override(s) for calibration drift.` : 'Continue human-in-the-loop feedback on AI scans.',
      'Track specialist referrals inside the 90-day municipal SLA window.',
    ],
    provider: 'Deterministic Ops Risk Engine',
    generatedAt: new Date().toISOString(),
    snapshot,
  };
}

export async function generateSuggestions({ question = '', role = 'producer', activeTab = 'ai_lab', language = 'en', snapshot = {} }) {
  const cleanQ = String(question || '').trim() || 'Give me prioritized actions for my workspace right now.';
  const allowedTabs = ['marketplace', 'explore', 'requests', 'plans', 'repair', 'ai_lab', 'qr_ai', 'traceability', 'scrap', 'biowaste', 'construction', 'orders', 'quality', 'console', 'ledger', 'analytics', 'cases', 'legal', 'dashboard'];

  const prompt = `You are T2T (Trash to Treasure) Copilot — an actionable circular economy AI assistant embedded inside the app.
User role: ${role}. Current page tab: ${activeTab}.
User question: "${cleanQ}"
Live PostgreSQL workspace snapshot (ground every number strictly in this JSON):
${JSON.stringify(snapshot)}
Available navigation tab IDs: ${allowedTabs.join(', ')}.

Return ONLY valid JSON:
{
  "answer": "2-4 crisp sentences giving direct analysis & guidance grounded in live DB figures",
  "suggestions": [
    { "title": "short action title", "rationale": "1 sentence why it helps", "tab": "one allowed tab id", "actionLabel": "short button label" }
  ],
  "followUps": ["2-3 short follow-up questions the user might ask"]
}${langInstruction(language)}`;

  const gem = await callGeminiJson(prompt, null, 14000);
  if (gem?.data?.answer) {
    const suggestions = Array.isArray(gem.data.suggestions)
      ? gem.data.suggestions.slice(0, 3).map((s) => ({
          title: String(s.title || 'Next step'),
          rationale: String(s.rationale || ''),
          tab: allowedTabs.includes(s.tab) ? s.tab : 'ai_lab',
          actionLabel: String(s.actionLabel || 'Open'),
        }))
      : [];
    return {
      answer: String(gem.data.answer),
      suggestions,
      followUps: Array.isArray(gem.data.followUps) ? gem.data.followUps.slice(0, 3).map(String) : [],
      provider: `Gemini Copilot (${gem.model})`,
      language,
      generatedAt: new Date().toISOString(),
    };
  }

  return {
    answer:
      language === 'te'
        ? `ప్రస్తుతం ${snapshot.activeListings ?? 0} జాబితాలు, ${snapshot.heldInspections ?? 0} హోల్డ్ తనిఖీలు మరియు ${snapshot.referrals ?? 0} స్పెషలిస్ట్ రిఫరల్స్ ఉన్నాయి. ముందుగా నాణ్యత తనిఖీ మరియు వ్యర్థ విభజనపై దృష్టి పెట్టండి.`
        : language === 'hi'
          ? `वर्तमान में ${snapshot.activeListings ?? 0} सक्रिय लिस्टिंग, ${snapshot.heldInspections ?? 0} होल्ड निरीक्षण और ${snapshot.referrals ?? 0} विशेषज्ञ रेफ़रल हैं। पहले गुणवत्ता जाँच और कचरा पृथक्करण पूरा करें।`
          : `Live workspace shows ${snapshot.activeListings ?? 0} active listings, ${snapshot.heldInspections ?? 0} inspection hold(s), and ${snapshot.referrals ?? 0} specialist referral(s). Prioritize clearing held quality checks and running AI segregation on mixed loads.`,
    suggestions: [
      { title: 'Review Quality Holds', rationale: `${snapshot.heldInspections ?? 0} lot(s) await independent sign-off.`, tab: 'quality', actionLabel: 'Open Quality' },
      { title: 'Run AI Waste Segregation', rationale: 'Classify photos or mixed loads with explainable bin guidance.', tab: 'ai_lab', actionLabel: 'Open AI Lab' },
      { title: 'Inspect Supplier Matches', rationale: 'Check fillable reverse requests and exclusion codes.', tab: 'requests', actionLabel: 'Open Requests' },
    ],
    followUps: ['How do I clear a held inspection?', 'Which recyclable stream earns the highest rate?', 'How should I handle swollen batteries?'],
    provider: 'Deterministic Copilot Fallback',
    language,
    generatedAt: new Date().toISOString(),
  };
}
