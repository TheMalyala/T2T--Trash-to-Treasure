import express from 'express';
import cors from 'cors';
import crypto from 'node:crypto';
import { applySchema, getGeminiKey, logEvent, pool, query } from './db.js';
import { resetAndSeed, seedIfEmpty } from './seed.js';
import {
  analyzeWaste,
  assessQuality,
  estimatePrice,
  explainMatches,
  generateOpsBriefing,
  generateSuggestions,
  slugFor as aiSlugFor,
  WASTE_META,
} from './aiEngine.js';

const PORT = Number(process.env.PORT || 4000);
const app = express();

app.use(cors());
app.use(express.json({ limit: '10mb' }));

// Waste category metadata (matching frontend)
const META = {
  'paper waste': { label: 'Paper Waste', avgRatePerKg: 14, co2Factor: 1.4, color: '#f7c552' },
  'e-waste': { label: 'E-Waste', avgRatePerKg: 68, co2Factor: 3.8, color: '#f2352c' },
  'plastic waste': { label: 'Plastic Waste', avgRatePerKg: 24, co2Factor: 1.9, color: '#ff6a1a' },
  'carton waste': { label: 'Carton Waste', avgRatePerKg: 12, co2Factor: 1.2, color: '#f59e0b' },
  'metal scrap': { label: 'Metal Scrap', avgRatePerKg: 48, co2Factor: 4.1, color: '#34d399' },
  'glass waste': { label: 'Glass Waste', avgRatePerKg: 8, co2Factor: 0.7, color: '#38bdf8' },
  'organic waste': { label: 'Organic Waste', avgRatePerKg: 3, co2Factor: 0.5, color: '#84cc16' },
  'residual waste': { label: 'Residual Waste', avgRatePerKg: 1, co2Factor: 0.2, color: '#94a3b8' },
};

const GUIDE_RULES = [
  ['Dry cartons', 'Eligible to list', 'Paper & cardboard', /paper|carton|cardboard|books?|newspaper/i],
  ['HDPE', 'Eligible to list', 'HDPE · resin 2', /hdpe|resin 2|#2/i],
  ['Reusable boards', 'Eligible to list', 'Wood & boards', /board(?!ed)|timber|plank/i],
  ['Plastics', 'Eligible to list', 'Other plastics', /plastic|\bpet\b|resin|polypropylene/i],
  ['Metals', 'Eligible to list', 'Metals', /metal|alumin|copper|steel|tin can|foil/i],
  ['Glass', 'Eligible to list', 'Glass', /glass|jar|bottle/i],
  ['Organics', 'Eligible to list', 'Organics & garden waste', /food|fruit|peel|organic|vegetable|garden|coffee/i],
  ['Biomedical', 'Route to specialist', 'Biomedical', /medical|syringe|needle|clinical|bio/i],
  ['Hazardous', 'Route to specialist', 'Hazardous & controlled', /hazard|solvent|chemical|paint|asbestos|acid|pesticide/i],
  ['Battery', 'Route to specialist', 'Batteries', /batter|lithium/i],
  ['E-waste', 'Route to specialist', 'Electronics', /phone|laptop|computer|electronic|e.?waste|monitor|charger/i],
];

function classifyLocal(text) {
  const hits = GUIDE_RULES.filter(([name, , , re]) => re.test(text) && !(name === 'Plastics' && /hdpe|resin 2|#2/i.test(text)));
  const specialist = hits.find((h) => h[1] === 'Route to specialist');
  const picked = specialist || (hits.length === 1 ? hits[0] : null);
  if (!picked) {
    return { name: 'Mixed pile', policy: 'Hold', reason: hits.length ? `Multiple streams detected: ${hits.map((h) => h[2]).join(', ')}.` : 'No clear match; hold for manual review.' };
  }
  return { name: picked[0], policy: picked[1], reason: `Matched ${picked[2]}.` };
}

function slugFor(material) {
  const m = String(material || '').toLowerCase();
  if (m.includes('hdpe') || m.includes('plastic') || m.includes('rubber')) return 'plastic waste';
  if (m.includes('carton') || m.includes('board')) return 'carton waste';
  if (m.includes('paper')) return 'paper waste';
  if (m.includes('metal')) return 'metal scrap';
  if (m.includes('glass')) return 'glass waste';
  if (m.includes('e-waste') || m.includes('electronic') || m.includes('battery') || m.includes('bio') || m.includes('hazard')) return 'e-waste';
  if (m.includes('organic')) return 'organic waste';
  return 'residual waste';
}

const co2For = (m) => META[slugFor(m)]?.co2Factor ?? 1.2;

// Row mappers
const mapUser = (r) => ({
  id: r.id,
  email: r.email,
  fullName: r.full_name,
  primaryRole: r.primary_role,
  roles: r.roles ?? [],
  isVerified: r.is_verified,
  phone: r.phone,
  status: r.status,
  createdAt: r.created_at,
});

const mapListing = (r) => ({
  id: `lst-${r.id}`,
  numericId: r.id,
  ownerId: r.owner_id,
  title: r.title,
  material: r.material,
  seller: r.seller,
  sellerRole: r.seller_role,
  location: r.location,
  locationTag: r.location_tag,
  latitude: r.latitude,
  longitude: r.longitude,
  quantityKg: Number(r.quantity_kg),
  availableQuantityKg: Number(r.available_quantity_kg),
  pricePerKg: Number(r.price_per_kg),
  grade: r.grade,
  verified: r.verified,
  postedAgo: new Date(r.created_at).toLocaleDateString('en-IN', { day: '2-digit', month: 'short' }),
  description: r.description,
  type: r.type,
  co2OffsetKg: Number(r.co2_offset_kg),
  imageUrls: r.image_urls ?? [],
  section: r.section,
  subcategory: r.subcategory,
  unit: r.unit,
  condition: r.condition,
  priceType: r.price_type,
  fulfillment: r.fulfillment,
  availability: r.availability,
  status: r.status,
});

const mapOffer = (r) => ({
  id: r.id,
  materialId: r.material_id,
  buyerId: r.buyer_id,
  sellerId: r.seller_id,
  quantityKg: Number(r.quantity_kg),
  offeredPricePerKg: Number(r.offered_price_per_kg),
  totalAmount: Number(r.total_amount),
  message: r.message,
  status: r.status,
  createdAt: r.created_at,
  buyerName: r.buyer_name ?? null,
  buyerEmail: r.buyer_email ?? null,
  sellerName: r.seller_name ?? null,
  sellerEmail: r.seller_email ?? null,
  materialTitle: r.material_title ?? null,
});

const mapOrder = (r) => ({
  id: r.id,
  orderCode: r.order_code,
  materialId: r.material_id,
  offerId: r.offer_id,
  buyerId: r.buyer_id,
  sellerId: r.seller_id,
  quantityKg: Number(r.quantity_kg),
  unitPricePerKg: Number(r.unit_price_per_kg),
  totalAmount: Number(r.total_amount),
  status: r.status,
  createdAt: r.created_at,
  buyerName: r.buyer_name ?? null,
  buyerEmail: r.buyer_email ?? null,
  sellerName: r.seller_name ?? null,
  sellerEmail: r.seller_email ?? null,
  materialTitle: r.material_title ?? null,
});

const mapTx = (r) => ({
  id: r.id,
  transactionCode: r.transaction_code,
  orderId: r.order_id,
  collectionRequestId: r.collection_request_id,
  buyerId: r.buyer_id,
  sellerId: r.seller_id,
  materialId: r.material_id,
  amount: Number(r.amount),
  currency: r.currency,
  platformFee: Number(r.platform_fee),
  status: r.status,
  co2SavedKg: Number(r.co2_saved_kg),
  createdAt: r.created_at,
  buyerName: r.buyer_name,
  buyerEmail: r.buyer_email,
  sellerName: r.seller_name,
  sellerEmail: r.seller_email,
  materialTitle: r.material_title,
  materialCategory: r.material_category,
  orderCode: r.order_code,
});

const mapPickup = (r) => ({
  id: `pk-${r.id}`,
  numericId: r.id,
  trackingId: r.tracking_id,
  address: r.address,
  materials: r.materials ?? [],
  estimatedKg: Number(r.estimated_kg),
  estimatedPayout: Number(r.estimated_payout),
  slot: r.slot,
  status: r.status,
  statusStep: r.status_step,
  collectorName: r.collector_name,
  createdAt: r.created_at,
  requesterId: r.requester_id,
  zone: r.zone,
  orderId: r.order_id,
  vehicleId: r.vehicle_id,
  vehicleRegistration: r.vehicle_registration,
  receiverConfirmedAt: r.receiver_confirmed_at,
  completedAt: r.completed_at,
});

const mapInspection = (r) => ({
  id: r.id,
  inspectionCode: r.inspection_code,
  orderId: r.order_id,
  listingId: r.listing_id,
  qrTrackingId: r.qr_tracking_id,
  collectionRequestId: r.collection_request_id,
  raisedByUserId: r.raised_by_user_id,
  inspectorUserId: r.inspector_user_id,
  materialSlug: r.material_slug,
  declaredWeightKg: Number(r.declared_weight_kg),
  verifiedWeightKg: Number(r.verified_weight_kg),
  grade: r.grade,
  condition: r.condition,
  contaminationLevel: r.contamination_level,
  impurityPercent: Number(r.impurity_percent),
  photos: r.photos ?? [],
  comments: r.comments,
  decision: r.decision,
  disputedQuantityKg: Number(r.disputed_quantity_kg),
  holdStatus: r.hold_status,
  restrictedMaterial: r.restricted_material,
  resolvedByUserId: r.resolved_by_user_id,
  resolvedAt: r.resolved_at,
  evidences: r.evidences ?? [],
  createdAt: r.created_at,
  updatedAt: r.updated_at,
});

const mapReferral = (r) => ({
  id: r.id,
  referralCode: r.referral_code,
  reporterUserId: r.reporter_user_id,
  materialSlug: r.material_slug,
  wasteType: r.waste_type,
  quantityKg: Number(r.quantity_kg),
  address: r.address,
  city: r.city,
  zone: r.zone,
  preferredProvider: r.preferred_provider,
  assignedProvider: r.assigned_provider,
  externalTicketId: r.external_ticket_id,
  integrationMode: r.integration_mode,
  status: r.status,
  statusNotes: r.status_notes,
  evidence: r.evidence ?? [],
  reporterNotified: r.reporter_notified,
  closureEvidence: r.closure_evidence,
  closedAt: r.closed_at,
  createdAt: r.created_at,
  updatedAt: r.updated_at,
});

const mapRequirement = (r) => ({
  id: r.id,
  userId: r.user_id,
  title: r.title,
  categorySlug: r.category_slug,
  categories: r.categories ?? [r.category_slug],
  requirementMode: r.requirement_mode,
  quantityKg: Number(r.quantity_kg),
  minQuantityKg: r.min_quantity_kg != null ? Number(r.min_quantity_kg) : undefined,
  unit: r.unit,
  qualityRequirement: r.quality_requirement,
  preferredGrade: r.preferred_grade,
  maxPricePerKg: r.max_price_per_kg != null ? Number(r.max_price_per_kg) : undefined,
  budget: r.budget != null ? Number(r.budget) : undefined,
  demandType: r.demand_type,
  deliveryPreference: r.delivery_preference,
  maxSupplierDistanceKm: Number(r.max_supplier_distance_km),
  deliveryLocation: r.delivery_location,
  city: r.city,
  status: r.status,
  createdAt: r.created_at,
});

const mapPooledOrder = (r) => ({
  id: r.id,
  orderGroupCode: r.order_group_code,
  requirementId: r.requirement_id,
  buyerId: r.buyer_id,
  totalApprovedKg: Number(r.total_approved_kg),
  totalShortfallKg: Number(r.total_shortfall_kg),
  status: r.status,
  suppliers: r.suppliers ?? [],
  buyerApprovedReopen: r.buyer_approved_reopen,
  shortfallReopenedKg: Number(r.shortfall_reopened_kg),
  notes: r.notes,
  approvedKg: Number(r.total_approved_kg),
  shortfallKg: Number(r.total_shortfall_kg),
  buyerApprovalRequiredForShortfall: Number(r.total_shortfall_kg) > 0 && !r.buyer_approved_reopen,
  createdAt: r.created_at,
});

const mapEvent = (r) => ({
  id: r.id,
  eventType: r.event_type,
  actorUserId: r.actor_user_id,
  entityType: r.entity_type,
  entityId: r.entity_id,
  referenceCode: r.reference_code,
  description: r.description,
  payload: r.payload ?? {},
  createdAt: r.created_at,
});

const asyncRoute = (fn) => (req, res, next) => Promise.resolve(fn(req, res, next)).catch(next);

// =========================================================================
// Health & Reset
// =========================================================================
app.get('/api/health', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT current_database() AS db, COUNT(*)::int AS events FROM t2t_app_evidence_events');
  res.json({ status: 'ok', framework: 'express-postgres', database: rows[0].db, events: rows[0].events });
}));

app.post('/api/reset-demo', asyncRoute(async (_req, res) => {
  await resetAndSeed();
  res.json({ success: true });
}));

// =========================================================================
// Auth / Users / Roles (password-less local demo workspace)
// =========================================================================
app.get('/api/auth/me', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_users WHERE id = 1');
  res.json(mapUser(rows[0]));
}));

app.post('/api/auth/login', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_users WHERE id = 1');
  res.json({ token: 'pg-local-session', expiresAt: '2030-01-01T00:00:00Z', user: mapUser(rows[0]) });
}));

app.post('/api/auth/register', asyncRoute(async (req, res) => {
  const { fullName, email, phone, roles = ['producer'] } = req.body ?? {};
  const primary = roles[0] || 'producer';
  const merged = Array.from(new Set([...roles, 'admin']));
  const { rows } = await query(
    `UPDATE t2t_app_users SET full_name = COALESCE($1, full_name), email = COALESCE($2, email), phone = COALESCE($3, phone), primary_role = $4, roles = $5::jsonb WHERE id = 1 RETURNING *`,
    [fullName || null, email || null, phone || null, primary, JSON.stringify(merged)],
  );
  res.json({ token: 'pg-local-session', expiresAt: '2030-01-01T00:00:00Z', user: mapUser(rows[0]) });
}));

app.post('/api/auth/logout', (_req, res) => res.json({ success: true }));

app.get('/api/auth/roles', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT id, user_id AS "userId", role, is_active AS "isActive", status, created_at AS "createdAt" FROM t2t_app_roles WHERE user_id = 1 ORDER BY id');
  res.json(rows);
}));

app.post('/api/auth/roles/apply', asyncRoute(async (req, res) => {
  const role = String(req.body?.role || 'producer');
  const { rows } = await query(
    `INSERT INTO t2t_app_roles (user_id, role, is_active, status) VALUES (1, $1, true, 'approved')
     ON CONFLICT (user_id, role) DO UPDATE SET is_active = true
     RETURNING id, user_id AS "userId", role, is_active AS "isActive", status, created_at AS "createdAt"`,
    [role],
  );
  res.json(rows[0]);
}));

app.post('/api/auth/roles/switch', asyncRoute(async (req, res) => {
  const role = String(req.body?.role || 'producer');
  const { rows } = await query('UPDATE t2t_app_users SET primary_role = $1 WHERE id = 1 RETURNING *', [role]);
  await logEvent('session.role_switched', 'user', 1, `ROLE-${role.toUpperCase()}`, `Active role switched to ${role}`);
  res.json({ token: 'pg-local-session', expiresAt: '2030-01-01T00:00:00Z', user: mapUser(rows[0]) });
}));

