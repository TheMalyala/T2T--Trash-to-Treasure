BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "admin_actions" (
    "id" bigserial PRIMARY KEY,
    "adminUserId" bigint NOT NULL,
    "actionType" text NOT NULL,
    "targetEntity" text NOT NULL,
    "targetId" bigint NOT NULL,
    "reason" text,
    "metadataJson" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "admin_action_admin_idx" ON "admin_actions" USING btree ("adminUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_users" (
    "id" bigserial PRIMARY KEY,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL,
    "passwordSalt" text NOT NULL,
    "fullName" text NOT NULL,
    "phone" text,
    "primaryRole" text NOT NULL,
    "status" text NOT NULL DEFAULT 'active'::text,
    "isVerified" boolean NOT NULL DEFAULT false,
    "authUserId" text,
    "lastLoginAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "app_user_email_unique_idx" ON "app_users" USING btree ("email");
CREATE INDEX "app_user_role_idx" ON "app_users" USING btree ("primaryRole");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "batch_splits" (
    "id" bigserial PRIMARY KEY,
    "parentBatchId" bigint NOT NULL,
    "childBatchId" bigint NOT NULL,
    "splitWeightKg" double precision NOT NULL,
    "reason" text NOT NULL,
    "performedByUserId" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "batch_split_parent_idx" ON "batch_splits" USING btree ("parentBatchId");
CREATE INDEX "batch_split_child_idx" ON "batch_splits" USING btree ("childBatchId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "business_profiles" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "businessName" text NOT NULL,
    "businessType" text NOT NULL,
    "registrationNumber" text,
    "gstOrTaxId" text,
    "eprLicenseNumber" text,
    "address" text NOT NULL,
    "zone" text,
    "capacityKgPerDay" double precision NOT NULL DEFAULT 0.0,
    "verificationStatus" text NOT NULL DEFAULT 'pending'::text,
    "verifiedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "business_profile_user_idx" ON "business_profiles" USING btree ("userId");
CREATE INDEX "business_profile_status_idx" ON "business_profiles" USING btree ("verificationStatus");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "collection_assignments" (
    "id" bigserial PRIMARY KEY,
    "collectionRequestId" bigint NOT NULL,
    "collectorId" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'assigned'::text,
    "rejectionReason" text,
    "acceptedAt" timestamp without time zone,
    "rejectedAt" timestamp without time zone,
    "estimatedArrivalMinutes" bigint NOT NULL DEFAULT 20,
    "assignedAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "collection_assign_req_idx" ON "collection_assignments" USING btree ("collectionRequestId");
CREATE INDEX "collection_assign_collector_idx" ON "collection_assignments" USING btree ("collectorId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "collection_records" (
    "id" bigserial PRIMARY KEY,
    "collectionRequestId" bigint NOT NULL,
    "assignmentId" bigint,
    "collectorId" bigint NOT NULL,
    "batchId" bigint,
    "collectedWeightKg" double precision NOT NULL,
    "isPartial" boolean NOT NULL DEFAULT false,
    "pickupConfirmedAt" timestamp without time zone,
    "deliveryConfirmedAt" timestamp without time zone,
    "payoutAmount" double precision NOT NULL DEFAULT 0.0,
    "destinationFacilityId" bigint,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "collection_record_req_idx" ON "collection_records" USING btree ("collectionRequestId");
CREATE INDEX "collection_record_collector_idx" ON "collection_records" USING btree ("collectorId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "collection_requests" (
    "id" bigserial PRIMARY KEY,
    "trackingId" text NOT NULL,
    "requesterId" bigint NOT NULL,
    "materialId" bigint,
    "address" text NOT NULL,
    "zone" text,
    "materialsJson" text NOT NULL,
    "estimatedKg" double precision NOT NULL,
    "actualCollectedKg" double precision NOT NULL DEFAULT 0.0,
    "estimatedPayout" double precision NOT NULL,
    "slot" text NOT NULL,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "statusStep" bigint NOT NULL DEFAULT 0,
    "isPartialAllowed" boolean NOT NULL DEFAULT true,
    "collectorName" text,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "collection_req_tracking_unique_idx" ON "collection_requests" USING btree ("trackingId");
CREATE INDEX "collection_req_requester_idx" ON "collection_requests" USING btree ("requesterId");
CREATE INDEX "collection_req_status_idx" ON "collection_requests" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "counter_offers" (
    "id" bigserial PRIMARY KEY,
    "offerId" bigint NOT NULL,
    "senderId" bigint NOT NULL,
    "proposedPricePerKg" double precision NOT NULL,
    "proposedQuantityKg" double precision NOT NULL,
    "message" text,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "counter_offer_offer_idx" ON "counter_offers" USING btree ("offerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "dispute_evidences" (
    "id" bigserial PRIMARY KEY,
    "disputeId" bigint NOT NULL,
    "submittedByUserId" bigint NOT NULL,
    "evidenceType" text NOT NULL,
    "evidenceUrl" text NOT NULL,
    "description" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "dispute_evidence_dispute_idx" ON "dispute_evidences" USING btree ("disputeId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "disputes" (
    "id" bigserial PRIMARY KEY,
    "disputeCode" text NOT NULL,
    "raisedByUserId" bigint NOT NULL,
    "againstUserId" bigint,
    "transactionId" bigint,
    "collectionRequestId" bigint,
    "reason" text NOT NULL,
    "description" text NOT NULL,
    "status" text NOT NULL DEFAULT 'open'::text,
    "resolutionNotes" text,
    "resolvedByUserId" bigint,
    "resolvedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "dispute_code_unique_idx" ON "disputes" USING btree ("disputeCode");
CREATE INDEX "dispute_status_idx" ON "disputes" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "facilities" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "name" text NOT NULL,
    "facilityType" text NOT NULL,
    "zone" text NOT NULL,
    "address" text NOT NULL,
    "acceptedCategoriesJson" text NOT NULL,
    "dailyCapacityKg" double precision NOT NULL,
    "currentLoadKg" double precision NOT NULL DEFAULT 0.0,
    "isCertified" boolean NOT NULL DEFAULT true,
    "certifications" text,
    "status" text NOT NULL DEFAULT 'active'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "facility_code_unique_idx" ON "facilities" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "industries" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "typicalOutputsJson" text NOT NULL,
    "typicalInputsJson" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "industry_code_unique_idx" ON "industries" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "industry_requirements" (
    "id" bigserial PRIMARY KEY,
    "industryId" bigint NOT NULL,
    "organizationUserId" bigint NOT NULL,
    "categoryId" bigint NOT NULL,
    "title" text NOT NULL,
    "specification" text NOT NULL,
    "quantityKg" double precision NOT NULL,
    "maxPricePerKg" double precision NOT NULL,
    "frequency" text NOT NULL DEFAULT 'one_time'::text,
    "location" text NOT NULL,
    "status" text NOT NULL DEFAULT 'open'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "industry_req_industry_idx" ON "industry_requirements" USING btree ("industryId");
CREATE INDEX "industry_req_status_idx" ON "industry_requirements" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "material_batches" (
    "id" bigserial PRIMARY KEY,
    "batchCode" text NOT NULL,
    "materialId" bigint,
    "categoryId" bigint NOT NULL,
    "ownerId" bigint NOT NULL,
    "parentBatchId" bigint,
    "weightKg" double precision NOT NULL,
    "remainingWeightKg" double precision NOT NULL,
    "grade" text NOT NULL DEFAULT 'Sorted'::text,
    "purityPercent" double precision NOT NULL DEFAULT 95.0,
    "moisturePercent" double precision,
    "originLocation" text NOT NULL,
    "status" text NOT NULL DEFAULT 'active'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "material_batch_code_unique_idx" ON "material_batches" USING btree ("batchCode");
CREATE INDEX "material_batch_owner_idx" ON "material_batches" USING btree ("ownerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "material_categories" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "label" text NOT NULL,
    "shortLabel" text NOT NULL,
    "colorHex" text NOT NULL,
    "avgRatePerKg" double precision NOT NULL,
    "co2Factor" double precision NOT NULL,
    "isRestricted" boolean NOT NULL DEFAULT false,
    "requiresEprLicense" boolean NOT NULL DEFAULT false,
    "description" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "material_category_slug_unique_idx" ON "material_categories" USING btree ("slug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "material_histories" (
    "id" bigserial PRIMARY KEY,
    "qrTrackingId" bigint NOT NULL,
    "actorUserId" bigint,
    "eventType" text NOT NULL,
    "description" text NOT NULL,
    "location" text,
    "weightKg" double precision,
    "metadataJson" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "material_history_qr_idx" ON "material_histories" USING btree ("qrTrackingId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "material_images" (
    "id" bigserial PRIMARY KEY,
    "materialId" bigint NOT NULL,
    "imageUrl" text NOT NULL,
    "storagePath" text,
    "caption" text,
    "isPrimary" boolean NOT NULL DEFAULT false,
    "sortOrder" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "material_image_material_idx" ON "material_images" USING btree ("materialId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "material_lifecycles" (
    "id" bigserial PRIMARY KEY,
    "qrTrackingId" bigint NOT NULL,
    "stepNumber" bigint NOT NULL,
    "stageKey" text NOT NULL,
    "title" text NOT NULL,
    "location" text NOT NULL,
    "timestampLabel" text NOT NULL,
    "note" text NOT NULL,
    "isCompleted" boolean NOT NULL DEFAULT false,
    "updatedByUserId" bigint,
    "completedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "material_lifecycle_qr_step_unique_idx" ON "material_lifecycles" USING btree ("qrTrackingId", "stepNumber");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "material_poolings" (
    "id" bigserial PRIMARY KEY,
    "poolCode" text NOT NULL,
    "categoryId" bigint NOT NULL,
    "creatorUserId" bigint NOT NULL,
    "title" text NOT NULL,
    "targetWeightKg" double precision NOT NULL,
    "currentWeightKg" double precision NOT NULL DEFAULT 0.0,
    "participantCount" bigint NOT NULL DEFAULT 1,
    "memberUserIdsJson" text NOT NULL DEFAULT '[]'::text,
    "offeredPricePerKg" double precision NOT NULL,
    "collectionZone" text NOT NULL,
    "deadline" timestamp without time zone,
    "status" text NOT NULL DEFAULT 'open'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "material_pooling_code_unique_idx" ON "material_poolings" USING btree ("poolCode");
CREATE INDEX "material_pooling_status_idx" ON "material_poolings" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "material_requirements" (
    "id" bigserial PRIMARY KEY,
    "requesterId" bigint NOT NULL,
    "categoryId" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "requiredQuantityKg" double precision NOT NULL,
    "fulfilledQuantityKg" double precision NOT NULL DEFAULT 0.0,
    "maxPricePerKg" double precision NOT NULL,
    "preferredGrade" text NOT NULL DEFAULT 'Sorted'::text,
    "deliveryLocation" text NOT NULL,
    "neededBy" timestamp without time zone,
    "status" text NOT NULL DEFAULT 'open'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "material_req_requester_idx" ON "material_requirements" USING btree ("requesterId");
CREATE INDEX "material_req_status_idx" ON "material_requirements" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "material_transfers" (
    "id" bigserial PRIMARY KEY,
    "qrTrackingId" bigint NOT NULL,
    "fromUserId" bigint NOT NULL,
    "toUserId" bigint NOT NULL,
    "quantityKg" double precision NOT NULL,
    "fromLocation" text NOT NULL,
    "toLocation" text NOT NULL,
    "transferType" text NOT NULL DEFAULT 'pickup'::text,
    "verified" boolean NOT NULL DEFAULT true,
    "notes" text,
    "transferredAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "material_transfer_qr_idx" ON "material_transfers" USING btree ("qrTrackingId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "materials" (
    "id" bigserial PRIMARY KEY,
    "externalKey" text,
    "ownerId" bigint NOT NULL,
    "categoryId" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "listingType" text NOT NULL DEFAULT 'sell'::text,
    "sellerName" text NOT NULL,
    "sellerRole" text NOT NULL DEFAULT 'Producer'::text,
    "location" text NOT NULL,
    "zone" text,
    "quantityKg" double precision NOT NULL,
    "availableQuantityKg" double precision NOT NULL,
    "pricePerKg" double precision NOT NULL,
    "grade" text NOT NULL DEFAULT 'Sorted'::text,
    "isVerified" boolean NOT NULL DEFAULT true,
    "isIndustrialSurplus" boolean NOT NULL DEFAULT false,
    "co2OffsetKg" double precision NOT NULL DEFAULT 0.0,
    "status" text NOT NULL DEFAULT 'active'::text,
    "moderationNotes" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "material_owner_idx" ON "materials" USING btree ("ownerId");
CREATE INDEX "material_category_idx" ON "materials" USING btree ("categoryId");
CREATE INDEX "material_status_idx" ON "materials" USING btree ("status");
CREATE INDEX "material_type_idx" ON "materials" USING btree ("listingType");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "network_nodes" (
    "id" bigserial PRIMARY KEY,
    "nodeKey" text NOT NULL,
    "role" text NOT NULL,
    "name" text NOT NULL,
    "zone" text NOT NULL,
    "coordX" double precision NOT NULL,
    "coordY" double precision NOT NULL,
    "accent" text NOT NULL,
    "materialsJson" text NOT NULL,
    "summary" text NOT NULL,
    "capacityLabel" text NOT NULL,
    "status" text NOT NULL,
    "detailsJson" text NOT NULL,
    "icon" text NOT NULL,
    "isPrimary" boolean NOT NULL DEFAULT false,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "network_node_key_unique_idx" ON "network_nodes" USING btree ("nodeKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "network_routes" (
    "id" bigserial PRIMARY KEY,
    "routeKey" text NOT NULL,
    "fromNodeKey" text NOT NULL,
    "toNodeKey" text NOT NULL,
    "materialSlug" text NOT NULL,
    "pathSvg" text NOT NULL,
    "trailPathSvg" text,
    "volumeKg" double precision NOT NULL,
    "eta" text NOT NULL,
    "co2SavedKg" double precision NOT NULL,
    "isPrimary" boolean NOT NULL DEFAULT false,
    "waypointsJson" text,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "network_route_key_unique_idx" ON "network_routes" USING btree ("routeKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "notifications" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "title" text NOT NULL,
    "message" text NOT NULL,
    "category" text NOT NULL DEFAULT 'general'::text,
    "referenceType" text,
    "referenceId" bigint,
    "isRead" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "notification_user_idx" ON "notifications" USING btree ("userId");
CREATE INDEX "notification_read_idx" ON "notifications" USING btree ("userId", "isRead");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "offers" (
    "id" bigserial PRIMARY KEY,
    "materialId" bigint NOT NULL,
    "buyerId" bigint NOT NULL,
    "sellerId" bigint NOT NULL,
    "quantityKg" double precision NOT NULL,
    "offeredPricePerKg" double precision NOT NULL,
    "totalAmount" double precision NOT NULL,
    "message" text,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "expiresAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "offer_material_idx" ON "offers" USING btree ("materialId");
CREATE INDEX "offer_buyer_idx" ON "offers" USING btree ("buyerId");
CREATE INDEX "offer_seller_idx" ON "offers" USING btree ("sellerId");
CREATE INDEX "offer_status_idx" ON "offers" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "orders" (
    "id" bigserial PRIMARY KEY,
    "orderCode" text NOT NULL,
    "materialId" bigint NOT NULL,
    "offerId" bigint,
    "buyerId" bigint NOT NULL,
    "sellerId" bigint NOT NULL,
    "quantityKg" double precision NOT NULL,
    "unitPricePerKg" double precision NOT NULL,
    "totalAmount" double precision NOT NULL,
    "deliveryAddress" text,
    "status" text NOT NULL DEFAULT 'confirmed'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "order_code_unique_idx" ON "orders" USING btree ("orderCode");
CREATE INDEX "order_buyer_idx" ON "orders" USING btree ("buyerId");
CREATE INDEX "order_seller_idx" ON "orders" USING btree ("sellerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "payment_records" (
    "id" bigserial PRIMARY KEY,
    "transactionId" bigint NOT NULL,
    "payerId" bigint NOT NULL,
    "payeeId" bigint NOT NULL,
    "amount" double precision NOT NULL,
    "method" text NOT NULL DEFAULT 'upi'::text,
    "referenceNumber" text NOT NULL,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "paidAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "payment_tx_idx" ON "payment_records" USING btree ("transactionId");
CREATE UNIQUE INDEX "payment_ref_unique_idx" ON "payment_records" USING btree ("referenceNumber");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "platform_analytics" (
    "id" bigserial PRIMARY KEY,
    "snapshotDate" timestamp without time zone NOT NULL,
    "totalUsers" bigint NOT NULL,
    "activeListings" bigint NOT NULL,
    "totalCollections" bigint NOT NULL,
    "totalMaterialKg" double precision NOT NULL,
    "totalCo2SavedKg" double precision NOT NULL,
    "totalTransactionVolume" double precision NOT NULL,
    "openDisputes" bigint NOT NULL,
    "activeFacilities" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "platform_analytics_date_idx" ON "platform_analytics" USING btree ("snapshotDate");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "qr_trackings" (
    "id" bigserial PRIMARY KEY,
    "trackingId" text NOT NULL,
    "qrPayload" text NOT NULL,
    "batchId" bigint,
    "materialId" bigint,
    "collectionRequestId" bigint,
    "currentOwnerId" bigint NOT NULL,
    "materialSlug" text NOT NULL,
    "weightKg" double precision NOT NULL,
    "origin" text NOT NULL,
    "collectorName" text NOT NULL,
    "destination" text NOT NULL,
    "currentStep" bigint NOT NULL DEFAULT 0,
    "co2SavedKg" double precision NOT NULL DEFAULT 0.0,
    "status" text NOT NULL DEFAULT 'active'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "qr_tracking_id_unique_idx" ON "qr_trackings" USING btree ("trackingId");
CREATE INDEX "qr_tracking_owner_idx" ON "qr_trackings" USING btree ("currentOwnerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "quantity_verifications" (
    "id" bigserial PRIMARY KEY,
    "collectionRecordId" bigint NOT NULL,
    "verifiedByUserId" bigint NOT NULL,
    "claimedWeightKg" double precision NOT NULL,
    "verifiedWeightKg" double precision NOT NULL,
    "discrepancyKg" double precision NOT NULL,
    "moisturePercent" double precision,
    "purityPercent" double precision,
    "method" text NOT NULL DEFAULT 'digital_scale'::text,
    "status" text NOT NULL DEFAULT 'verified'::text,
    "notes" text,
    "verifiedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "quantity_verification_record_idx" ON "quantity_verifications" USING btree ("collectionRecordId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ratings" (
    "id" bigserial PRIMARY KEY,
    "raterId" bigint NOT NULL,
    "targetUserId" bigint NOT NULL,
    "transactionId" bigint,
    "collectionRequestId" bigint,
    "score" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "rating_target_idx" ON "ratings" USING btree ("targetUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "rental_listings" (
    "id" bigserial PRIMARY KEY,
    "ownerId" bigint NOT NULL,
    "categoryId" bigint,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "assetType" text NOT NULL,
    "dailyRate" double precision NOT NULL,
    "depositAmount" double precision NOT NULL DEFAULT 0.0,
    "availableUnits" bigint NOT NULL DEFAULT 1,
    "location" text NOT NULL,
    "condition" text NOT NULL DEFAULT 'good'::text,
    "status" text NOT NULL DEFAULT 'available'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "rental_listing_owner_idx" ON "rental_listings" USING btree ("ownerId");
CREATE INDEX "rental_listing_status_idx" ON "rental_listings" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "rental_requests" (
    "id" bigserial PRIMARY KEY,
    "rentalListingId" bigint NOT NULL,
    "renterId" bigint NOT NULL,
    "unitsRequested" bigint NOT NULL DEFAULT 1,
    "startDate" timestamp without time zone NOT NULL,
    "endDate" timestamp without time zone NOT NULL,
    "totalFee" double precision NOT NULL,
    "depositAmount" double precision NOT NULL DEFAULT 0.0,
    "returnCondition" text,
    "returnedAt" timestamp without time zone,
    "status" text NOT NULL DEFAULT 'requested'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "rental_request_listing_idx" ON "rental_requests" USING btree ("rentalListingId");
CREATE INDEX "rental_request_renter_idx" ON "rental_requests" USING btree ("renterId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "repair_requests" (
    "id" bigserial PRIMARY KEY,
    "repairServiceId" bigint NOT NULL,
    "customerId" bigint NOT NULL,
    "itemDescription" text NOT NULL,
    "issueDetails" text NOT NULL,
    "estimatedCost" double precision,
    "finalCost" double precision,
    "scheduledDate" timestamp without time zone,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "repair_request_service_idx" ON "repair_requests" USING btree ("repairServiceId");
CREATE INDEX "repair_request_customer_idx" ON "repair_requests" USING btree ("customerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "repair_services" (
    "id" bigserial PRIMARY KEY,
    "providerId" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "specialty" text NOT NULL,
    "supportedCategoriesJson" text NOT NULL,
    "baseFee" double precision NOT NULL,
    "location" text NOT NULL,
    "turnaroundDays" bigint NOT NULL DEFAULT 3,
    "ratingAvg" double precision NOT NULL DEFAULT 5.0,
    "status" text NOT NULL DEFAULT 'active'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "repair_service_provider_idx" ON "repair_services" USING btree ("providerId");
CREATE INDEX "repair_service_status_idx" ON "repair_services" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "resource_matches" (
    "id" bigserial PRIMARY KEY,
    "materialId" bigint NOT NULL,
    "industryRequirementId" bigint,
    "materialRequirementId" bigint,
    "matchScore" double precision NOT NULL,
    "rationale" text NOT NULL,
    "estimatedSavingsAmount" double precision NOT NULL DEFAULT 0.0,
    "estimatedCo2SavedKg" double precision NOT NULL DEFAULT 0.0,
    "status" text NOT NULL DEFAULT 'suggested'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "resource_match_material_idx" ON "resource_matches" USING btree ("materialId");
CREATE INDEX "resource_match_status_idx" ON "resource_matches" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "reviews" (
    "id" bigserial PRIMARY KEY,
    "authorId" bigint NOT NULL,
    "targetUserId" bigint NOT NULL,
    "ratingId" bigint,
    "comment" text NOT NULL,
    "tagsJson" text,
    "isVisible" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "review_target_idx" ON "reviews" USING btree ("targetUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "reward_transactions" (
    "id" bigserial PRIMARY KEY,
    "rewardId" bigint NOT NULL,
    "userId" bigint NOT NULL,
    "pointsDelta" bigint NOT NULL,
    "reason" text NOT NULL,
    "referenceType" text,
    "referenceId" bigint,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "reward_tx_user_idx" ON "reward_transactions" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "rewards" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "pointsBalance" bigint NOT NULL DEFAULT 0,
    "lifetimeEarned" bigint NOT NULL DEFAULT 0,
    "lifetimeRedeemed" bigint NOT NULL DEFAULT 0,
    "tier" text NOT NULL DEFAULT 'Seed'::text,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "reward_user_unique_idx" ON "rewards" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "transactions" (
    "id" bigserial PRIMARY KEY,
    "transactionCode" text NOT NULL,
    "orderId" bigint,
    "collectionRequestId" bigint,
    "buyerId" bigint NOT NULL,
    "sellerId" bigint NOT NULL,
    "materialId" bigint,
    "amount" double precision NOT NULL,
    "currency" text NOT NULL DEFAULT 'INR'::text,
    "platformFee" double precision NOT NULL DEFAULT 0.0,
    "status" text NOT NULL DEFAULT 'initiated'::text,
    "co2SavedKg" double precision NOT NULL DEFAULT 0.0,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "transaction_code_unique_idx" ON "transactions" USING btree ("transactionCode");
CREATE INDEX "transaction_buyer_idx" ON "transactions" USING btree ("buyerId");
CREATE INDEX "transaction_seller_idx" ON "transactions" USING btree ("sellerId");
CREATE INDEX "transaction_status_idx" ON "transactions" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_profiles" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "avatarUrl" text,
    "bio" text,
    "address" text,
    "city" text,
    "zone" text,
    "latitude" double precision,
    "longitude" double precision,
    "vehicleType" text,
    "acceptedMaterialsJson" text,
    "ratingAvg" double precision NOT NULL DEFAULT 5.0,
    "completedPickups" bigint NOT NULL DEFAULT 0,
    "etaMinutes" bigint NOT NULL DEFAULT 20,
    "preferredLanguage" text NOT NULL DEFAULT 'en'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_profile_user_unique_idx" ON "user_profiles" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_roles" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "role" text NOT NULL,
    "assignedByUserId" bigint,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_role_unique_idx" ON "user_roles" USING btree ("userId", "role");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "verification_documents" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "businessProfileId" bigint,
    "documentType" text NOT NULL,
    "documentUrl" text NOT NULL,
    "documentNumber" text,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "reviewNotes" text,
    "reviewedByUserId" bigint,
    "reviewedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "verification_doc_user_idx" ON "verification_documents" USING btree ("userId");
CREATE INDEX "verification_doc_status_idx" ON "verification_documents" USING btree ("status");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "admin_actions"
    ADD CONSTRAINT "admin_actions_fk_0"
    FOREIGN KEY("adminUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "batch_splits"
    ADD CONSTRAINT "batch_splits_fk_0"
    FOREIGN KEY("parentBatchId")
    REFERENCES "material_batches"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "batch_splits"
    ADD CONSTRAINT "batch_splits_fk_1"
    FOREIGN KEY("childBatchId")
    REFERENCES "material_batches"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "batch_splits"
    ADD CONSTRAINT "batch_splits_fk_2"
    FOREIGN KEY("performedByUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "business_profiles"
    ADD CONSTRAINT "business_profiles_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "collection_assignments"
    ADD CONSTRAINT "collection_assignments_fk_0"
    FOREIGN KEY("collectionRequestId")
    REFERENCES "collection_requests"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "collection_assignments"
    ADD CONSTRAINT "collection_assignments_fk_1"
    FOREIGN KEY("collectorId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "collection_records"
    ADD CONSTRAINT "collection_records_fk_0"
    FOREIGN KEY("collectionRequestId")
    REFERENCES "collection_requests"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "collection_records"
    ADD CONSTRAINT "collection_records_fk_1"
    FOREIGN KEY("assignmentId")
    REFERENCES "collection_assignments"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "collection_records"
    ADD CONSTRAINT "collection_records_fk_2"
    FOREIGN KEY("collectorId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "collection_records"
    ADD CONSTRAINT "collection_records_fk_3"
    FOREIGN KEY("batchId")
    REFERENCES "material_batches"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "collection_records"
    ADD CONSTRAINT "collection_records_fk_4"
    FOREIGN KEY("destinationFacilityId")
    REFERENCES "facilities"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "collection_requests"
    ADD CONSTRAINT "collection_requests_fk_0"
    FOREIGN KEY("requesterId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "collection_requests"
    ADD CONSTRAINT "collection_requests_fk_1"
    FOREIGN KEY("materialId")
    REFERENCES "materials"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "counter_offers"
    ADD CONSTRAINT "counter_offers_fk_0"
    FOREIGN KEY("offerId")
    REFERENCES "offers"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "counter_offers"
    ADD CONSTRAINT "counter_offers_fk_1"
    FOREIGN KEY("senderId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "dispute_evidences"
    ADD CONSTRAINT "dispute_evidences_fk_0"
    FOREIGN KEY("disputeId")
    REFERENCES "disputes"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "dispute_evidences"
    ADD CONSTRAINT "dispute_evidences_fk_1"
    FOREIGN KEY("submittedByUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "disputes"
    ADD CONSTRAINT "disputes_fk_0"
    FOREIGN KEY("raisedByUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "disputes"
    ADD CONSTRAINT "disputes_fk_1"
    FOREIGN KEY("againstUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "disputes"
    ADD CONSTRAINT "disputes_fk_2"
    FOREIGN KEY("transactionId")
    REFERENCES "transactions"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "disputes"
    ADD CONSTRAINT "disputes_fk_3"
    FOREIGN KEY("collectionRequestId")
    REFERENCES "collection_requests"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "disputes"
    ADD CONSTRAINT "disputes_fk_4"
    FOREIGN KEY("resolvedByUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "industry_requirements"
    ADD CONSTRAINT "industry_requirements_fk_0"
    FOREIGN KEY("industryId")
    REFERENCES "industries"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "industry_requirements"
    ADD CONSTRAINT "industry_requirements_fk_1"
    FOREIGN KEY("organizationUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "industry_requirements"
    ADD CONSTRAINT "industry_requirements_fk_2"
    FOREIGN KEY("categoryId")
    REFERENCES "material_categories"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "material_batches"
    ADD CONSTRAINT "material_batches_fk_0"
    FOREIGN KEY("materialId")
    REFERENCES "materials"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "material_batches"
    ADD CONSTRAINT "material_batches_fk_1"
    FOREIGN KEY("categoryId")
    REFERENCES "material_categories"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "material_batches"
    ADD CONSTRAINT "material_batches_fk_2"
    FOREIGN KEY("ownerId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "material_batches"
    ADD CONSTRAINT "material_batches_fk_3"
    FOREIGN KEY("parentBatchId")
    REFERENCES "material_batches"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "material_histories"
    ADD CONSTRAINT "material_histories_fk_0"
    FOREIGN KEY("qrTrackingId")
    REFERENCES "qr_trackings"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "material_histories"
    ADD CONSTRAINT "material_histories_fk_1"
    FOREIGN KEY("actorUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "material_images"
    ADD CONSTRAINT "material_images_fk_0"
    FOREIGN KEY("materialId")
    REFERENCES "materials"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "material_lifecycles"
    ADD CONSTRAINT "material_lifecycles_fk_0"
    FOREIGN KEY("qrTrackingId")
    REFERENCES "qr_trackings"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "material_lifecycles"
    ADD CONSTRAINT "material_lifecycles_fk_1"
    FOREIGN KEY("updatedByUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "material_poolings"
    ADD CONSTRAINT "material_poolings_fk_0"
    FOREIGN KEY("categoryId")
    REFERENCES "material_categories"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "material_poolings"
    ADD CONSTRAINT "material_poolings_fk_1"
    FOREIGN KEY("creatorUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "material_requirements"
    ADD CONSTRAINT "material_requirements_fk_0"
    FOREIGN KEY("requesterId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "material_requirements"
    ADD CONSTRAINT "material_requirements_fk_1"
    FOREIGN KEY("categoryId")
    REFERENCES "material_categories"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "material_transfers"
    ADD CONSTRAINT "material_transfers_fk_0"
    FOREIGN KEY("qrTrackingId")
    REFERENCES "qr_trackings"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "material_transfers"
    ADD CONSTRAINT "material_transfers_fk_1"
    FOREIGN KEY("fromUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "material_transfers"
    ADD CONSTRAINT "material_transfers_fk_2"
    FOREIGN KEY("toUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "materials"
    ADD CONSTRAINT "materials_fk_0"
    FOREIGN KEY("ownerId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "materials"
    ADD CONSTRAINT "materials_fk_1"
    FOREIGN KEY("categoryId")
    REFERENCES "material_categories"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "notifications"
    ADD CONSTRAINT "notifications_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "offers"
    ADD CONSTRAINT "offers_fk_0"
    FOREIGN KEY("materialId")
    REFERENCES "materials"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "offers"
    ADD CONSTRAINT "offers_fk_1"
    FOREIGN KEY("buyerId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "offers"
    ADD CONSTRAINT "offers_fk_2"
    FOREIGN KEY("sellerId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "orders"
    ADD CONSTRAINT "orders_fk_0"
    FOREIGN KEY("materialId")
    REFERENCES "materials"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "orders"
    ADD CONSTRAINT "orders_fk_1"
    FOREIGN KEY("offerId")
    REFERENCES "offers"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "orders"
    ADD CONSTRAINT "orders_fk_2"
    FOREIGN KEY("buyerId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "orders"
    ADD CONSTRAINT "orders_fk_3"
    FOREIGN KEY("sellerId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "payment_records"
    ADD CONSTRAINT "payment_records_fk_0"
    FOREIGN KEY("transactionId")
    REFERENCES "transactions"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "payment_records"
    ADD CONSTRAINT "payment_records_fk_1"
    FOREIGN KEY("payerId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "payment_records"
    ADD CONSTRAINT "payment_records_fk_2"
    FOREIGN KEY("payeeId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "qr_trackings"
    ADD CONSTRAINT "qr_trackings_fk_0"
    FOREIGN KEY("batchId")
    REFERENCES "material_batches"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "qr_trackings"
    ADD CONSTRAINT "qr_trackings_fk_1"
    FOREIGN KEY("materialId")
    REFERENCES "materials"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "qr_trackings"
    ADD CONSTRAINT "qr_trackings_fk_2"
    FOREIGN KEY("collectionRequestId")
    REFERENCES "collection_requests"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "qr_trackings"
    ADD CONSTRAINT "qr_trackings_fk_3"
    FOREIGN KEY("currentOwnerId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "quantity_verifications"
    ADD CONSTRAINT "quantity_verifications_fk_0"
    FOREIGN KEY("collectionRecordId")
    REFERENCES "collection_records"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "quantity_verifications"
    ADD CONSTRAINT "quantity_verifications_fk_1"
    FOREIGN KEY("verifiedByUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ratings"
    ADD CONSTRAINT "ratings_fk_0"
    FOREIGN KEY("raterId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ratings"
    ADD CONSTRAINT "ratings_fk_1"
    FOREIGN KEY("targetUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ratings"
    ADD CONSTRAINT "ratings_fk_2"
    FOREIGN KEY("transactionId")
    REFERENCES "transactions"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ratings"
    ADD CONSTRAINT "ratings_fk_3"
    FOREIGN KEY("collectionRequestId")
    REFERENCES "collection_requests"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "rental_listings"
    ADD CONSTRAINT "rental_listings_fk_0"
    FOREIGN KEY("ownerId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "rental_listings"
    ADD CONSTRAINT "rental_listings_fk_1"
    FOREIGN KEY("categoryId")
    REFERENCES "material_categories"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "rental_requests"
    ADD CONSTRAINT "rental_requests_fk_0"
    FOREIGN KEY("rentalListingId")
    REFERENCES "rental_listings"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "rental_requests"
    ADD CONSTRAINT "rental_requests_fk_1"
    FOREIGN KEY("renterId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "repair_requests"
    ADD CONSTRAINT "repair_requests_fk_0"
    FOREIGN KEY("repairServiceId")
    REFERENCES "repair_services"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "repair_requests"
    ADD CONSTRAINT "repair_requests_fk_1"
    FOREIGN KEY("customerId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "repair_services"
    ADD CONSTRAINT "repair_services_fk_0"
    FOREIGN KEY("providerId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "resource_matches"
    ADD CONSTRAINT "resource_matches_fk_0"
    FOREIGN KEY("materialId")
    REFERENCES "materials"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "resource_matches"
    ADD CONSTRAINT "resource_matches_fk_1"
    FOREIGN KEY("industryRequirementId")
    REFERENCES "industry_requirements"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "resource_matches"
    ADD CONSTRAINT "resource_matches_fk_2"
    FOREIGN KEY("materialRequirementId")
    REFERENCES "material_requirements"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "reviews"
    ADD CONSTRAINT "reviews_fk_0"
    FOREIGN KEY("authorId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "reviews"
    ADD CONSTRAINT "reviews_fk_1"
    FOREIGN KEY("targetUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "reviews"
    ADD CONSTRAINT "reviews_fk_2"
    FOREIGN KEY("ratingId")
    REFERENCES "ratings"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "reward_transactions"
    ADD CONSTRAINT "reward_transactions_fk_0"
    FOREIGN KEY("rewardId")
    REFERENCES "rewards"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "reward_transactions"
    ADD CONSTRAINT "reward_transactions_fk_1"
    FOREIGN KEY("userId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "rewards"
    ADD CONSTRAINT "rewards_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "transactions"
    ADD CONSTRAINT "transactions_fk_0"
    FOREIGN KEY("orderId")
    REFERENCES "orders"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "transactions"
    ADD CONSTRAINT "transactions_fk_1"
    FOREIGN KEY("collectionRequestId")
    REFERENCES "collection_requests"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "transactions"
    ADD CONSTRAINT "transactions_fk_2"
    FOREIGN KEY("buyerId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "transactions"
    ADD CONSTRAINT "transactions_fk_3"
    FOREIGN KEY("sellerId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "transactions"
    ADD CONSTRAINT "transactions_fk_4"
    FOREIGN KEY("materialId")
    REFERENCES "materials"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_profiles"
    ADD CONSTRAINT "user_profiles_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_roles"
    ADD CONSTRAINT "user_roles_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "user_roles"
    ADD CONSTRAINT "user_roles_fk_1"
    FOREIGN KEY("assignedByUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "verification_documents"
    ADD CONSTRAINT "verification_documents_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "verification_documents"
    ADD CONSTRAINT "verification_documents_fk_1"
    FOREIGN KEY("businessProfileId")
    REFERENCES "business_profiles"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "verification_documents"
    ADD CONSTRAINT "verification_documents_fk_2"
    FOREIGN KEY("reviewedByUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR reloop
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('reloop', '20261219162104785', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219162104785', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
