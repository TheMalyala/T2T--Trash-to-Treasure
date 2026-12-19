BEGIN;

--
-- Function: gen_random_uuid_v7()
-- Source: https://gist.github.com/kjmph/5bd772b2c2df145aa645b837da7eca74
-- License: MIT (copyright notice included on the generator source code).
--
create or replace function gen_random_uuid_v7()
returns uuid
as $$
begin
  -- use random v4 uuid as starting point (which has the same variant we need)
  -- then overlay timestamp
  -- then set version 7 by flipping the 2 and 1 bit in the version 4 string
  return encode(
    set_bit(
      set_bit(
        overlay(uuid_send(gen_random_uuid())
                placing substring(int8send(floor(extract(epoch from clock_timestamp()) * 1000)::bigint) from 3)
                from 1 for 6
        ),
        52, 1
      ),
      53, 1
    ),
    'hex')::uuid;
end
$$
language plpgsql
volatile;

--
-- Class AdminAction as table admin_actions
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
-- Class AppUser as table app_users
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
-- Class BatchSplit as table batch_splits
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
-- Class BusinessProfile as table business_profiles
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
-- Class CollectionAssignment as table collection_assignments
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
-- Class CollectionRecord as table collection_records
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
-- Class CollectionRequest as table collection_requests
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
-- Class CounterOffer as table counter_offers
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
-- Class DisputeEvidence as table dispute_evidences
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
-- Class Dispute as table disputes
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
-- Class Facility as table facilities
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
-- Class Industry as table industries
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
-- Class IndustryRequirement as table industry_requirements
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
-- Class MaterialBatch as table material_batches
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
-- Class MaterialCategory as table material_categories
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
-- Class MaterialHistory as table material_histories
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
-- Class MaterialImage as table material_images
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
-- Class MaterialLifecycle as table material_lifecycles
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
-- Class MaterialPooling as table material_poolings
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
-- Class MaterialRequirement as table material_requirements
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
-- Class MaterialTransfer as table material_transfers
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
-- Class Material as table materials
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
-- Class NetworkNode as table network_nodes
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
-- Class NetworkRoute as table network_routes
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
-- Class NotificationRecord as table notifications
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
-- Class Offer as table offers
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
-- Class OrderRecord as table orders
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
-- Class PaymentRecord as table payment_records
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
-- Class PlatformAnalytics as table platform_analytics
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
-- Class QRTracking as table qr_trackings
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
-- Class QuantityVerification as table quantity_verifications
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
-- Class Rating as table ratings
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
-- Class RentalListing as table rental_listings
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
-- Class RentalRequest as table rental_requests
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
-- Class RepairRequest as table repair_requests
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
-- Class RepairService as table repair_services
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
-- Class ResourceMatch as table resource_matches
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
-- Class Review as table reviews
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
-- Class RewardTransaction as table reward_transactions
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
-- Class Reward as table rewards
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
-- Class TransactionRecord as table transactions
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
-- Class UserProfile as table user_profiles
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
-- Class UserRoleAssignment as table user_roles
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
-- Class VerificationDocument as table verification_documents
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
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json,
    "serializedRetryPolicy" text,
    "failedAttempts" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Class AnonymousAccount as table serverpod_auth_idp_anonymous_account
--
CREATE TABLE "serverpod_auth_idp_anonymous_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class AppleAccount as table serverpod_auth_idp_apple_account
--
CREATE TABLE "serverpod_auth_idp_apple_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userIdentifier" text NOT NULL,
    "refreshToken" text NOT NULL,
    "refreshTokenRequestedWithBundleIdentifier" boolean NOT NULL,
    "lastRefreshedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text,
    "isEmailVerified" boolean,
    "isPrivateEmail" boolean,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_apple_account_identifier" ON "serverpod_auth_idp_apple_account" USING btree ("userIdentifier");

--
-- Class EmailAccount as table serverpod_auth_idp_email_account
--
CREATE TABLE "serverpod_auth_idp_email_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_email" ON "serverpod_auth_idp_email_account" USING btree ("email");

--
-- Class EmailAccountOtpLoginRequest as table serverpod_auth_idp_email_account_otp_login_request
--
CREATE TABLE "serverpod_auth_idp_email_account_otp_login_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "completeChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_otp_login_request_email" ON "serverpod_auth_idp_email_account_otp_login_request" USING btree ("email");

--
-- Class EmailAccountPasswordResetRequest as table serverpod_auth_idp_email_account_password_reset_request
--
CREATE TABLE "serverpod_auth_idp_email_account_password_reset_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "emailAccountId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "challengeId" uuid NOT NULL,
    "setPasswordChallengeId" uuid
);