app.get('/api/users/:id/profile', asyncRoute(async (req, res) => {
  const uid = Number(req.params.id);
  const { rows: uRows } = await query('SELECT * FROM t2t_app_users WHERE id = $1', [uid]);
  const u = uRows[0] || (await query('SELECT * FROM t2t_app_users WHERE id = 1')).rows[0];
  const { rows: revs } = await query('SELECT id AS "reviewId", author_name AS "authorName", score, comment, created_at AS "createdAt" FROM t2t_app_reviews WHERE target_user_id = $1 ORDER BY created_at DESC', [u.id]);
  const { rows: lCnt } = await query("SELECT COUNT(*)::int AS cnt FROM t2t_app_listings WHERE owner_id = $1 AND status <> 'archived'", [u.id]);
  const { rows: pCnt } = await query("SELECT COUNT(*)::int AS cnt FROM t2t_app_pickups WHERE status = 'completed'");
  const avg = revs.length ? Math.round((revs.reduce((a, r) => a + r.score, 0) / revs.length) * 10) / 10 : 4.8;
  res.json({
    userId: u.id,
    fullName: u.full_name,
    primaryRole: u.primary_role,
    isVerified: u.is_verified,
    memberSince: '2026',
    businessName: u.full_name,
    businessType: u.primary_role,
    zone: 'Hyderabad Corridor',
    ratingAvg: avg,
    ratingCount: revs.length,
    completedPickups: pCnt[0].cnt,
    listingCount: lCnt[0].cnt,
    reviews: revs,
  });
}));

app.put('/api/users/profile', asyncRoute(async (req, res) => {
  const { rows } = await query(
    'UPDATE t2t_app_users SET full_name = COALESCE($1, full_name), phone = COALESCE($2, phone) WHERE id = 1 RETURNING *',
    [req.body?.fullName || null, req.body?.phone || null],
  );
  res.json(mapUser(rows[0]));
}));

app.post('/api/users/business', asyncRoute(async (req, res) => {
  const merged = { ...(req.body ?? {}), isComplete: true };
  await query(
    `INSERT INTO t2t_app_profiles (role_key, data, updated_at) VALUES ('producer', $1::jsonb, NOW())
     ON CONFLICT (role_key) DO UPDATE SET data = t2t_app_profiles.data || $1::jsonb, updated_at = NOW()`,
    [JSON.stringify(merged)],
  );
  res.json(merged);
}));

// =========================================================================
// Marketplace Listings, Favourites, Reviews, Offers, Orders
// =========================================================================
app.get('/api/marketplace/listings', asyncRoute(async (req, res) => {
  const { type, category, q, section, sellerId, minPrice, maxPrice, verified } = req.query;
  const clauses = ["status NOT IN ('archived', 'rejected')"];
  const params = [];
  if (section) { params.push(String(section)); clauses.push(`section = $${params.length}`); }
  if (type && type !== 'all') { params.push(String(type)); clauses.push(`type = $${params.length}`); }
  if (category && category !== 'all') { params.push(String(category)); clauses.push(`material = $${params.length}`); }
  if (sellerId) { params.push(Number(sellerId)); clauses.push(`owner_id = $${params.length}`); }
  if (minPrice != null && minPrice !== '') { params.push(Number(minPrice)); clauses.push(`price_per_kg >= $${params.length}`); }
  if (maxPrice != null && maxPrice !== '') { params.push(Number(maxPrice)); clauses.push(`price_per_kg <= $${params.length}`); }
  if (verified === 'true') clauses.push('verified = true');
  if (q && String(q).trim()) {
    params.push(`%${String(q).trim().toLowerCase()}%`);
    clauses.push(`LOWER(title || ' ' || description || ' ' || material || ' ' || location || ' ' || seller) LIKE $${params.length}`);
  }
  const { rows } = await query(`SELECT * FROM t2t_app_listings WHERE ${clauses.join(' AND ')} ORDER BY created_at DESC`, params);
  res.json(rows.map(mapListing));
}));

app.post('/api/marketplace/listings', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const co2 = Math.round(Number(b.quantityKg || 0) * co2For(b.material));
  const { rows } = await query(
    `INSERT INTO t2t_app_listings (owner_id, title, material, seller, seller_role, location, location_tag, latitude, longitude, quantity_kg, available_quantity_kg, price_per_kg, grade, description, type, co2_offset_kg, section, subcategory, unit, condition, price_type, fulfillment, availability)
     VALUES (1,$1,$2,$3,$4,$5,$6,$7,$8,$9,$9,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$20,$21) RETURNING *`,
    [
      b.title, b.material, b.seller || 'T2T Pilot Operator', b.sellerRole || 'Producer', b.location, b.locationTag || null,
      b.latitude ?? null, b.longitude ?? null, Number(b.quantityKg || 0), Number(b.pricePerKg || 0), b.grade || 'Sorted',
      b.description || '', b.type || 'sell', co2, b.section || 'buy_sell', b.subcategory || null, b.unit || 'kg',
      b.condition || 'Good', b.priceType || 'fixed', b.fulfillment || 'pickup', b.availability || 'Ready now',
    ],
  );
  const item = mapListing(rows[0]);
  await logEvent('listing.created', 'listing', item.numericId, `LST-${item.numericId}`, `Listed ${item.quantityKg} kg ${item.title}`);
  res.json(item);
}));

app.put('/api/marketplace/listings/:id', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const b = req.body ?? {};
  const { rows } = await query(
    `UPDATE t2t_app_listings SET
       title = COALESCE($1, title), description = COALESCE($2, description), location = COALESCE($3, location),
       location_tag = COALESCE($4, location_tag), grade = COALESCE($5, grade),
       quantity_kg = COALESCE($6, quantity_kg), available_quantity_kg = COALESCE($6, available_quantity_kg),
       price_per_kg = COALESCE($7, price_per_kg), status = COALESCE($8, status), condition = COALESCE($9, condition)
     WHERE id = $10 RETURNING *`,
    [b.title ?? null, b.description ?? null, b.location ?? null, b.locationTag ?? null, b.grade ?? null, b.quantityKg ?? null, b.pricePerKg ?? null, b.status ?? null, b.condition ?? null, id],
  );
  if (!rows[0]) return res.status(404).json({ error: 'Listing not found' });
  await logEvent('listing.updated', 'listing', id, `LST-${id}`, `Updated listing ${rows[0].title}`);
  res.json(mapListing(rows[0]));
}));

app.delete('/api/marketplace/listings/:id', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  await query('DELETE FROM t2t_app_listings WHERE id = $1', [id]);
  await logEvent('listing.deleted', 'listing', id, `LST-${id}`, `Deleted listing #${id}`);
  res.json({ success: true });
}));

app.post('/api/marketplace/listings/:id/images', express.raw({ type: '*/*', limit: '6mb' }), asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const mime = req.headers['content-type'] || 'image/jpeg';
  const b64 = Buffer.isBuffer(req.body) ? `data:${mime};base64,${req.body.toString('base64')}` : '';
  if (b64) {
    await query(`UPDATE t2t_app_listings SET image_urls = image_urls || $1::jsonb WHERE id = $2`, [JSON.stringify([b64]), id]);
  }
  res.json({ id: Date.now(), materialId: id, imageUrl: b64, isPrimary: true });
}));

app.get('/api/producer/listings', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_listings WHERE owner_id = 1 ORDER BY created_at DESC');
  res.json(rows.map(mapListing));
}));

app.get('/api/producer/analytics', asyncRoute(async (_req, res) => {
  const { rows: l } = await query('SELECT * FROM t2t_app_listings WHERE owner_id = 1');
  const { rows: tx } = await query('SELECT COALESCE(SUM(amount),0)::float AS rev, COUNT(*) FILTER (WHERE status=\'completed\')::int AS comp FROM t2t_app_transactions');
  const { rows: pk } = await query("SELECT COUNT(*)::int AS cnt FROM t2t_app_pickups WHERE status = 'pending'");
  res.json({
    totalListings: l.length,
    activeListings: l.filter((x) => x.status !== 'archived').length,
    totalVolumeKg: l.reduce((a, x) => a + Number(x.quantity_kg), 0),
    soldVolumeKg: l.reduce((a, x) => a + Math.max(0, Number(x.quantity_kg) - Number(x.available_quantity_kg)), 0),
    totalRevenue: tx[0].rev,
    totalCo2OffsetKg: l.reduce((a, x) => a + Number(x.co2_offset_kg), 0),
    pendingCollectionRequests: pk[0].cnt,
    completedTransactions: tx[0].comp,
  });
}));

app.get('/api/favourites', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT l.* FROM t2t_app_listings l JOIN t2t_app_favourites f ON f.material_id = l.id WHERE f.user_id = 1');
  res.json(rows.map(mapListing));
}));

app.post('/api/favourites', asyncRoute(async (req, res) => {
  const mid = Number(req.body?.materialId);
  await query('INSERT INTO t2t_app_favourites (user_id, material_id) VALUES (1, $1) ON CONFLICT DO NOTHING', [mid]);
  res.json({ id: mid, materialId: mid, userId: 1 });
}));

app.delete('/api/favourites/:id', asyncRoute(async (req, res) => {
  await query('DELETE FROM t2t_app_favourites WHERE user_id = 1 AND material_id = $1', [Number(req.params.id)]);
  res.json({ success: true });
}));

app.post('/api/reviews', asyncRoute(async (req, res) => {
  const { targetUserId = 1, score = 5, comment = '' } = req.body ?? {};
  const { rows } = await query(
    'INSERT INTO t2t_app_reviews (target_user_id, author_name, score, comment) VALUES ($1, $2, $3, $4) RETURNING id AS "reviewId", author_name AS "authorName", score, comment, created_at AS "createdAt"',
    [Number(targetUserId), 'T2T Pilot Operator', Math.min(5, Math.max(1, Number(score))), comment],
  );
  res.json(rows[0]);
}));

app.get('/api/offers', asyncRoute(async (_req, res) => {
  const { rows } = await query(`
    SELECT o.*, b.full_name AS buyer_name, b.email AS buyer_email, s.full_name AS seller_name, s.email AS seller_email, l.title AS material_title
    FROM t2t_app_offers o
    LEFT JOIN t2t_app_users b ON b.id = o.buyer_id
    LEFT JOIN t2t_app_users s ON s.id = o.seller_id
    LEFT JOIN t2t_app_listings l ON l.id = o.material_id
    ORDER BY o.created_at DESC
  `);
  res.json(rows.map(mapOffer));
}));

app.post('/api/marketplace/offers', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const { rows: lr } = await query('SELECT * FROM t2t_app_listings WHERE id = $1', [Number(b.materialId)]);
  if (!lr[0]) return res.status(404).json({ error: 'Listing not found' });
  const qty = Number(b.quantityKg || lr[0].available_quantity_kg);
  const price = Number(b.offeredPricePerKg ?? lr[0].price_per_kg);
  const total = Math.round(qty * price);
  const { rows } = await query(
    'INSERT INTO t2t_app_offers (material_id, buyer_id, seller_id, quantity_kg, offered_price_per_kg, total_amount, message) VALUES ($1,1,$2,$3,$4,$5,$6) RETURNING *',
    [lr[0].id, lr[0].owner_id || 2, qty, price, total, b.message || null],
  );
  await logEvent('offer.created', 'offer', rows[0].id, `OFF-${rows[0].id}`, `Offer for ${qty} kg ${lr[0].title}`);
  res.json(mapOffer(rows[0]));
}));

app.post('/api/offers/:id/accept', asyncRoute(async (req, res) => {
  const offerId = Number(req.params.id);
  const { rows: orows } = await query('SELECT * FROM t2t_app_offers WHERE id = $1', [offerId]);
  const off = orows[0];
  if (!off) return res.status(404).json({ error: 'Offer not found' });
  await query("UPDATE t2t_app_offers SET status = 'accepted' WHERE id = $1", [offerId]);
  await query('UPDATE t2t_app_listings SET available_quantity_kg = GREATEST(0, available_quantity_kg - $1) WHERE id = $2', [off.quantity_kg, off.material_id]);
  const { rows: lrows } = await query('SELECT * FROM t2t_app_listings WHERE id = $1', [off.material_id]);
  const listing = lrows[0];
  const orderCode = `T2T-ORD-${Date.now().toString().slice(-5)}`;
  const { rows: ord } = await query(
    'INSERT INTO t2t_app_orders (order_code, material_id, offer_id, buyer_id, seller_id, quantity_kg, unit_price_per_kg, total_amount, status) VALUES ($1,$2,$3,$4,$5,$6,$7,$8,\'confirmed\') RETURNING *',
    [orderCode, off.material_id, offerId, off.buyer_id, off.seller_id, off.quantity_kg, off.offered_price_per_kg, off.total_amount],
  );
  const txCode = `TXN-${Date.now().toString().slice(-5)}`;
  await query(
    'INSERT INTO t2t_app_transactions (transaction_code, order_id, buyer_id, seller_id, material_id, amount, status, co2_saved_kg, material_title, material_category, order_code) VALUES ($1,$2,$3,$4,$5,$6,\'pending\',$7,$8,$9,$10)',
    [txCode, ord[0].id, off.buyer_id, off.seller_id, off.material_id, off.total_amount, Math.round(Number(off.quantity_kg) * co2For(listing?.material)), listing?.title || null, listing?.material || null, orderCode],
  );
  const trk = `T2T-${Date.now().toString().slice(-5)}`;
  await query(
    'INSERT INTO t2t_app_pickups (tracking_id, address, materials, estimated_kg, estimated_payout, slot, status, collector_name, requester_id, order_id) VALUES ($1,$2,$3::jsonb,$4,$5,\'Tomorrow, 08:00 – 10:30\',\'pending\',\'Unassigned\',$6,$7)',
    [trk, listing?.location || 'Hyderabad Corridor', JSON.stringify([listing?.material || 'carton waste']), off.quantity_kg, off.total_amount, off.buyer_id, ord[0].id],
  );
  await logEvent('offer.accepted', 'order', ord[0].id, orderCode, `Offer #${offerId} accepted; pickup ${trk} created.`);
  res.json(mapOrder(ord[0]));
}));

app.post('/api/offers/:id/reject', asyncRoute(async (req, res) => {
  const { rows } = await query("UPDATE t2t_app_offers SET status = 'rejected' WHERE id = $1 RETURNING *", [Number(req.params.id)]);
  if (!rows[0]) return res.status(404).json({ error: 'Offer not found' });
  await logEvent('offer.rejected', 'offer', rows[0].id, `OFF-${rows[0].id}`, `Offer #${rows[0].id} rejected`);
  res.json(mapOffer(rows[0]));
}));

app.get('/api/orders', asyncRoute(async (_req, res) => {
  const { rows } = await query(`
    SELECT o.*, b.full_name AS buyer_name, s.full_name AS seller_name, l.title AS material_title
    FROM t2t_app_orders o
    LEFT JOIN t2t_app_users b ON b.id = o.buyer_id
    LEFT JOIN t2t_app_users s ON s.id = o.seller_id
    LEFT JOIN t2t_app_listings l ON l.id = o.material_id
    ORDER BY o.created_at DESC
  `);
  res.json(rows.map(mapOrder));
}));

