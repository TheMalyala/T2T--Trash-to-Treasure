BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION ALTER TABLE
--
ALTER TABLE "t2t_listing" ADD COLUMN "committed" bigint NOT NULL DEFAULT 0;
--
-- ACTION CREATE TABLE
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
-- MIGRATION VERSION FOR t2t
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('t2t', '20261219123243513', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219123243513', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
