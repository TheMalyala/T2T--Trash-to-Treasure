BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "t2t_listing" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "owner" text NOT NULL,
    "direction" text NOT NULL,
    "form" text NOT NULL,
    "grams" bigint NOT NULL,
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
-- MIGRATION VERSION FOR t2t
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('t2t', '20261219120800553', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219120800553', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
