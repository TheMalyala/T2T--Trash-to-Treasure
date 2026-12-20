BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