app.patch('/api/orders/:id/status', asyncRoute(async (req, res) => {
  const { rows } = await query('UPDATE t2t_app_orders SET status = $1 WHERE id = $2 RETURNING *', [String(req.body?.status), Number(req.params.id)]);
  if (!rows[0]) return res.status(404).json({ error: 'Order not found' });
  await logEvent('order.status_updated', 'order', rows[0].id, rows[0].order_code, `Order moved to ${rows[0].status}`);
  res.json(mapOrder(rows[0]));
}));

// =========================================================================
// Pickups, Collectors, Tracking & QR Traceability
// =========================================================================
app.get('/api/collectors', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_collectors ORDER BY id');
  res.json(rows.map((r) => ({
    id: `col-${r.id}`,
    numericId: r.id,
    name: r.name,
    zone: r.zone,
    vehicle: r.vehicle,
    rating: Number(r.rating),
    completedPickups: r.completed_pickups,
    etaMin: r.eta_min,
    accepts: r.accepts ?? [],
    verified: r.verified,
  })));
}));

app.get('/api/pickups', asyncRoute(async (req, res) => {
  const status = req.query.status ? String(req.query.status) : null;
  const { rows } = status
    ? await query('SELECT * FROM t2t_app_pickups WHERE status = $1 ORDER BY created_at DESC', [status])
    : await query('SELECT * FROM t2t_app_pickups ORDER BY created_at DESC');
  res.json(rows.map(mapPickup));
}));

app.post('/api/pickups', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const mats = Array.isArray(b.materials) && b.materials.length ? b.materials : ['carton waste'];
  const estKg = Number(b.estimatedKg || 0);
  const avgRate = mats.reduce((a, m) => a + (META[m]?.avgRatePerKg ?? 10), 0) / mats.length;
  const trk = `T2T-${Date.now().toString().slice(-6)}`;
  const { rows } = await query(
    `INSERT INTO t2t_app_pickups (tracking_id, address, materials, estimated_kg, estimated_payout, slot, status, collector_name, requester_id)
     VALUES ($1,$2,$3::jsonb,$4,$5,$6,'pending','HYD-07 EV Fleet',1) RETURNING *`,
    [trk, b.address, JSON.stringify(mats), estKg, Math.round(avgRate * estKg), b.slot || 'Tomorrow, 08:00 – 10:30'],
  );
  const checkpoints = [
    { step: 0, title: 'Your scrap logged', location: b.address, timestamp: new Date().toLocaleString('en-IN'), note: b.notes || `Booked for ${rows[0].slot}`, done: true },
    { step: 1, title: 'Picked up', location: 'En route', timestamp: 'Pending', note: 'Assigned to HYD-07 EV Fleet', done: false },
    { step: 2, title: 'Sorted & graded', location: 'East Rail Sorting Yard', timestamp: 'Pending', note: 'Optical sort & moisture check.', done: false },
    { step: 3, title: 'Recycled at mill', location: 'Verified mill', timestamp: 'Pending', note: 'Scale-ticket verified.', done: false },
    { step: 4, title: 'Made new', location: 'Circular line', timestamp: 'Pending', note: 'Closed-loop output confirmed.', done: false },
  ];
  await query(
    `INSERT INTO t2t_app_trace_records (tracking_id, material, weight_kg, origin, collector, destination, current_step, co2_saved_kg, checkpoints)
     VALUES ($1,$2,$3,$4,'HYD-07 EV Fleet','East Rail Sorting Yard',0,$5,$6::jsonb)`,
    [trk, mats[0], estKg, b.address, Math.round(estKg * co2For(mats[0])), JSON.stringify(checkpoints)],
  );
  await query('INSERT INTO t2t_app_trace_history (tracking_id, action, note) VALUES ($1,$2,$3)', [trk, 'pickup.booked', `${estKg} kg at ${b.address}`]);
  await logEvent('pickup.booked', 'pickup', rows[0].id, trk, `Pickup booked for ${estKg} kg ${mats.join(', ')}`);
  res.json(mapPickup(rows[0]));
}));

app.post('/api/pickups/:id/claim', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const { rows } = await query("UPDATE t2t_app_pickups SET status='accepted', status_step=1, collector_name='HYD-07 EV Fleet' WHERE id=$1 RETURNING *", [id]);
  if (!rows[0]) return res.status(404).json({ error: 'Pickup not found' });
  await logEvent('pickup.accepted', 'pickup', id, rows[0].tracking_id, 'Pickup claimed by HYD-07 EV Fleet');
  res.json(mapPickup(rows[0]));
}));

app.patch('/api/pickups/:id/status', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const status = String(req.body?.status || 'in_progress');
  const stepMap = { pending: 0, assigned: 0, accepted: 1, in_progress: 1, in_transit: 1, picked_up: 2, collected: 2, delivered: 3, completed: 4 };
  const step = stepMap[status] ?? 1;
  const { rows } = await query(
    `UPDATE t2t_app_pickups SET status=$1, status_step=$2, completed_at = CASE WHEN $1='completed' THEN NOW() ELSE completed_at END WHERE id=$3 RETURNING *`,
    [status, step, id],
  );
  if (!rows[0]) return res.status(404).json({ error: 'Pickup not found' });
  await query('INSERT INTO t2t_app_trace_history (tracking_id, action, note) VALUES ($1,$2,$3)', [rows[0].tracking_id, `pickup.${status}`, `Status updated to ${status}`]);
  await logEvent(`pickup.${status}`, 'pickup', id, rows[0].tracking_id, `Pickup moved to ${status}`);
  res.json(mapPickup(rows[0]));
}));

app.post('/api/pickups/:id/assign', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const { collectorId, vehicleId } = req.body ?? {};
  const { rows: col } = await query('SELECT name FROM t2t_app_collectors WHERE id = $1', [Number(collectorId)]);
  const { rows: veh } = vehicleId ? await query('SELECT registration_number FROM t2t_app_vehicles WHERE id = $1', [Number(vehicleId)]) : { rows: [] };
  const { rows } = await query(
    `UPDATE t2t_app_pickups SET status='assigned', collector_name=$1, vehicle_id=$2, vehicle_registration=$3 WHERE id=$4 RETURNING *`,
    [col[0]?.name || 'Assigned collector', vehicleId ?? null, veh[0]?.registration_number ?? null, id],
  );
  if (!rows[0]) return res.status(404).json({ error: 'Pickup not found' });
  await logEvent('pickup.assigned', 'pickup', id, rows[0].tracking_id, `Assigned to ${rows[0].collector_name}`);
  res.json(mapPickup(rows[0]));
}));

app.post('/api/pickups/:id/receiver-confirm', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const { rows } = await query("UPDATE t2t_app_pickups SET status='completed', status_step=4, receiver_confirmed_at=NOW(), completed_at=NOW() WHERE id=$1 RETURNING *", [id]);
  if (!rows[0]) return res.status(404).json({ error: 'Pickup not found' });
  await logEvent('pickup.receipt_confirmed', 'pickup', id, rows[0].tracking_id, 'Receiver confirmed delivery receipt.');
  res.json(mapPickup(rows[0]));
}));

app.post('/api/pickups/:id/verify-quantity', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const { verifiedWeightKg, notes = '' } = req.body ?? {};
  const { rows: pkRows } = await query('SELECT * FROM t2t_app_pickups WHERE id = $1', [id]);
  if (!pkRows[0]) return res.status(404).json({ error: 'Pickup not found' });
  const pk = pkRows[0];
  const vKg = Number(verifiedWeightKg);
  const cKg = Number(pk.estimated_kg);
  const status = Math.abs(vKg - cKg) <= cKg * 0.05 ? 'verified' : 'discrepancy';
  const { rows: vr } = await query(
    'INSERT INTO t2t_app_pickup_verifications (pickup_id, verified_weight_kg, claimed_weight_kg, status, notes) VALUES ($1,$2,$3,$4,$5) RETURNING *',
    [id, vKg, cKg, status, notes],
  );
  await query('INSERT INTO t2t_app_trace_history (tracking_id, action, note) VALUES ($1,$2,$3)', [pk.tracking_id, 'quantity.verified', `${vKg} kg vs ${cKg} kg (${status})`]);
  await logEvent('pickup.quantity_verified', 'pickup', id, pk.tracking_id, `Verified ${vKg} kg vs ${cKg} kg (${status})`);
  res.json({
    verification: { status, verifiedWeightKg: vKg, claimedWeightKg: cKg, notes, at: vr[0].created_at },
    pickup: mapPickup(pk),
  });
}));

app.get('/api/pickups/:id/tracking', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const { rows: pkRows } = await query('SELECT * FROM t2t_app_pickups WHERE id = $1', [id]);
  if (!pkRows[0]) return res.status(404).json({ error: 'Pickup not found' });
  const pk = mapPickup(pkRows[0]);
  const { rows: hist } = await query('SELECT * FROM t2t_app_trace_history WHERE tracking_id = $1 ORDER BY created_at ASC', [pk.trackingId]);
  const { rows: ver } = await query('SELECT * FROM t2t_app_pickup_verifications WHERE pickup_id = $1 ORDER BY created_at DESC', [id]);
  res.json({
    pickup: pk,
    assignment: { collectorName: pk.collectorName, vehicleRegistration: pk.vehicleRegistration },
    collector: { name: pk.collectorName, collectorType: 'ev_fleet', phone: '+91 98480 00005' },
    qr: { trackingId: pk.trackingId, status: 'active' },
    events: hist.map((h) => ({ timestamp: h.created_at, stage: h.action, label: h.action.replace(/\./g, ' '), note: h.note, weightKg: pk.estimatedKg, location: pk.address })),
    verifications: ver,
    trackingMode: 'postgres_custody_log',
    liveGpsAvailable: false,
    note: 'Backed by PostgreSQL custody timeline.',
  });
}));

// Traceability & Batch QR
app.get('/api/traceability', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_trace_records ORDER BY created_at DESC');
  res.json(rows.map((r) => ({
    trackingId: r.tracking_id,
    material: r.material,
    weightKg: Number(r.weight_kg),
    origin: r.origin,
    collector: r.collector,
    destination: r.destination,
    currentStep: r.current_step,
    co2SavedKg: Number(r.co2_saved_kg),
    checkpoints: r.checkpoints ?? [],
  })));
}));

app.get('/api/traceability/:trackingId/history', asyncRoute(async (req, res) => {
  const { rows } = await query('SELECT action, note, created_at AS at FROM t2t_app_trace_history WHERE tracking_id = $1 ORDER BY created_at DESC', [req.params.trackingId]);
  res.json(rows);
}));

app.get('/api/traceability/:trackingId', asyncRoute(async (req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_trace_records WHERE tracking_id = $1', [req.params.trackingId]);
  if (!rows[0]) return res.status(404).json({ error: 'Not found' });
  const r = rows[0];
  res.json({
    trackingId: r.tracking_id, material: r.material, weightKg: Number(r.weight_kg),
    origin: r.origin, collector: r.collector, destination: r.destination,
    currentStep: r.current_step, co2SavedKg: Number(r.co2_saved_kg), checkpoints: r.checkpoints ?? [],
  });
}));

app.post('/api/traceability/qr', asyncRoute(async (req, res) => {
  const { categorySlug, weightKg, origin, destination = 'Secunderabad Polymer Mill (D2)' } = req.body ?? {};
  const trk = `T2T-QR-${Date.now().toString().slice(-6)}`;
  const mat = slugFor(categorySlug);
  const checkpoints = [
    { step: 0, title: 'Batch QR issued', location: origin, timestamp: new Date().toLocaleString('en-IN'), note: `${weightKg} kg ${categorySlug} tagged.`, done: true },
    { step: 1, title: 'Picked up', location: 'Pending scan', timestamp: 'Pending', note: 'Awaiting single-use QR handover.', done: false },
    { step: 2, title: 'Sorted & graded', location: 'East Rail Sorting Yard', timestamp: 'Pending', note: 'Impurity check.', done: false },
    { step: 3, title: 'Recycled at mill', location: destination, timestamp: 'Pending', note: 'Output proof pending.', done: false },
    { step: 4, title: 'Made new', location: 'Circular line', timestamp: 'Pending', note: 'Batch certificate pending.', done: false },
  ];
  await query(
    'INSERT INTO t2t_app_trace_records (tracking_id, material, weight_kg, origin, collector, destination, current_step, co2_saved_kg, checkpoints) VALUES ($1,$2,$3,$4,\'HYD-07 EV Fleet\',$5,0,$6,$7::jsonb)',
    [trk, mat, Number(weightKg), origin, destination, Math.round(Number(weightKg) * co2For(mat)), JSON.stringify(checkpoints)],
  );
  await query('INSERT INTO t2t_app_trace_history (tracking_id, action, note) VALUES ($1,$2,$3)', [trk, 'qr.generated', `${weightKg} kg ${categorySlug}`]);
  await logEvent('qr.generated', 'trace', null, trk, `Batch QR generated for ${weightKg} kg ${categorySlug}`);
  res.json({ trackingId: trk, categorySlug, weightKg: Number(weightKg), origin, destination });
}));

app.post('/api/traceability/transfer', asyncRoute(async (req, res) => {
  const { trackingId, quantityKg, fromLocation, toLocation, transferType = 'custody.transfer', notes = '' } = req.body ?? {};
  const note = `${quantityKg} kg: ${fromLocation} -> ${toLocation}${notes ? ` (${notes})` : ''}`;
  await query('UPDATE t2t_app_trace_records SET current_step = LEAST(4, current_step + 1) WHERE tracking_id = $1', [trackingId]);
  await query('INSERT INTO t2t_app_trace_history (tracking_id, action, note) VALUES ($1,$2,$3)', [trackingId, transferType, note]);
  await logEvent('trace.transfer', 'trace', null, trackingId, note);
  res.json({ success: true, trackingId, action: transferType, note });
}));

app.post('/api/traceability/split', asyncRoute(async (req, res) => {
  const { parentBatchId, splitWeightKg, reason } = req.body ?? {};
  const trk = `T2T-SPL-${Date.now().toString().slice(-6)}`;
  await logEvent('trace.split', 'trace', Number(parentBatchId) || null, trk, `Split ${splitWeightKg} kg from batch #${parentBatchId}: ${reason}`);
  res.json({ id: Date.now(), trackingId: trk, parentBatchId, splitWeightKg, reason });
}));

// Single-use QR Challenges (real DB-backed expiry & replay blocking!)
app.post('/api/qr-challenges', asyncRoute(async (req, res) => {
  const { allocation = 'HYD-07 · BOARDS-v1.0', stop = 'W1 Balanagar → Begumpet (D1)', weightGrams = 200000, ttlSeconds = 120 } = req.body ?? {};
  const code = crypto.randomBytes(3).toString('hex').toUpperCase();
  const { rows } = await query(
    `INSERT INTO t2t_app_qr_challenges (code, allocation, stop, weight_grams, expires_at)
     VALUES ($1,$2,$3,$4,NOW() + ($5 || ' seconds')::interval) RETURNING *`,
    [code, allocation, stop, Number(weightGrams), String(ttlSeconds)],
  );
  await logEvent('qr.challenge_issued', 'qr_challenge', null, code, `Issued single-use QR ${code} for ${allocation} (${weightGrams} g)`);
  res.json(rows[0]);
}));

app.post('/api/qr-challenges/:code/expire', asyncRoute(async (req, res) => {
  const code = String(req.params.code).toUpperCase();
  const { rows } = await query("UPDATE t2t_app_qr_challenges SET expires_at = NOW() - interval '1 second' WHERE code = $1 RETURNING *", [code]);
  await logEvent('qr.challenge_expired', 'qr_challenge', null, code, `Challenge ${code} expired before dual sign-off`);
  res.json(rows[0] || { code, expired: true });
}));

