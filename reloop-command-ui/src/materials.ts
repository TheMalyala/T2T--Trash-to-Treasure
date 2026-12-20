export const catalog: Record<string, [string, string, RegExp]> = {
  "Dry cartons": [
    "Paper & cardboard",
    "Flatten clean, dry boxes. Keep greasy, waxed or foil-lined paper separate.",
    /కాగితం|అట్ట|गत्त|कागज|कागज़|paper|carton|cardboard|books?|newspaper/i,
  ],
  HDPE: [
    "HDPE · resin 2",
    "Confirm the #2 stamp. Separate clean HDPE from other plastics.",
    /hdpe|resin 2|#2/i,
  ],
  "Reusable boards": [
    "Wood & boards",
    "Keep intact boards together for reuse. Separate broken or coated pieces.",
    /board(?!ed)|timber|plank/i,
  ],
  Plastics: [
    "Other plastics",
    "Sort clean containers by resin code. Keep different codes apart.",
    /ప్లాస్టిక్|प्लास्टिक|plastic|\bpet\b|resin|polypropylene/i,
  ],
  Metals: [
    "Metals",
    "Separate steel, aluminium and copper into distinct lots.",
    /లోహం|धातु|metal|alumin|copper|steel|tin can|foil/i,
  ],
  Glass: [
    "Glass",
    "Separate intact jars and bottles from damaged glass for review.",
    /గాజు|काँच|कांच|glass|jar/i,
  ],
  Organics: [
    "Organics & garden waste",
    "Keep food and garden scraps apart from packaging for composting.",
    /ఆహారం|भोजन|food|fruit|peel|organic|vegetable|garden|leaves|eggshell|wood chip/i,
  ],
  Textiles: [
    "Textiles & footwear",
    "Separate wearable items for reuse from damaged fabric for fibre recovery.",
    /దుస్తులు|कपड़े|cloth|shoe|fabric|textile|shirt|footwear|jeans/i,
  ],
  Rubber: [
    "Rubber & tyres",
    "Separate tyres from other rubber for a specialist recovery check.",
    /rubber|tyre|tire/i,
  ],
  "Clean aggregates": [
    "Clean construction aggregates",
    "Only verified clean, separated concrete, stone or rubble. Mixed debris needs review.",
    /concrete|rubble|aggregate|stone/i,
  ],
  "Construction debris": [
    "Unverified construction debris",
    "Needs a facility scope check before recovery.",
    /demolition|construction debris/i,
  ],
  "Mixed pile": [
    "Mixed or uncertain",
    "Keep this lot on hold. Ask an inspector to confirm separate streams.",
    /mixed|greas|dirty|waxed|coated|contaminat|unknown/i,
  ],
  Biomedical: [
    "Biomedical",
    "Specialist referral only.",
    /వైద్య|चिकित्सा|medical|syringe|needle|clinical/i,
  ],
  Hazardous: [
    "Hazardous & controlled",
    "Specialist referral only.",
    /ప్రమాదకర|खतरनाक|hazard|solvent|\boil|chemical|paint|asbestos|acid|pesticide/i,
  ],
  Battery: [
    "Batteries",
    "Use an authorised battery collection service.",
    /బ్యాటరీ|बैटरी|batter|lithium/i,
  ],
  "E-waste": [
    "Electronics",
    "Use an authorised electronics take-back service.",
    /ఫోన్|फोन|phone|laptop|computer|electronics?|e.?waste|appliance|lamp|charger/i,
  ],
};
export const streams = Object.keys(catalog);
export const sellable = [
  "Dry cartons",
  "HDPE",
  "Reusable boards",
  "Plastics",
  "Metals",
  "Glass",
  "Organics",
  "Textiles",
  "Rubber",
  "Clean aggregates",
];
export function policyFor(m: string) {
  if (sellable.includes(m)) return "Eligible to list";
  if (m === "Mixed pile") return "Hold";
  return streams.includes(m) ? "Route to specialist" : "Block";
}
export function guide(text: string) {
  const hits = streams.filter(
    (k) =>
      catalog[k][2].test(text) &&
      !(k === "Reusable boards" && /cardboard/i.test(text)) &&
      !(k === "Plastics" && catalog.HDPE[2].test(text)),
  );
  const material =
    hits.find((k) => policyFor(k) === "Route to specialist") ??
    (hits.length === 1 ? hits[0] : "Mixed pile");
  return {
    material,
    reason: hits.length
      ? "Matched " + hits.map((k) => catalog[k][0]).join(", ") + "."
      : "No clear material match. Describe the material or check its label.",
  };
}
