import { query, logEvent } from './db.js';

export async function seedIfEmpty() {
  const { rows } = await query('SELECT COUNT(*)::int AS cnt FROM t2t_app_users');
  if (rows[0].cnt > 0) return false;
  await insertSeedData();
  return true;
}

export async function resetAndSeed() {
  await query(`
    TRUNCATE TABLE
      t2t_app_favourites, t2t_app_reviews, t2t_app_offers, t2t_app_orders,
      t2t_app_transactions, t2t_app_pickup_verifications, t2t_app_pickups,
      t2t_app_trace_history, t2t_app_trace_records, t2t_app_qr_challenges,
      t2t_app_requirements, t2t_app_pools, t2t_app_pooled_orders, t2t_app_plans,
      t2t_app_inspections, t2t_app_disputes, t2t_app_referrals,
      t2t_app_evidence_events, t2t_app_assets, t2t_app_policy_revisions,
      t2t_app_alarm_decisions, t2t_app_rewards_ledger, t2t_app_photo_digests,
      t2t_app_settings, t2t_app_vehicles, t2t_app_service_areas,
      t2t_app_drivers, t2t_app_members, t2t_app_collectors,
      t2t_app_organisations, t2t_app_role_applications, t2t_app_profiles,
      t2t_app_roles, t2t_app_listings, t2t_app_facilities,
      t2t_app_industries, t2t_app_ai_analyses, t2t_app_users
    RESTART IDENTITY CASCADE
  `);
  await insertSeedData();
}