app.post('/api/qr-challenges/:code/sign', asyncRoute(async (req, res) => {
  const code = String(req.params.code).toUpperCase();
  const party = req.body?.party === 'Inspector' ? 'Inspector' : 'Driver';
  const { rows } = await query('SELECT * FROM t2t_app_qr_challenges WHERE code = $1', [code]);
  if (!rows[0]) return res.status(404).json({ error: `Challenge ${code} not found.` });
  const c = rows[0];
  if (new Date(c.expires_at).getTime() <= Date.now()) {
    await logEvent('qr.expired_attempt', 'qr_challenge', null, code, `Blocked expired QR attempt on ${code} by ${party}`);
    return res.status(410).json({ error: 'Challenge expired (>120 s). Anomaly logged in PostgreSQL — issue a fresh QR.' });
  }
  if (c.consumed) {
    await logEvent('qr.replay_blocked', 'qr_challenge', null, code, `Blocked replay reuse of consumed QR ${code} by ${party}`);
    return res.status(409).json({ error: `Code ${code} was already consumed. Replay blocked and logged.` });
  }
  const driverSigned = party === 'Driver' ? true : c.driver_signed;
  const inspectorSigned = party === 'Inspector' ? true : c.inspector_signed;
  const consumed = driverSigned && inspectorSigned;
  const { rows: updated } = await query(
    'UPDATE t2t_app_qr_challenges SET driver_signed=$1, inspector_signed=$2, consumed=$3 WHERE code=$4 RETURNING *',
    [driverSigned, inspectorSigned, consumed, code],
  );
  await logEvent(consumed ? 'handover.qr_completed' : 'handover.qr_partial_sign', 'qr_challenge', null, code, consumed ? `Dual handover completed (${code}). Custody transferred & QR invalidated.` : `${party} signed challenge ${code}.`);
  res.json(updated[0]);
}));

// Photo SHA-256 duplicate registry
app.post('/api/photos/check-digest', asyncRoute(async (req, res) => {
  const { digest, label = 'upload' } = req.body ?? {};
  const { rows } = await query('SELECT * FROM t2t_app_photo_digests WHERE digest = $1', [digest]);
  if (rows[0]) {
    await logEvent('photo.duplicate_detected', 'photo', null, String(digest).slice(0, 12), `Duplicate photo SHA-256 detected (${label})`);
    return res.json({ duplicate: true, firstSeenAt: rows[0].created_at });
  }
  await query('INSERT INTO t2t_app_photo_digests (digest, label) VALUES ($1,$2)', [digest, label]);
  await logEvent('photo.verified_unique', 'photo', null, String(digest).slice(0, 12), `EXIF-stripped unique photo logged (${label})`);
  res.json({ duplicate: false });
}));

// =========================================================================
// Explainable AI Waste Segregation, Recognition & Domain Assistants
// =========================================================================
function mapAiAnalysis(r) {
  return {
    id: r.id,
    analysisCode: r.analysis_code,
    domain: r.domain,
    referenceId: r.reference_id,
    inputText: r.input_text,
    hasImage: r.has_image,
    imageDigest: r.image_digest,
    provider: r.provider,
    model: r.model,
    primaryLabel: r.primary_label,
    categorySlug: r.category_slug,
    confidence: Number(r.confidence),
    confidenceBand: r.confidence_band,
    policyStatus: r.policy_status,
    safetyOverride: r.safety_override,
    segregation: r.segregation ?? {},
    xai: r.xai ?? {},
    priceEstimate: r.price_estimate ?? null,
    co2SavedKg: Number(r.co2_saved_kg || 0),
    humanFeedback: r.human_feedback,
    humanOverrideLabel: r.human_override_label,
    humanNotes: r.human_notes,
    feedbackAt: r.feedback_at,
    createdAt: r.created_at,
  };
}

app.post('/api/ai/classify', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const text = `${b.title || ''} ${b.description || ''} ${b.categoryHint || ''}`.trim();
  const qty = Math.max(1, Number(b.quantityKg || 100));
  const grade = String(b.grade || 'Sorted');
  const domain = String(b.domain || 'segregation');
  const referenceId = b.referenceId ? String(b.referenceId) : null;
  const imageDigest = b.imageDigest ? String(b.imageDigest) : null;
  const photo = b.photo || null;
  const language = ['en', 'te', 'hi'].includes(b.language) ? b.language : 'en';

  const result = await analyzeWaste({ text, photo, quantityKg: qty, grade, condition: String(b.condition || 'Sorted'), language });
  const code = `AI-${Date.now().toString().slice(-6)}-${Math.floor(Math.random() * 90 + 10)}`;
  const co2Total = Math.round(result.estimatedCo2SavedPerKg * qty);

  const { rows } = await query(
    `INSERT INTO t2t_app_ai_analyses (
      analysis_code, domain, reference_id, input_text, has_image, image_digest,
      provider, model, primary_label, category_slug, confidence, confidence_band,
      policy_status, safety_override, segregation, xai, price_estimate, co2_saved_kg
    ) VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13,$14,$15::jsonb,$16::jsonb,$17::jsonb,$18)
    RETURNING *`,
    [
      code, domain, referenceId, text || '(image upload)', result.hasImage, imageDigest,
      result.provider, result.model, result.suggestedName, result.categorySlug,
      result.confidence, result.confidenceBand, result.primaryPath, result.safetyOverride,
      JSON.stringify(result.segregation), JSON.stringify(result.xai),
      JSON.stringify(result.priceEstimate), co2Total,
    ],
  );

  await logEvent(
    'ai.screened',
    'ai_analysis',
    rows[0].id,
    code,
    `[${domain}] ${result.provider}: "${(text || 'image').slice(0, 60)}" -> ${result.suggestedName} (${result.primaryPath}, ${Math.round(result.confidence * 100)}%)`,
    { hasImage: result.hasImage, binColor: result.segregation.binColor, safetyOverride: result.safetyOverride },
  );

  res.json({
    ...result,
    analysisId: rows[0].id,
    analysisCode: code,
    policyStatus: result.primaryPath,
    co2SavedKg: co2Total,
    createdAt: rows[0].created_at,
  });
}));

app.get('/api/ai/analyses', asyncRoute(async (req, res) => {
  const { domain, policyStatus, limit = '40' } = req.query;
  const clauses = [];
  const params = [];
  if (domain && domain !== 'all') { params.push(String(domain)); clauses.push(`domain = $${params.length}`); }
  if (policyStatus && policyStatus !== 'all') { params.push(String(policyStatus)); clauses.push(`policy_status = $${params.length}`); }
  params.push(Math.min(100, Math.max(1, Number(limit) || 40)));
  const { rows } = await query(
    `SELECT * FROM t2t_app_ai_analyses ${clauses.length ? 'WHERE ' + clauses.join(' AND ') : ''} ORDER BY created_at DESC LIMIT $${params.length}`,
    params,
  );
  res.json(rows.map(mapAiAnalysis));
}));

app.post('/api/ai/analyses/:id/feedback', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const { decision = 'confirmed', overrideLabel = null, notes = '' } = req.body ?? {};
  const allowed = ['confirmed', 'overridden', 'escalated'];
  const fb = allowed.includes(decision) ? decision : 'confirmed';
  const { rows } = await query(
    `UPDATE t2t_app_ai_analyses
     SET human_feedback=$1, human_override_label=$2, human_notes=$3, feedback_at=NOW()
     WHERE id=$4 RETURNING *`,
    [fb, overrideLabel || null, notes || null, id],
  );
  if (!rows[0]) return res.status(404).json({ error: 'Analysis not found' });
  await logEvent(
    `ai.feedback_${fb}`,
    'ai_analysis',
    id,
    rows[0].analysis_code,
    `Human ${fb} AI analysis ${rows[0].analysis_code}${overrideLabel ? ` -> ${overrideLabel}` : ''}${notes ? ` (${notes})` : ''}`,
  );
  res.json(mapAiAnalysis(rows[0]));
}));

app.get('/api/ai/calibration', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT domain, provider, category_slug, confidence, policy_status, safety_override, has_image, human_feedback FROM t2t_app_ai_analyses');
  const total = rows.length;
  const geminiCount = rows.filter((r) => String(r.provider).toLowerCase().includes('gemini')).length;
  const imageCount = rows.filter((r) => r.has_image).length;
  const specialistCount = rows.filter((r) => r.policy_status === 'Route to specialist').length;
  const safetyOverrides = rows.filter((r) => r.safety_override).length;
  const reviewed = rows.filter((r) => r.human_feedback);
  const confirmed = reviewed.filter((r) => r.human_feedback === 'confirmed' || r.human_feedback === 'escalated').length;
  const overridden = reviewed.filter((r) => r.human_feedback === 'overridden').length;
  const avgConfidence = total ? Number((rows.reduce((a, r) => a + Number(r.confidence || 0), 0) / total).toFixed(2)) : 0;
  const agreementRate = reviewed.length ? Number((confirmed / reviewed.length).toFixed(2)) : null;

  const byCat = {};
  const byDomain = {};
  for (const r of rows) {
    byCat[r.category_slug] = (byCat[r.category_slug] || 0) + 1;
    byDomain[r.domain] = (byDomain[r.domain] || 0) + 1;
  }
  const bins = [
    { label: '0–50%', count: rows.filter((r) => Number(r.confidence) < 0.5).length },
    { label: '50–70%', count: rows.filter((r) => Number(r.confidence) >= 0.5 && Number(r.confidence) < 0.7).length },
    { label: '70–85%', count: rows.filter((r) => Number(r.confidence) >= 0.7 && Number(r.confidence) < 0.85).length },
    { label: '85–100%', count: rows.filter((r) => Number(r.confidence) >= 0.85).length },
  ];

  res.json({
    total,
    geminiCount,
    fallbackCount: total - geminiCount,
    imageCount,
    specialistCount,
    safetyOverrides,
    reviewedCount: reviewed.length,
    confirmedCount: confirmed,
    overriddenCount: overridden,
    agreementRate,
    avgConfidence,
    abstentionRate: total ? Number((rows.filter((r) => Number(r.confidence) < 0.72 || r.policy_status === 'Hold').length / total).toFixed(2)) : 0,
    byCategory: Object.entries(byCat).map(([category, count]) => ({ category, label: WASTE_META[category]?.label || category, count })),
    byDomain: Object.entries(byDomain).map(([domain, count]) => ({ domain, count })),
    confidenceBins: bins,
    hasGeminiConfigured: Boolean(getGeminiKey()),
  });
}));

app.post('/api/ai/quality-assess', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const result = await assessQuality({
    materialSlug: b.materialSlug || 'plastic waste',
    grossKg: Number(b.grossKg || 0),
    tareKg: Number(b.tareKg || 0),
    impurityBp: Number(b.impurityBp || 0),
    uncertaintyBp: Number(b.uncertaintyBp || 0),
    moisturePct: Number(b.moisturePct || 0),
    notes: String(b.notes || ''),
    photo: b.photo || null,
    language: ['en', 'te', 'hi'].includes(b.language) ? b.language : 'en',
  });
  const code = `AIQ-${Date.now().toString().slice(-6)}`;
  const { rows } = await query(
    `INSERT INTO t2t_app_ai_analyses (
      analysis_code, domain, reference_id, input_text, has_image, image_digest,
      provider, model, primary_label, category_slug, confidence, confidence_band,
      policy_status, safety_override, segregation, xai, co2_saved_kg
    ) VALUES ($1,'quality',$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13,$14::jsonb,$15::jsonb,0)
    RETURNING *`,
    [
      code, b.referenceId || null, `${b.materialSlug} · ${b.impurityBp}±${b.uncertaintyBp} bp · ${b.notes || ''}`,
      result.hasImage, b.imageDigest || null, result.provider, result.model,
      result.primaryLabel, result.categorySlug, result.confidence, result.confidenceBand,
      result.policyStatus, result.safetyOverride, JSON.stringify(result.segregation), JSON.stringify(result.xai),
    ],
  );
  await logEvent('ai.quality_assessed', 'ai_analysis', rows[0].id, code, `AI Quality Check ${code}: ${result.gateDecision.toUpperCase()} (${b.impurityBp}±${b.uncertaintyBp} bp)`);
  res.json({
    analysisId: rows[0].id,
    analysisCode: code,
    categorySlug: result.categorySlug,
    suggestedName: result.primaryLabel,
    confidence: result.confidence,
    confidenceBand: result.confidenceBand,
    primaryPath: result.policyStatus,
    policyStatus: result.policyStatus,
    gateDecision: result.gateDecision,
    netKg: result.netKg,
    rationale: result.xai.summary,
    provider: result.provider,
    model: result.model,
    safetyOverride: result.safetyOverride,
    hasImage: result.hasImage,
    segregation: result.segregation,
    xai: result.xai,
    estimatedCo2SavedPerKg: WASTE_META[result.categorySlug]?.co2Factor ?? 1.2,
    co2SavedKg: Math.round((WASTE_META[result.categorySlug]?.co2Factor ?? 1.2) * result.netKg),
  });
}));

app.post('/api/ai/match-explain', asyncRoute(async (req, res) => {
  const reqId = Number(req.body?.requirementId);
  const { rows: reqRows } = reqId
    ? await query('SELECT * FROM t2t_app_requirements WHERE id = $1', [reqId])
    : await query('SELECT * FROM t2t_app_requirements ORDER BY created_at DESC LIMIT 1');
  if (!reqRows[0]) return res.status(404).json({ error: 'No buyer requirement found.' });
  const [{ rows: listings }, { rows: collectors }] = await Promise.all([
    query("SELECT * FROM t2t_app_listings WHERE status = 'active'"),
    query('SELECT * FROM t2t_app_collectors'),
  ]);
  const explained = await explainMatches(reqRows[0], listings, collectors, ['en', 'te', 'hi'].includes(req.body?.language) ? req.body.language : 'en');
  const code = `AIM-${Date.now().toString().slice(-6)}`;
  await query(
    `INSERT INTO t2t_app_ai_analyses (
      analysis_code, domain, reference_id, input_text, has_image, provider, model,
      primary_label, category_slug, confidence, confidence_band, policy_status, safety_override,
      segregation, xai, co2_saved_kg
    ) VALUES ($1,'matching',$2,$3,false,$4,'matcher-v1',$5,$6,0.88,'high','Eligible to list',false,'{}'::jsonb,$7::jsonb,0)`,
    [code, `REQ-${reqRows[0].id}`, reqRows[0].title, explained.provider, `Match Plan · ${explained.fillPct}% filled`, aiSlugFor(reqRows[0].category_slug), JSON.stringify({ summary: explained.summary, poolingAdvice: explained.poolingAdvice })],
  );
  await logEvent('ai.match_explained', 'requirement', reqRows[0].id, code, `AI explained supplier matching for ${reqRows[0].title} (${explained.fillPct}% fill)`);
  res.json({ analysisCode: code, ...explained });
}));