--
-- Class EmailAccountRequest as table serverpod_auth_idp_email_account_request
--
CREATE TABLE "serverpod_auth_idp_email_account_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "createAccountChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_request_email" ON "serverpod_auth_idp_email_account_request" USING btree ("email");

--
-- Class FacebookAccount as table serverpod_auth_idp_facebook_account
--
CREATE TABLE "serverpod_auth_idp_facebook_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "fullName" text,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_facebook_account_user_identifier" ON "serverpod_auth_idp_facebook_account" USING btree ("userIdentifier");

--
-- Class FirebaseAccount as table serverpod_auth_idp_firebase_account
--
CREATE TABLE "serverpod_auth_idp_firebase_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text,
    "phone" text,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_firebase_account_user_identifier" ON "serverpod_auth_idp_firebase_account" USING btree ("userIdentifier");

--
-- Class GitHubAccount as table serverpod_auth_idp_github_account
--
CREATE TABLE "serverpod_auth_idp_github_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_github_account_user_identifier" ON "serverpod_auth_idp_github_account" USING btree ("userIdentifier");

--
-- Class GoogleAccount as table serverpod_auth_idp_google_account
--
CREATE TABLE "serverpod_auth_idp_google_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_google_account_user_identifier" ON "serverpod_auth_idp_google_account" USING btree ("userIdentifier");

--
-- Class MicrosoftAccount as table serverpod_auth_idp_microsoft_account
--
CREATE TABLE "serverpod_auth_idp_microsoft_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_microsoft_account_user_identifier" ON "serverpod_auth_idp_microsoft_account" USING btree ("userIdentifier");

--
-- Class PasskeyAccount as table serverpod_auth_idp_passkey_account
--
CREATE TABLE "serverpod_auth_idp_passkey_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "keyId" bytea NOT NULL,
    "keyIdBase64" text NOT NULL,
    "clientDataJSON" bytea NOT NULL,
    "attestationObject" bytea NOT NULL,
    "originalChallenge" bytea NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_passkey_account_key_id_base64" ON "serverpod_auth_idp_passkey_account" USING btree ("keyIdBase64");

--
-- Class PasskeyChallenge as table serverpod_auth_idp_passkey_challenge
--
CREATE TABLE "serverpod_auth_idp_passkey_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "challenge" bytea NOT NULL
);

--
-- Class RateLimitedRequestAttempt as table serverpod_auth_idp_rate_limited_request_attempt
--
CREATE TABLE "serverpod_auth_idp_rate_limited_request_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "domain" text NOT NULL,
    "source" text NOT NULL,
    "key" text NOT NULL,
    "ipAddress" text,
    "attemptedAt" timestamp without time zone NOT NULL,
    "extraData" json
);

-- Indexes
CREATE INDEX "serverpod_auth_idp_rate_limited_request_attempt_composite" ON "serverpod_auth_idp_rate_limited_request_attempt" USING btree ("domain", "source", "key", "attemptedAt");

--
-- Class SecretChallenge as table serverpod_auth_idp_secret_challenge
--
CREATE TABLE "serverpod_auth_idp_secret_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "challengeCodeHash" text NOT NULL
);

--
-- Class RefreshToken as table serverpod_auth_core_jwt_refresh_token
--
CREATE TABLE "serverpod_auth_core_jwt_refresh_token" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "extraClaims" text,
    "method" text NOT NULL,
    "fixedSecret" bytea NOT NULL,
    "rotatingSecretHash" text NOT NULL,
    "lastUpdatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "serverpod_auth_core_jwt_refresh_token_last_updated_at" ON "serverpod_auth_core_jwt_refresh_token" USING btree ("lastUpdatedAt");

--
-- Class UserProfile as table serverpod_auth_core_profile
--
CREATE TABLE "serverpod_auth_core_profile" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userName" text,
    "fullName" text,
    "email" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "imageId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_profile_user_profile_email_auth_user_id" ON "serverpod_auth_core_profile" USING btree ("authUserId");

--
-- Class UserProfileImage as table serverpod_auth_core_profile_image
--
CREATE TABLE "serverpod_auth_core_profile_image" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userProfileId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "url" text NOT NULL
);

--
-- Class ServerSideSession as table serverpod_auth_core_session
--
CREATE TABLE "serverpod_auth_core_session" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastUsedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone,
    "expireAfterUnusedFor" bigint,
    "sessionKeyHash" bytea NOT NULL,
    "sessionKeySalt" bytea NOT NULL,
    "method" text NOT NULL
);

