-- T2T (Trash to Treasure) persistent PostgreSQL schema
-- Stored inside dedicated database `t2t_app` so legacy tables are untouched.

CREATE TABLE IF NOT EXISTS t2t_app_users (
  id SERIAL PRIMARY KEY,
  email TEXT UNIQUE NOT NULL,
  full_name TEXT NOT NULL,
  primary_role TEXT NOT NULL DEFAULT 'producer',
  roles JSONB NOT NULL DEFAULT '["producer"]'::jsonb,
  is_verified BOOLEAN NOT NULL DEFAULT TRUE,
  phone TEXT,
  status TEXT NOT NULL DEFAULT 'active',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_roles (
  id SERIAL PRIMARY KEY,
  user_id INT NOT NULL REFERENCES t2t_app_users(id) ON DELETE CASCADE,
  role TEXT NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  status TEXT NOT NULL DEFAULT 'approved',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE(user_id, role)
);

CREATE TABLE IF NOT EXISTS t2t_app_profiles (
  role_key TEXT PRIMARY KEY,
  data JSONB NOT NULL DEFAULT '{}'::jsonb,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_organisations (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  owner_user_id INT REFERENCES t2t_app_users(id),
  verification_status TEXT NOT NULL DEFAULT 'pending',
  verification_notes TEXT,
  reviewed_by_name TEXT,
  reviewed_at TIMESTAMPTZ,
  data JSONB NOT NULL DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_role_applications (
  role_id SERIAL PRIMARY KEY,
  user_id INT REFERENCES t2t_app_users(id),
  user_name TEXT NOT NULL,
  user_email TEXT NOT NULL,
  user_phone TEXT,
  role TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'pending',
  is_active BOOLEAN NOT NULL DEFAULT FALSE,
  verification_status TEXT,
  review_notes TEXT,
  reviewed_by_name TEXT,
  reviewed_at TIMESTAMPTZ,
  data JSONB NOT NULL DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_vehicles (
  id SERIAL PRIMARY KEY,
  registration_number TEXT NOT NULL,
  vehicle_type TEXT NOT NULL,
  capacity_kg INT NOT NULL DEFAULT 500,
  status TEXT NOT NULL DEFAULT 'active',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_service_areas (
  id SERIAL PRIMARY KEY,
  area_name TEXT NOT NULL,
  city TEXT NOT NULL DEFAULT 'Hyderabad',
  state TEXT NOT NULL DEFAULT 'Telangana',
  radius_km INT NOT NULL DEFAULT 10,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_drivers (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  phone TEXT,
  license_number TEXT,
  vehicle_id INT,
  status TEXT NOT NULL DEFAULT 'active',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_members (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  role TEXT NOT NULL,
  phone TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_collectors (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  zone TEXT NOT NULL,
  vehicle TEXT NOT NULL,
  rating NUMERIC(3,2) NOT NULL DEFAULT 4.8,
  completed_pickups INT NOT NULL DEFAULT 0,
  eta_min INT NOT NULL DEFAULT 25,
  accepts JSONB NOT NULL DEFAULT '[]'::jsonb,
  verified BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS t2t_app_listings (
  id SERIAL PRIMARY KEY,
  owner_id INT REFERENCES t2t_app_users(id),
  title TEXT NOT NULL,
  material TEXT NOT NULL,
  seller TEXT NOT NULL,
  seller_role TEXT NOT NULL DEFAULT 'Producer',
  location TEXT NOT NULL,
  location_tag TEXT,
  latitude DOUBLE PRECISION,
  longitude DOUBLE PRECISION,
  quantity_kg DOUBLE PRECISION NOT NULL,
  available_quantity_kg DOUBLE PRECISION NOT NULL,
  price_per_kg DOUBLE PRECISION NOT NULL DEFAULT 0,
  grade TEXT NOT NULL DEFAULT 'Sorted',
  verified BOOLEAN NOT NULL DEFAULT TRUE,
  description TEXT NOT NULL DEFAULT '',
  type TEXT NOT NULL DEFAULT 'sell',
  co2_offset_kg DOUBLE PRECISION NOT NULL DEFAULT 0,
  image_urls JSONB NOT NULL DEFAULT '[]'::jsonb,
  section TEXT NOT NULL DEFAULT 'buy_sell',
  subcategory TEXT,
  unit TEXT NOT NULL DEFAULT 'kg',
  condition TEXT NOT NULL DEFAULT 'Good',
  price_type TEXT NOT NULL DEFAULT 'fixed',
  fulfillment TEXT NOT NULL DEFAULT 'pickup',
  availability TEXT,
  status TEXT NOT NULL DEFAULT 'active',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_favourites (
  user_id INT NOT NULL REFERENCES t2t_app_users(id) ON DELETE CASCADE,
  material_id INT NOT NULL REFERENCES t2t_app_listings(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (user_id, material_id)
);

CREATE TABLE IF NOT EXISTS t2t_app_reviews (
  id SERIAL PRIMARY KEY,
  target_user_id INT NOT NULL REFERENCES t2t_app_users(id) ON DELETE CASCADE,
  author_name TEXT NOT NULL,
  score INT NOT NULL CHECK (score BETWEEN 1 AND 5),
  comment TEXT NOT NULL DEFAULT '',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_offers (
  id SERIAL PRIMARY KEY,
  material_id INT NOT NULL REFERENCES t2t_app_listings(id) ON DELETE CASCADE,
  buyer_id INT NOT NULL REFERENCES t2t_app_users(id),
  seller_id INT NOT NULL REFERENCES t2t_app_users(id),
  quantity_kg DOUBLE PRECISION NOT NULL,
  offered_price_per_kg DOUBLE PRECISION NOT NULL,
  total_amount DOUBLE PRECISION NOT NULL,
  message TEXT,
  status TEXT NOT NULL DEFAULT 'pending',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_orders (
  id SERIAL PRIMARY KEY,
  order_code TEXT UNIQUE NOT NULL,
  material_id INT REFERENCES t2t_app_listings(id) ON DELETE SET NULL,
  offer_id INT REFERENCES t2t_app_offers(id) ON DELETE SET NULL,
  buyer_id INT REFERENCES t2t_app_users(id),
  seller_id INT REFERENCES t2t_app_users(id),
  quantity_kg DOUBLE PRECISION NOT NULL,
  unit_price_per_kg DOUBLE PRECISION NOT NULL,
  total_amount DOUBLE PRECISION NOT NULL,
  status TEXT NOT NULL DEFAULT 'confirmed',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_transactions (
  id SERIAL PRIMARY KEY,
  transaction_code TEXT UNIQUE NOT NULL,
  order_id INT,
  collection_request_id INT,
  buyer_id INT,
  seller_id INT,
  material_id INT,
  amount DOUBLE PRECISION NOT NULL,
  currency TEXT NOT NULL DEFAULT 'INR',
  platform_fee DOUBLE PRECISION NOT NULL DEFAULT 0,
  status TEXT NOT NULL DEFAULT 'pending',
  co2_saved_kg DOUBLE PRECISION NOT NULL DEFAULT 0,
  buyer_name TEXT,
  buyer_email TEXT,
  seller_name TEXT,
  seller_email TEXT,
  material_title TEXT,
  material_category TEXT,
  order_code TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_pickups (
  id SERIAL PRIMARY KEY,
  tracking_id TEXT UNIQUE NOT NULL,
  address TEXT NOT NULL,
  materials JSONB NOT NULL DEFAULT '[]'::jsonb,
  estimated_kg DOUBLE PRECISION NOT NULL,
  estimated_payout DOUBLE PRECISION NOT NULL DEFAULT 0,
  slot TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'pending',
  status_step INT NOT NULL DEFAULT 0,
  collector_name TEXT NOT NULL DEFAULT 'Unassigned',
  requester_id INT,
  zone TEXT,
  order_id INT,
  vehicle_id INT,
  vehicle_registration TEXT,
  receiver_confirmed_at TIMESTAMPTZ,
  completed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_pickup_verifications (
  id SERIAL PRIMARY KEY,
  pickup_id INT NOT NULL REFERENCES t2t_app_pickups(id) ON DELETE CASCADE,
  verified_weight_kg DOUBLE PRECISION NOT NULL,
  claimed_weight_kg DOUBLE PRECISION NOT NULL,
  status TEXT NOT NULL,
  notes TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_trace_records (
  tracking_id TEXT PRIMARY KEY,
  material TEXT NOT NULL,
  weight_kg DOUBLE PRECISION NOT NULL,
  origin TEXT NOT NULL,
  collector TEXT NOT NULL,
  destination TEXT NOT NULL,
  current_step INT NOT NULL DEFAULT 0,
  co2_saved_kg DOUBLE PRECISION NOT NULL DEFAULT 0,
  checkpoints JSONB NOT NULL DEFAULT '[]'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_trace_history (
  id SERIAL PRIMARY KEY,
  tracking_id TEXT NOT NULL,
  action TEXT NOT NULL,
  note TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_qr_challenges (
  code TEXT PRIMARY KEY,
  allocation TEXT NOT NULL,
  stop TEXT NOT NULL,
  weight_grams INT NOT NULL,
  expires_at TIMESTAMPTZ NOT NULL,
  driver_signed BOOLEAN NOT NULL DEFAULT FALSE,
  inspector_signed BOOLEAN NOT NULL DEFAULT FALSE,
  consumed BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_requirements (
  id SERIAL PRIMARY KEY,
  user_id INT,
  title TEXT NOT NULL,
  category_slug TEXT NOT NULL,
  categories JSONB NOT NULL DEFAULT '[]'::jsonb,
  requirement_mode TEXT DEFAULT 'pool',
  quantity_kg DOUBLE PRECISION NOT NULL,
  min_quantity_kg DOUBLE PRECISION,
  unit TEXT NOT NULL DEFAULT 'kg',
  quality_requirement TEXT,
  preferred_grade TEXT,
  max_price_per_kg DOUBLE PRECISION,
  budget DOUBLE PRECISION,
  demand_type TEXT NOT NULL DEFAULT 'spot',
  delivery_preference TEXT NOT NULL DEFAULT 'pickup',
  max_supplier_distance_km DOUBLE PRECISION NOT NULL DEFAULT 10,
  delivery_location TEXT NOT NULL,
  city TEXT,
  status TEXT NOT NULL DEFAULT 'open',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_pools (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  category_slug TEXT NOT NULL,
  target_kg DOUBLE PRECISION NOT NULL,
  committed_kg DOUBLE PRECISION NOT NULL DEFAULT 0,
  status TEXT NOT NULL DEFAULT 'open',
  radius_km DOUBLE PRECISION NOT NULL DEFAULT 10,
  contributions JSONB NOT NULL DEFAULT '[]'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_pooled_orders (
  id SERIAL PRIMARY KEY,
  order_group_code TEXT UNIQUE NOT NULL,
  requirement_id INT,
  buyer_id INT,
  total_approved_kg DOUBLE PRECISION NOT NULL,
  total_shortfall_kg DOUBLE PRECISION NOT NULL DEFAULT 0,
  status TEXT NOT NULL DEFAULT 'approved',
  suppliers JSONB NOT NULL DEFAULT '[]'::jsonb,
  buyer_approved_reopen BOOLEAN NOT NULL DEFAULT FALSE,
  shortfall_reopened_kg DOUBLE PRECISION NOT NULL DEFAULT 0,
  notes TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_plans (
  id TEXT PRIMARY KEY,
  revision INT NOT NULL DEFAULT 1,
  rate DOUBLE PRECISION NOT NULL DEFAULT 10.6,
  slot TEXT NOT NULL DEFAULT '20 Dec · 18:00–20:00',
  approvals JSONB NOT NULL DEFAULT '["Buyer"]'::jsonb,
  w2_lost BOOLEAN NOT NULL DEFAULT FALSE,
  reserved BOOLEAN NOT NULL DEFAULT FALSE,
  route_alt BOOLEAN NOT NULL DEFAULT FALSE,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_inspections (
  id SERIAL PRIMARY KEY,
  inspection_code TEXT UNIQUE NOT NULL,
  order_id INT,
  listing_id INT,
  qr_tracking_id INT,
  collection_request_id INT,
  raised_by_user_id INT,
  inspector_user_id INT,
  material_slug TEXT,
  declared_weight_kg DOUBLE PRECISION NOT NULL DEFAULT 0,
  verified_weight_kg DOUBLE PRECISION NOT NULL DEFAULT 0,
  grade TEXT,
  condition TEXT,
  contamination_level TEXT,
  impurity_percent DOUBLE PRECISION NOT NULL DEFAULT 0,
  photos JSONB NOT NULL DEFAULT '[]'::jsonb,
  comments TEXT,
  decision TEXT NOT NULL DEFAULT 'pending',
  disputed_quantity_kg DOUBLE PRECISION NOT NULL DEFAULT 0,
  hold_status TEXT NOT NULL DEFAULT 'held',
  restricted_material BOOLEAN NOT NULL DEFAULT FALSE,
  resolved_by_user_id INT,
  resolved_at TIMESTAMPTZ,
  evidences JSONB NOT NULL DEFAULT '[]'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_disputes (
  id SERIAL PRIMARY KEY,
  code TEXT UNIQUE NOT NULL,
  inspection_id INT,
  order_id INT,
  raised_by_user_id INT,
  subject TEXT NOT NULL,
  description TEXT,
  status TEXT NOT NULL DEFAULT 'open',
  resolution_notes TEXT,
  evidences JSONB NOT NULL DEFAULT '[]'::jsonb,
  resolved_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_referrals (
  id SERIAL PRIMARY KEY,
  referral_code TEXT UNIQUE NOT NULL,
  reporter_user_id INT,
  material_slug TEXT NOT NULL,
  waste_type TEXT NOT NULL,
  quantity_kg DOUBLE PRECISION NOT NULL DEFAULT 0,
  address TEXT NOT NULL,
  city TEXT NOT NULL DEFAULT 'Hyderabad',
  zone TEXT,
  preferred_provider TEXT,
  assigned_provider TEXT,
  external_ticket_id TEXT,
  integration_mode TEXT NOT NULL DEFAULT 'specialist_only',
  status TEXT NOT NULL DEFAULT 'pending_referral',
  status_notes TEXT,
  evidence JSONB NOT NULL DEFAULT '[]'::jsonb,
  reporter_notified BOOLEAN NOT NULL DEFAULT TRUE,
  closure_evidence TEXT,
  closed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_evidence_events (
  id SERIAL PRIMARY KEY,
  event_type TEXT NOT NULL,
  actor_user_id INT,
  entity_type TEXT NOT NULL,
  entity_id INT,
  reference_code TEXT,
  description TEXT NOT NULL,
  payload JSONB NOT NULL DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_evidence_created ON t2t_app_evidence_events (created_at DESC);
CREATE INDEX IF NOT EXISTS idx_evidence_type ON t2t_app_evidence_events (event_type);

CREATE TABLE IF NOT EXISTS t2t_app_assets (
  id SERIAL PRIMARY KEY,
  serial TEXT UNIQUE NOT NULL,
  asset TEXT NOT NULL,
  mode TEXT NOT NULL,
  condition TEXT NOT NULL DEFAULT 'Good',
  due_date TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'active',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_policy_revisions (
  id SERIAL PRIMARY KEY,
  note TEXT NOT NULL,
  actor TEXT NOT NULL DEFAULT 'T2T Pilot Operator',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_alarm_decisions (
  rule_id TEXT PRIMARY KEY,
  decision TEXT NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_rewards_ledger (
  id SERIAL PRIMARY KEY,
  delta INT NOT NULL,
  reason TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_photo_digests (
  digest TEXT PRIMARY KEY,
  label TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_settings (
  key TEXT PRIMARY KEY,
  value JSONB NOT NULL DEFAULT '{}'::jsonb,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS t2t_app_facilities (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  city TEXT NOT NULL DEFAULT 'Hyderabad',
  materials JSONB NOT NULL DEFAULT '[]'::jsonb,
  verified BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS t2t_app_industries (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  active_lots INT NOT NULL DEFAULT 0,
  match_rate INT NOT NULL DEFAULT 95
);

CREATE TABLE IF NOT EXISTS t2t_app_ai_analyses (
  id SERIAL PRIMARY KEY,
  analysis_code TEXT UNIQUE NOT NULL,
  domain TEXT NOT NULL DEFAULT 'segregation',
  reference_id TEXT,
  input_text TEXT NOT NULL DEFAULT '',
  has_image BOOLEAN NOT NULL DEFAULT FALSE,
  image_digest TEXT,
  provider TEXT NOT NULL DEFAULT 'Local deterministic policy engine',
  model TEXT NOT NULL DEFAULT 'policy-v2',
  primary_label TEXT NOT NULL,
  category_slug TEXT NOT NULL,
  confidence DOUBLE PRECISION NOT NULL DEFAULT 0.75,
  confidence_band TEXT NOT NULL DEFAULT 'medium',
  policy_status TEXT NOT NULL DEFAULT 'Eligible to list',
  safety_override BOOLEAN NOT NULL DEFAULT FALSE,
  segregation JSONB NOT NULL DEFAULT '{}'::jsonb,
  xai JSONB NOT NULL DEFAULT '{}'::jsonb,
  price_estimate JSONB,
  co2_saved_kg DOUBLE PRECISION NOT NULL DEFAULT 0,
  human_feedback TEXT,
  human_override_label TEXT,
  human_notes TEXT,
  feedback_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_t2t_ai_analyses_domain ON t2t_app_ai_analyses(domain, created_at DESC);