app.post('/api/ai/cnd-assess', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const tonnes = Number(b.tonnes || 0);
  const purityPct = Number(b.purityPct || 0);
  const soilPct = Number(b.soilPct || 0);
  const metalPct = Number(b.metalPct || 0);
  const hazardFlag = Boolean(b.hazardFlag);
  const notes = String(b.notes || '');
  const state = hazardFlag ? 'Route to specialist' : purityPct < 92 || soilPct > 5 || metalPct > 5 ? 'Hold' : 'Eligible to list';
  const result = await analyzeWaste({
    text: `Construction & demolition rubble ${tonnes}t, inert purity ${purityPct}%, soil ${soilPct}%, metal ${metalPct}%, hazardFlag=${hazardFlag}. ${notes}`,
    photo: b.photo || null,
    quantityKg: Math.max(1, tonnes * 1000),
    grade: purityPct >= 92 ? 'Grade A' : 'Grade B',
    condition: hazardFlag ? 'Hazardous' : 'Bulk rubble',
    language: ['en', 'te', 'hi'].includes(b.language) ? b.language : 'en',
  });
  const finalPolicy = hazardFlag ? 'Route to specialist' : state;
  const code = `AICND-${Date.now().toString().slice(-5)}`;
  const { rows } = await query(
    `INSERT INTO t2t_app_ai_analyses (
      analysis_code, domain, reference_id, input_text, has_image, provider, model,
      primary_label, category_slug, confidence, confidence_band, policy_status, safety_override,
      segregation, xai, co2_saved_kg
    ) VALUES ($1,'cnd',$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13::jsonb,$14::jsonb,$15)
    RETURNING *`,
    [
      code, `CND-${tonnes}T`, `C&D ${tonnes}t · purity ${purityPct}% · soil ${soilPct}% · metal ${metalPct}%`,
      result.hasImage, result.provider, result.model, `C&D Bulk Lot (${tonnes} t) · ${finalPolicy}`,
      hazardFlag ? 'e-waste' : 'residual waste', result.confidence, result.confidenceBand,
      finalPolicy, hazardFlag, JSON.stringify({ ...result.segregation, binColor: hazardFlag ? 'Red' : state === 'Hold' ? 'Black' : 'Blue', binName: hazardFlag ? 'Asbestos / Hazardous Specialist' : state === 'Hold' ? 'Quarantine Re-Sort Bay' : 'C&D Inert Aggregate Stream' }),
      JSON.stringify({
        ...result.xai,
        featureAttributions: [
          { feature: `Inert purity ${purityPct}% (min 92%)`, kind: 'metric', impact: purityPct >= 92 ? 85 : -70, direction: purityPct >= 92 ? 'supports' : 'opposes', explanation: purityPct >= 92 ? 'Meets recycled aggregate specification.' : 'Below 92% gate — triggers Hold.' },
          { feature: `Soil ${soilPct}% / Metal ${metalPct}% (max 5%)`, kind: 'metric', impact: soilPct <= 5 && metalPct <= 5 ? 60 : -65, direction: soilPct <= 5 && metalPct <= 5 ? 'supports' : 'opposes', explanation: 'Elevated soil/rebar contaminates crushing plants.' },
          ...(hazardFlag ? [{ feature: 'Asbestos / hazard flag active', kind: 'policy', impact: 100, direction: 'override', explanation: 'Blocks public listing; specialist abatement required.' }] : []),
        ],
      }),
      Math.round(tonnes * 180),
    ],
  );
  await logEvent('ai.cnd_assessed', 'ai_analysis', rows[0].id, code, `C&D AI check ${code}: ${finalPolicy} (${tonnes}t, purity ${purityPct}%)`);
  res.json({
    ...result,
    analysisId: rows[0].id,
    analysisCode: code,
    primaryPath: finalPolicy,
    policyStatus: finalPolicy,
    safetyOverride: hazardFlag,
    suggestedName: `C&D Bulk Lot (${tonnes} t)`,
    segregation: { ...result.segregation, binColor: hazardFlag ? 'Red' : state === 'Hold' ? 'Black' : 'Blue' },
    xai: {
      ...result.xai,
      featureAttributions: [
        { feature: `Inert purity ${purityPct}% (min 92%)`, kind: 'metric', impact: purityPct >= 92 ? 85 : -70, direction: purityPct >= 92 ? 'supports' : 'opposes', explanation: purityPct >= 92 ? 'Meets recycled aggregate specification.' : 'Below 92% gate — triggers Hold.' },
        { feature: `Soil ${soilPct}% / Metal ${metalPct}% (max 5%)`, kind: 'metric', impact: soilPct <= 5 && metalPct <= 5 ? 60 : -65, direction: soilPct <= 5 && metalPct <= 5 ? 'supports' : 'opposes', explanation: 'Elevated soil/rebar contaminates crushing plants.' },
        ...(hazardFlag ? [{ feature: 'Asbestos / hazard flag active', kind: 'policy', impact: 100, direction: 'override', explanation: 'Blocks public listing; specialist abatement required.' }] : []),
      ],
    },
    co2SavedKg: Math.round(tonnes * 180),
  });
}));

app.post('/api/ai/ops-briefing', asyncRoute(async (_req, res) => {
  const [l, ins, dis, ref, ev, apps, dig, aiRows] = await Promise.all([
    query("SELECT COUNT(*)::int AS cnt, COALESCE(SUM(available_quantity_kg),0)::float AS kg FROM t2t_app_listings WHERE status='active'"),
    query("SELECT COUNT(*)::int AS cnt, COUNT(*) FILTER (WHERE decision='hold')::int AS hold FROM t2t_app_inspections"),
    query("SELECT COUNT(*) FILTER (WHERE status='open')::int AS cnt FROM t2t_app_disputes"),
    query('SELECT COUNT(*)::int AS cnt FROM t2t_app_referrals'),
    query('SELECT COUNT(*)::int AS cnt, COUNT(*) FILTER (WHERE event_type=\'photo.duplicate_detected\')::int AS dup, COUNT(*) FILTER (WHERE event_type LIKE \'%expired%\')::int AS qr FROM t2t_app_evidence_events'),
    query("SELECT COUNT(*) FILTER (WHERE status='pending')::int AS cnt FROM t2t_app_role_applications"),
    query('SELECT COUNT(*)::int AS cnt FROM t2t_app_photo_digests'),
    query("SELECT COUNT(*)::int AS cnt, COUNT(*) FILTER (WHERE human_feedback='overridden')::int AS ovr FROM t2t_app_ai_analyses"),
  ]);
  const snapshot = {
    activeListings: l.rows[0].cnt,
    listedKg: l.rows[0].kg,
    inspections: ins.rows[0].cnt,
    heldInspections: ins.rows[0].hold,
    openDisputes: dis.rows[0].cnt,
    referrals: ref.rows[0].cnt,
    events: ev.rows[0].cnt,
    duplicatePhotos: ev.rows[0].dup,
    qrAnomalies: ev.rows[0].qr,
    pendingRoleApps: apps.rows[0].cnt,
    photoDigests: dig.rows[0].cnt,
    aiAnalyses: aiRows.rows[0].cnt,
    aiOverrides: aiRows.rows[0].ovr,
  };
  const briefing = await generateOpsBriefing(snapshot, ['en', 'te', 'hi'].includes(req.body?.language) ? req.body.language : 'en');
  await logEvent('ai.ops_briefing', 'ops_briefing', null, `BRIEF-${Date.now().toString().slice(-5)}`, briefing.headline);
  res.json(briefing);
}));

app.post('/api/ai/suggest', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const language = ['en', 'te', 'hi'].includes(b.language) ? b.language : 'en';
  const [l, ins, dis, ref, reqs, pks, aiRows] = await Promise.all([
    query("SELECT COUNT(*)::int AS cnt, COALESCE(SUM(available_quantity_kg),0)::float AS kg FROM t2t_app_listings WHERE status='active'"),
    query("SELECT COUNT(*)::int AS cnt, COUNT(*) FILTER (WHERE decision='hold')::int AS hold FROM t2t_app_inspections"),
    query("SELECT COUNT(*) FILTER (WHERE status='open')::int AS cnt FROM t2t_app_disputes"),
    query('SELECT COUNT(*)::int AS cnt FROM t2t_app_referrals'),
    query("SELECT COUNT(*)::int AS cnt FROM t2t_app_requirements WHERE status='open'"),
    query("SELECT COUNT(*)::int AS cnt FROM t2t_app_pickups WHERE status IN ('pending','in_transit')"),
    query("SELECT COUNT(*)::int AS cnt, COUNT(*) FILTER (WHERE human_feedback='overridden')::int AS ovr FROM t2t_app_ai_analyses"),
  ]);
  const snapshot = {
    activeListings: l.rows[0].cnt,
    listedKg: Math.round(l.rows[0].kg),
    inspections: ins.rows[0].cnt,
    heldInspections: ins.rows[0].hold,
    openDisputes: dis.rows[0].cnt,
    referrals: ref.rows[0].cnt,
    openRequirements: reqs.rows[0].cnt,
    activePickups: pks.rows[0].cnt,
    aiAnalyses: aiRows.rows[0].cnt,
    aiOverrides: aiRows.rows[0].ovr,
  };
  const out = await generateSuggestions({
    question: String(b.question || ''),
    role: String(b.role || 'producer'),
    activeTab: String(b.activeTab || 'ai_lab'),
    language,
    snapshot,
  });
  await logEvent('ai.copilot_suggestion', 'ai_copilot', null, `COP-${Date.now().toString().slice(-5)}`, `[${language}] "${String(b.question || 'quick guidance').slice(0, 60)}"`);
  res.json(out);
}));

app.post('/api/ai/estimate-price', (req, res) => {
  res.json(estimatePrice(req.body?.categorySlug, req.body?.quantityKg, req.body?.grade));
});

// =========================================================================
// Inspections, Disputes, Municipal Referrals, Evidence Ledger
// =========================================================================
app.get('/api/inspections', asyncRoute(async (req, res) => {
  const { status, orderId } = req.query;
  const clauses = [];
  const params = [];
  if (status) { params.push(String(status)); clauses.push(`(decision = $${params.length} OR hold_status = $${params.length})`); }
  if (orderId) { params.push(Number(orderId)); clauses.push(`order_id = $${params.length}`); }
  const sql = `SELECT * FROM t2t_app_inspections ${clauses.length ? 'WHERE ' + clauses.join(' AND ') : ''} ORDER BY created_at DESC`;
  const { rows } = await query(sql, params);
  res.json(rows.map(mapInspection));
}));

app.post('/api/inspections', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const mat = String(b.materialSlug || 'plastic waste');
  const restricted = /e.?waste|battery|bio|medical|hazard|asbestos|solvent/i.test(`${mat} ${b.comments || ''}`);
  const imp = Number(b.impurityPercent || 0);
  const decision = restricted ? 'reject' : imp > 5 ? 'hold' : 'pass';
  const code = `QIN-${Date.now().toString().slice(-5)}`;
  const { rows } = await query(
    `INSERT INTO t2t_app_inspections (inspection_code, order_id, listing_id, collection_request_id, raised_by_user_id, material_slug, declared_weight_kg, verified_weight_kg, grade, condition, contamination_level, impurity_percent, photos, comments, decision, disputed_quantity_kg, hold_status, restricted_material)
     VALUES ($1,$2,$3,$4,1,$5,$6,$7,$8,$9,$10,$11,$12::jsonb,$13,$14,$15,$16,$17) RETURNING *`,
    [
      code, b.orderId ?? null, b.listingId ?? null, b.collectionRequestId ?? null, mat,
      Number(b.declaredWeightKg || 0), Number(b.verifiedWeightKg ?? b.declaredWeightKg ?? 0),
      b.grade || 'Grade B', b.condition || 'Fair', b.contaminationLevel || (imp > 5 ? 'High' : 'Low'),
      imp, JSON.stringify(Array.isArray(b.photos) ? b.photos : []), b.comments || null,
      decision, Number(b.disputedQuantityKg || 0), restricted ? 'specialist_required' : decision === 'hold' ? 'held' : 'released', restricted,
    ],
  );
  await logEvent('inspection.created', 'inspection', rows[0].id, code, `Quality inspection ${code}: ${decision.toUpperCase()} (impurity ${imp}%)`);
  res.json(mapInspection(rows[0]));
}));

app.post('/api/inspections/:id/evidence', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const ev = { id: Date.now(), ...(req.body ?? {}), createdAt: new Date().toISOString() };
  const { rows } = await query(
    'UPDATE t2t_app_inspections SET evidences = evidences || $1::jsonb, updated_at = NOW() WHERE id = $2 RETURNING *',
    [JSON.stringify([ev]), id],
  );
  if (!rows[0]) return res.status(404).json({ error: 'Not found' });
  await logEvent('inspection.evidence_added', 'inspection', id, rows[0].inspection_code, String(ev.note || 'Evidence added'));
  res.json(mapInspection(rows[0]));
}));

app.post('/api/inspections/:id/decision', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const b = req.body ?? {};
  const decision = String(b.decision || 'pass');
  const holdStatus = decision === 'pass' ? 'released' : decision === 'hold' ? 'held' : 'rejected';
  const { rows } = await query(
    `UPDATE t2t_app_inspections SET decision=$1, hold_status=$2, verified_weight_kg=COALESCE($3, verified_weight_kg), comments=COALESCE($4, comments), resolved_by_user_id=1, resolved_at=NOW(), updated_at=NOW() WHERE id=$5 RETURNING *`,
    [decision, holdStatus, b.verifiedWeightKg ? Number(b.verifiedWeightKg) : null, b.comments || null, id],
  );
  if (!rows[0]) return res.status(404).json({ error: 'Not found' });
  let municipalReferral;
  if (decision === 'reject' && (rows[0].restricted_material || b.resolutionAction === 'municipal_referral')) {
    const rCode = `GHMC-${Date.now().toString().slice(-5)}`;
    const { rows: rr } = await query(
      `INSERT INTO t2t_app_referrals (referral_code, reporter_user_id, material_slug, waste_type, quantity_kg, address, city, assigned_provider, external_ticket_id, status_notes)
       VALUES ($1,1,$2,$3,$4,$5,$6,'GHMC Authorised E-Waste Desk',$7,$8) RETURNING *`,
      [rCode, rows[0].material_slug || 'residual waste', b.wasteType || rows[0].material_slug || 'Restricted waste', rows[0].disputed_quantity_kg || rows[0].declared_weight_kg || 10, b.address || 'Hyderabad', b.city || 'Hyderabad', `EXT-${rCode}`, `Auto-referred from ${rows[0].inspection_code}`],
    );
    municipalReferral = mapReferral(rr[0]);
  }
  await logEvent('inspection.decided', 'inspection', id, rows[0].inspection_code, `Decision: ${decision.toUpperCase()} (${b.resolutionAction || 'manual_review'})`);
  res.json({ ...mapInspection(rows[0]), municipalReferral });
}));

app.get('/api/community/disputes', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_disputes ORDER BY created_at DESC');
  res.json(rows);
}));

app.post('/api/community/disputes', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const code = `DSP-${Date.now().toString().slice(-5)}`;
  const { rows } = await query(
    'INSERT INTO t2t_app_disputes (code, inspection_id, order_id, raised_by_user_id, subject, description) VALUES ($1,$2,$3,1,$4,$5) RETURNING *',
    [code, b.inspectionId ?? null, b.orderId ?? null, b.subject || 'Quality dispute', b.description || ''],
  );
  await logEvent('dispute.created', 'dispute', rows[0].id, code, rows[0].subject);
  res.json(rows[0]);
}));

app.post('/api/admin/disputes/:id/resolve', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const { status = 'resolved', resolutionNotes = '' } = req.body ?? {};
  const { rows } = await query('UPDATE t2t_app_disputes SET status=$1, resolution_notes=$2, resolved_at=NOW() WHERE id=$3 RETURNING *', [status, resolutionNotes, id]);
  await logEvent('dispute.resolved', 'dispute', id, rows[0]?.code, `Resolved as ${status}: ${resolutionNotes}`);
  res.json(rows[0]);
}));

