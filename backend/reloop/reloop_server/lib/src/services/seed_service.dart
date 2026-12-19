import 'dart:convert';

import 'package:reloop_shared/reloop_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'reloop_service.dart';
import 'security_service.dart';

/// Idempotent database seed matching the initial ReLoop circular economy dataset.
abstract final class SeedService {
  static Future<void> seedIfEmpty(Session session) async {
    final existingCats = await MaterialCategory.db.count(session);
    if (existingCats > 0) return;

    session.log('Seeding ReLoop PostgreSQL database with initial domain data...');
    final now = DateTime.now().toUtc();

    // 1. Material Categories
    final categoryMap = <String, MaterialCategory>{};
    for (final meta in kReLoopCategoryMeta.values) {
      final created = await MaterialCategory.db.insertRow(
        session,
        MaterialCategory(
          slug: meta.slug,
          label: meta.label,
          shortLabel: meta.shortLabel,
          colorHex: meta.colorHex,
          avgRatePerKg: meta.avgRatePerKg,
          co2Factor: meta.co2Factor,
          isRestricted: meta.isRestricted,
          requiresEprLicense: meta.isRestricted,
          description: '${meta.label} stream tracked across the ReLoop network.',
          createdAt: now,
        ),
      );
      categoryMap[meta.slug] = created;
    }

    // 2. Demo Users across all roles (password for seeded demo accounts: ReLoop2026!)
    Future<AppUser> createDemoUser({
      required String email,
      required String fullName,
      required String role,
      String? phone,
      bool verified = true,
      String? zone,
      String? vehicle,
      String? acceptsJson,
      double rating = 4.9,
      int pickups = 0,
      int eta = 20,
      String? businessName,
      String? businessType,
      String? eprLicense,
    }) async {
      final salt = SecurityService.generateSalt();
      final hash = SecurityService.hashPassword('ReLoop2026!', salt);
      final user = await AppUser.db.insertRow(
        session,
        AppUser(
          email: email,
          passwordHash: hash,
          passwordSalt: salt,
          fullName: fullName,
          phone: phone,
          primaryRole: role,
          status: 'active',
          isVerified: verified,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await UserRoleAssignment.db.insertRow(
        session,
        UserRoleAssignment(
          userId: user.id!,
          role: role,
          isActive: true,
          createdAt: now,
        ),
      );
      await UserProfile.db.insertRow(
        session,
        UserProfile(
          userId: user.id!,
          zone: zone,
          vehicleType: vehicle,
          acceptedMaterialsJson: acceptsJson,
          ratingAvg: rating,
          completedPickups: pickups,
          etaMinutes: eta,
          createdAt: now,
          updatedAt: now,
        ),
      );
      if (businessName != null) {
        await BusinessProfile.db.insertRow(
          session,
          BusinessProfile(
            userId: user.id!,
            businessName: businessName,
            businessType: businessType ?? role,
            eprLicenseNumber: eprLicense,
            address: zone ?? 'Coastal Corridor',
            zone: zone,
            capacityKgPerDay: 2500,
            verificationStatus: verified ? 'verified' : 'pending',
            verifiedAt: verified ? now : null,
            createdAt: now,
            updatedAt: now,
          ),
        );
      }
      await ReLoopService.ensureRewardWallet(session, user.id!);
      return user;
    }

    final admin = await createDemoUser(
      email: 'admin@reloop.eco',
      fullName: 'ReLoop Platform Admin',
      role: ReLoopRoles.admin,
      phone: '+91-90000-00001',
      zone: 'Central HQ',
    );
    final producerWest = await createDemoUser(
      email: 'producer@reloop.eco',
      fullName: 'West Ridge Packaging Hub',
      role: ReLoopRoles.producer,
      zone: 'Upper Corridor · Sector A2',
      businessName: 'West Ridge Packaging Hub',
      businessType: 'packaging',
      eprLicense: 'EPR-WR-2026-01',
    );
    final producerNorth = await createDemoUser(
      email: 'northvalley@reloop.eco',
      fullName: 'North Valley Tech Park',
      role: ReLoopRoles.producer,
      zone: 'Upper River Township',
      businessName: 'North Valley Tech Park',
      businessType: 'technology',
      eprLicense: 'EPR-NV-2026-04',
    );
    final producerHarbor = await createDemoUser(
      email: 'harborpress@reloop.eco',
      fullName: 'Harbor Civic Print Press',
      role: ReLoopRoles.producer,
      zone: 'Quay District',
      businessName: 'Harbor Civic Print Press',
      businessType: 'printing',
    );

    final colRamesh = await createDemoUser(
      email: 'ramesh@reloop.eco',
      fullName: 'Ramesh Verma · GreenWheel Collective',
      role: ReLoopRoles.collector,
      zone: 'Harbor & Quay District',
      vehicle: 'EV Cargo Trike (350 kg)',
      acceptsJson: jsonEncode(['paper waste', 'carton waste', 'plastic waste', 'glass waste']),
      rating: 4.9,
      pickups: 842,
      eta: 18,
    );
    final colViaduct = await createDemoUser(
      email: 'viaduct@reloop.eco',
      fullName: 'Viaduct Rapid Fleet #04',
      role: ReLoopRoles.collector,
      zone: 'Central Corridor & Ridge',
      vehicle: 'Electric Mini-Truck (3.5 T)',
      acceptsJson: jsonEncode(['carton waste', 'paper waste', 'plastic waste', 'e-waste', 'metal scrap']),
      rating: 4.8,
      pickups: 1294,
      eta: 26,
    );
    final colAsha = await createDemoUser(
      email: 'asha@reloop.eco',
      fullName: 'Asha Devi · Circular Women SHG',
      role: ReLoopRoles.collector,
      zone: 'Old Town River Crossing',
      vehicle: 'E-Cart + Digital Weighbridge',
      acceptsJson: jsonEncode(['paper waste', 'plastic waste', 'carton waste']),
      rating: 5.0,
      pickups: 618,
      eta: 14,
    );
    final colEastRail = await createDemoUser(
      email: 'eastrail@reloop.eco',
      fullName: 'East Rail Heavy Recovery',
      role: ReLoopRoles.collector,
      zone: 'Industrial Freight Spur',
      vehicle: 'Flatbed EV Carrier (5 T)',
      acceptsJson: jsonEncode(['e-waste', 'metal scrap', 'carton waste']),
      rating: 4.9,
      pickups: 970,
      eta: 35,
    );

    final consumerEcoPaper = await createDemoUser(
      email: 'consumer@reloop.eco',
      fullName: 'EcoPaper & Carton Mill',
      role: ReLoopRoles.consumer,
      zone: 'Industrial Zone North',
      businessName: 'EcoPaper & Carton Mill',
      businessType: 'paper_mill',
      eprLicense: 'EPR-EP-2026-09',
    );
    final consumerGreenVolt = await createDemoUser(
      email: 'greenvolt@reloop.eco',
      fullName: 'GreenVolt Metal Recovery',
      role: ReLoopRoles.consumer,
      zone: 'East Dock Refinery',
      businessName: 'GreenVolt Metal Recovery',
      businessType: 'refinery',
      eprLicense: 'EPR-GV-2026-12',
    );

    // 3. Facilities
    final ecoPaperFac = await Facility.db.insertRow(
      session,
      Facility(
        code: 'FAC-ECOPAPER-01',
        name: 'EcoPaper & Carton Mill',
        facilityType: 'pulping_mill',
        zone: 'Industrial Zone · North Bay',
        address: 'Plot 14, North Bay Industrial Estate',
        acceptedCategoriesJson: jsonEncode(['paper waste', 'carton waste']),
        dailyCapacityKg: 11500,
        currentLoadKg: 7400,
        certifications: 'ISO 14001 · FSC Recycled',
        status: 'active',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await Facility.db.insertRow(
      session,
      Facility(
        code: 'FAC-GREENVOLT-02',
        name: 'GreenVolt Metal Recovery',
        facilityType: 'refinery',
        zone: 'Industrial Zone · East Dock',
        address: 'Dock 9, East Freight Terminal',
        acceptedCategoriesJson: jsonEncode(['e-waste', 'metal scrap', 'glass waste']),
        dailyCapacityKg: 3800,
        currentLoadKg: 2150,
        certifications: 'ISO 14001 · R2v3',
        status: 'active',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await Facility.db.insertRow(
      session,
      Facility(
        code: 'FAC-APEX-03',
        name: 'Apex Circular Recovery',
        facilityType: 'mrf_sorting',
        zone: 'South Highway Demand Node',
        address: 'Gate 3, South Highway Corridor',
        acceptedCategoriesJson: jsonEncode(['e-waste', 'plastic waste', 'carton waste', 'metal scrap']),
        dailyCapacityKg: 8200,
        currentLoadKg: 4900,
        certifications: 'CPCB Authorized · EPR Ready',
        status: 'active',
        createdAt: now,
        updatedAt: now,
      ),
    );

    // 4. Marketplace Listings matching INITIAL_LISTINGS
    final listingsSeed = [
      (
        'lst-1',
        producerWest.id!,
        'carton waste',
        'Baled Kraft Corrugated Cartons (OCC 11)',
        'West Ridge Packaging Hub',
        'Producer',
        'Upper Corridor · 4.2 km away',
        1650.0,
        13.5,
        'Baled',
        'Clean warehouse cardboard offcuts, strapped in 150 kg bales, moisture verified below 8%.',
        'sell',
        1980.0,
        14,
        true,
      ),
      (
        'lst-2',
        producerNorth.id!,
        'e-waste',
        'Sorted Office PCBs & Server E-Waste Lot',
        'North Valley Tech Park',
        'Producer',
        'Upper River Township · 6.8 km away',
        620.0,
        72.0,
        'Grade A',
        'Decommissioned enterprise motherboards, RAM, and power units with data-wipe certificate.',
        'sell',
        2356.0,
        32,
        true,
      ),
      (
        'lst-3',
        colAsha.id!,
        'plastic waste',
        'Clear PET Bottle Flakes — Hot Washed',
        'BayBridge Micro-Hub',
        'Collector',
        'Old Town Crossing · 2.5 km away',
        980.0,
        29.0,
        'Sorted',
        'Cap-free, label-removed clear PET collected from coastal hospitality partners.',
        'sell',
        1862.0,
        60,
        false,
      ),
      (
        'lst-4',
        producerHarbor.id!,
        'paper waste',
        'White Ledger & Archive Paper Waste',
        'Harbor Civic Print Press',
        'Producer',
        'Quay District · 3.1 km away',
        1200.0,
        15.5,
        'Grade A',
        'Unstapled trimmings and shredded white archive paper ready for pulping mills.',
        'sell',
        1680.0,
        120,
        false,
      ),
      (
        'lst-5',
        colEastRail.id!,
        'metal scrap',
        'Extruded Aluminum Window & Frame Scrap',
        'East Rail Sorting Yard',
        'Collector',
        'Freight Spur · 5.4 km away',
        840.0,
        118.0,
        'Grade A',
        '6063 series clean aluminum sections separated from construction renovation streams.',
        'sell',
        3444.0,
        180,
        true,
      ),
      (
        'lst-6',
        consumerEcoPaper.id!,
        'carton waste',
        'WANTED: 2,500 kg Sorted Carton / OCC Bales',
        'EcoPaper & Carton Mill',
        'Producer',
        'Industrial Zone North · 7.0 km away',
        2500.0,
        14.8,
        'Baled',
        'Immediate weighbridge intake open through 22:00 today. Direct NEFT payout on arrival.',
        'buy',
        3000.0,
        20,
        true,
      ),
      (
        'lst-7',
        consumerGreenVolt.id!,
        'e-waste',
        'WANTED: Mixed E-Waste & Insulated Copper Cable',
        'GreenVolt Metal Recovery',
        'Producer',
        'East Dock Refinery · 8.1 km away',
        1200.0,
        76.0,
        'Sorted',
        'Seeking verified EPR-compliant collectors and corporate IT parks. Instant QR trace onboarding.',
        'buy',
        4560.0,
        45,
        true,
      ),
    ];

    Material? firstMat;
    for (final s in listingsSeed) {
      final createdAt = now.subtract(Duration(minutes: s.$14));
      final mat = await Material.db.insertRow(
        session,
        Material(
          externalKey: s.$1,
          ownerId: s.$2,
          categoryId: categoryMap[s.$3]!.id!,
          title: s.$4,
          sellerName: s.$5,
          sellerRole: s.$6,
          location: s.$7,
          quantityKg: s.$8,
          availableQuantityKg: s.$8,
          pricePerKg: s.$9,
          grade: s.$10,
          description: s.$11,
          listingType: s.$12,
          co2OffsetKg: s.$13,
          isVerified: true,
          isIndustrialSurplus: s.$15,
          status: ListingStatuses.active,
          createdAt: createdAt,
          updatedAt: createdAt,
        ),
      );
      firstMat ??= mat;
    }

    // 5. Initial Collection Requests & QR Traceability Records matching INITIAL_PICKUPS & TRACE_RECORDS
    final pk1 = await CollectionRequest.db.insertRow(
      session,
      CollectionRequest(
        trackingId: 'RLP-2026-8841',
        requesterId: producerWest.id!,
        materialId: firstMat!.id!,
        address: 'Block B, Harbor Tech Commons',
        zone: 'Harbor District',
        materialsJson: jsonEncode(['carton waste', 'paper waste']),
        estimatedKg: 145,
        actualCollectedKg: 145.2,
        estimatedPayout: 1890,
        slot: 'Today, 18:00 – 20:00',
        status: CollectionStatuses.sorted,
        statusStep: 2,
        collectorName: colViaduct.fullName,
        createdAt: now.subtract(const Duration(hours: 3)),
        updatedAt: now,
      ),
    );
    await CollectionAssignment.db.insertRow(
      session,
      CollectionAssignment(
        collectionRequestId: pk1.id!,
        collectorId: colViaduct.id!,
        status: 'accepted',
        acceptedAt: now.subtract(const Duration(hours: 2)),
        estimatedArrivalMinutes: 14,
        assignedAt: now.subtract(const Duration(hours: 3)),
        updatedAt: now,
      ),
    );
    final batch1 = await MaterialBatch.db.insertRow(
      session,
      MaterialBatch(
        batchCode: 'RLP-2026-8841',
        materialId: firstMat.id!,
        categoryId: categoryMap['carton waste']!.id!,
        ownerId: colViaduct.id!,
        weightKg: 145.2,
        remainingWeightKg: 145.2,
        grade: 'OCC 11',
        purityPercent: 98.1,
        moisturePercent: 7.4,
        originLocation: 'Block B, Harbor Tech Commons',
        status: 'sorted',
        createdAt: pk1.createdAt,
        updatedAt: now,
      ),
    );
    final qr1 = await QRTracking.db.insertRow(
      session,
      QRTracking(
        trackingId: 'RLP-2026-8841',
        qrPayload: 'reloop://trace/RLP-2026-8841',
        batchId: batch1.id!,
        materialId: firstMat.id!,
        collectionRequestId: pk1.id!,
        currentOwnerId: colViaduct.id!,
        materialSlug: 'carton waste',
        weightKg: 145,
        origin: 'Block B, Harbor Tech Commons',
        collectorName: colViaduct.fullName,
        destination: ecoPaperFac.name,
        currentStep: 2,
        co2SavedKg: 174,
        status: 'sorted',
        createdAt: pk1.createdAt,
        updatedAt: now,
      ),
    );
    final cp1 = [
      (0, 'scrap', 'Your scrap logged', 'Block B, Harbor Tech Commons', '19 Dec · 14:20', 'Producer uploaded 4 dry carton bales, QR tag #RLP-8841 printed.', true),
      (1, 'picked-up', 'Picked up', 'Central Bridge Interchange', '19 Dec · 15:08', 'Weighed on EV truck scale: 145.2 kg verified. Payout ₹1,890 initiated.', true),
      (2, 'sorted', 'Sorted & graded', 'East Rail Sorting Yard', '19 Dec · 16:45', 'Optical sorting completed — Grade OCC 11 purity 98.1%.', true),
      (3, 'recycled', 'Recycled at mill', 'EcoPaper & Carton Mill', 'ETA 19 Dec · 19:30', 'Scheduled for closed-loop hydropulping batch #EP-402.', false),
      (4, 'made-new', 'Made new', 'Packaging Line 2', 'ETA 20 Dec · 08:00', 'Converted into 100% recycled shipping cartons.', false),
    ];
    for (final c in cp1) {
      await MaterialLifecycle.db.insertRow(
        session,
        MaterialLifecycle(
          qrTrackingId: qr1.id!,
          stepNumber: c.$1,
          stageKey: c.$2,
          title: c.$3,
          location: c.$4,
          timestampLabel: c.$5,
          note: c.$6,
          isCompleted: c.$7,
          updatedByUserId: colViaduct.id!,
          completedAt: c.$7 ? now : null,
          createdAt: now,
        ),
      );
    }
    await MaterialHistory.db.insertRow(
      session,
      MaterialHistory(
        qrTrackingId: qr1.id!,
        actorUserId: producerWest.id!,
        eventType: 'batch_created',
        description: '4 dry carton bales tagged with QR #RLP-2026-8841.',
        location: 'Block B, Harbor Tech Commons',
        weightKg: 145.2,
        createdAt: pk1.createdAt,
      ),
    );

    final pk2 = await CollectionRequest.db.insertRow(
      session,
      CollectionRequest(
        trackingId: 'RLP-2026-8719',
        requesterId: producerHarbor.id!,
        address: '14 Quay Market Lane, Coastal Town',
        zone: 'Quay District',
        materialsJson: jsonEncode(['plastic waste', 'glass waste']),
        estimatedKg: 62,
        actualCollectedKg: 62,
        estimatedPayout: 1120,
        slot: 'Completed · Yesterday',
        status: CollectionStatuses.madeNew,
        statusStep: 4,
        collectorName: colRamesh.fullName,
        createdAt: now.subtract(const Duration(days: 1)),
        updatedAt: now.subtract(const Duration(hours: 12)),
      ),
    );
    await CollectionAssignment.db.insertRow(
      session,
      CollectionAssignment(
        collectionRequestId: pk2.id!,
        collectorId: colRamesh.id!,
        status: 'accepted',
        acceptedAt: pk2.createdAt,
        estimatedArrivalMinutes: 18,
        assignedAt: pk2.createdAt,
        updatedAt: pk2.updatedAt,
      ),
    );
    final batch2 = await MaterialBatch.db.insertRow(
      session,
      MaterialBatch(
        batchCode: 'RLP-2026-8719',
        categoryId: categoryMap['plastic waste']!.id!,
        ownerId: consumerEcoPaper.id!,
        weightKg: 62,
        remainingWeightKg: 0,
        grade: 'Food Grade',
        purityPercent: 99.0,
        originLocation: '14 Quay Market Lane, Coastal Town',
        status: 'recycled',
        createdAt: pk2.createdAt,
        updatedAt: pk2.updatedAt,
      ),
    );
    final qr2 = await QRTracking.db.insertRow(
      session,
      QRTracking(
        trackingId: 'RLP-2026-8719',
        qrPayload: 'reloop://trace/RLP-2026-8719',
        batchId: batch2.id!,
        collectionRequestId: pk2.id!,
        currentOwnerId: consumerEcoPaper.id!,
        materialSlug: 'plastic waste',
        weightKg: 62,
        origin: '14 Quay Market Lane, Coastal Town',
        collectorName: colRamesh.fullName,
        destination: 'Apex Circular Recovery',
        currentStep: 4,
        co2SavedKg: 118,
        status: 'made_new',
        createdAt: pk2.createdAt,
        updatedAt: pk2.updatedAt,
      ),
    );
    final cp2 = [
      (0, 'scrap', 'Your scrap logged', '14 Quay Market Lane', '18 Dec · 09:40', 'Segregated clear PET bottles and clean glass jars tagged.', true),
      (1, 'picked-up', 'Picked up', 'BayBridge Micro-Hub', '18 Dec · 10:15', 'Collected via EV cargo trike, instant UPI credit ₹1,120.', true),
      (2, 'sorted', 'Sorted & graded', 'BayBridge Micro-Hub', '18 Dec · 11:30', 'Separated caps & rings; baled into food-grade PET lot.', true),
      (3, 'recycled', 'Recycled at plant', 'Apex Circular Recovery', '18 Dec · 15:10', 'Hot-washed, flaked, and extruded into rPET pellets.', true),
      (4, 'made-new', 'Made new', 'Coastal Bottling Partner', '18 Dec · 21:05', 'Returned as 2,140 brand-new recyclable beverage bottles.', true),
    ];
    for (final c in cp2) {
      await MaterialLifecycle.db.insertRow(
        session,
        MaterialLifecycle(
          qrTrackingId: qr2.id!,
          stepNumber: c.$1,
          stageKey: c.$2,
          title: c.$3,
          location: c.$4,
          timestampLabel: c.$5,
          note: c.$6,
          isCompleted: c.$7,
          updatedByUserId: colRamesh.id!,
          completedAt: pk2.updatedAt,
          createdAt: pk2.createdAt,
        ),
      );
    }

    // 6. Aerial Network Nodes & Routes
    final nodesSeed = [
      ('p-valley', 'producer', 'West Ridge Packaging Hub', 'Upper Corridor · Sector A2', 565.0, 325.0, 'amber', ['carton waste', 'paper waste', 'plastic waste'], 'High-volume corrugated carton offcuts & clean kraft paper bales ready for immediate dispatch.', '2.4 t ready', 'Supply Live', [{'label': 'Available Lot', 'value': '1,650 kg Carton · 750 kg Paper'}, {'label': 'Grade', 'value': 'Sorted & Dry (Moisture < 8%)'}, {'label': 'Dispatch Window', 'value': 'Today, 18:00 – 21:00'}, {'label': 'Ask Price', 'value': '₹13.5 / kg'}], 'package', true),
      ('c-viaduct', 'collector', 'Viaduct Rapid Fleet #04', 'Central Bridge Interchange', 888.0, 448.0, 'orange', ['carton waste', 'paper waste', 'plastic waste', 'e-waste'], 'AI-routed electric cargo collector linking harbor households and upper ridge producers to recyclers.', '82% load', 'In Transit', [{'label': 'Active Vehicle', 'value': 'EV Cargo 3.5T · Reg MH-14-RL'}, {'label': 'Current Load', 'value': '2,870 kg / 3,500 kg'}, {'label': 'Next Drop ETA', 'value': '14 mins to South Junction'}, {'label': 'Partner Drivers', 'value': '18 digitised kabadiwalas'}], 'truck', true),
      ('u-junction', 'consumer', 'Apex Circular Recovery', 'South Highway Demand Node', 1122.0, 626.0, 'red', ['e-waste', 'plastic waste', 'carton waste', 'metal scrap'], 'Urgent feedstock demand detected. Actively matching nearby collectors for continuous shredding line.', '4.2 t needed', 'High Demand', [{'label': 'Required Today', 'value': '2.0 t Carton · 1.4 t Plastic · 0.8 t E-Waste'}, {'label': 'Receiving Bay', 'value': 'Gate 3 · Automated Weighbridge'}, {'label': 'Offer Rate', 'value': 'Up to ₹69 / kg (sorted)'}, {'label': 'Traceability', 'value': 'QR-Verified Batch Entry'}], 'alert', true),
      ('p-harbor', 'producer', 'Harbor Market Collective', 'Coastal Town · Quay District', 472.0, 696.0, 'amber', ['plastic waste', 'glass waste', 'carton waste'], 'Daily coastal hospitality & port retail waste segregated directly at the source.', '920 kg ready', 'Pickup Queued', [{'label': 'Available Lot', 'value': '480 kg PET · 260 kg Glass · 180 kg Carton'}, {'label': 'Contributors', 'value': '64 households & 12 cafés'}, {'label': 'Pickup Slot', 'value': 'Next 28 mins'}, {'label': 'Reward Credited', 'value': '₹14,200 this month'}], 'home', false),
      ('c-harbor', 'collector', 'BayBridge Micro-Hub', 'Old Town River Crossing', 698.0, 522.0, 'orange', ['plastic waste', 'glass waste', 'paper waste'], 'Neighborhood aggregation depot where digitised kabadiwalas weigh, tag, and consolidate loads.', '1.6 t staged', 'Sorting Active', [{'label': 'Staged Inventory', 'value': '1,620 kg tagged scrap'}, {'label': 'Daily Pickups', 'value': '42 completed today'}, {'label': 'Digital Scale', 'value': 'Cloud-synced ±10g precision'}, {'label': 'Outbound Link', 'value': 'Viaduct Rapid Fleet #04'}], 'route', false),
      ('c-rail', 'collector', 'East Rail Sorting Yard', 'Industrial Freight Spur', 1272.0, 446.0, 'orange', ['metal scrap', 'e-waste', 'paper waste', 'plastic waste'], 'Optical-assisted sorting yard preparing certified feedstock bales for nearby factories.', '6.8 t staged', 'Dispatching', [{'label': 'Throughput', 'value': '14.2 tonnes / day'}, {'label': 'Purity Rating', 'value': '97.4% optical sort accuracy'}, {'label': 'Outbound Lines', 'value': '2 rail spurs · 6 EV trucks'}, {'label': 'Connected Mills', 'value': 'EcoPaper & GreenVolt'}], 'truck', false),
      ('p-north', 'producer', 'North Valley Tech Park', 'Upper River Township', 1238.0, 238.0, 'amber', ['e-waste', 'paper waste', 'metal scrap'], 'Corporate campus retiring IT assets, printed archives, and aluminum framing responsibly.', '1.3 t ready', 'Verified Supply', [{'label': 'Available Lot', 'value': '620 kg E-Waste · 410 kg Paper · 270 kg Metal'}, {'label': 'Compliance', 'value': 'Data-wipe & EPR certified'}, {'label': 'Pickup Partner', 'value': 'East Rail Sorting Yard'}, {'label': 'CO₂ Potential', 'value': '3.1 t avoided'}], 'building', false),
      ('u-pulp', 'consumer', 'EcoPaper & Carton Mill', 'Industrial Zone · North Bay', 1384.0, 352.0, 'green', ['paper waste', 'carton waste'], 'Closed-loop pulping plant converting recovered cartons and office paper into fresh packaging.', '11.5 t/day', 'Loop Active', [{'label': 'Daily Intake', 'value': '11.5 tonnes recovered fiber'}, {'label': 'Active Need', 'value': 'Kraft cartons & white ledger'}, {'label': 'Output Product', 'value': '100% recycled shipping boxes'}, {'label': 'Water Saved', 'value': '28,000 L per tonne'}], 'recycle', false),
      ('u-ewaste', 'consumer', 'GreenVolt Metal Recovery', 'Industrial Zone · East Dock', 1478.0, 396.0, 'green', ['e-waste', 'metal scrap', 'glass waste'], 'Zero-landfill refinery extracting copper, aluminum, and rare metals from local e-waste.', '3.8 t/day', 'Loop Active', [{'label': 'Recovery Yield', 'value': '94% precious & base metals'}, {'label': 'Active Need', 'value': 'PCBs, cables & aluminum scrap'}, {'label': 'Certification', 'value': 'ISO 14001 · R2v3'}, {'label': 'Trace IDs Linked', 'value': '1,240 active lots'}], 'factory', false),
    ];

    for (final n in nodesSeed) {
      await NetworkNode.db.insertRow(
        session,
        NetworkNode(
          nodeKey: n.$1,
          role: n.$2,
          name: n.$3,
          zone: n.$4,
          coordX: n.$5,
          coordY: n.$6,
          accent: n.$7,
          materialsJson: jsonEncode(n.$8),
          summary: n.$9,
          capacityLabel: n.$10,
          status: n.$11,
          detailsJson: jsonEncode(n.$12),
          icon: n.$13,
          isPrimary: n.$14,
          updatedAt: now,
        ),
      );
    }

    final routesSeed = [
      ('r-main-1', 'p-valley', 'c-viaduct', 'carton waste', 'M 565 325 C 625 385, 755 398, 888 448', null, 1650.0, '12 min', 1980.0, true, [{'x': 432, 'y': 214, 'kind': 'lime', 'label': 'Sensor Checkpoint A1'}, {'x': 722, 'y': 396, 'kind': 'ring', 'label': 'Weighbridge Relay'}]),
      ('r-main-2', 'c-viaduct', 'u-junction', 'carton waste', 'M 888 448 C 965 495, 1025 545, 1122 626', 'M 1122 626 C 1218 708, 1320 792, 1445 885', 2870.0, '14 min', 3440.0, true, [{'x': 1002, 'y': 530, 'kind': 'lime', 'label': 'Live Telemetry Beacon'}]),
      ('r-main-leadin', 'p-valley', 'c-viaduct', 'paper waste', 'M 315 162 C 390 218, 495 262, 565 325', null, 750.0, '9 min', 1050.0, true, null),
      ('r-harbor-1', 'p-harbor', 'c-harbor', 'plastic waste', 'M 472 696 C 538 665, 622 595, 698 522', null, 480.0, '11 min', 912.0, false, [{'x': 584, 'y': 618, 'kind': 'ring', 'label': 'Quay Drop Node'}]),
      ('r-harbor-2', 'c-harbor', 'c-viaduct', 'plastic waste', 'M 698 522 C 745 480, 815 456, 888 448', null, 920.0, '8 min', 1748.0, false, null),
      ('r-harbor-glass', 'c-harbor', 'u-ewaste', 'glass waste', 'M 698 522 C 885 510, 1085 470, 1272 446', null, 260.0, '22 min', 182.0, false, null),
      ('r-viaduct-rail', 'c-viaduct', 'c-rail', 'paper waste', 'M 888 448 C 1018 422, 1142 426, 1272 446', null, 1420.0, '16 min', 1988.0, false, [{'x': 1080, 'y': 428, 'kind': 'lime', 'label': 'River Bridge Sensor'}]),
      ('r-north-rail', 'p-north', 'c-rail', 'e-waste', 'M 1238 238 C 1228 310, 1245 380, 1272 446', null, 620.0, '13 min', 2356.0, false, null),
      ('r-rail-pulp', 'c-rail', 'u-pulp', 'paper waste', 'M 1272 446 C 1308 408, 1345 380, 1384 352', null, 1850.0, '6 min', 2590.0, false, null),
      ('r-rail-ewaste', 'c-rail', 'u-ewaste', 'metal scrap', 'M 1272 446 C 1342 442, 1412 422, 1478 396', null, 1120.0, '7 min', 4592.0, false, null),
      ('r-junction-rail', 'u-junction', 'c-rail', 'e-waste', 'M 1122 626 C 1185 572, 1232 510, 1272 446', null, 840.0, '10 min', 3192.0, false, null),
    ];

    for (final r in routesSeed) {
      await NetworkRoute.db.insertRow(
        session,
        NetworkRoute(
          routeKey: r.$1,
          fromNodeKey: r.$2,
          toNodeKey: r.$3,
          materialSlug: r.$4,
          pathSvg: r.$5,
          trailPathSvg: r.$6,
          volumeKg: r.$7,
          eta: r.$8,
          co2SavedKg: r.$9,
          isPrimary: r.$10,
          waypointsJson: r.$11 != null ? jsonEncode(r.$11) : null,
          updatedAt: now,
        ),
      );
    }

    // 7. Industries, Rental Listings, Repair Services & Analytics Snapshot
    final pkgInd = await Industry.db.insertRow(
      session,
      Industry(
        code: 'IND-PACKAGING',
        name: 'Packaging & Logistics',
        description: 'Corrugated cartons, shrink wrap, and reusable shipping pallets.',
        typicalOutputsJson: jsonEncode(['carton waste', 'plastic waste']),
        typicalInputsJson: jsonEncode(['paper waste', 'carton waste']),
        createdAt: now,
      ),
    );
    await Industry.db.insertRow(
      session,
      Industry(
        code: 'IND-ELECTRONICS',
        name: 'IT & Electronics Recovery',
        description: 'Decommissioned enterprise IT assets and metal recovery.',
        typicalOutputsJson: jsonEncode(['e-waste', 'metal scrap']),
        typicalInputsJson: jsonEncode(['e-waste', 'metal scrap']),
        createdAt: now,
      ),
    );
    await IndustryRequirement.db.insertRow(
      session,
      IndustryRequirement(
        industryId: pkgInd.id!,
        organizationUserId: consumerEcoPaper.id!,
        categoryId: categoryMap['carton waste']!.id!,
        title: 'Monthly Baled OCC 11 Feedstock Supply',
        specification: 'Moisture < 8%, strapped 150 kg bales, clean kraft liner',
        quantityKg: 5000,
        maxPricePerKg: 15.0,
        frequency: 'monthly',
        location: 'Industrial Zone North',
        status: 'open',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await RentalListing.db.insertRow(
      session,
      RentalListing(
        ownerId: producerWest.id!,
        categoryId: categoryMap['plastic waste']!.id!,
        title: 'Reusable HDPE Foldable Pallet Crates (Set of 20)',
        description: 'Sanitized returnable transit crates replacing single-use cartons.',
        assetType: 'packaging',
        dailyRate: 450,
        depositAmount: 3000,
        availableUnits: 12,
        location: 'Upper Corridor · Sector A2',
        condition: 'good',
        status: 'available',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await RepairService.db.insertRow(
      session,
      RepairService(
        providerId: colEastRail.id!,
        title: 'Enterprise Laptop & UPS Refurbishment Desk',
        description: 'Board-level diagnostics, battery cell swap, and certified data wipe.',
        specialty: 'electronics_repair',
        supportedCategoriesJson: jsonEncode(['e-waste']),
        baseFee: 650,
        location: 'Industrial Freight Spur',
        turnaroundDays: 2,
        ratingAvg: 4.9,
        status: 'active',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await ReLoopService.awardPoints(
      session,
      userId: producerWest.id!,
      pointsDelta: 640,
      reason: 'Seed bonus for verified circular dispatch history',
      referenceType: 'system',
    );
    await ReLoopService.logAdminAction(
      session,
      adminUserId: admin.id!,
      actionType: 'initial_seed',
      targetEntity: 'platform',
      targetId: 0,
      reason: 'Initial ReLoop circular economy dataset loaded.',
    );
    await PlatformAnalytics.db.insertRow(
      session,
      PlatformAnalytics(
        snapshotDate: now,
        totalUsers: 10,
        activeListings: listingsSeed.length,
        totalCollections: 2,
        totalMaterialKg: 8997.2,
        totalCo2SavedKg: 17174,
        totalTransactionVolume: 3010,
        openDisputes: 0,
        activeFacilities: 3,
        createdAt: now,
      ),
    );
    session.log('ReLoop seed complete.');
  }
}
