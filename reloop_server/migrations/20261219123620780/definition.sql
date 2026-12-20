BEGIN;

--
-- Class Allocation as table t2t_allocation
--
CREATE TABLE "t2t_allocation" (
    "id" bigserial PRIMARY KEY,
    "plan" text NOT NULL,
    "lot" text NOT NULL,
    "grams" bigint NOT NULL,
    "state" text NOT NULL,
    "revision" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "unique_share" ON "t2t_allocation" USING btree ("plan", "lot");

--
-- Class PilotArea as table t2t_area
--
CREATE TABLE "t2t_area" (
    "id" bigserial PRIMARY KEY,
    "label" text NOT NULL,
    "cell" text NOT NULL,
    "latitudeE6" bigint NOT NULL,
    "longitudeE6" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "pilot_area_label" ON "t2t_area" USING btree ("label");

--
-- Class Assessment as table t2t_assessment
--
CREATE TABLE "t2t_assessment" (
    "id" bigserial PRIMARY KEY,
    "lot" text NOT NULL,
    "supplier" text NOT NULL,
    "form" text NOT NULL,
    "spec" text NOT NULL,
    "revision" bigint NOT NULL,
    "declared" text NOT NULL,
    "assessed" text NOT NULL,
    "receiver" text,
    "outcome" text NOT NULL,
    "rejected" bigint NOT NULL,
    "grams" bigint NOT NULL,
    "inspector" text NOT NULL,
    "procedure" text NOT NULL,
    "readings" text NOT NULL,
    "recorded" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "assessment_version" ON "t2t_assessment" USING btree ("lot", "revision");
CREATE INDEX "assessment_history" ON "t2t_assessment" USING btree ("supplier", "form", "spec", "recorded");

--
-- Class Capacity as table t2t_capacity
--
CREATE TABLE "t2t_capacity" (
    "id" bigserial PRIMARY KEY,
    "route" text NOT NULL,
    "available" bigint NOT NULL,
    "revision" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "unique_route" ON "t2t_capacity" USING btree ("route");

--
-- Class CommercialRecord as table t2t_commercial
--
CREATE TABLE "t2t_commercial" (
    "id" bigserial PRIMARY KEY,
    "category" text NOT NULL,
    "reference" text NOT NULL,
    "actor" text NOT NULL,
    "revision" bigint NOT NULL,
    "payload" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "unique_commercial_version" ON "t2t_commercial" USING btree ("category", "reference", "actor", "revision");

--
-- Class ExchangeEvent as table t2t_event
--
CREATE TABLE "t2t_event" (
    "id" bigserial PRIMARY KEY,
    "eventKey" text NOT NULL,
    "memberId" bigint NOT NULL,
    "action" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "data" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "unique_event_key" ON "t2t_event" USING btree ("eventKey");

--
-- Class Incident as table t2t_incident
--
CREATE TABLE "t2t_incident" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "cell" text NOT NULL,
    "area" text NOT NULL,
    "category" text NOT NULL,
    "state" text NOT NULL,
    "route" text NOT NULL,
    "evidence" text NOT NULL,
    "opened" timestamp without time zone NOT NULL,
    "updated" timestamp without time zone NOT NULL,
    "revision" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "incident_code" ON "t2t_incident" USING btree ("code");

--
-- Class LedgerEntry as table t2t_ledger
--
CREATE TABLE "t2t_ledger" (
    "id" bigserial PRIMARY KEY,
    "plan" text NOT NULL,
    "lot" text NOT NULL,
    "account" text NOT NULL,
    "unit" text NOT NULL,
    "amount" bigint NOT NULL,
    "source" text NOT NULL,
    "actor" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "ledger_source" ON "t2t_ledger" USING btree ("plan", "lot", "account", "source");

--
-- Class Listing as table t2t_listing
--
CREATE TABLE "t2t_listing" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "owner" text NOT NULL,
    "direction" text NOT NULL,
    "form" text NOT NULL,
    "grams" bigint NOT NULL,
    "held" bigint NOT NULL DEFAULT 0,
    "committed" bigint NOT NULL DEFAULT 0,
    "grade" text NOT NULL,
    "area" text NOT NULL,
    "state" text NOT NULL,
    "reason" text NOT NULL,
    "policy" text NOT NULL,
    "validUntil" timestamp without time zone NOT NULL,
    "revision" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "listing_code" ON "t2t_listing" USING btree ("code");

--
-- Class Member as table t2t_member
--
CREATE TABLE "t2t_member" (
    "id" bigserial PRIMARY KEY,
    "person" text NOT NULL,
    "organisation" text NOT NULL,
    "role" text NOT NULL,
    "revision" bigint NOT NULL DEFAULT 1
);

-- Indexes
CREATE UNIQUE INDEX "member_identity" ON "t2t_member" USING btree ("person", "organisation");

--
-- Class Outbox as table t2t_outbox
--
CREATE TABLE "t2t_outbox" (
    "id" bigserial PRIMARY KEY,
    "eventKey" text NOT NULL,
    "sentAt" timestamp without time zone,
    "revision" bigint NOT NULL DEFAULT 1
);

-- Indexes
CREATE UNIQUE INDEX "outbox_event" ON "t2t_outbox" USING btree ("eventKey");

--
-- Class Plan as table t2t_plan
--
CREATE TABLE "t2t_plan" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "owner" text NOT NULL,
    "demand" text NOT NULL,
    "terms" text NOT NULL,
    "state" text NOT NULL,
    "expires" timestamp without time zone NOT NULL,
    "revision" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "unique_plan" ON "t2t_plan" USING btree ("code");

--
-- Class PointsEntry as table t2t_points
--
CREATE TABLE "t2t_points" (
    "id" bigserial PRIMARY KEY,
    "person" text NOT NULL,
    "delta" bigint NOT NULL,
    "rule" text NOT NULL,
    "source" text NOT NULL,
    "cell" text NOT NULL,
    "state" text NOT NULL,
    "reversal" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "award_once" ON "t2t_points" USING btree ("rule", "source");
CREATE INDEX "daily_points" ON "t2t_points" USING btree ("person", "created");

--
-- Class Receipt as table t2t_receipt
--
CREATE TABLE "t2t_receipt" (
    "id" bigserial PRIMARY KEY,
    "scope" text NOT NULL,
    "requestKey" text NOT NULL,
    "fingerprint" text NOT NULL,
    "response" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "unique_request" ON "t2t_receipt" USING btree ("scope", "requestKey");

--
-- Class HotspotReport as table t2t_report
--
CREATE TABLE "t2t_report" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "actor" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "distinct_report" ON "t2t_report" USING btree ("code", "actor");

--
-- Class DemoSession as table t2t_session
--
CREATE TABLE "t2t_session" (
    "id" bigserial PRIMARY KEY,
    "tokenDigest" text NOT NULL,
    "memberId" bigint NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "revision" bigint NOT NULL DEFAULT 1
);

-- Indexes
CREATE UNIQUE INDEX "unique_token" ON "t2t_session" USING btree ("tokenDigest");

--
-- Class Trip as table t2t_trip
--
CREATE TABLE "t2t_trip" (
    "id" bigserial PRIMARY KEY,
    "plan" text NOT NULL,
    "revision" bigint NOT NULL,
    "state" text NOT NULL,
    "buyer" text NOT NULL,
    "driver" text NOT NULL,
    "receiver" text NOT NULL,
    "challenge" text NOT NULL,
    "expires" timestamp without time zone NOT NULL,
    "evidence" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "trip_once" ON "t2t_trip" USING btree ("plan");

--
-- Class BidWindow as table t2t_window
--
CREATE TABLE "t2t_window" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "owner" text NOT NULL,
    "demand" text NOT NULL,
    "reserve" bigint NOT NULL,
    "minimum" bigint NOT NULL,
    "grade" text NOT NULL,
    "opens" timestamp without time zone NOT NULL,
    "closes" timestamp without time zone NOT NULL,
    "revision" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "unique_window" ON "t2t_window" USING btree ("code");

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
-- MIGRATION VERSION FOR t2t
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('t2t', '20261219123620780', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219123620780', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