app.get('/api/municipal-referrals', asyncRoute(async (req, res) => {
  const st = req.query.status ? String(req.query.status) : null;
  const { rows } = st
    ? await query('SELECT * FROM t2t_app_referrals WHERE status = $1 ORDER BY created_at DESC', [st])
    : await query('SELECT * FROM t2t_app_referrals ORDER BY created_at DESC');
  res.json(rows.map(mapReferral));
}));

app.post('/api/municipal-referrals', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const code = `GHMC-${Date.now().toString().slice(-5)}`;
  const { rows } = await query(
    `INSERT INTO t2t_app_referrals (referral_code, reporter_user_id, material_slug, waste_type, quantity_kg, address, city, zone, preferred_provider, assigned_provider, external_ticket_id, status_notes)
     VALUES ($1,1,$2,$3,$4,$5,$6,$7,$8,'GHMC Authorised E-Waste Desk',$9,$10) RETURNING *`,
    [code, b.materialSlug || 'residual waste', b.wasteType || 'Restricted waste', Number(b.quantityKg || 0), b.address || 'Hyderabad', b.city || 'Hyderabad', b.zone || 'Zone 4', b.preferredProvider || 'GHMC Authorised Desk', `EXT-${code}`, b.statusNotes || 'REPORT_ONLY — awaiting municipal clearance.'],
  );
  await logEvent('referral.created', 'municipal_referral', rows[0].id, code, `Municipal referral created for ${rows[0].waste_type}`);
  res.json(mapReferral(rows[0]));
}));

app.patch('/api/municipal-referrals/:id/status', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const b = req.body ?? {};
  const { rows } = await query(
    `UPDATE t2t_app_referrals SET status=COALESCE($1,status), status_notes=COALESCE($2,status_notes), closure_evidence=COALESCE($3,closure_evidence), closed_at=CASE WHEN $1='closed' THEN NOW() ELSE closed_at END, updated_at=NOW() WHERE id=$4 RETURNING *`,
    [b.status || null, b.statusNotes || null, b.closureEvidence || null, id],
  );
  if (!rows[0]) return res.status(404).json({ error: 'Not found' });
  await logEvent('referral.updated', 'municipal_referral', id, rows[0].referral_code, `Referral status -> ${rows[0].status}`);
  res.json(mapReferral(rows[0]));
}));

app.post('/api/municipal-referrals/:id/evidence', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const ev = { id: Date.now(), ...(req.body ?? {}), createdAt: new Date().toISOString() };
  const { rows } = await query('UPDATE t2t_app_referrals SET evidence = evidence || $1::jsonb, updated_at=NOW() WHERE id=$2 RETURNING *', [JSON.stringify([ev]), id]);
  res.json(mapReferral(rows[0]));
}));

app.get('/api/evidence/events', asyncRoute(async (req, res) => {
  const { entityType, entityId, eventType } = req.query;
  const clauses = [];
  const params = [];
  if (entityType) { params.push(String(entityType)); clauses.push(`entity_type = $${params.length}`); }
  if (entityId) { params.push(Number(entityId)); clauses.push(`entity_id = $${params.length}`); }
  if (eventType) { params.push(String(eventType)); clauses.push(`event_type = $${params.length}`); }
  const { rows } = await query(`SELECT * FROM t2t_app_evidence_events ${clauses.length ? 'WHERE ' + clauses.join(' AND ') : ''} ORDER BY created_at DESC LIMIT 200`, params);
  res.json(rows.map(mapEvent));
}));

// =========================================================================
// Requirements, Pools, Plans, Pooled Orders
// =========================================================================
app.get('/api/buyer/requirements', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_requirements ORDER BY created_at DESC');
  res.json(rows.map(mapRequirement));
}));

app.post('/api/buyer/requirements', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const { rows } = await query(
    `INSERT INTO t2t_app_requirements (user_id, title, category_slug, categories, quantity_kg, min_quantity_kg, preferred_grade, max_price_per_kg, demand_type, delivery_preference, max_supplier_distance_km, delivery_location, city)
     VALUES (1,$1,$2,$3::jsonb,$4,$5,$6,$7,$8,$9,$10,$11,$12) RETURNING *`,
    [b.title || 'New Material Requirement', b.categorySlug || 'carton waste', JSON.stringify(b.categories || [b.categorySlug || 'carton waste']), Number(b.quantityKg || 100), b.minQuantityKg ?? null, b.preferredGrade ?? null, b.maxPricePerKg ?? null, b.demandType || 'spot', b.deliveryPreference || 'pickup', Number(b.maxSupplierDistanceKm || 10), b.deliveryLocation || 'Hyderabad', b.city || 'Hyderabad'],
  );
  await logEvent('requirement.created', 'requirement', rows[0].id, `REQ-${rows[0].id}`, `Requirement created: ${rows[0].quantity_kg} kg ${rows[0].category_slug}`);
  res.json(mapRequirement(rows[0]));
}));

app.put('/api/buyer/requirements/:id', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const { rows } = await query('UPDATE t2t_app_requirements SET title=COALESCE($1,title), quantity_kg=COALESCE($2,quantity_kg), status=COALESCE($3,status) WHERE id=$4 RETURNING *', [req.body?.title || null, req.body?.quantityKg ?? null, req.body?.status || null, id]);
  res.json(mapRequirement(rows[0]));
}));

app.delete('/api/buyer/requirements/:id', asyncRoute(async (req, res) => {
  await query('DELETE FROM t2t_app_requirements WHERE id = $1', [Number(req.params.id)]);
  res.json({ success: true });
}));

app.put('/api/buyer/preferences', asyncRoute(async (req, res) => {
  await query(`UPDATE t2t_app_profiles SET data = data || $1::jsonb, updated_at=NOW() WHERE role_key='consumer'`, [JSON.stringify(req.body ?? {})]);
  res.json(req.body ?? {});
}));

app.get('/api/matching/requirement/:id', asyncRoute(async (req, res) => {
  const { rows: rr } = await query('SELECT * FROM t2t_app_requirements WHERE id = $1', [Number(req.params.id)]);
  if (!rr[0]) return res.status(404).json({ error: 'Not found' });
  const r = mapRequirement(rr[0]);
  const { rows: lr } = await query("SELECT * FROM t2t_app_listings WHERE status NOT IN ('archived','rejected')");
  const eligible = lr.filter((l) => l.material === r.categorySlug).map(mapListing);
  let remaining = r.quantityKg;
  const matches = eligible.map((l, i) => {
    const avail = l.availableQuantityKg ?? l.quantityKg;
    const alloc = Math.min(avail, remaining);
    remaining = Math.max(0, remaining - alloc);
    return { listing: l, listingId: l.numericId, supplierUserId: l.ownerId, pricePerKg: l.pricePerKg, allocatedKg: alloc || Math.min(avail, r.quantityKg), estimatedCost: Math.round((alloc || avail) * l.pricePerKg), distanceKm: i === 0 ? 4.2 : 8.7, score: 96 - i * 4, matchReasons: ['Category match', `Within ${r.maxSupplierDistanceKm} km radius`] };
  });
  const totalMatchedKg = Math.min(r.quantityKg, eligible.reduce((a, l) => a + (l.availableQuantityKg ?? l.quantityKg), 0));
  res.json({
    requirement: r, matches,
    alternatives: lr.filter((l) => l.material !== r.categorySlug).slice(0, 2).map((l) => ({ listing: mapListing(l), listingId: l.id, pricePerKg: Number(l.price_per_kg), remainingKg: Number(l.available_quantity_kg), distanceKm: 11.4, score: 52, compatibility: 'EXCEEDS_RADIUS / alternate material', matchReasons: ['Outside radius or alternate stream'] })),
    totalMatchedKg, shortfallKg: Math.max(0, r.quantityKg - totalMatchedKg), suppliersNeeded: matches.length, multiSupplier: matches.length > 1,
    collectors: [], exactMatch: totalMatchedKg >= r.quantityKg, generatedAt: new Date().toISOString(),
  });
}));

app.get('/api/matching/collectors', asyncRoute(async (_req, res) => {
  const { rows: cols } = await query('SELECT * FROM t2t_app_collectors ORDER BY id');
  const { rows: vehs } = await query('SELECT id, registration_number AS "registrationNumber", vehicle_type AS "vehicleType", capacity_kg AS "capacityKg" FROM t2t_app_vehicles');
  const { rows: areas } = await query('SELECT id, area_name AS "areaName", city, radius_km AS "radiusKm" FROM t2t_app_service_areas');
  res.json(cols.map((c) => ({ collectorId: c.id, name: c.name, collectorType: 'ev_fleet', city: 'Hyderabad', primaryLocation: c.zone, capacityKg: 1500, score: Math.round(Number(c.rating) * 20), materialsHandled: c.accepts ?? [], vehicles: vehs, serviceAreas: areas })));
}));

app.get('/api/pools', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_pools ORDER BY created_at DESC');
  res.json(rows.map((p) => ({ id: p.id, name: p.name, categorySlug: p.category_slug, targetKg: Number(p.target_kg), committedKg: Number(p.committed_kg), status: p.status, radiusKm: Number(p.radius_km), contributions: p.contributions ?? [] })));
}));

app.post('/api/pools', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const { rows } = await query('INSERT INTO t2t_app_pools (name, category_slug, target_kg, radius_km) VALUES ($1,$2,$3,$4) RETURNING *', [b.name || 'New Pool', b.categorySlug || 'carton waste', Number(b.targetKg || 200), Number(b.radiusKm || 10)]);
  res.json(rows[0]);
}));

app.post('/api/pools/:id/contributions', asyncRoute(async (req, res) => {
  const qty = Number(req.body?.quantityKg || 0);
  const { rows } = await query('UPDATE t2t_app_pools SET committed_kg = committed_kg + $1, contributions = contributions || $2::jsonb WHERE id = $3 RETURNING *', [qty, JSON.stringify([{ contributor: 'T2T Pilot Operator', quantityKg: qty }]), Number(req.params.id)]);
  res.json(rows[0]);
}));

app.get('/api/pooled-orders', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_pooled_orders ORDER BY created_at DESC');
  res.json(rows.map(mapPooledOrder));
}));

app.post('/api/requirements/:id/approve-pooled-order', asyncRoute(async (req, res) => {
  const code = `POOL-${Date.now().toString().slice(-5)}`;
  const { rows } = await query(
    'INSERT INTO t2t_app_pooled_orders (order_group_code, requirement_id, buyer_id, total_approved_kg, total_shortfall_kg, suppliers, notes) VALUES ($1,$2,1,$3,$4,$5::jsonb,$6) RETURNING *',
    [code, Number(req.params.id), Number(req.body?.totalApprovedKg || 200), Number(req.body?.totalShortfallKg || 0), JSON.stringify(req.body?.suppliers || []), req.body?.notes || 'Approved'],
  );
  await logEvent('pool.approved', 'pooled_order', rows[0].id, code, `Approved pooled order ${code}`);
  res.json(mapPooledOrder(rows[0]));
}));

app.post('/api/pooled-orders/:id/reopen-shortfall', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const kg = Number(req.body?.shortfallKg || 20);
  const { rows } = await query(
    `UPDATE t2t_app_pooled_orders SET buyer_approved_reopen = true, shortfall_reopened_kg = $1, notes = $2 WHERE id = $3 RETURNING *`,
    [kg, `Reopened ${kg} kg gap via linked replacement draft (no auto-restock).`, id],
  );
  await logEvent('pool.shortfall_reopened', 'pooled_order', id, rows[0]?.order_group_code, `Reopened ${kg} kg shortfall on ${rows[0]?.order_group_code}`);
  res.json(mapPooledOrder(rows[0]));
}));

// Persisted Plan state (BOARDS-v1.0)
app.get('/api/plans/:id', asyncRoute(async (req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_plans WHERE id = $1', [req.params.id]);
  if (!rows[0]) return res.status(404).json({ error: 'Not found' });
  res.json(rows[0]);
}));

app.put('/api/plans/:id', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const { rows } = await query(
    `UPDATE t2t_app_plans SET revision=$1, rate=$2, slot=$3, approvals=$4::jsonb, w2_lost=$5, reserved=$6, route_alt=$7, updated_at=NOW() WHERE id=$8 RETURNING *`,
    [Number(b.revision || 1), Number(b.rate || 10.6), String(b.slot || '20 Dec · 18:00–20:00'), JSON.stringify(b.approvals || ['Buyer']), Boolean(b.w2_lost), Boolean(b.reserved), Boolean(b.route_alt), req.params.id],
  );
  await logEvent(b.reserved ? 'plan.reserved' : 'plan.updated', 'plan', null, `PLAN-${req.params.id.toUpperCase()}`, b.reserved ? `Reserved BOARDS pool atomically at ₹${b.rate}/kg (v${b.revision})` : `Updated plan v${b.revision} (approvals: ${(b.approvals || []).join(', ')})`);
  res.json(rows[0]);
}));

// =========================================================================
// Assets, Policies, Alarms, Rewards, Settings, C&D Check, Analytics
// =========================================================================
app.get('/api/assets', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT id, serial, asset, mode, condition, due_date AS "dueDate", status FROM t2t_app_assets ORDER BY id DESC');
  res.json(rows);
}));

app.post('/api/assets', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const { rows } = await query(
    'INSERT INTO t2t_app_assets (serial, asset, mode, condition, due_date, status) VALUES ($1,$2,$3,$4,$5,\'active\') RETURNING id, serial, asset, mode, condition, due_date AS "dueDate", status',
    [String(b.serial).toUpperCase(), b.asset, b.mode || 'rental', b.condition || 'Good', b.dueDate || '2026-12-30'],
  );
  await logEvent('asset.registered', 'asset', rows[0].id, rows[0].serial, `Registered ${rows[0].mode} asset: ${rows[0].asset}`);
  res.json(rows[0]);
}));

app.get('/api/policies', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT id, note, actor, created_at AS "createdAt" FROM t2t_app_policy_revisions ORDER BY created_at DESC');
  res.json(rows);
}));

app.post('/api/policies', asyncRoute(async (req, res) => {
  const note = String(req.body?.note || '').trim();
  const { rows } = await query('INSERT INTO t2t_app_policy_revisions (note) VALUES ($1) RETURNING id, note, actor, created_at AS "createdAt"', [note]);
  await logEvent('policy.revision_logged', 'policy', rows[0].id, `POL-${rows[0].id}`, note);
  res.json(rows[0]);
}));

app.get('/api/alarms', asyncRoute(async (_req, res) => {
  const { rows: decisions } = await query('SELECT rule_id, decision FROM t2t_app_alarm_decisions');
  const { rows: dupPhotos } = await query("SELECT COUNT(*)::int AS cnt FROM t2t_app_evidence_events WHERE event_type='photo.duplicate_detected'");
  const { rows: qrExp } = await query("SELECT COUNT(*)::int AS cnt FROM t2t_app_evidence_events WHERE event_type IN ('qr.expired_attempt','qr.replay_blocked','qr.challenge_expired')");
  const { rows: openDisputes } = await query("SELECT COUNT(*)::int AS cnt FROM t2t_app_disputes WHERE status='open'");
  const { rows: gps } = await query("SELECT value FROM t2t_app_settings WHERE key='gps_age_sec'");
  const { rows: cyber } = await query("SELECT value FROM t2t_app_settings WHERE key='cyber_state'");
  const { rows: negStock } = await query('SELECT COUNT(*)::int AS cnt FROM t2t_app_listings WHERE available_quantity_kg < 0');
  res.json({
    cyberState: cyber[0]?.value || 'NORMAL',
    decisions: Object.fromEntries(decisions.map((d) => [d.rule_id, d.decision])),
    metrics: {
      duplicatePhotos: dupPhotos[0].cnt,
      qrAnomalies: qrExp[0].cnt,
      openDisputes: openDisputes[0].cnt,
      gpsAgeSec: Number(gps[0]?.value ?? 32),
      negativeStock: negStock[0].cnt,
    },
  });
}));

