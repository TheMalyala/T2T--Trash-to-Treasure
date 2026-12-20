BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION ALTER TABLE
--
ALTER TABLE "t2t_listing" ADD COLUMN "held" bigint NOT NULL DEFAULT 0;
--
-- ACTION CREATE TABLE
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
-- MIGRATION VERSION FOR t2t
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('t2t', '20261219121237452', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219121237452', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