--
-- Class AuthUser as table serverpod_auth_core_user
--
CREATE TABLE "serverpod_auth_core_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "scopeNames" json NOT NULL,
    "blocked" boolean NOT NULL
);

--
-- Foreign relations for "admin_actions" table
--
ALTER TABLE ONLY "admin_actions"
    ADD CONSTRAINT "admin_actions_fk_0"
    FOREIGN KEY("adminUserId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "batch_splits" table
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
-- Foreign relations for "business_profiles" table
--
ALTER TABLE ONLY "business_profiles"
    ADD CONSTRAINT "business_profiles_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "collection_assignments" table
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
-- Foreign relations for "collection_records" table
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
-- Foreign relations for "collection_requests" table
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
-- Foreign relations for "counter_offers" table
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
-- Foreign relations for "dispute_evidences" table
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
-- Foreign relations for "disputes" table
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
-- Foreign relations for "industry_requirements" table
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
-- Foreign relations for "material_batches" table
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
-- Foreign relations for "material_histories" table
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
-- Foreign relations for "material_images" table
--
ALTER TABLE ONLY "material_images"
    ADD CONSTRAINT "material_images_fk_0"
    FOREIGN KEY("materialId")
    REFERENCES "materials"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "material_lifecycles" table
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
-- Foreign relations for "material_poolings" table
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
-- Foreign relations for "material_requirements" table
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
-- Foreign relations for "material_transfers" table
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
-- Foreign relations for "materials" table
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
-- Foreign relations for "notifications" table
--
ALTER TABLE ONLY "notifications"
    ADD CONSTRAINT "notifications_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "offers" table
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
-- Foreign relations for "orders" table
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
-- Foreign relations for "payment_records" table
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
-- Foreign relations for "qr_trackings" table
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
-- Foreign relations for "quantity_verifications" table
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
-- Foreign relations for "ratings" table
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
-- Foreign relations for "rental_listings" table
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
-- Foreign relations for "rental_requests" table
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
-- Foreign relations for "repair_requests" table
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
-- Foreign relations for "repair_services" table
--
ALTER TABLE ONLY "repair_services"
    ADD CONSTRAINT "repair_services_fk_0"
    FOREIGN KEY("providerId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "resource_matches" table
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
-- Foreign relations for "reviews" table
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
-- Foreign relations for "reward_transactions" table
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
-- Foreign relations for "rewards" table
--
ALTER TABLE ONLY "rewards"
    ADD CONSTRAINT "rewards_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "transactions" table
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
-- Foreign relations for "user_profiles" table
--
ALTER TABLE ONLY "user_profiles"
    ADD CONSTRAINT "user_profiles_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "user_roles" table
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
-- Foreign relations for "verification_documents" table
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
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_anonymous_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_anonymous_account"
    ADD CONSTRAINT "serverpod_auth_idp_anonymous_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_apple_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_apple_account"
    ADD CONSTRAINT "serverpod_auth_idp_apple_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_otp_login_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_otp_login_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_otp_login_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_otp_login_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_otp_login_request_fk_1"
    FOREIGN KEY("completeChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_password_reset_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_0"
    FOREIGN KEY("emailAccountId")
    REFERENCES "serverpod_auth_idp_email_account"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_2"
    FOREIGN KEY("setPasswordChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_1"
    FOREIGN KEY("createAccountChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_facebook_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_facebook_account"
    ADD CONSTRAINT "serverpod_auth_idp_facebook_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_firebase_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_firebase_account"
    ADD CONSTRAINT "serverpod_auth_idp_firebase_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_github_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_github_account"
    ADD CONSTRAINT "serverpod_auth_idp_github_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_google_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_google_account"
    ADD CONSTRAINT "serverpod_auth_idp_google_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_microsoft_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_microsoft_account"
    ADD CONSTRAINT "serverpod_auth_idp_microsoft_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_passkey_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_passkey_account"
    ADD CONSTRAINT "serverpod_auth_idp_passkey_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_jwt_refresh_token" table
--
ALTER TABLE ONLY "serverpod_auth_core_jwt_refresh_token"
    ADD CONSTRAINT "serverpod_auth_core_jwt_refresh_token_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_profile" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_1"
    FOREIGN KEY("imageId")
    REFERENCES "serverpod_auth_core_profile_image"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
    DEFERRABLE INITIALLY DEFERRED;

--
-- Foreign relations for "serverpod_auth_core_profile_image" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile_image"
    ADD CONSTRAINT "serverpod_auth_core_profile_image_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "serverpod_auth_core_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_session" table
--
ALTER TABLE ONLY "serverpod_auth_core_session"
    ADD CONSTRAINT "serverpod_auth_core_session_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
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