app.post('/api/alarms/:ruleId', asyncRoute(async (req, res) => {
  const ruleId = String(req.params.ruleId);
  const decision = String(req.body?.decision || 'Confirm Anomaly');
  await query(
    `INSERT INTO t2t_app_alarm_decisions (rule_id, decision, updated_at) VALUES ($1,$2,NOW())
     ON CONFLICT (rule_id) DO UPDATE SET decision=$2, updated_at=NOW()`,
    [ruleId, decision],
  );
  await logEvent('alarm.reviewed', 'alarm', null, ruleId, `Alarm ${ruleId} marked ${decision}`);
  res.json({ ruleId, decision });
}));

app.put('/api/settings/:key', asyncRoute(async (req, res) => {
  const key = String(req.params.key);
  await query(
    `INSERT INTO t2t_app_settings (key, value, updated_at) VALUES ($1,$2::jsonb,NOW())
     ON CONFLICT (key) DO UPDATE SET value=$2::jsonb, updated_at=NOW()`,
    [key, JSON.stringify(req.body?.value)],
  );
  await logEvent('setting.updated', 'setting', null, key, `Setting ${key} updated to ${JSON.stringify(req.body?.value)}`);
  res.json({ key, value: req.body?.value });
}));

app.get('/api/rewards', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_rewards_ledger ORDER BY created_at DESC');
  const total = Math.max(0, Math.min(100, rows.reduce((a, r) => a + r.delta, 0)));
  res.json({ total, cap: 100, entries: rows });
}));

app.post('/api/rewards', asyncRoute(async (req, res) => {
  const delta = Number(req.body?.delta || 0);
  const reason = String(req.body?.reason || 'Reward event');
  await query('INSERT INTO t2t_app_rewards_ledger (delta, reason) VALUES ($1,$2)', [delta, reason]);
  await logEvent('reward.recorded', 'reward', null, 'PTS', `${delta >= 0 ? '+' : ''}${delta} pts: ${reason}`);
  const { rows } = await query('SELECT * FROM t2t_app_rewards_ledger ORDER BY created_at DESC');
  const total = Math.max(0, Math.min(100, rows.reduce((a, r) => a + r.delta, 0)));
  res.json({ total, cap: 100, entries: rows });
}));

app.post('/api/cnd/check', asyncRoute(async (req, res) => {
  const { tonnes = 0, purityPct = 0, soilPct = 0, metalPct = 0, hazardFlag = false } = req.body ?? {};
  const state = hazardFlag ? 'ROUTE_TO_SPECIALIST' : (soilPct > 5 || metalPct > 5 || purityPct < 92) ? 'HOLD' : 'ELIGIBLE_TO_LIST';
  const note = hazardFlag ? 'Asbestos/lead/chemical flag triggered.' : state === 'HOLD' ? 'Exceeds ≤5% soil/metal or ≥92% purity gate.' : `Intake passed for ${tonnes} t clean aggregate.`;
  await logEvent('cnd.checked', 'cnd_intake', null, `CND-${state}`, note, { tonnes, purityPct, soilPct, metalPct, hazardFlag });
  res.json({ state, note });
}));

app.get('/api/analytics/summary', asyncRoute(async (_req, res) => {
  const [l, o, tx, pk, ev, ins, ref] = await Promise.all([
    query('SELECT COUNT(*)::int AS cnt, COALESCE(SUM(quantity_kg),0)::float AS kg, COALESCE(SUM(co2_offset_kg),0)::float AS co2 FROM t2t_app_listings'),
    query('SELECT COUNT(*)::int AS cnt, COALESCE(SUM(quantity_kg),0)::float AS kg, COALESCE(SUM(total_amount),0)::float AS val FROM t2t_app_orders'),
    query("SELECT COUNT(*)::int AS cnt, COUNT(*) FILTER (WHERE status='completed')::int AS comp, COALESCE(SUM(amount),0)::float AS rev FROM t2t_app_transactions"),
    query("SELECT COUNT(*)::int AS cnt, COUNT(*) FILTER (WHERE status='completed')::int AS comp FROM t2t_app_pickups"),
    query('SELECT COUNT(*)::int AS cnt FROM t2t_app_evidence_events'),
    query("SELECT COUNT(*)::int AS cnt, COUNT(*) FILTER (WHERE decision='pass')::int AS pass, COUNT(*) FILTER (WHERE decision='hold')::int AS hold FROM t2t_app_inspections"),
    query('SELECT COUNT(*)::int AS cnt FROM t2t_app_referrals'),
  ]);
  res.json({
    listings: l.rows[0],
    orders: o.rows[0],
    transactions: tx.rows[0],
    pickups: pk.rows[0],
    events: ev.rows[0].cnt,
    inspections: ins.rows[0],
    referrals: ref.rows[0].cnt,
  });
}));

// =========================================================================
// Dashboards, Collector Workspace, Onboarding & Admin Operations
// =========================================================================
app.get('/api/dashboard/producer', asyncRoute(async (_req, res) => {
  const { rows: lrows } = await query('SELECT * FROM t2t_app_listings');
  const listings = lrows.map(mapListing);
  const totalQty = listings.reduce((a, l) => a + l.quantityKg, 0);
  const availQty = listings.reduce((a, l) => a + (l.availableQuantityKg ?? l.quantityKg), 0);
  const { rows: txs } = await query('SELECT * FROM t2t_app_transactions ORDER BY created_at DESC');
  const { rows: ords } = await query('SELECT * FROM t2t_app_orders ORDER BY created_at DESC');
  const { rows: offs } = await query("SELECT o.*, l.title AS material_title FROM t2t_app_offers o LEFT JOIN t2t_app_listings l ON l.id = o.material_id WHERE o.status='pending'");
  const { rows: pks } = await query('SELECT * FROM t2t_app_pickups ORDER BY created_at DESC');
  const byCat = new Map();
  for (const l of listings) {
    const cur = byCat.get(l.material) || { listings: 0, qty: 0, avail: 0 };
    cur.listings++; cur.qty += l.quantityKg; cur.avail += l.availableQuantityKg ?? l.quantityKg;
    byCat.set(l.material, cur);
  }
  res.json({
    role: 'producer', userId: 1, generatedAt: new Date().toISOString(),
    stats: {
      totalMaterialsProduced: listings.length, totalListings: listings.length, activeListings: listings.filter((x) => x.status !== 'archived').length,
      totalQuantityListedKg: totalQty, availableQuantityKg: availQty, soldQuantityKg: Math.max(0, totalQty - availQty),
      totalTransactions: txs.length, completedTransactions: txs.filter((x) => x.status === 'completed').length,
      totalRevenue: txs.reduce((a, x) => a + Number(x.amount), 0), totalCo2OffsetKg: listings.reduce((a, x) => a + x.co2OffsetKg, 0),
      pendingBuyerRequests: offs.length, totalOffers: offs.length, totalOrders: ords.length,
      pendingOrders: ords.filter((x) => x.status !== 'completed').length, completedOrders: ords.filter((x) => x.status === 'completed').length,
      pendingCollectionRequests: pks.filter((x) => x.status === 'pending').length,
      activeCollections: pks.filter((x) => ['accepted', 'in_transit', 'in_progress'].includes(x.status)).length,
      completedCollections: pks.filter((x) => x.status === 'completed').length, totalCollections: pks.length,
    },
    analytics: { totalListings: listings.length, activeListings: listings.length, totalVolumeKg: totalQty, soldVolumeKg: Math.max(0, totalQty - availQty), totalRevenue: txs.reduce((a, x) => a + Number(x.amount), 0), totalCo2OffsetKg: listings.reduce((a, x) => a + x.co2OffsetKg, 0), pendingCollectionRequests: pks.filter((x) => x.status === 'pending').length, completedTransactions: txs.filter((x) => x.status === 'completed').length },
    materialBreakdown: Array.from(byCat.entries()).map(([cat, v], i) => ({ categoryId: i + 1, category: cat, label: META[cat]?.label || cat, colorHex: META[cat]?.color || '#1db947', listings: v.listings, quantityKg: v.qty, availableQuantityKg: v.avail, soldQuantityKg: Math.max(0, v.qty - v.avail) })),
    pendingBuyerRequests: offs.map(mapOffer), recentOrders: ords.map(mapOrder), transactionHistory: txs.map(mapTx), collections: pks.map(mapPickup),
    collectionStatus: { pending: pks.filter((x) => x.status === 'pending').length, active: pks.filter((x) => ['accepted', 'in_transit', 'in_progress'].includes(x.status)).length, completed: pks.filter((x) => x.status === 'completed').length, total: pks.length },
  });
}));

app.get('/api/dashboard/consumer', asyncRoute(async (_req, res) => {
  const { rows: ords } = await query('SELECT * FROM t2t_app_orders ORDER BY created_at DESC');
  const { rows: txs } = await query('SELECT * FROM t2t_app_transactions ORDER BY created_at DESC');
  const { rows: offs } = await query('SELECT * FROM t2t_app_offers ORDER BY created_at DESC');
  const { rows: reqs } = await query('SELECT * FROM t2t_app_requirements');
  const { rows: favs } = await query('SELECT l.* FROM t2t_app_listings l JOIN t2t_app_favourites f ON f.material_id = l.id WHERE f.user_id = 1');
  res.json({
    role: 'consumer', userId: 1, generatedAt: new Date().toISOString(),
    stats: { totalPurchases: ords.length, completedPurchases: ords.filter((o) => o.status === 'completed').length, activeOrders: ords.filter((o) => o.status !== 'completed').length, completedTransactions: txs.filter((t) => t.status === 'completed').length, totalTransactions: txs.length, totalRequestedMaterials: offs.length + reqs.length, activeRequests: reqs.length, totalRequestedQuantityKg: reqs.reduce((a, r) => a + Number(r.quantity_kg), 0), totalSpent: ords.reduce((a, o) => a + Number(o.total_amount), 0), favouritesCount: favs.length, buyerRequirementsCount: reqs.length },
    recentOrders: ords.map(mapOrder), purchaseHistory: ords.map(mapOrder), transactionHistory: txs.map(mapTx), purchaseRequests: offs.map(mapOffer), favouriteListings: favs.map(mapListing),
  });
}));

app.get('/api/dashboard/collector', asyncRoute(async (_req, res) => {
  const { rows: pks } = await query('SELECT * FROM t2t_app_pickups ORDER BY created_at DESC');
  const { rows: vehs } = await query('SELECT id, registration_number AS "registrationNumber", vehicle_type AS "vehicleType", capacity_kg AS "capacityKg", status FROM t2t_app_vehicles');
  const { rows: areas } = await query('SELECT id, area_name AS "areaName", city, state, radius_km AS "radiusKm" FROM t2t_app_service_areas');
  const { rows: prof } = await query("SELECT data FROM t2t_app_profiles WHERE role_key='collector'");
  const { rows: org } = await query('SELECT * FROM t2t_app_organisations LIMIT 1');
  res.json({
    role: 'collector', userId: 1, generatedAt: new Date().toISOString(),
    stats: { assignedCollections: pks.length, totalJobs: pks.length, pendingPickups: pks.filter((p) => p.status === 'pending').length, inProgressPickups: pks.filter((p) => ['accepted', 'in_transit', 'in_progress'].includes(p.status)).length, completedPickups: pks.filter((p) => p.status === 'completed').length, deliveriesCompleted: pks.filter((p) => ['delivered', 'completed'].includes(p.status)).length, totalCollectedKg: pks.reduce((a, p) => a + Number(p.estimated_kg), 0), totalEarnings: pks.reduce((a, p) => a + Number(p.estimated_payout), 0), openRequestsAvailable: pks.filter((p) => p.status === 'pending').length, vehiclesCount: vehs.length, serviceAreasCount: areas.length },
    roleStatus: 'approved', canAccessCollectionFeatures: true, application: { roleId: 1, status: 'approved', isActive: true, verificationStatus: 'approved' },
    profile: prof[0]?.data || null, vehicles: vehs, serviceAreas: areas, organisation: org[0] ? { id: org[0].id, name: org[0].name, verificationStatus: org[0].verification_status, ...(org[0].data || {}) } : null,
    assignedCollections: pks.map(mapPickup), collectionHistory: pks.filter((p) => ['delivered', 'completed'].includes(p.status)).map(mapPickup), collections: pks.map(mapPickup), records: pks.map(mapPickup),
  });
}));

// Collector workspace CRUD
app.get('/api/collector/workspace', asyncRoute(async (_req, res) => {
  const [prof, vehs, areas, orgs, drivers, members] = await Promise.all([
    query("SELECT data FROM t2t_app_profiles WHERE role_key='collector'"),
    query('SELECT id, registration_number AS "registrationNumber", vehicle_type AS "vehicleType", capacity_kg AS "capacityKg", status FROM t2t_app_vehicles ORDER BY id'),
    query('SELECT id, area_name AS "areaName", city, state, radius_km AS "radiusKm" FROM t2t_app_service_areas ORDER BY id'),
    query('SELECT * FROM t2t_app_organisations ORDER BY id LIMIT 1'),
    query('SELECT id, name, phone, license_number AS "licenseNumber", vehicle_id AS "vehicleId", status FROM t2t_app_drivers ORDER BY id'),
    query('SELECT id, name, role, phone FROM t2t_app_members ORDER BY id'),
  ]);
  res.json({ profile: prof.rows[0]?.data || null, vehicles: vehs.rows, serviceAreas: areas.rows, organisation: orgs.rows[0] ? { id: orgs.rows[0].id, name: orgs.rows[0].name, verificationStatus: orgs.rows[0].verification_status, ...(orgs.rows[0].data || {}) } : null, drivers: drivers.rows, members: members.rows });
}));