async function insertSeedData() {
  // Users
  await query(`
    INSERT INTO t2t_app_users (id, email, full_name, primary_role, roles, is_verified, phone, status)
    VALUES
      (1, 'operator@t2t.demo', 'T2T Pilot Operator', 'producer', '["producer","consumer","collector","admin"]', true, '+91 98480 00001', 'active'),
      (2, 'balanagar@t2t.demo', 'Balanagar Timber Hub (Producer A)', 'producer', '["producer"]', true, '+91 98480 00002', 'active'),
      (3, 'kukatpally@t2t.demo', 'Kukatpally Estates (Producer B)', 'producer', '["producer","collector"]', true, '+91 98480 00003', 'active'),
      (4, 'begumpet@t2t.demo', 'Begumpet Reclaimers (D1)', 'consumer', '["consumer"]', true, '+91 98480 00004', 'active'),
      (5, 'fleet@t2t.demo', 'HYD-07 EV Fleet', 'collector', '["collector"]', true, '+91 98480 00005', 'active')
  `);
  await query(`SELECT setval('t2t_app_users_id_seq', (SELECT COALESCE(MAX(id), 1) FROM t2t_app_users))`);

  // Roles for primary user
  for (const r of ['producer', 'consumer', 'collector', 'admin']) {
    await query(
      `INSERT INTO t2t_app_roles (user_id, role, is_active, status) VALUES (1, $1, true, 'approved') ON CONFLICT DO NOTHING`,
      [r],
    );
  }

  // Onboarding profiles
  await query(
    `INSERT INTO t2t_app_profiles (role_key, data) VALUES
      ('producer', '{"organisationName":"Sanath Nagar Plastics (H1)","contactName":"T2T Pilot Operator","city":"Hyderabad","state":"Telangana","address":"Sanath Nagar Industrial Estate","materials":["plastic waste","carton waste","paper waste"],"verificationStatus":"approved","isComplete":true}'),
      ('consumer', '{"businessName":"Begumpet Reclaimers (D1)","contactName":"T2T Pilot Operator","city":"Hyderabad","state":"Telangana","address":"Begumpet, Hyderabad","preferredMaterials":["carton waste","plastic waste"],"verificationStatus":"approved","isComplete":true}'),
      ('collector', '{"companyName":"HYD-07 EV Fleet","collectorType":"ev_fleet","city":"Hyderabad","state":"Telangana","primaryLocation":"Madhapur Corridor","capacityKg":1500,"materialsHandled":["plastic waste","carton waste","paper waste","metal scrap","glass waste"],"verificationStatus":"approved","isComplete":true}')`,
  );

  // Fleet & Logistics
  await query(`
    INSERT INTO t2t_app_vehicles (registration_number, vehicle_type, capacity_kg, status) VALUES
      ('TS-09-EV-0712', '3W EV Cargo', 600, 'active'),
      ('TS-08-GL-2204', 'Mini LCV 1.5T', 1500, 'active')
  `);
  await query(`
    INSERT INTO t2t_app_service_areas (area_name, city, state, radius_km) VALUES
      ('Madhapur – Balanagar', 'Hyderabad', 'Telangana', 10),
      ('Kukatpally – Secunderabad', 'Hyderabad', 'Telangana', 12)
  `);
  await query(`
    INSERT INTO t2t_app_drivers (name, phone, license_number, vehicle_id, status) VALUES
      ('Ramesh Rao', '+91 98480 11101', 'TS09-2021-88412', 1, 'active'),
      ('Suresh Naik', '+91 98480 11102', 'TS08-2020-44108', 2, 'active')
  `);
  await query(`
    INSERT INTO t2t_app_members (name, role, phone) VALUES ('Anil Reddy', 'Dispatcher', '+91 98480 00005')
  `);
  await query(`
    INSERT INTO t2t_app_collectors (name, zone, vehicle, rating, completed_pickups, eta_min, accepts, verified) VALUES
      ('HYD-07 EV Fleet', 'Madhapur · Balanagar · Begumpet', '3-Wheeler EV Cargo (TS-09-EV-0712)', 4.9, 148, 18, '["plastic waste","carton waste","paper waste","metal scrap","glass waste"]', true),
      ('Deccan Green Logistics', 'Kukatpally · Miyapur · Secunderabad', 'Mini LCV 1.5T (TS-08-GL-2204)', 4.7, 92, 26, '["carton waste","plastic waste","metal scrap","organic waste","residual waste"]', true),
      ('GHMC Authorised E-Waste Desk', 'Hyderabad Metro (All Zones)', 'Sealed Hazmat Van (TS-09-HZ-4401)', 4.8, 64, 45, '["e-waste","residual waste"]', true)
  `);
  await query(`
    INSERT INTO t2t_app_organisations (name, owner_user_id, verification_status, data) VALUES
      ('Deccan Green Logistics', 5, 'approved', '{"ownerName":"HYD-07 EV Fleet","ownerEmail":"fleet@t2t.demo","registrationNumber":"TS-LOG-2026-07","contactPerson":"Anil Reddy","contactPhone":"+91 98480 00005","businessAddress":"Plot 14, Madhapur Corridor, Hyderabad","operatingLocations":["Madhapur","Balanagar","Begumpet","Secunderabad"],"serviceAreas":["Zone 4 West","Central Corridor"],"collectionCapabilities":["Dry recyclables","Pallet boards","HDPE bales"],"verificationDocs":["TS-LOG-2026-07.pdf"],"serviceAvailability":"Mon–Sat, 06:00–22:00"}'),
      ('Kukatpally Scrap Carriers', 3, 'pending', '{"ownerName":"Kukatpally Estates","ownerEmail":"kukatpally@t2t.demo","registrationNumber":"TS-LOG-2026-19","contactPerson":"Kavitha Rao","contactPhone":"+91 98480 00003","businessAddress":"KPHB Phase 3, Hyderabad","operatingLocations":["Kukatpally","Miyapur"],"serviceAreas":["North-West Corridor"],"collectionCapabilities":["Bulk scrap","C&D rubble"],"verificationDocs":["KSC-registration.pdf"],"serviceAvailability":"Mon–Sat, 07:00–19:00"}')
  `);
  await query(`
    INSERT INTO t2t_app_role_applications (user_id, user_name, user_email, user_phone, role, status, is_active, verification_status, data) VALUES
      (5, 'HYD-07 EV Fleet', 'fleet@t2t.demo', '+91 98480 00005', 'collector', 'approved', true, 'approved', '{"collectorType":"ev_fleet","companyName":"Deccan Green Logistics","vehicleType":"3W EV Cargo","vehicleRegistrationNumber":"TS-09-EV-0712","vehicleCapacityKg":600,"materialsHandled":["plastic waste","carton waste","paper waste"],"operatingLocation":"Madhapur, Hyderabad","city":"Hyderabad","state":"Telangana","serviceRadiusKm":10,"profileComplete":true}'),
      (3, 'Kukatpally Estates', 'kukatpally@t2t.demo', '+91 98480 00003', 'collector', 'pending', false, 'pending', '{"collectorType":"logistics_org","companyName":"Kukatpally Scrap Carriers","vehicleType":"Mini LCV","vehicleCapacityKg":1200,"materialsHandled":["carton waste","metal scrap","residual waste"],"operatingLocation":"Kukatpally, Hyderabad","city":"Hyderabad","state":"Telangana","serviceRadiusKm":15,"profileComplete":true}')
  `);

  // Listings
  await query(`
    INSERT INTO t2t_app_listings (owner_id, title, material, seller, seller_role, location, location_tag, latitude, longitude, quantity_kg, available_quantity_kg, price_per_kg, grade, verified, description, type, co2_offset_kg, section, subcategory, unit, condition, price_type, fulfillment, availability, status)
    VALUES
      (1, 'Clean #2 HDPE Flakes — Pooled Pilot Lot', 'plastic waste', 'Sanath Nagar Plastics (H1)', 'Producer', 'Sanath Nagar Industrial Estate, Hyderabad', 'Sanath Nagar', 17.456, 78.444, 500, 480, 6, 'Sorted', true, 'Washed resin #2 HDPE flakes (spec HDPE-FLK-v1.2). Aggregated from 3 verified local suppliers with scale ticket SC-07.', 'sell', 912, 'buy_sell', NULL, 'kg', 'Good', 'fixed', 'both', 'Ready for dispatch', 'active'),
      (2, 'Reusable Timber & Packaging Boards (W1)', 'carton waste', 'Balanagar Timber Hub', 'Producer', 'Balanagar, Hyderabad', 'Balanagar', 17.472, 78.449, 120, 120, 11, 'Grade A', true, 'Dry, intact pallet boards (BOARDS-v1.0), 4.2 km from Begumpet corridor. Eligible for 10 km pooled pickup.', 'sell', 144, 'buy_sell', NULL, 'kg', 'Good', 'fixed', 'pickup', 'Mon–Sat, 09:00–17:00', 'active'),
      (3, 'Dry Corrugated Carton Bales (W2)', 'carton waste', 'Kukatpally Estates', 'Producer', 'Kukatpally Housing Board, Hyderabad', 'Kukatpally', 17.493, 78.401, 80, 80, 10, 'Baled', true, 'Flattened clean carton boxes and intact shipping boards, moisture verified below 8%. 8.7 km road distance.', 'sell', 96, 'buy_sell', NULL, 'kg', 'Like New', 'negotiable', 'pickup', 'Daily morning slot', 'active'),
      (1, 'Office Paper & Shredded Archive Bundles', 'paper waste', 'Madhapur Tech Park', 'Producer', 'Madhapur, Hyderabad', 'Madhapur', 17.448, 78.391, 210, 210, 14, 'Grade A', true, 'Clean white A4 office paper, staples removed, stored indoors in dry kraft sacks.', 'sell', 294, 'buy_sell', NULL, 'kg', 'Good', 'fixed', 'both', 'Weekdays after 18:00', 'active'),
      (2, 'Refurbishable Desktop Monitors (14 Units)', 'e-waste', 'HITEC Campus Ops', 'Producer', 'HITEC City, Hyderabad', 'HITEC City', 17.443, 78.377, 84, 84, 58, 'Grade B', true, '24-inch IPS monitors needing power-board repair or authorised e-waste recovery. Specialist handler check required.', 'sell', 319, 'repair_recycle', 'repair', 'kg', 'Needs Repair', 'negotiable', 'pickup', 'By appointment', 'active'),
      (3, 'Clear Glass Bottles & Lab Jars (Sorted)', 'glass waste', 'Begumpet Bottling Unit', 'Producer', 'Begumpet, Hyderabad', 'Begumpet', 17.444, 78.466, 160, 160, 8, 'Sorted', true, 'Intact clear flint glass bottles and crates ready for wash-and-reuse or cullet recycling.', 'sell', 112, 'repair_recycle', 'recycle', 'kg', 'Good', 'fixed', 'both', 'Tue / Thu / Sat', 'active'),
      (1, 'Canteen Vegetable & Coffee Grounds Feedstock', 'organic waste', 'Gachibowli Kitchen Co-op', 'Producer', 'Gachibowli, Hyderabad', 'Gachibowli', 17.440, 78.348, 300, 300, 0, 'Sorted', true, 'Source-separated uncooked produce trimmings and spent coffee grounds suitable for biogas or windrow composting.', 'sell', 150, 'bio_waste', 'biogas', 'kg', 'Fair', 'free', 'pickup', 'Daily 06:30–09:00', 'active'),
      (2, 'Clean Aluminium Extrusion Offcuts', 'metal scrap', 'Balanagar FabWorks', 'Producer', 'Balanagar, Hyderabad', 'Balanagar', 17.470, 78.455, 190, 190, 52, 'Grade A', true, 'Uncoated 6063 aluminium window-frame offcuts, weighed dry on calibrated platform scale.', 'sell', 779, 'scrap_waste', 'bulk scrap', 'kg', 'Scrap', 'fixed', 'pickup', 'Mon–Fri', 'active')
  `);

  await query(`INSERT INTO t2t_app_favourites (user_id, material_id) VALUES (1, 1)`);
  await query(`
    INSERT INTO t2t_app_reviews (target_user_id, author_name, score, comment) VALUES
      (1, 'Begumpet Reclaimers', 5, 'Dry flakes, accurate scale ticket.'),
      (2, 'HYD-07 EV Fleet', 5, 'Loaded on time with pre-sorted boards.')
  `);
  await query(`
    INSERT INTO t2t_app_offers (material_id, buyer_id, seller_id, quantity_kg, offered_price_per_kg, total_amount, message, status)
    VALUES (4, 4, 1, 100, 13.5, 1350, 'Can pick up Friday evening with EV van.', 'pending')
  `);
  await query(`
    INSERT INTO t2t_app_orders (order_code, material_id, buyer_id, seller_id, quantity_kg, unit_price_per_kg, total_amount, status) VALUES
      ('T2T-ORD-501', 2, 4, 2, 200, 10.6, 2120, 'in_transit'),
      ('T2T-ORD-502', 1, 1, 1, 480, 6, 2880, 'pending_inspection')
  `);
  await query(`
    INSERT INTO t2t_app_transactions (transaction_code, order_id, collection_request_id, buyer_id, seller_id, material_id, amount, status, co2_saved_kg, buyer_name, buyer_email, seller_name, seller_email, material_title, material_category, order_code) VALUES
      ('TXN-HYD-601', 2, 2, 1, 1, 1, 2880, 'completed', 912, 'Secunderabad Polymer Mill (D2)', 'mill@t2t.demo', 'Sanath Nagar Plastics (H1)', 'operator@t2t.demo', 'Clean #2 HDPE Flakes — Pooled Pilot Lot', 'plastic waste', 'T2T-ORD-502'),
      ('TXN-HYD-602', 1, 1, 4, 2, 2, 2120, 'in_progress', 240, 'Begumpet Reclaimers (D1)', 'begumpet@t2t.demo', 'Balanagar Timber Hub (Producer A)', 'balanagar@t2t.demo', 'Reusable Timber & Packaging Boards (W1)', 'carton waste', 'T2T-ORD-501')
  `);
  await query(`
    INSERT INTO t2t_app_pickups (tracking_id, address, materials, estimated_kg, estimated_payout, slot, status, status_step, collector_name, requester_id, zone, order_id, vehicle_id, vehicle_registration) VALUES
      ('T2T-HYD-07', 'W1 Balanagar → W2 Kukatpally → Begumpet (D1)', '["carton waste"]', 200, 2120, 'Today, 18:00 – 20:00', 'in_transit', 1, 'HYD-07 EV Fleet', 1, 'Madhapur Corridor', 1, 1, 'TS-09-EV-0712'),
      ('T2T-HYD-08', 'H1 Sanath Nagar → Secunderabad Mill (D2)', '["plastic waste"]', 500, 2880, 'Today, 08:00 – 10:30', 'delivered', 3, 'Deccan Green Logistics', 1, 'Sanath Nagar', 2, 2, 'TS-08-GL-2204')
  `);

  await query(`
    INSERT INTO t2t_app_trace_records (tracking_id, material, weight_kg, origin, collector, destination, current_step, co2_saved_kg, checkpoints) VALUES
      ('T2T-HYD-08', 'plastic waste', 500, 'Sanath Nagar Industrial Estate (H1)', 'Deccan Green Logistics', 'Secunderabad Polymer Mill (D2)', 3, 912, $1::jsonb),
      ('T2T-HYD-07', 'carton waste', 200, 'Balanagar (W1) + Kukatpally (W2)', 'HYD-07 EV Fleet', 'Begumpet Reclaimers (D1)', 1, 240, $2::jsonb)
  `, [
    JSON.stringify([
      { step: 0, title: 'Your scrap logged', location: 'Sanath Nagar (H1)', timestamp: '19 Dec 2026, 08:00 IST', note: '500 kg HDPE-FLK-v1.2 listed by Producer A (100), B (150), C (250).', done: true },
      { step: 1, title: 'Picked up', location: 'Scale SC-07 · Balanagar', timestamp: '19 Dec 2026, 09:42 IST', note: 'Dual QR handover completed. Driver + Inspector attested.', done: true },
      { step: 2, title: 'Sorted & graded', location: 'East Rail Sorting Yard', timestamp: '19 Dec 2026, 12:15 IST', note: '480 kg accepted · 20 kg from Producer C held pending dispute resolution.', done: true },
      { step: 3, title: 'Recycled at mill', location: 'Secunderabad Polymer Mill (D2)', timestamp: '19 Dec 2026, 16:30 IST', note: '405 kg verified output + 45 kg residue logged (93.75% proof coverage).', done: true },
      { step: 4, title: 'Made new', location: 'Circular Packaging Line', timestamp: 'Pending remaining 30 kg proof', note: 'Awaiting final batch certificate to close proof gap.', done: false },
    ]),
    JSON.stringify([
      { step: 0, title: 'Your scrap logged', location: 'W1 (120 kg @ 4.2 km) + W2 (80 kg @ 8.7 km)', timestamp: '20 Dec 2026, 04:15 IST', note: 'Atomic pool reserved. W3 (11.4 km) excluded with EXCEEDS_RADIUS.', done: true },
      { step: 1, title: 'Picked up', location: 'Madhapur Corridor · EV TS-09-EV-0712', timestamp: '20 Dec 2026, 05:10 IST', note: 'Fresh GPS (32 s). Pending dual handover confirmation at D1.', done: true },
      { step: 2, title: 'Sorted & graded', location: 'Begumpet Receiving Bay', timestamp: 'Pending', note: 'Moisture and dimension verification on arrival.', done: false },
      { step: 3, title: 'Recycled at mill', location: 'Begumpet Reclaimers (D1)', timestamp: 'Pending', note: 'Board reuse intake confirmation.', done: false },
      { step: 4, title: 'Made new', location: 'Reusable Packaging Pool', timestamp: 'Pending', note: 'Assets re-enter circulation.', done: false },
    ]),
  ]);

  await query(`
    INSERT INTO t2t_app_trace_history (tracking_id, action, note) VALUES
      ('T2T-HYD-08', 'batch.created', '500 kg HDPE-FLK-v1.2 tagged with QR'),
      ('T2T-HYD-08', 'custody.transfer', 'Sanath Nagar -> Deccan Green Logistics (SC-07)'),
      ('T2T-HYD-08', 'inspection.hold', '480 kg accepted, 20 kg disputed held'),
      ('T2T-HYD-07', 'batch.created', '200 kg BOARDS-v1.0 pooled (W1 + W2)'),
      ('T2T-HYD-07', 'pickup.in_transit', 'HYD-07 EV Fleet (GPS 32 s fresh)')
  `);

  await query(`
    INSERT INTO t2t_app_requirements (user_id, title, category_slug, categories, requirement_mode, quantity_kg, min_quantity_kg, quality_requirement, preferred_grade, max_price_per_kg, budget, demand_type, delivery_preference, max_supplier_distance_km, delivery_location, city, status) VALUES
      (1, 'Reusable Wood Boards — 200 kg Corridor Pool', 'carton waste', '["carton waste"]', 'pool', 200, 150, 'Dry intact boards (BOARDS-v1.0)', 'Grade A', 12, 2400, 'recurring', 'pickup', 10, 'Begumpet Reclaimers (D1), Hyderabad', 'Hyderabad', 'open'),
      (1, 'Clean #2 HDPE Flakes — 500 kg Spec HDPE-FLK-v1.2', 'plastic waste', '["plastic waste"]', 'pool', 500, 400, 'Impurity ≤ 5%, moisture ≤ 2%', 'Sorted', 6.5, 3250, 'spot', 'both', 10, 'Secunderabad Polymer Mill (D2), Hyderabad', 'Hyderabad', 'matched')
  `);

  await query(`
    INSERT INTO t2t_app_pools (name, category_slug, target_kg, committed_kg, status, radius_km, contributions) VALUES
      ('Hyderabad BOARDS-v1.0 Pool', 'carton waste', 200, 200, 'ready', 10, '[{"contributor":"W1 · Balanagar","quantityKg":120,"distanceKm":4.2},{"contributor":"W2 · Kukatpally","quantityKg":80,"distanceKm":8.7}]')
  `);

  await query(`
    INSERT INTO t2t_app_pooled_orders (order_group_code, requirement_id, buyer_id, total_approved_kg, total_shortfall_kg, status, suppliers, buyer_approved_reopen, shortfall_reopened_kg, notes) VALUES
      ('POOL-HDPE-500', 2, 1, 480, 20, 'partially_fulfilled', '[{"supplierName":"Producer A","allocatedKg":100,"acceptedKg":100,"ratePerKg":6,"amount":600},{"supplierName":"Producer B","allocatedKg":150,"acceptedKg":150,"ratePerKg":6,"amount":900},{"supplierName":"Producer C","allocatedKg":250,"acceptedKg":230,"heldKg":20,"ratePerKg":6,"amount":1380}]', false, 0, '20 kg share from Producer C held pending scale-ticket & impurity review.')
  `);

  await query(`
    INSERT INTO t2t_app_plans (id, revision, rate, slot, approvals, w2_lost, reserved, route_alt)
    VALUES ('boards', 1, 10.6, '20 Dec · 18:00–20:00', '["Buyer"]', false, false, false)
  `);

  await query(`
    INSERT INTO t2t_app_inspections (inspection_code, order_id, listing_id, qr_tracking_id, collection_request_id, raised_by_user_id, inspector_user_id, material_slug, declared_weight_kg, verified_weight_kg, grade, condition, contamination_level, impurity_percent, comments, decision, disputed_quantity_kg, hold_status, restricted_material, evidences) VALUES
      ('QIN-HDPE-20KG', 2, 1, 2, 2, 1, 5, 'plastic waste', 250, 230, 'Grade B', 'Fair', 'Medium', 4.6, 'Producer C share: impurity reading 460 ± 70 bp overlaps 500 bp gate -> HOLD pending independent review.', 'hold', 20, 'held', false, '[{"id":1,"note":"Scale ticket SC-07 · Gross 242 kg, Tare 12 kg, Net 230 kg","url":""}]'),
      ('QIN-BOARDS-W1', 1, 2, NULL, 1, 1, NULL, 'carton waste', 120, 120, 'Grade A', 'Good', 'Low', 4.1, '410 ± 50 bp <= 500 bp gate -> PASS.', 'pass', 0, 'released', false, '[]')
  `);

  await query(`
    INSERT INTO t2t_app_disputes (code, inspection_id, order_id, raised_by_user_id, subject, description, status) VALUES
      ('DSP-HDPE-01', 1, 2, 1, '20 kg impurity hold — Producer C share', '460 ± 70 bp overlaps 500 bp gate; awaiting independent reviewer decision.', 'open')
  `);

  await query(`
    INSERT INTO t2t_app_referrals (referral_code, reporter_user_id, material_slug, waste_type, quantity_kg, address, city, zone, preferred_provider, assigned_provider, external_ticket_id, status, status_notes) VALUES
      ('GHMC-1001', 1, 'e-waste', 'Lithium battery pack (swollen)', 6, 'Civic Zone 4 Drop Point, Madhapur', 'Hyderabad', 'West Zone 4', 'GHMC Authorised E-Waste Desk', 'GHMC Authorised E-Waste Desk', 'EXT-GHMC-9042', 'routed', 'Sealed containment requested. Public trade blocked (Form 1 required).')
  `);

  await query(`
    INSERT INTO t2t_app_assets (serial, asset, mode, condition, due_date, status) VALUES
      ('PAL-HYD-01', 'Heavy Timber Pallets (20x)', 'lease', 'Good', '2026-12-28', 'active'),
      ('BIN-HYD-09', '240L HDPE Sorting Bins (6x)', 'rental', 'Fair', '2026-12-12', 'overdue'),
      ('MON-IPS-14', '24" IPS Monitors (14x)', 'repair', 'Power board replacement', '2026-12-26', 'queued')
  `);

  await query(`
    INSERT INTO t2t_app_policy_revisions (note, actor) VALUES
      ('HYD-1 · Pilot owner · Live approval locked pending legal verification.', 'T2T Pilot Operator')
  `);

  await query(`
    INSERT INTO t2t_app_rewards_ledger (delta, reason) VALUES
      (20, 'Verified drop at W1 Balanagar'),
      (20, 'Source-separated HDPE lot hand-in')
  `);

  await query(`
    INSERT INTO t2t_app_settings (key, value) VALUES
      ('cyber_state', '"NORMAL"'::jsonb),
      ('gps_age_sec', '32'::jsonb)
  `);

  await query(`
    INSERT INTO t2t_app_facilities (name, city, materials, verified) VALUES
      ('East Rail Sorting Yard', 'Hyderabad', '["plastic","paper","metal","glass"]', true),
      ('Secunderabad Polymer Mill (D2)', 'Hyderabad', '["HDPE","PP"]', true),
      ('GHMC Authorised E-Waste Desk', 'Hyderabad', '["e-waste","battery"]', true)
  `);

  await query(`
    INSERT INTO t2t_app_industries (name, active_lots, match_rate) VALUES
      ('Packaging & Corrugation', 2, 96),
      ('Polymer Reprocessing', 1, 94),
      ('Timber & Pallets', 2, 100)
  `);

  await logEvent('pool.reserved', 'pooled_order', 1, 'POOL-HDPE-500', '500 kg HDPE pooled from Producer A (100), B (150), C (250).', { acceptedKg: 480, heldKg: 20, ratePerKg: 6, landedInr: 3480 });
  await logEvent('handover.qr_signed', 'pickup', 2, 'T2T-HYD-08', 'Dual QR attestation completed at Scale SC-07 (Driver + Inspector).', { scaleId: 'SC-07', gpsAgeSec: 32 });
  await logEvent('inspection.hold', 'inspection', 1, 'QIN-HDPE-20KG', '20 kg share held — impurity 460 ± 70 bp overlaps 500 bp gate.', { impurityPercent: 4.6, uncertaintyBp: 70, limitBp: 500 });
  await logEvent('referral.routed', 'municipal_referral', 1, 'GHMC-1001', 'Lithium battery routed to specialist handler — no public listing created.', { policyState: 'ROUTE_TO_SPECIALIST', slaDays: 90 });

  // Seed initial Explainable AI analyses so calibration & audit history are live from first load
  await query(
    `INSERT INTO t2t_app_ai_analyses (
      analysis_code, domain, reference_id, input_text, has_image, provider, model,
      primary_label, category_slug, confidence, confidence_band, policy_status, safety_override,
      segregation, xai, price_estimate, co2_saved_kg, human_feedback
    ) VALUES
    ($1, 'segregation', 'T2T-HYD-08', 'Clean #2 HDPE flakes, dry translucent polymer', false, 'Gemini Reasoning (gemini-2.5-flash)', 'gemini-2.5-flash',
      'HDPE #2 rigid plastic', 'plastic waste', 0.91, 'high', 'Eligible to list', false, $2::jsonb, $3::jsonb, $4::jsonb, 912, 'confirmed'),
    ($5, 'segregation', 'GHMC-1001', 'Swollen lithium battery pack from UPS module', false, 'Gemini Reasoning (gemini-2.5-flash) + Policy Safety Override', 'gemini-2.5-flash',
      'Lithium / lead battery', 'e-waste', 0.96, 'high', 'Route to specialist', true, $6::jsonb, $7::jsonb, $8::jsonb, 23, 'escalated')`,
    [
      'AI-SEED-001',
      JSON.stringify({
        binColor: 'Blue',
        binName: 'Dry Recyclable (Rigid Polymer)',
        resinOrCode: 'HDPE #2',
        recyclable: true,
        detectedItems: [{ label: 'HDPE #2 flakes', categorySlug: 'plastic waste', sharePct: 100, binColor: 'Blue', recyclable: true, action: 'recycle', visualCue: 'Clean #2 HDPE polymer descriptor' }],
        preparationSteps: ['Rinse residue and drain dry.', 'Verify impurity ≤ 5% on scale ticket SC-07.', 'Bag cleanly for corridor pickup.'],
        contaminationRisks: ['Mixed PVC or multi-layer film triggers hold (>500 bp).'],
        safetyWarnings: ['Store away from open heat.'],
      }),
      JSON.stringify({
        summary: 'Single clean HDPE #2 polymer stream matched with high confidence and low contamination indicators.',
        decisionTrace: [
          { stage: '1. Input & Privacy Prep', status: 'done', detail: 'Text-only input evaluated.' },
          { stage: '2. Stream & Item Recognition', status: 'done', detail: 'HDPE #2 rigid plastic identified.' },
          { stage: '3. Deterministic Safety Gate', status: 'done', detail: 'No hazardous or restricted triggers detected.' },
          { stage: '4. Policy & Segregation Mapping', status: 'done', detail: 'Assigned Blue Bin · Eligible to list.' },
          { stage: '5. Confidence & Human Gate', status: 'done', detail: '91% confidence · confirmed by pilot operator.' },
        ],
        featureAttributions: [
          { feature: 'Token "HDPE #2" → Resin 2', kind: 'keyword', impact: 88, direction: 'supports', explanation: 'Matches high-demand HDPE-FLK-v1.2 closed-loop polymer spec.' },
          { feature: 'No photo attached', kind: 'uncertainty', impact: -18, direction: 'opposes', explanation: 'Visual discoloration check pending inbound photo.' },
        ],
        alternatives: [{ label: 'PET / general plastics', categorySlug: 'plastic waste', probability: 0.06, whyNotChosen: 'Explicit #2 HDPE designation.' }],
        counterfactuals: [{ condition: 'Impurity exceeds 5% (500 bp)', newOutcome: 'Hold for sorting and grade downgrade.' }],
        uncertaintyReasons: ['Inbound photo recommended at SC-07 pickup check.'],
        requiresHumanReview: false,
        reviewReason: 'Confirmed by pilot operator.',
        humanNotice: 'AI assists sorting; final acceptance requires inspector sign-off.',
      }),
      JSON.stringify({ categorySlug: 'plastic waste', grade: 'Sorted', quantityKg: 480, recommendedPricePerKg: 24, minPricePerKg: 20.4, maxPricePerKg: 28.3, estimatedTotalValue: 11520, basis: 'Hyderabad pilot corridor reference rates' }),
      'AI-SEED-002',
      JSON.stringify({
        binColor: 'Red',
        binName: 'Hazardous / Authorised Specialist Only',
        resinOrCode: 'Li-Ion / Form 1',
        recyclable: 'specialist',
        detectedItems: [{ label: 'Swollen lithium battery pack', categorySlug: 'e-waste', sharePct: 100, binColor: 'Red', recyclable: 'specialist', action: 'specialist', visualCue: 'Battery + swollen thermal hazard keywords' }],
        preparationSteps: ['Isolate immediately in fire-safe sand/metal containment.', 'DO NOT crush, puncture, or list publicly.', 'Route via GHMC Authorised E-Waste Desk (Form 1).'],
        contaminationRisks: ['Electrolyte leak & heavy-metal contamination.'],
        safetyWarnings: ['Thermal runaway / fire hazard — PPE & non-conductive isolation required.'],
      }),
      JSON.stringify({
        summary: 'Swollen lithium battery pack blocked from public marketplace by deterministic safety override and routed to Red Bin specialist.',
        decisionTrace: [
          { stage: '1. Input & Privacy Prep', status: 'done', detail: 'Hazard screening invoked.' },
          { stage: '2. Stream & Item Recognition', status: 'done', detail: 'Lithium battery pack detected.' },
          { stage: '3. Deterministic Safety Gate', status: 'alert', detail: 'OVERRIDE: Restricted battery stream blocked from public trade.' },
          { stage: '4. Policy & Segregation Mapping', status: 'alert', detail: 'Assigned Red Bin · Route to specialist.' },
          { stage: '5. Confidence & Human Gate', status: 'warn', detail: '96% confidence · escalated to GHMC-1001.' },
        ],
        featureAttributions: [
          { feature: 'Restricted rule ("battery", "lithium")', kind: 'policy', impact: 100, direction: 'override', explanation: 'Mandatory safety gate prevents public listing.' },
          { feature: 'Thermal risk cue ("swollen")', kind: 'keyword', impact: 92, direction: 'override', explanation: 'Elevated fire risk requires sealed containment.' },
        ],
        alternatives: [{ label: 'Electronic scrap', categorySlug: 'e-waste', probability: 0.04, whyNotChosen: 'Battery pack carries stricter Form 1 containment.' }],
        counterfactuals: [{ condition: 'Authorised Form 1 handler completes pickup', newOutcome: 'Ticket GHMC-1001 closed with manifest.' }],
        uncertaintyReasons: [],
        requiresHumanReview: true,
        reviewReason: 'Authorised hazardous handler required.',
        humanNotice: 'AI assists sorting; restricted waste requires authorised handler clearance.',
      }),
      JSON.stringify({ categorySlug: 'e-waste', grade: 'Sorted', quantityKg: 6, recommendedPricePerKg: 0, minPricePerKg: 0, maxPricePerKg: 0, estimatedTotalValue: 0, basis: 'Restricted — specialist disposal only' }),
    ],
  );
}