app.post('/api/collector/vehicles', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const { rows } = await query('INSERT INTO t2t_app_vehicles (registration_number, vehicle_type, capacity_kg) VALUES ($1,$2,$3) RETURNING id, registration_number AS "registrationNumber", vehicle_type AS "vehicleType", capacity_kg AS "capacityKg", status', [b.registrationNumber, b.vehicleType || 'EV Van', Number(b.capacityKg || 500)]);
  await logEvent('vehicle.added', 'vehicle', rows[0].id, rows[0].registrationNumber, `Added vehicle ${rows[0].registrationNumber}`);
  res.json(rows[0]);
}));
app.delete('/api/collector/vehicles/:id', asyncRoute(async (req, res) => {
  await query('DELETE FROM t2t_app_vehicles WHERE id = $1', [Number(req.params.id)]);
  res.json({ success: true });
}));
app.post('/api/collector/service-areas', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const { rows } = await query('INSERT INTO t2t_app_service_areas (area_name, city, state, radius_km) VALUES ($1,$2,$3,$4) RETURNING id, area_name AS "areaName", city, state, radius_km AS "radiusKm"', [b.areaName, b.city || 'Hyderabad', b.state || 'Telangana', Number(b.radiusKm || 10)]);
  res.json(rows[0]);
}));
app.delete('/api/collector/service-areas/:id', asyncRoute(async (req, res) => {
  await query('DELETE FROM t2t_app_service_areas WHERE id = $1', [Number(req.params.id)]);
  res.json({ success: true });
}));
app.post('/api/logistics/drivers', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const { rows } = await query('INSERT INTO t2t_app_drivers (name, phone, license_number, vehicle_id) VALUES ($1,$2,$3,$4) RETURNING id, name, phone, license_number AS "licenseNumber", vehicle_id AS "vehicleId", status', [b.name, b.phone || null, b.licenseNumber || null, b.vehicleId || null]);
  res.json(rows[0]);
}));
app.delete('/api/logistics/drivers/:id', asyncRoute(async (req, res) => {
  await query('DELETE FROM t2t_app_drivers WHERE id = $1', [Number(req.params.id)]);
  res.json({ success: true });
}));
app.post('/api/logistics/vehicles', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const { rows } = await query('INSERT INTO t2t_app_vehicles (registration_number, vehicle_type, capacity_kg) VALUES ($1,$2,$3) RETURNING id, registration_number AS "registrationNumber", vehicle_type AS "vehicleType", capacity_kg AS "capacityKg", status', [b.registrationNumber, b.vehicleType || 'EV Van', Number(b.capacityKg || 500)]);
  res.json(rows[0]);
}));
app.post('/api/logistics/:orgId/members', asyncRoute(async (req, res) => {
  const b = req.body ?? {};
  const { rows } = await query('INSERT INTO t2t_app_members (name, role, phone) VALUES ($1,$2,$3) RETURNING id, name, role, phone', [b.name, b.role || 'Member', b.phone || null]);
  res.json(rows[0]);
}));
app.delete('/api/logistics/members/:id', asyncRoute(async (req, res) => {
  await query('DELETE FROM t2t_app_members WHERE id = $1', [Number(req.params.id)]);
  res.json({ success: true });
}));

// Onboarding & Profile status
app.get('/api/roles/profile-status', (_req, res) => res.json({
  producer: { role: 'producer', status: 'approved', approved: true, profileExists: true, isComplete: true, verificationStatus: 'approved' },
  consumer: { role: 'consumer', status: 'approved', approved: true, profileExists: true, isComplete: true, verificationStatus: 'approved' },
  collector: { role: 'collector', status: 'approved', approved: true, profileExists: true, isComplete: true, verificationStatus: 'approved' },
  admin: { role: 'admin', status: 'approved', approved: true, profileExists: true, isComplete: true, verificationStatus: 'approved' },
  organisation: { exists: true, isComplete: true, verificationStatus: 'approved' },
}));
for (const roleKey of ['producer', 'consumer', 'collector']) {
  app.get(`/api/onboarding/${roleKey}`, asyncRoute(async (_req, res) => {
    const { rows } = await query('SELECT data FROM t2t_app_profiles WHERE role_key = $1', [roleKey]);
    res.json({ profile: rows[0]?.data || null });
  }));
  app.put(`/api/onboarding/${roleKey}`, asyncRoute(async (req, res) => {
    const merged = { ...(req.body ?? {}), isComplete: true };
    await query(`INSERT INTO t2t_app_profiles (role_key, data, updated_at) VALUES ($1,$2::jsonb,NOW()) ON CONFLICT (role_key) DO UPDATE SET data = t2t_app_profiles.data || $2::jsonb, updated_at=NOW()`, [roleKey, JSON.stringify(merged)]);
    await logEvent(`onboarding.${roleKey}`, 'profile', 1, roleKey.toUpperCase(), `Saved ${roleKey} onboarding profile`);
    res.json({ profile: merged });
  }));
}

// Admin Overview, Approvals, Organisations, Transactions, Workflow
app.get('/api/admin/users', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_users ORDER BY id');
  res.json(rows.map(mapUser));
}));
app.get('/api/admin/listings', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_listings ORDER BY created_at DESC');
  res.json(rows.map(mapListing));
}));
app.post('/api/admin/listings/:id/moderate', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const { status = 'archived', notes = '' } = req.body ?? {};
  await query('UPDATE t2t_app_listings SET status = $1 WHERE id = $2', [status, id]);
  await logEvent('listing.moderated', 'listing', id, `LST-${id}`, `Moderated to ${status}${notes ? ` (${notes})` : ''}`);
  res.json({ success: true });
}));
app.get('/api/admin/overview', asyncRoute(async (_req, res) => {
  const [u, l, tx, pk, apps, orgs] = await Promise.all([
    query('SELECT roles FROM t2t_app_users'),
    query('SELECT status FROM t2t_app_listings'),
    query('SELECT status FROM t2t_app_transactions'),
    query('SELECT status FROM t2t_app_pickups'),
    query('SELECT role, status FROM t2t_app_role_applications'),
    query('SELECT verification_status FROM t2t_app_organisations'),
  ]);
  res.json({
    totalUsers: u.rows.length,
    totalProducers: u.rows.filter((x) => (x.roles || []).includes('producer')).length,
    totalConsumers: u.rows.filter((x) => (x.roles || []).includes('consumer')).length,
    totalCollectors: u.rows.filter((x) => (x.roles || []).includes('collector')).length,
    pendingCollectorApplications: apps.rows.filter((a) => a.role === 'collector' && a.status === 'pending').length,
    approvedCollectors: apps.rows.filter((a) => a.role === 'collector' && a.status === 'approved').length,
    rejectedApplications: apps.rows.filter((a) => a.status === 'rejected').length,
    suspendedCollectors: apps.rows.filter((a) => a.status === 'suspended').length,
    pendingLogisticsOrganisations: orgs.rows.filter((o) => o.verification_status === 'pending').length,
    approvedLogisticsOrganisations: orgs.rows.filter((o) => o.verification_status === 'approved').length,
    totalLogisticsOrganisations: orgs.rows.length,
    totalActiveListings: l.rows.filter((x) => x.status !== 'archived').length,
    totalListings: l.rows.length,
    totalTransactions: tx.rows.length,
    completedTransactions: tx.rows.filter((x) => x.status === 'completed').length,
    totalCollectionRequests: pk.rows.length,
    pendingCollectionRequests: pk.rows.filter((x) => x.status === 'pending').length,
    pendingRoleApplications: apps.rows.filter((a) => a.status === 'pending').length,
    generatedAt: new Date().toISOString(),
  });
}));
app.get('/api/admin/role-applications', asyncRoute(async (req, res) => {
  const { role, status } = req.query;
  const clauses = []; const params = [];
  if (role) { params.push(String(role)); clauses.push(`role = $${params.length}`); }
  if (status) { params.push(String(status)); clauses.push(`status = $${params.length}`); }
  const { rows } = await query(`SELECT * FROM t2t_app_role_applications ${clauses.length ? 'WHERE ' + clauses.join(' AND ') : ''} ORDER BY role_id`, params);
  res.json(rows.map((r) => ({ roleId: r.role_id, userId: r.user_id, userName: r.user_name, userEmail: r.user_email, userPhone: r.user_phone, role: r.role, status: r.status, isActive: r.is_active, verificationStatus: r.verification_status, reviewNotes: r.review_notes, reviewedByName: r.reviewed_by_name, reviewedAt: r.reviewed_at, submittedAt: r.created_at, createdAt: r.created_at, ...(r.data || {}) })));
}));
app.post('/api/admin/role-applications/:id/decision', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const { status = 'approved', reason = '' } = req.body ?? {};
  const { rows } = await query("UPDATE t2t_app_role_applications SET status=$1, verification_status=$1, is_active=($1='approved'), review_notes=$2, reviewed_by_name='T2T Pilot Operator', reviewed_at=NOW() WHERE role_id=$3 RETURNING *", [status, reason, id]);
  await logEvent('role.decided', 'role_application', id, `APP-${id}`, `${rows[0]?.user_name} (${rows[0]?.role}) -> ${status}`);
  res.json({ roleId: rows[0].role_id, status: rows[0].status, ...(rows[0].data || {}) });
}));
app.get('/api/admin/logistics-organisations', asyncRoute(async (req, res) => {
  const st = req.query.status ? String(req.query.status) : null;
  const { rows } = st ? await query('SELECT * FROM t2t_app_organisations WHERE verification_status=$1', [st]) : await query('SELECT * FROM t2t_app_organisations ORDER BY id');
  res.json(rows.map((r) => ({ id: r.id, name: r.name, ownerUserId: r.owner_user_id, verificationStatus: r.verification_status, verificationNotes: r.verification_notes, reviewedByName: r.reviewed_by_name, reviewedAt: r.reviewed_at, createdAt: r.created_at, ...(r.data || {}) })));
}));
app.post('/api/admin/logistics-organisations/:id/decision', asyncRoute(async (req, res) => {
  const id = Number(req.params.id);
  const { status = 'approved', reason = '' } = req.body ?? {};
  const { rows } = await query("UPDATE t2t_app_organisations SET verification_status=$1, verification_notes=$2, reviewed_by_name='T2T Pilot Operator', reviewed_at=NOW() WHERE id=$3 RETURNING *", [status, reason, id]);
  await logEvent('org.decided', 'logistics_org', id, `ORG-${id}`, `${rows[0]?.name} -> ${status}`);
  res.json({ id: rows[0].id, name: rows[0].name, verificationStatus: rows[0].verification_status, ...(rows[0].data || {}) });
}));
app.get('/api/admin/transactions', asyncRoute(async (req, res) => {
  const st = req.query.status ? String(req.query.status) : null;
  const { rows } = st ? await query('SELECT * FROM t2t_app_transactions WHERE status=$1 ORDER BY created_at DESC', [st]) : await query('SELECT * FROM t2t_app_transactions ORDER BY created_at DESC');
  res.json(rows.map(mapTx));
}));
app.post('/api/admin/invite', asyncRoute(async (req, res) => {
  const { email, fullName } = req.body ?? {};
  const { rows } = await query(
    `INSERT INTO t2t_app_users (email, full_name, primary_role, roles) VALUES ($1,$2,'admin','["admin"]')
     ON CONFLICT (email) DO UPDATE SET roles = t2t_app_users.roles || '["admin"]'::jsonb RETURNING *`,
    [email, fullName || String(email).split('@')[0]],
  );
  res.json({ created: true, promoted: false, alreadyAdmin: false, userId: rows[0].id, email: rows[0].email, fullName: rows[0].full_name, roles: rows[0].roles });
}));
app.get('/api/admin/profiles', asyncRoute(async (_req, res) => {
  const { rows: profs } = await query('SELECT role_key, data FROM t2t_app_profiles');
  const map = Object.fromEntries(profs.map((p) => [p.role_key, p.data]));
  const { rows: orgs } = await query('SELECT * FROM t2t_app_organisations ORDER BY id');
  res.json({
    producers: map.producer ? [{ id: 1, ...map.producer }] : [],
    consumers: map.consumer ? [{ id: 1, ...map.consumer }] : [],
    collectors: map.collector ? [{ id: 1, ...map.collector }] : [],
    organisations: orgs.map((r) => ({ id: r.id, name: r.name, verificationStatus: r.verification_status, ...(r.data || {}) })),
    businesses: [],
    documents: [],
  });
}));
app.post('/api/admin/verify', asyncRoute(async (req, res) => {
  const { entityType = 'entity', entityId = 0, approve = true, notes = '' } = req.body ?? {};
  await logEvent('admin.verify', entityType, Number(entityId), `${String(entityType).toUpperCase()}-${entityId}`, `${approve ? 'Approved' : 'Rejected'}${notes ? `: ${notes}` : ''}`);
  res.json({ success: true });
}));
app.get('/api/admin/workflow', asyncRoute(async (_req, res) => {
  const [apps, ins, dis, ref, ev, po, reqs, pks] = await Promise.all([
    query('SELECT * FROM t2t_app_role_applications'),
    query('SELECT * FROM t2t_app_inspections ORDER BY created_at DESC'),
    query('SELECT * FROM t2t_app_disputes ORDER BY created_at DESC'),
    query('SELECT * FROM t2t_app_referrals ORDER BY created_at DESC'),
    query('SELECT * FROM t2t_app_evidence_events ORDER BY created_at DESC LIMIT 100'),
    query('SELECT * FROM t2t_app_pooled_orders ORDER BY created_at DESC'),
    query('SELECT * FROM t2t_app_requirements ORDER BY created_at DESC'),
    query('SELECT * FROM t2t_app_pickups ORDER BY created_at DESC'),
  ]);
  res.json({
    filters: {},
    summary: {
      roleApplications: apps.rows.length,
      pendingRoleApplications: apps.rows.filter((a) => a.status === 'pending').length,
      verifiedUsers: 5,
      pendingInspections: ins.rows.filter((i) => i.decision === 'hold' || i.decision === 'pending').length,
      openDisputes: dis.rows.filter((d) => d.status === 'open').length,
      openReferrals: ref.rows.filter((r) => r.status !== 'closed').length,
      pooledOrders: po.rows.length,
      materialMatches: 8,
      buyerRequirements: reqs.rows.length,
      collectionAssignments: pks.rows.length,
      evidenceEvents: ev.rows.length,
    },
    roleApplications: apps.rows,
    inspections: ins.rows.map(mapInspection),
    disputes: dis.rows,
    municipalReferrals: ref.rows.map(mapReferral),
    evidenceEvents: ev.rows.map(mapEvent),
    pooledOrders: po.rows.map(mapPooledOrder),
    materialMatches: [],
    collectionAssignments: pks.rows.map(mapPickup),
    buyerRequirements: reqs.rows.map(mapRequirement),
    collections: pks.rows.map(mapPickup),
  });
}));
app.get('/api/admin/facilities', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_facilities ORDER BY id');
  res.json(rows);
}));
app.get('/api/exchange/industries', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT id, name, active_lots AS "activeLots", match_rate AS "matchRate" FROM t2t_app_industries ORDER BY id');
  res.json(rows);
}));
app.get('/api/exchange/surplus', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_listings WHERE quantity_kg >= 100');
  res.json(rows.map(mapListing));
}));
app.get('/api/exchange/pools', asyncRoute(async (_req, res) => {
  const { rows } = await query('SELECT * FROM t2t_app_pools');
  res.json(rows);
}));
app.get('/api/rentals', asyncRoute(async (_req, res) => {
  const { rows } = await query("SELECT * FROM t2t_app_assets WHERE mode IN ('rental','lease')");
  res.json(rows);
}));
app.get('/api/repairs', asyncRoute(async (_req, res) => {
  const { rows } = await query("SELECT * FROM t2t_app_assets WHERE mode = 'repair'");
  res.json(rows);
}));
app.get('/api/network/nodes', (_req, res) => res.json([]));
app.get('/api/network/routes', (_req, res) => res.json([]));

app.use((err, _req, res, _next) => {
  console.error('[API error]', err.message);
  res.status(500).json({ error: err.message || 'Internal server error' });
});

async function start() {
  await applySchema();
  const seeded = await seedIfEmpty();
  console.log(`[T2T Postgres API] Schema ready on database t2t_app (${seeded ? 'seeded initial data' : 'existing data kept'})`);
  app.listen(PORT, '127.0.0.1', () => {
    console.log(`[T2T Postgres API] Listening on http://127.0.0.1:${PORT}`);
  });
}

start().catch(async (err) => {
  console.error('[T2T Postgres API] Failed to start:', err);
  await pool.end().catch(() => undefined);
  process.exit(1);
});
